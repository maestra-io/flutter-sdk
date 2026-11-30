#!/usr/bin/env bash
set -euo pipefail
VERSION="${1:?usage: version-update.sh <version>}"
sed -i -e "s|maestra: ^[0-9]\{1,\}\.[0-9]\{1,\}\.[0-9]\{1,\}|maestra: ^${VERSION}|" README.md