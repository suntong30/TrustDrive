.PHONY: evaluate evaluate-dac

PYTHON ?= python3
OUT ?= artifact-results

evaluate:
	$(PYTHON) artifact/evaluate.py --output "$(OUT)"

evaluate-dac:
	$(PYTHON) artifact/evaluate.py --dac --output "$(OUT)"
