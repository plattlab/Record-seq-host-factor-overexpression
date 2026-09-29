# September manuscript panel map

Names follow the assembled September manuscript, not superseded source filenames.

| Requested content | Notebook | Inputs / status |
|---|---|---|
| Screen GO enrichment | 01_screen_go_enrichment | Final MAGeCK Th10_V2 gene summary; direction-aware GO BP |
| S2A–E screen QC | 02_screen_quality_control | Final May 2025 source; merged raw counts, MAGeCK normalized counts and sgRNA summary |
| S3B–D qSENECA calibration | 03_qseneca_calibration | qSENECA sample table plus sequencing summaries; S3A is schematic |
| 2B/C output and gene-count density | 04_recording_output | Benchmark counts and design |
| 2D, S6A–F | 04_recording_output and 05_spacer_characteristics | Recomputed VST correlations match the archived rounded 2D matrix; sample summaries, alignment/orientation, deterministic spacer-feature sample, coverage |
| S7A/B reporter | 06_cumate_reporter | Reporter bedGraph coverage, cumate counts and qPCR metadata |
| 3B/C, S8A–D | 07_paraquat_panels | Archived DESeq2/edgeR exports, benchmark raw counts, 408-gene core list |
| Paraquat DE refit | 08a_paraquat_differential_recording | Raw benchmark counts, original pairwise recoRdseq models; legacy edgeR QL compatibility |
| 3E clustering | 08b_paraquat_clustering | Located original clustering source; does not exactly reproduce every assembled value |
| Diet / starch-state DE | 09_diet_differential_recording | Raw counts and saved final state metadata for both SPF cohorts |
| Diet calibration, pathway tests, cohort confirmation | 10_diet_state_calibration | Recomputed DE tables, frozen UMAP orientation and pathway memberships |
| Monocolonized comparison | 11_monocolonized_comparison | Published monocolonized tables plus recomputed SPF effects |
| 4B/D/E/F, S9A–C, S10A–G | 12_diet_and_pilot_panels | Exact archived final figure tables; pilot/longitudinal spacer counts |
| 5B pooled zinc DE | 13_zinc_time_adjusted_de | Raw zinc count matrix and categorical sampling time |
| Zinc pathway recomputation | 14_zinc_pathway_enrichment | Recomputed pooled DE table, EcoCyc/GO/curated sets |
| 5C manuscript module panel | 14b_zinc_manuscript_pathway_panel | Archived in vivo/in vitro enrichment and original module matching |
| S11A/B | 15_zinc_umap | Recomputed in vivo VST object; raw in vitro counts with archived feature universe |
| Optional starch-label reconstruction | scripts/reconstruct_starch_states.R | Recomputed rlog, 750 variable starch genes, PCA, PAM k=2; separate output |

## Not regenerated

Figure 1A/B/D, S1A, S3A, S5B and 5A are experimental schematics rather than count-based analyses. Figure 1C/E, S4A–D and S5A/C/D were explicitly excluded by the request. S4 currently has three panels; no fictitious S4D was created. The screen enrichment computation is still included as requested.

S1B selection frequencies and S1C acquired-spacer examples require their original experimental source table/sequence list. These were not identified among the located computational sources. No values were reverse-engineered from artwork.

Figure 2F–H, 3D and 5D/E are outside the explicitly requested panel lists. Obsolete source overlap panels and the old downsampling panel are not presented as current supplementary panels.
