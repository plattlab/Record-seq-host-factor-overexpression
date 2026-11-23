# Input data

`data/` contains counts, metadata and annotations. `reference/` contains gene-level results and enrichment tables used by the figure notebooks. All paths are relative to the repository root.

| Directory | Meaning |
|---|---|
| data/screen | MAGeCK gene/sgRNA summaries and normalized counts, merged raw sgRNA counts. MAGeCK `neg|` and `pos|` statistics retain their directional meaning. |
| data/qseneca_calibration | Per-sample Ct/relative-acquisition table and sequencing summary counts for pRseq and pRseq2. |
| data/benchmark | featureCounts-style gene counts (six annotation columns, then samples), total spacer counts, Excel experimental design, per-gene coverage compressed losslessly as gzip. |
| data/benchmark/compact_plot_inputs.rds | Per-sample total spacer counts used for plotting. |
| data/benchmark/spacer_feature_deterministic_sample.rds | 200,000 spacers per construct used for the GC-content and spacer-length distributions in S6D/E. |
| data/reporter | Coverage bedGraphs, reporter sample design, cuminic acid spacer and qPCR values. |
| data/pilot | In vivo spacer summary and gene counts for 4B. |
| data/diet/independent_cohort | Independent cohort. Final analysis retains 80 samples, 43 chow and 37 starch. |
| data/diet/primary_cohort | Primary cohort. Final analysis retains 90 samples, 43 chow and 47 starch. |
| data/diet/state_coordinates | UMAP coordinates used to orient the starch-state contrast. |
| data/diet/in_vivo_comparison_monocolonized | Published supplementary spreadsheets. Notebook 11 reads the Chow X Starch sheets in Tables S2/S3. |
| data/annotations | Diet gene-set memberships and EcoCyc pathway annotations. |
| data/paraquat | Core marker list, counts and metadata for paraquat concentrations below 10 mM. Full-dose analyses use data/benchmark. |
| data/zinc/in_vivo | Gene counts, treatment/time/mouse/cage metadata, sequencing summary. Six mice per treatment, four sampling times. |
| data/zinc/in_vitro | Zinc-addition count matrix and construct/dose metadata for S11B. |
| reference/diet, reference/diet_original | Diet figure tables and differential expression exports, respectively. |
| reference/paraquat/de | Per-construct and per-dose DESeq2/edgeR exports used by Figure 3. |
| reference/zinc | Final pooled DE table, enrichment results, and in vitro feature universe. |

## Identifiers and conventions

- Construct labels use pRseq, pRseq2 and pRseq3 followed by the host factor name. Sample identifiers use underscores where needed for R column names.
- Diet log2 fold changes are starch versus chow. State contrasts start as starch2 versus starch1 and are then oriented using saved UMAP centroid distances.
- Zinc log2 fold changes are zinc deprivation versus control. The in vitro zinc-versus-control table is oriented as no added zinc versus 0.1 mM added zinc.
- `padj` denotes a multiple-testing-adjusted P value. Diet `calibrated_pvalue` contains the original diet Wald P value.
- Retained sample counts are recorded in the sample tables exported by each notebook.

`data/manifest.csv` records file sizes and SHA-256 checksums. Run `scripts/check_inputs.R` to check the input files.

## Experiment identifiers

| Experiment identifier | Directory | Sample names |
|---|---|---|
| SCREEN | data/screen | Recording and selection condition with biological replicate number |
| QSENECA | data/qseneca_calibration | Recording plasmid, aTc concentration and biological replicate |
| PARAQUAT | data/benchmark and data/paraquat | Recording plasmid, strain, paraquat concentration, biological replicate and library number |
| CUMA | data/reporter | Library number with construct, concentration and replicate recorded in the design tables |
| in_vivo_benchmark | data/pilot | in_vivo_benchmark sample number |
| independent_cohort | data/diet/independent_cohort | independent_cohort sample number |
| primary_cohort | data/diet/primary_cohort | primary_cohort sample number |
| zinc_deprivation | data/zinc/in_vivo | zinc_deprivation treatment, timepoint and mouse number |
| ZINC_VITRO | data/zinc/in_vitro | Recording plasmid, zinc condition and library number |

Sequencing-facility job numbers, flow-cell identifiers, lane identifiers and read suffixes have been removed. Library numbers are retained where they distinguish samples. Use the experiment identifier together with the sample name when combining experiments. Counts, metadata and reference tables use matching sample names. Published monocolonized supplementary tables retain their published identifiers.

## qSENECA validation

`data/qseneca_validation/` contains Keio qSENECA measurements, host factor-RBS qSENECA measurements and final viable counts. Keio efficiencies are relative to the BW25113 control. Notebook 03b calculates these values from the measured Ct differences as `1.5^(-(dCt - mean(dCt_BW25113)))` and checks them against the supplied efficiencies. Host factor-RBS efficiencies are relative to pRseq. The files include the measured Ct differences and the normalized efficiencies used in the figures.

## CRISPRi GO annotations

`screen_GO_BP_gene_mapping.csv` contains the GOALL biological-process annotations for the screened gene universe from org.EcK12.eg.db 3.22.0. `screen_GO_BP_terms.csv` contains the corresponding term names from GO.db 3.23.1. Notebook 01 calculates enrichment from these annotation tables and the MAGeCK gene statistics.

## ASKA host factor validation

`data/qseneca_aska/` contains the supplied Prism experiment tables, Ct-difference workbook and low-IPTG measurement table. Notebook 03c reads the ASKA experiment tables, uses matching workbook entries for additional numerical precision, and includes polA from the low-IPTG table. It calculates fold changes relative to the same construct at 0 µM IPTG and exports the measurement calculations, summary values and vertical Figure 1E panel at 16.5 × 8.5 cm.
