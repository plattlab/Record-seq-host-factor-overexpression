# Usage: Rscript scripts/run_notebook.R notebooks/NAME.Rmd [render]

args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) >= 1, file.exists(args[1]))
dir.create("results/notebooks", recursive = TRUE, showWarnings = FALSE)
dir.create("validation/runtime", recursive = TRUE, showWarnings = FALSE)
name <- tools::file_path_sans_ext(basename(args[1]))
if (length(args) > 1 && args[2] == "render") {
  rmarkdown::render(args[1], output_dir = normalizePath("results/notebooks"),
                    knit_root_dir = normalizePath("."), envir = globalenv())
} else {
  code <- file.path("validation/runtime", paste0(name, ".R"))
  knitr::purl(args[1], output = code, documentation = 0, quiet = TRUE)
  source(code, echo = FALSE)
}
writeLines(capture.output(sessionInfo()), file.path("validation/runtime", paste0(name,"_session.txt")))
