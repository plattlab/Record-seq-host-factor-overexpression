# Bacterial host factor engineering enables transcriptional recording of nutrient availability in the microbiota-rich intestine

R notebooks and analysis inputs for the manuscript and supplement. This repository was prepared and is maintained by Tanmay Tanna.

## Analyses

- CRISPRi screen analysis
- qSENECA workflow and calibration against deep sequencing
- ASKA host factor validation
- Keio knockout validation and host factor expression optimization
- pRseq3 spacer sequence characteristics
- Characterization of the inducible eYFP reporter recording
- Paraquat dose response analysis
- In vivo diet-associated transcriptional states
- Within-starch transcriptional states and adjustment of diet effects
- Pathway enrichment and comparisons of diet responses
- Zinc-associated transcriptional responses in vivo
- Classification of zinc depletion from in vivo recordings

The [panel map](docs/panel_map.md) lists the notebooks for each figure. Input files are described in the [data dictionary](docs/data_dictionary.md).

## Run the analyses

Download the [count matrices and sample metadata](https://doi.org/10.5281/zenodo.24829000) before running the notebooks. From the repository root, run:

```sh
curl --fail --location --continue-at - --retry 4 --retry-all-errors \
  --output Record-seq-count-matrices-and-metadata.zip \
  https://zenodo.org/records/24829000/files/Record-seq-count-matrices-and-metadata.zip
unzip -o Record-seq-count-matrices-and-metadata.zip
```

If the transfer is interrupted, rerun the curl command to resume the download.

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

The Zenodo archive extracts into `data/`. The remaining analysis inputs are included in this repository. Gene-level results and enrichment tables used by the figure notebooks are in `reference/`. Experiment identifiers and sample names are described in the data dictionary.

## Source files

`data/manifest.csv` contains checksums for the repository inputs. The recoRdseq source and its license are in `vendor/`. Package versions are listed in [software versions](docs/software_versions.csv) and pinned in `renv.lock`. Each notebook writes its R session information to `validation/runtime/`.

## CRISPRi primary analysis

The MAGeCK analysis compares the three chloramphenicol-selected cultures with the three matched non-selected cultures after recording. Non-targeting sgRNAs are used for normalization. The non-selected cultures control for changes in sgRNA abundance during growth without chloramphenicol selection.

Use MAGeCK 0.5.9.5 to run the gene-level analysis from the merged sgRNA counts.

```sh
bash scripts/screen/02_run_mageck.sh
```

`scripts/screen/01_fastq_to_counts.sh` contains the read trimming, sgRNA extraction, alignment and counting commands. Supply the FASTQ files, sample names and paths as described in that script. The EcoWG1 reference and non-targeting sgRNA list are in `data/screen/`.

## Contributors

Tanmay Tanna assembled the codebase, prepared the manuscript notebooks and maintains the repository. Masha Cherepkova provided the original CRISPRi and qSENECA analyses and measurements. Florian Hugi contributed the zinc classifier. The recoRdseq source retains its original authorship and license in `vendor/`.
