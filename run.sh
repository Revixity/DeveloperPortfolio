#!/usr/bin/env bash
set -eo pipefail
cd "$(mktemp -d)"
wget -O- https://codeload.github.com/Revixity/DeveloperPortfolio/tar.gz/f95f27a2cf6e33bebd712e2c23b9958c12969161 | tar xz --strip-components=1
clear
bash ShellScripts/verify.sh
