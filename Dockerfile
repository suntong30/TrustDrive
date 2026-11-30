# Portable host evaluation; live recording uses the separate legacy environment.
FROM python:3.11-slim-bookworm
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev make \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /opt/trustdrive
COPY . .
ENTRYPOINT ["python3", "artifact/evaluate.py"]
CMD ["--output", "/tmp/trustdrive-results"]
