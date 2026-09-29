# Inputs and provenance

`data/` contains original or compacted analysis inputs. `reference/` contains archived results, used only for exact figure rendering or validation. A plot rendered from `reference/` is not evidence of successful model refitting. All paths are relative to the repository root.

| Directory | Meaning |
|---|---|
| data/screen | Existing MAGeCK gene/sgRNA summaries and normalized counts, merged raw sgRNA counts. MAGeCK `neg|` and `pos|` statistics retain their directional meaning. |
| data/qseneca_calibration | Per-sample Ct/relative-acquisition table and sequencing summary counts. `453` is pRseq and `1113` is pRseq2. |
| data/benchmark | featureCounts-style gene counts (six annotation columns, then samples), total spacer counts, Excel experimental design, per-gene coverage compressed losslessly as gzip. |
| data/benchmark/compact_plot_inputs.rds | Only `total_counts` extracted from the original benchmark workspace. This is a plotting input, not the raw count matrix. |
| data/benchmark/spacer_feature_deterministic_sample.rds | The existing deterministic 200,000-spacer-per-construct feature sample used by S6D/E. Derived from the prior plotting export; not a newly drawn sample. |
| data/reporter | Coverage bedGraphs, reporter sample design, cumate spacer and qPCR values. |
| data/pilot | WT009 in vivo spacer summary and gene counts for 4B. |
| data/diet/in_vivo_dataset_1 | WT011 independent SPF cohort. Final analysis retains 80 samples, 43 chow and 37 starch. |
| data/diet/in_vivo_dataset_2 | WT013 primary SPF cohort. Final analysis retains 90 samples, 43 chow and 47 starch. |
| data/diet/state_coordinates | Saved final UMAP coordinates used to orient the starch axis; not measured biological quantities. |
| data/diet/in_vivo_comparison_monocolonized | Published supplementary spreadsheets. Notebook 11 reads the Chow X Starch sheets in Tables S2/S3. These are external published comparisons, not new experiments. |
| data/annotations | Frozen diet gene-set memberships and EcoCyc membership text. Gene symbols and tested universes are retained. |
| data/paraquat | Saved 408-gene core marker list and older count/metadata inputs. Full-dose refits use data/benchmark because these older paraquat inputs omit 10 mM. |
| data/zinc/in_vivo | Gene counts, treatment/time/mouse/cage metadata, sequencing summary. Six mice per treatment, four sampling times. |
| data/zinc/in_vitro | Zinc-addition count matrix and construct/dose metadata for S11B. |
| reference/diet, reference/diet_original | Final packaged figure tables and original analytical exports, respectively. |
| reference/paraquat/de | Per-construct and per-dose DESeq2/edgeR exports used by Figure 3. |
| reference/zinc | Final pooled DE table, enrichment results, and in vitro feature universe. |

## Identifiers and conventions

- `pFS1113` / `cntrl.pFS1113` denotes pRseq2; `pFS0453` / `cntrl.pFS453` denotes pRseq. `rfaD` and `hldD` are historical/current aliases used in source files.
- `pRec3_cyaA` and `pRec3_yceQ` in metadata are the manuscript pRseq3 constructs.
- Diet log2 fold changes are starch versus chow. State contrasts start as starch2 versus starch1 and are then oriented using saved UMAP centroid distances.
- Zinc log2 fold changes are zinc deprivation versus control. In vitro comparisons require attention to the source sign (added zinc versus zero zinc).
- `padj` is not interchangeable with a nominal P value. Diet `calibrated_pvalue` is the original diet Wald P, despite the historical column name.
- Read the per-notebook preprocessing and exported sample tables for actual retained n. Biological replication is not the same as the number of longitudinal libraries.

The input provenance manifest records source paths and repository checksums. For renamed inputs, `source_sha256` records the checksum before sample-name cleanup. `data/manifest.csv` records the current checksums.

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
