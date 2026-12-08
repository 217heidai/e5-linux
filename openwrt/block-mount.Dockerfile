FROM ubuntu:22.04
# apt verifies archive signatures as the unprivileged _apt user, but in this
# image _apt cannot use the keyrings (NO_PUBKEY 871920D1991BC93C on every jammy
# repo, seen in CI run #6). Run apt as root instead; this is a throwaway build
# container, so the sandbox buys nothing here.
RUN echo 'APT::Sandbox::User "root";' > /etc/apt/apt.conf.d/99-no-sandbox \
 && apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl file gawk git gettext libncurses-dev \
    libssl-dev patch python3 python3-setuptools rsync unzip wget zstd \
    && rm -rf /var/lib/apt/lists/*
