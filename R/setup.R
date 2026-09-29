# Run from the repository root. All notebooks write only under results/.
options(stringsAsFactors = FALSE)
repo_root <- normalizePath(getwd(), mustWork = TRUE)
stopifnot(file.exists(file.path(repo_root, "R", "setup.R")))
set.seed(41)
dir.create("results", showWarnings = FALSE)
dir.create("results/notebooks",recursive=TRUE,showWarnings=FALSE)
# Notebook expressions that draw without ggsave must not create Rplots.pdf at root.
options(device=function(...) grDevices::pdf(file.path("results/notebooks",paste0("implicit-plots-",Sys.getpid(),".pdf")),...))
