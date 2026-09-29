# Input data

`data/` contains counts, metadata and annotations. `reference/` contains gene-level results and enrichment tables used by the figure notebooks. All paths are relative to the repository root.

| Directory | Meaning |
|---|---|
| data/screen | Existing MAGeCK gene/sgRNA summaries and normalized counts, merged raw sgRNA counts. MAGeCK `neg|` and `pos|` statistics retain their directional meaning. |
| data/qseneca_calibration | Per-sample Ct/relative-acquisition table and sequencing summary counts. `453` is pRseq and `1113` is pRseq2. |
| data/benchmark | featureCounts-style gene counts (six annotation columns, then samples), total spacer counts, Excel experimental design, per-gene coverage compressed losslessly as gzip. |
| data/benchmark/compact_plot_inputs.rds | Per-sample total spacer counts used for plotting. |
| data/benchmark/spacer_feature_deterministic_sample.rds | 200,000 spacers per construct used for the GC-content and spacer-length distributions in S6D/E. |
| data/reporter | Coverage bedGraphs, reporter sample design, cumate spacer and qPCR values. |
| data/pilot | WT009 in vivo spacer summary and gene counts for 4B. |
| data/diet/in_vivo_dataset_1 | WT011 independent SPF cohort. Final analysis retains 80 samples, 43 chow and 37 starch. |
| data/diet/in_vivo_dataset_2 | WT013 primary SPF cohort. Final analysis retains 90 samples, 43 chow and 47 starch. |
| data/diet/state_coordinates | UMAP coordinates used to orient the starch-state contrast. |
| data/diet/in_vivo_comparison_monocolonized | Published supplementary spreadsheets. Notebook 11 reads the Chow X Starch sheets in Tables S2/S3. |
| data/annotations | Diet gene-set memberships and EcoCyc pathway annotations. |
| data/paraquat | Core marker list, counts and metadata for paraquat concentrations below 10 mM. Full-dose analyses use data/benchmark. |
| data/zinc/in_vivo | Gene counts, treatment/time/mouse/cage metadata, sequencing summary. Six mice per treatment, four sampling times. |
| data/zinc/in_vitro | Zinc-addition count matrix and construct/dose metadata for S11B. |
| reference/diet, reference/diet_original | Final packaged figure tables and original analytical exports, respectively. |
| reference/paraquat/de | Per-construct and per-dose DESeq2/edgeR exports used by Figure 3. |
| reference/zinc | Final pooled DE table, enrichment results, and in vitro feature universe. |

## Identifiers and conventions

- `pFS1113` / `cntrl.pFS1113` denotes pRseq2; `pFS0453` / `cntrl.pFS453` denotes pRseq. `rfaD` and `hldD` refer to the same host factor.
- `pRec3_cyaA` and `pRec3_yceQ` in metadata are the manuscript pRseq3 constructs.
- Diet log2 fold changes are starch versus chow. State contrasts start as starch2 versus starch1 and are then oriented using saved UMAP centroid distances.
- Zinc log2 fold changes are zinc deprivation versus control. In vitro comparisons require attention to the source sign (added zinc versus zero zinc).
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
| WT009 | data/pilot | WT009 sample number |
| WT011 | data/diet/in_vivo_dataset_1 | WT011 sample number |
| WT013 | data/diet/in_vivo_dataset_2 | WT013 sample number |
| WT012 | data/zinc/in_vivo | WT012 treatment, timepoint and mouse number |
| ZINC_VITRO | data/zinc/in_vitro | Recording plasmid, zinc condition and library number |

Sequencing-facility job numbers, flow-cell identifiers, lane identifiers and read suffixes have been removed. Library numbers are retained where they distinguish samples. Use the experiment identifier together with the sample name when combining experiments. Counts, metadata and reference tables use matching sample names. Published monocolonized supplementary tables retain their published identifiers.
