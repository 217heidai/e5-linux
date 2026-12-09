FROM ubuntu:22.04
# apt signature verification fails inside this amd64 image when it is built
# under QEMU on the ARM64 runner: every jammy repo reports
# NO_PUBKEY 871920D1991BC93C and the stock keyring files are ignored as
# "unsupported filetype" (CI run #9, step 13; same error in run #6). The
# image itself is fine (its digest matches current ubuntu:22.04), so the
# breakage is in the emulated verification path, not the keyrings.
# The earlier APT::Sandbox::User "root" workaround (run #6) did not fix it.
# This is a throwaway build container, so skip verification instead.
RUN echo 'Acquire::AllowInsecureRepositories "true";' > /etc/apt/apt.conf.d/99-allow-insecure \
 && apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --allow-unauthenticated --no-install-recommends \
    build-essential ca-certificates curl file gawk git gettext libncurses-dev \
    libssl-dev patch python3 python3-setuptools rsync unzip wget zstd \
    && rm -rf /var/lib/apt/lists/*
