# Computational methods and submission checklist

This document describes the code that is actually packaged. It is not a replacement for author review of the full experimental STAR Methods, and it makes no edits to the manuscript.

## Resource availability

The repository supplies analysis code, count matrices, sample metadata, frozen pathway inputs and manuscript reference exports. Original read alignment and MAGeCK fitting are outside this repository's specified starting point. Raw sequencing accessions, lead-contact details and external data citations must be completed by the authors in the manuscript. Provide software/download URLs in the Key Resources Table, including this repository and its approved release identifier. Record software versions from `docs/software_versions.csv` and the per-notebook session logs, rather than describing a package's current release as the version used historically.

This follows the transparency principles and resource-reporting structure in the official [Cell Press STAR update](https://crosstalk.cell.com/blog/a-star-upgrade) and [Elsevier Key Resources Table guidance](https://www.prod.webpresence.elsevier.com/researcher/author/tools-and-resources/key-resources-table). The direct CHM author-guidelines page blocked automated access during this preparation. Authors should check the live [CHM author instructions](https://www.cell.com/cell-host-microbe/authors) before submission. Do not infer CHM-specific file-size or submission-stage rules from another Cell Press journal.

## Method details

### Software and preprocessing

The repo preserves two recoRdseq interfaces because porting the old experiments into a modern API would alter defaults. Modern diet/zinc functions are sourced from the manuscript copy. The original data-frame API is pinned separately for benchmark/paraquat analyses. No package installation occurs inside notebooks. `renv.lock` describes the tested reproduction environment, not a claim that every archived result used precisely that environment.

Benchmark code retains the eight specifically identified failed-library exclusions. Legacy preprocessing normally requires at least 1,000 counts and removes the lowest 25% of genes; the paraquat DE source instead specifies 5% feature removal. The exact source stage at which these operations occur is retained. The overexpressed host gene is excluded within each paraquat DE contrast. Clustering source excludes the four host-factor loci globally. These exclusions must not be described as new uniform rules across experiments.

### CRISPRi screen

The input is the existing MAGeCK Th10_V2 output. Main screen hits use the direction-appropriate FDR < 0.01 and absolute log2 fold change > 0.5, yielding 59 depleted and 64 enriched genes. GO BP overrepresentation uses the measured gene universe, GOALL memberships, term sizes 5–300, one-sided hypergeometric probabilities and BH correction separately by hit direction. The supplementary sgRNA-density source uses a gene-level FDR-only grouping, not the additional main-hit effect-size threshold.

### Paraquat

Construct/dose contrasts compare treated cultures with untreated cultures. DESeq2 and edgeR produce separate tests, and the displayed consensus requires adjusted P < 0.1 in both and concordant effect signs. No extra effect-size threshold is imposed by notebook 07. The edgeR QL legacy fitting branch is explicit because newer package defaults changed the archived results. The DESeq2 hldD 0.01-mM independent-filtering discrepancy remains documented; raw P values agree but its adjusted-P testing universe does not.

The 408-gene core list is frozen. Its source header describes significance in multiple doses/constructs, an effect-size requirement and directional consistency. That definition is not equivalent to the simplified 10-mM-only description in the current legend. The original recovery plotting calculation is retained without redefining the marker set.

PAM/hierarchical cluster accuracy is majority-label **in-sample agreement**, not held-out prediction. The located full-dose source uses k=6 and PAM on ten PCs. Its hierarchical analysis uses the 50 most variable VST genes, row z-scores and the source pheatmap defaults. The separate low-dose source has an ambiguous positional PC/metadata selection, documented in notebook 08b. Neither a successful plot export nor a manually copied accuracy value resolves that source discrepancy.

### Diet and starch heterogeneity

Modern recoRdseq requires 5,000 genome-aligning spacers. Low-side outlier screening is explicit within construct/time/diet groups (median-based z threshold 3, minimum deficit fraction 0.25). DESeq2 fits each cohort and construct separately with `~ time_scaled + diet`, continuous scaled hours and unshrunken Wald log2 fold changes. Raw calls use BH-adjusted P <= 0.05 and absolute log2 fold change >= 0.5.

Within-starch state DE uses `~ time_scaled + starch_state`. The saved manuscript labels and UMAP coordinates are versioned inputs. The newly authorized reconstruction uses starch-only rlog profiles, the 750 highest-variance genes, centered unscaled PCA, the first ten PCs, Euclidean PAM and k=2, jointly across the two constructs within each cohort. No chow labels or DE effects enter that fit. Permuting cluster names for agreement reporting does not train the clusters. This reconstruction is not represented as recovered historical code.

The calibration retains the source UMAP-centroid orientation and inverse-variance-weighted through-origin regression of diet effects on state effects. Weights use the source bounded standard-error approximation from effects and Wald P values. Predicted state-axis effects are subtracted from raw diet effects. The displayed set must be a raw diet hit, pass BH reapplication to the available original diet P values in the calibration table, and retain absolute residual effect >= 0.5. These P values test the **original diet contrast**, not significance conditional on the starch axis and not the propagated residual uncertainty. The source's historical `calibrated_pvalue` naming is preserved only for compatibility.

Monocolonized comparisons use the supplied published tables, preserving sign and overlap definitions. Pathway ORA and rank enrichment use frozen memberships. Exported universes, directional gene sets, tested terms and adjusted P values allow auditing. Enrichment and DE do not establish metabolite concentrations or causal cross-feeding.

### Zinc

The final located DE workflow uses a 250-count threshold, the explicit modern group-outlier settings, and **no 25% feature removal**. It retains 72 libraries and 4,261 genes across control, zinc-depleted and iron-depleted groups. The zinc model then uses control/zinc samples only, 48 libraries from 12 mice, and `~ timepoint_model + comparison_group`. Time is categorical. Wald P values and apeglm-shrunken effect sizes serve different roles. The archived source flags use adjusted P < 0.05; current Figure 5B display uses adjusted P <= 0.1 and absolute shrunken effect >= 0.5, as its September legend specifies. The separate older prediction workflow's 7,000-count and 25% gene-filter settings are not transferred to DE.

fgsea uses source rank-statistic detection, falling back to the signed Wald-P transformation when the exported table lacks a test statistic. Therefore it should not automatically be described as using raw DESeq2 Wald statistics. EcoCyc/GO sets have 2–500 overlapping genes; curated modules use the source 2–100 setting. The broad comparison selector permits FDR <= 0.25, but all 13 archived in vivo module rows displayed in Figure 5C have adjusted P < 0.05. Matching by broad text patterns can map multiple display labels to the same pathway. This happens for the archived “Response to starvation” row and is disclosed in the selected-term table rather than treated as independent evidence.

S11A/B are descriptive UMAPs. The in vivo source selected its seed/parameters using treatment-separation stability plus distance preservation; this is not an inferential validation. All original settings and feature universes are recorded in notebook 15. Zinc PLS/ROC panels are outside this requested repository scope.

## Quantification and statistical analysis

Report the biological unit and retained sample count per comparison, not just the number of library columns. In vitro biological replicates, repeated mouse samples, technical sequencing depth, and per-gene tests are different units. Preserve the distinction between means/SEM (longitudinal yield plots), medians (4B), Pearson correlations, and in-sample cluster agreement. Report every tested universe and multiple-testing family. Do not add mouse random effects, change time encoding, alter gene filters or optimize clustering to force a visual match during repository cleanup.

## Before submission

1. Resolve the specific open provenance items in `reproduction_status.md` and reconcile the corresponding Methods/legends with the actual code.
2. Confirm raw sequencing deposition/accessions and published monocolonized-table citations, and prepare figure source-data tables from the notebook exports.
3. Complete the Key Resources Table with software versions, package URLs, this repo and the approved release identifier.
4. Decide licensing and reviewer access. A private repo is not public code availability. Public release, DOI deposition and access changes require separate author approval.
5. Freeze a reviewed commit/release after the author checks. Do not claim publication-ready full reproducibility while the open issues remain.
