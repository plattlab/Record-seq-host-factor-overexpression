#!/bin/bash
# Original MAGeCK analysis by Masha Cherepkova; repository integration by Tanmay Tanna.
# MAGeCK test: AfterSelection vs WithoutSelection (3 replicates each)
# MAGeCK v0.5.9.5.
# Run from the repository root: bash scripts/screen/02_run_mageck.sh
set -euo pipefail

mkdir -p results/screen/mageck

mageck test -k data/screen/merged_gRNA_counts.txt \
  -t AfterSelection1,AfterSelection2,AfterSelection3 \
  -c WithoutSelection1,WithoutSelection2,WithoutSelection3 \
  --adjust-method fdr --sort-criteria pos --pdf-report \
  --control-sgrna data/screen/control_gRNAs_V2.txt --normcounts-to-file \
  --output-prefix results/screen/mageck/AfterSelectionvsWithoutSelectionTh10_V2
