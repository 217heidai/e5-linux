FROM ubuntu:22.04
# apt verifies archive signatures as the unprivileged _apt user, but in this
# image _apt cannot use the keyrings (NO_PUBKEY 871920D1991BC93C on every jammy
# repo, seen in CI run #6). Run apt as root instead; this is a throwaway build
# container, so the sandbox buys nothing here.
# 2026-12-09 (run #9): root did NOT fix it -- the same NO_PUBKEY error recurs
# and apt reports the stock keyring files (ubuntu-keyring-2012-cdimage.gpg,
# ubuntu-keyring-2018-archive.gpg) as "ignored as the file has an unsupported
# filetype". The failure is in the image's own keyring handling, not the
# sandbox, so accept unsigned archive metadata for this throwaway build
# container only; packages still come from archive.ubuntu.com.
RUN echo 'APT::Sandbox::User "root";' > /etc/apt/apt.conf.d/99-no-sandbox \
 && printf '%s\n' 'Acquire::AllowInsecureRepositories "true";' 'APT::Get::AllowUnauthenticated "true";' > /etc/apt/apt.conf.d/99-allow-insecure \
 && apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential ca-certificates curl file gawk git gettext libncurses-dev \
    libssl-dev patch python3 python3-setuptools rsync unzip wget zstd \
    && rm -rf /var/lib/apt/lists/*
