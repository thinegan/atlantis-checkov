FROM ghcr.io/runatlantis/atlantis:v0.45.0-debian

USER root

ARG CHECKOV_VERSION=3.4.14

# Install Python and virtual environment support.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       python3 \
       python3-venv \
       ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Install Checkov in an isolated virtual environment.
RUN python3 -m venv /opt/checkov \
    && /opt/checkov/bin/pip install --no-cache-dir \
       "checkov==${CHECKOV_VERSION}" \
    && /opt/checkov/bin/checkov --version

ENV PATH="/opt/checkov/bin:${PATH}"

# Run Atlantis using its original non-root user.
USER atlantis
