#!/usr/bin/env python3
import argparse
import json
import os

from .solver import CostProfile, PlacementSolver
from .trace_import import load_jsonl, regionize
from .policy import (
    EventClassifier,
    apply_policy,
    attach_placement_overrides,
    build_runtime_policy,
    load_policy_py,
    write_policy_py,
)


def load_json(path):
    if not path:
        return {}
    with open(path, "r") as stream:
        return json.load(stream)


def write_json(path, obj):
    with open(path, "w") as stream:
        json.dump(obj, stream, sort_keys=True, indent=2)
        stream.write("\n")


def write_report(path, plan):
    lines = []
    lines.append("# TrustDrive Placement Report")
    lines.append("")
    lines.append("## Summary")
    for key in sorted(plan.stats):
        lines.append("- `%s`: %s" % (key, plan.stats[key]))
    lines.append("")
    lines.append("## Placements")
    for placement in plan.placements:
        region = placement.region
        lines.append(
            "- `%s` `%s` -> `%s` (%s)"
            % (region.id, region.role.value, placement.backend.value, placement.reason)
        )
        if placement.flush_before:
            lines.append("  - flush pending batch before this region")
    with open(path, "w") as stream:
        stream.write("\n".join(lines))
        stream.write("\n")


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Build a constraint-first TrustDrive execution placement plan."
    )
    parser.add_argument("--trace", required=True, help="TrustDrive JSONL trace")
    parser.add_argument("--policy-py", help="optional Python placement manifest")
    parser.add_argument("--policy-var", default="PLACEMENT_POLICY")
    parser.add_argument(
        "--keep-trace-roles",
        action="store_true",
        help="do not override roles already present in the trace",
    )
    parser.add_argument("--cost-json", help="optional cost profile overrides")
    parser.add_argument("--out-dir", default="./trustdrive_next_out")
    parser.add_argument(
        "--symbolic-threshold",
        type=float,
        default=None,
        help="fallback to hardware if symbolic estimate exceeds N x hardware cost",
    )
    args = parser.parse_args(argv)

    records = load_jsonl(args.trace)
    manifest = None
    if args.policy_py:
        manifest = load_policy_py(args.policy_py, args.policy_var)
        classifier = EventClassifier(manifest)
        records = apply_policy(records, classifier, override=not args.keep_trace_roles)
    regions = regionize(records)
    cost_profile = CostProfile(load_json(args.cost_json))
    solver = PlacementSolver(cost_profile, symbolic_threshold=args.symbolic_threshold)
    plan = solver.solve(regions)

    if not os.path.exists(args.out_dir):
        os.makedirs(args.out_dir)

    write_json(
        os.path.join(args.out_dir, "transaction_graph.json"),
        {"regions": [region.to_dict() for region in regions]},
    )
    write_json(os.path.join(args.out_dir, "placement_plan.json"), plan.to_dict())
    write_report(os.path.join(args.out_dir, "placement_report.md"), plan)
    runtime_policy = attach_placement_overrides(build_runtime_policy(records, manifest), plan)
    write_json(os.path.join(args.out_dir, "runtime_policy.json"), runtime_policy)
    write_policy_py(os.path.join(args.out_dir, "runtime_policy.py"), runtime_policy)

    print("regions=%d" % len(regions))
    print("estimated_cost=%.2f" % plan.stats["estimated_cost"])
    print("out_dir=%s" % args.out_dir)


if __name__ == "__main__":
    main()
