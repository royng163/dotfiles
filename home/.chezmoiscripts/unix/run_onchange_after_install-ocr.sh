#!/bin/sh
set -eu
export NVM_DIR="$HOME/.nvm"
nvm_sh="$NVM_DIR/nvm.sh"
[ -s "$nvm_sh" ] || [ ! -s /opt/homebrew/opt/nvm/nvm.sh ] || nvm_sh=/opt/homebrew/opt/nvm/nvm.sh
[ ! -s "$nvm_sh" ] || . "$nvm_sh"
command -v ocr >/dev/null 2>&1 || npm install -g @alibaba-group/open-code-review@1.14.2
