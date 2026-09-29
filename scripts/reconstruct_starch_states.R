# Optional reconstruction authorized during repository preparation.
# Run after notebook 09. Does NOT replace the manuscript's saved assignments.
source("R/setup.R")
library(cluster)
out <- "results/diet/state_reconstruction"
dir.create(out,recursive=TRUE,showWarnings=FALSE)
report <- list()
for (cohort in c("in_vivo_1","in_vivo_2")) {
  x <- as.matrix(read.csv(paste0("results/diet/tables/recordseq_rlog_matrix_",cohort,".csv"),row.names=1,check.names=FALSE))
  md <- read.csv(paste0("results/diet/tables/recordseq_metadata_after_preprocess_",cohort,".csv"),row.names=1,check.names=FALSE)
  md <- md[colnames(x),,drop=FALSE]
  keep <- md$diet=="starch"
  x <- x[,keep,drop=FALSE]; md <- md[keep,,drop=FALSE]
  # Both constructs are clustered jointly within each cohort. No state labels,
  # chow samples, diet effects or enrichment results enter the fit.
  v <- apply(x,1,var)
  features <- names(sort(v[v>0 & is.finite(v)],decreasing=TRUE))[seq_len(min(750,sum(v>0 & is.finite(v))))]
  pca <- prcomp(t(x[features,,drop=FALSE]),center=TRUE,scale.=FALSE)
  n_pc <- min(10,ncol(pca$x),nrow(pca$x)-1)
  fit <- pam(pca$x[,seq_len(n_pc),drop=FALSE],k=2,metric="euclidean",stand=FALSE)
  labels <- as.integer(fit$clustering)
  # Cluster IDs are arbitrary. Only the agreement calculation tries both
  # permutations against archived labels; it does not change the fitted groups.
  archived <- match(as.character(md$cluster),c("starch1","starch2"))
  agreement <- max(mean(labels==archived),mean(3-labels==archived))
  tab <- data.frame(sample=rownames(md),construct=md$construct,timepoint=md$timepoint,
                    archived_state=md$cluster,pca_pam_cluster=labels,PC1=pca$x[,1],PC2=pca$x[,2])
  write.csv(tab,file.path(out,paste0(cohort,"_assignments.csv")),row.names=FALSE)
  writeLines(features,file.path(out,paste0(cohort,"_features.txt")))
  saveRDS(list(pca=pca,pam=fit),file.path(out,paste0(cohort,"_fit.rds")))
  report[[cohort]] <- data.frame(cohort=cohort,n_samples=nrow(md),n_genes=length(features),n_pcs=n_pc,
                                k=2,permutation_invariant_agreement=agreement,exact_match=agreement==1)
}
report <- do.call(rbind,report)
write.csv(report,file.path(out,"agreement_with_manuscript_labels.csv"),row.names=FALSE)
print(report)
