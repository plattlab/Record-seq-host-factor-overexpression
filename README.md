# Enhanced transcriptional recording through host factor modulation enables bacterial sentinels to report dietary and micronutrient states in the microbiota-rich intestine

R notebooks, counts and metadata for the manuscript and supplement.

## Analyses

- CRISPRi screen analysis
- qSENECA workflow and calibration against deep sequencing
- pRseq3 spacer sequence characteristics
- Characterization of the inducible eYFP reporter recording
- Paraquat dose response analysis
- In vivo diet-associated transcriptional states
- Within-starch transcriptional states and adjustment of diet effects
- Pathway enrichment and comparisons of diet responses
- Zinc-associated transcriptional responses in vivo

The [panel map](docs/panel_map.md) lists the notebooks for each figure. Input files are described in the [data dictionary](docs/data_dictionary.md). Numerical comparisons with the figure source data are recorded in [validation/reports](validation/reports) and [reproduction status](docs/reproduction_status.md).

## Run the analyses

Use R 4.4.2. Run these commands from the repository root to install the packages listed in `renv.lock` and check the input files.

```r
install.packages("renv")
renv::restore(lockfile = "renv.lock", library = "renv/library", prompt = FALSE)
.libPaths(c(normalizePath("renv/library"), .libPaths()))
source("scripts/check_inputs.R")
```

Run all notebooks in order.

```sh
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_all.R
```

To run one notebook, supply its path. Add `render` to save an HTML report. HTML rendering requires Pandoc, which is included with RStudio.

```sh
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_notebook.R notebooks/09_diet_differential_recording.Rmd
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_notebook.R notebooks/09_diet_differential_recording.Rmd render
```

Outputs are written to `results/` and logs to `validation/runtime/`. Neither directory is tracked by Git. The optional `scripts/reconstruct_starch_states.R` runs after notebook 09 and writes its assignments separately from the saved starch-state labels.

## Data

Counts and metadata are included in this private repository. No public data release has been made. Sequencing-facility and run identifiers have been removed from sample names. Experiment identifiers distinguish samples across datasets.

See [data deposition](docs/data_deposition.md) for the planned archive and download procedure. No accession or download URL has been assigned yet.

## Source files

`docs/code_provenance.json` and `docs/input_provenance.json` record the source files. `data/manifest.csv` contains checksums for the repository inputs. The recoRdseq source and its license are in `vendor/`. Run-specific R package versions are recorded in `validation/reports/sessions/`.
