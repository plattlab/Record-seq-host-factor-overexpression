# Record-seq host-factor overexpression

R analysis notebooks and manuscript-source data for the host-factor Record-seq study. Prepared against `manuscript_version_Sep26`, without modifying that folder. This is a private preparation repository, not yet a public archival release.

## Start here

- [Panel map](docs/panel_map.md) identifies the notebook and inputs for each requested panel.
- [Reproduction status](docs/reproduction_status.md) separates verified reproduction from unresolved source differences. **Do not assume that successful execution means every figure has been reproduced exactly.**
- [Methods and reporting](docs/STAR_methods.md) records statistical definitions, exclusions, software and submission tasks.
- [Data dictionary](docs/data_dictionary.md) distinguishes counts, metadata, frozen intermediate inputs and reference results.

## Run

Use R 4.4.2 and the supplied `renv.lock`. RStudio is optional. Run commands from the repository root. Install `renv` from CRAN, then restore into a project-local library and activate it in each R session.

```r
install.packages("renv")
renv::restore(lockfile="renv.lock", library="renv/library", prompt=FALSE)
.libPaths(c(normalizePath("renv/library"), .libPaths()))
source("scripts/check_inputs.R")
```

For terminal execution, make that library available to child processes.

```sh
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_all.R
```

Or run an individual notebook. Add `render` to produce HTML in `results/notebooks` (requires Pandoc, supplied with RStudio).

```sh
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_notebook.R notebooks/09_diet_differential_recording.Rmd
R_LIBS_USER="$PWD/renv/library" Rscript scripts/run_notebook.R notebooks/09_diet_differential_recording.Rmd render
```

All generated analyses and panels go under `results/`. Runtime logs go under `validation/runtime/`. Both are ignored by Git. Checked numerical reports under `validation/reports/` are versioned. Input and reference files are never overwritten.

Notebooks are numbered in execution order. Figure-only notebooks 05–07 and 12 can render archived source results without recomputing all models. Notebooks 08a, 09–11 and 13–14 perform the underlying statistical analyses. The optional starch-label reconstruction runs after 09 and does **not** change the manuscript labels. The two recoRdseq APIs are deliberately isolated in separate R processes.

## Scope

Includes the requested count-based analyses for Figures 2–5, screen GO enrichment from existing MAGeCK outputs, and associated supplementary computations. The notebooks retain existing model choices and analysis thresholds rather than imposing one new pipeline on all experiments. New code is limited to portable paths, exports, compatibility repairs, validation, and the explicitly requested starch-clustering reconstruction.

Schematics, Illustrator assembly, the explicitly excluded pre-existing Figure 1/S4/S5 panels, raw-read alignment, MAGeCK fitting, and zinc prediction panels 5D/E are not regenerated. The unresolved S1 experimental source data and paraquat clustering/DE discrepancies are listed in the status document.

## Provenance and release

`docs/code_provenance.json` and `docs/input_provenance.json` identify the original local sources. `data/manifest.csv` provides SHA-256 checksums of packaged files. The vendored recoRdseq license is retained. No license is assigned to original manuscript code or data without author approval.

Before publication, resolve the listed source discrepancies, choose the code/data license, arrange reviewer access, and archive an approved release with a persistent identifier. Do not describe this private repository as publicly accessible.
