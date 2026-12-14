#!/usr/bin/env bash
# Rebuild the public CV PDF from LaTeX source.
set -euo pipefail
cd "$(dirname "$0")"

make -C cv

echo
echo "CV rebuilt: cv/andrew_borgman_cv.pdf"
git status --short
echo
echo "Review the PDF, then commit and push to deploy."
