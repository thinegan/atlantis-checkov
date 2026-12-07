ARG ATLANTIS_VERSION
ARG RELEASE_DISTRO_TAG

FROM ghcr.io/runatlantis/atlantis:v${ATLANTIS_VERSION}-${RELEASE_DISTRO_TAG}

ARG CHECKOV_VERSION

USER root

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

# Ensure Checkov is available to Atlantis and its subprocesses.
ENV PATH="/opt/checkov/bin:/plugins:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"

# Run Atlantis using its original non-root user.
USER atlantis
