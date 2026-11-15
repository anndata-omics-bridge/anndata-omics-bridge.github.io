#!/usr/bin/env bash
# Build the organization's root site from the profile README in anndata-omics-bridge/.github.
# Usage: ./build.sh PROFILE_DIR   (the .github repository's profile/ folder)
set -euo pipefail

profile="${1:?usage: ./build.sh PROFILE_DIR}"
rm -rf docs
mkdir -p docs
{
    printf -- '---\nhide:\n  - navigation\n---\n\n'
    cat "$profile/README.md"
} > docs/index.md
find "$profile" -maxdepth 1 -type f ! -name README.md -exec cp {} docs/ \;
uvx zensical@0.0.43 build --clean --strict
