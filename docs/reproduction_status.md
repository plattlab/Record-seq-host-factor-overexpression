# Reproduction status

This repository is a runnable, provenance-preserving consolidation. It is **not yet a claim of complete end-to-end numerical reproduction of every requested panel**. The archived result inputs are deliberately retained so unresolved refit differences do not silently change manuscript figures.

## Verified

- Screen directional hit counts reproduce 59 depleted and 64 enriched genes.
- Figure 2D correlations recomputed from counts match all archived coefficients when rounded to the displayed three decimals.
- The Figure 3B absolute-count facets reproduce the archived consensus counts, including 1, 48, 12, 6 and 8 DEGs at 0.01 mM for pRseq2, cyaA, hemN, yceQ and hldD.
- Figure 3C reproduces the displayed percentages using the supplied 408-gene marker list.
- Diet DE/calibration reproduces 760/680 primary-cohort and 562/442 independent-cohort genes, including identical calibrated gene-set memberships and residual effects within numerical tolerance.
- The pooled zinc DE refit agrees with the archived 4,261-gene table to numerical precision. Its Figure 5B hit set is unchanged.
- The edgeR refits reproduce all 20 archived paraquat adjusted-P hit sets after explicitly selecting the package's legacy QL fitting branch. Using the newer default changed the results, so that setting is pinned in `R/legacy_edger_compat.R`.
- The September manuscript folder was hashed before and after preparation. See `validation/reports/manuscript_folder_integrity.json`.

Machine-readable numerical checks are in `validation/reports/numerical_reproduction.csv`. Execution status, software sessions and a separate starch-clustering agreement report are supplied under `validation/reports/` after the final test run. HTML rendering was also smoke-tested for the screen QC notebook. Dependency restoration on a completely clean second machine has not been tested.

## Open items requiring author/source reconciliation

| Item | Observation | Treatment in this repo |
|---|---|---|
| Paraquat hldD, 0.01 mM DESeq2 | Raw Wald P values agree. The archived export has 4,056 non-NA adjusted P values, while the located source rerun independently filters to 439. Seventeen DESeq2 adjusted-P <0.1 memberships differ; the consensus count is 8 in the archive versus 17 in the refit. | The raw-count refit and validation failure remain visible. Figure notebooks use the archived export. No ad hoc adjusted-P replacement was inserted to force agreement. |
| Figure 3E clustering | The located full-dose code gives pRseq2 hierarchical agreement 0.889, compared with 0.80 in the assembled figure. Other full-dose pRseq3 values are 1.0, and pRseq2 PAM is 0.889. Low-dose reconstruction also differs from the final PCA panel. | Runnable source-based calculations and assignments are exported as recomputed results, not advertised as exact reproduction. Final source settings/input version still need identification. |
| Figure S2 source version | The located final source/data produce scatter R-squared values 0.82/0.84/0.82, whereas the assembled panel shows 0.85/0.86/0.84. Several displayed correlation coefficients also differ slightly. | The source calculations and values are exported. No manually copied annotations are substituted for computed values. |
| Historical starch labels | New PCA/PAM reconstruction agrees with all 47 primary-cohort starch samples, but only 33/37 independent-cohort samples after allowing label permutation. Historical clustering code was not located. | Saved manuscript labels remain the downstream default. The newly authorized reconstruction writes a separate directory and agreement report. |
| Figure S1B/C | Original selection-frequency table and acquired-spacer example list were not located in the computational inputs searched. | Not fabricated from artwork. Supply those source inputs if these panels need computational regeneration. |
| Core-marker definition | The supplied list's header describes a multi-dose/multi-construct signature, whereas the legend says markers defined by 10 mM. | Preserve the list and exact overlap results; reconcile wording rather than silently redefine the genes. |
| Zinc preprocessing description | The final DE source uses 250 counts and no 25% feature removal; the older prediction code uses 7,000 counts and 25%. | The DE workflow that numerically reproduces the final DE table is included. Separate those methods in the paper. |
| Zinc pathway label matching | The source's broad text matcher assigns the “Response to starvation” display row to the same zinc-starvation set used elsewhere. | Preserve the original selected-term table and expose this duplication. Do not interpret it as an independent pathway observation. |

## Cleanup changes

Portable paths and one-analysis notebooks replace scattered absolute-path scripts. Original counts/metadata and frozen reference results are separated. Legacy/modern recoRdseq versions are vendored separately. Unrelated exploratory panels, installation side effects and obsolete-file deletion code were removed. Outputs receive current panel numbers. Obsolete plotting arguments and positional data-frame operations were repaired where needed without changing the intended calculations. The Figure 3B export is an absolute-count bar chart with pRseq2 in every facet. The new starch reconstruction and numerical validation code are explicitly identified as additions.

The raw count matrices were not normalized or transformed in place. No figures, text, metadata or analyses in `manuscript_version_Sep26` were modified.
