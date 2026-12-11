#!/bin/sh
# Junta as 12 partes do modelo Lite e confere o SHA-256 (Git Bash, WSL, Linux ou macOS).
set -e
cd "$(dirname "$0")"
cat Index-Translate-2B.IQ4_XS-e4-imat.gguf.part?? > Index-Translate-2B.IQ4_XS-e4-imat.gguf
sha256sum -c Index-Translate-2B.IQ4_XS-e4-imat.gguf.sha256
