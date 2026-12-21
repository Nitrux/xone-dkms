#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
apt-get -qq update
apt-get -y install --no-install-recommends build-essential devscripts equivs
mk-build-deps -i -t "apt-get --yes --no-install-recommends" -r
dpkg-buildpackage -b -uc -us
mv -- ../xone-dkms_*.deb .
