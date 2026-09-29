
stopifnot(exists(".edger",mode="function"))
legacy_edger_environment <- new.env(parent=environment(.edger))
legacy_edger_environment$glmQLFit <- function(...) edgeR::glmQLFit(...,legacy=TRUE)
environment(.edger) <- legacy_edger_environment
