# Compare regenerated outputs to the archived manuscript inputs.
source("R/setup.R")
dir.create("validation/reports",recursive=TRUE,showWarnings=FALSE)
checks <- list()
record <- function(name, value, expected, tolerance=0) {
  checks[[length(checks)+1L]] <<- data.frame(check=name,observed=value,expected=expected,
                                          pass=is.finite(value) && abs(value-expected)<=tolerance)
}
diet <- read.csv("results/diet/tables/calibrated_chow_vs_starch_summary_by_dataset_construct.csv")
for(i in seq_len(nrow(diet))) record(paste(diet$dataset[i],diet$construct[i],"calibrated DEGs"),diet$calibrated_chow_vs_starch_DEGs[i],c(562,442,760,680)[i])
for(cohort in c("in_vivo_1","in_vivo_2")) for(construct in c("pRec3_cyaA","pRec3_yceQ")) {
  file <- paste0("DE_list_calibrated_chow_vs_starch_",cohort,"_",construct,".csv")
  a<-read.csv(file.path("reference/diet_original/tables",file)); b<-read.csv(file.path("results/diet/tables",file))
  m<-merge(a,b,by="geneID")
  record(paste(cohort,construct,"calibrated gene-set differences"),length(union(setdiff(a$geneID[a$calibrated_sig],b$geneID[b$calibrated_sig]),setdiff(b$geneID[b$calibrated_sig],a$geneID[a$calibrated_sig]))),0)
  record(paste(cohort,construct,"maximum residual effect difference"),max(abs(m$calibrated_log2FoldChange.x-m$calibrated_log2FoldChange.y),na.rm=TRUE),0,1e-6)
}
a<-read.csv("reference/zinc/in_vivo_timecourse_zinc_deseq2.csv")
b<-read.csv("results/zinc/tables/in_vivo_timecourse_zinc_deseq2.csv")
m<-merge(a,b,by="geneID")
record("zinc genes",nrow(m),4261)
for(v in c("log2FoldChange","pvalue","padj")) record(paste("zinc max difference",v),max(abs(m[[paste0(v,".x")]]-m[[paste0(v,".y")]]),na.rm=TRUE),0,1e-6)
record("zinc Figure 5B hit membership differences",sum((m$padj.x<=.1 & abs(m$log2FoldChange.x)>=.5)!=(m$padj.y<=.1 & abs(m$log2FoldChange.y)>=.5),na.rm=TRUE),0)
ref_files<-list.files("reference/paraquat/de",pattern="\\.csv$",full.names=TRUE)
for(f in ref_files) {
  target<-file.path("results/paraquat/de",basename(f))
  if(!file.exists(target)){record(paste("missing refit",basename(f)),1,0);next}
  a<-read.csv(f); b<-read.csv(target);m<-merge(a,b,by="geneID")
  record(paste(basename(f),"number of matched genes"),nrow(m),nrow(a))
  record(paste(basename(f),"padj<0.1 membership differences"),length(union(setdiff(a$geneID[!is.na(a$padj)&a$padj<.1],b$geneID[!is.na(b$padj)&b$padj<.1]),setdiff(b$geneID[!is.na(b$padj)&b$padj<.1],a$geneID[!is.na(a$padj)&a$padj<.1]))),0)
}
report<-do.call(rbind,checks)
raw_cor <- as.matrix(read.csv("results/figure2/tables/Figure_2D_recomputed_VST_correlations.csv",row.names=1,check.names=FALSE))
map <- c("cntrl.pFS453"="pRseq","cntrl.pFS1113"="pRseq2","cyaA"="pRseq3-cyaA","hemN"="pRseq3-hemN","hldD"="pRseq3-hldD","yceQ"="pRseq3-yceQ")
dimnames(raw_cor)<-lapply(dimnames(raw_cor),function(x)unname(map[x]))
ref_cor <- as.matrix(read.csv("results/figure2/tables/Figure_2D_VST_Pearson_correlation_matrix.csv",row.names=1,check.names=FALSE))
record("Figure 2D rounded correlation differences",sum(round(raw_cor[rownames(ref_cor),colnames(ref_cor)],3)!=ref_cor),0)
for(cohort in c("in_vivo_1","in_vivo_2")) {
  md<-read.csv(paste0("results/diet/tables/recordseq_metadata_after_preprocess_",cohort,".csv"))
  record(paste(cohort,"retained libraries"),nrow(md),if(cohort=="in_vivo_1")80 else 90)
}
report<-do.call(rbind,checks)
write.csv(report,"validation/reports/numerical_reproduction.csv",row.names=FALSE)
print(report[!report$pass,,drop=FALSE])
cat(sum(report$pass),"/",nrow(report),"checks passed\n")
if(any(!report$pass)) warning("Reproduction differences are recorded. Do not replace the manuscript reference outputs silently.")
