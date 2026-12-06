#!/usr/bin/env bash
# Reproduce every number, table check and figure of the paper (about 1-2 minutes on a laptop).
set -euo pipefail
cd "$(dirname "$0")"
python src/larp_verify.py | tee results/verification_output.txt
python src/make_figures.py
python src/make_graphical_abstract.py
echo "Done: see results/ and figures/"
