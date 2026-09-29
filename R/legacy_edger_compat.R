# edgeR >=4.4 changed the QL fitting default. Pin the legacy branch used by the
# archived paraquat exports; leave the vendored recoRdseq source unchanged.
# A source-output comparison of logFC/F/PValue/padj validates this setting.
stopifnot(exists(".edger",mode="function"))
legacy_edger_environment <- new.env(parent=environment(.edger))
legacy_edger_environment$glmQLFit <- function(...) edgeR::glmQLFit(...,legacy=TRUE)
environment(.edger) <- legacy_edger_environment
