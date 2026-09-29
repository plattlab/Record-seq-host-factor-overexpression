# Each notebook runs in a separate R process to isolate legacy and modern APIs.
# Usage: Rscript scripts/run_all.R [render]
mode <- commandArgs(trailingOnly=TRUE)
render <- length(mode)>0 && mode[1]=="render"
files <- sort(list.files("notebooks",pattern="\\.Rmd$",full.names=TRUE))
dir.create("validation/runtime",recursive=TRUE,showWarnings=FALSE)
status <- list()
for(f in files) {
  log <- file.path("validation/runtime",paste0(basename(f),".log"))
  args <- c("--slave","--no-save","-f","scripts/run_notebook.R","--args",f,if(render)"render")
  start <- Sys.time()
  code <- system2(file.path(R.home("bin"),"exec","R"),shQuote(args),stdout=log,stderr=log)
  status[[f]] <- data.frame(notebook=f,exit_status=code,seconds=as.numeric(difftime(Sys.time(),start,units="secs")))
  write.csv(do.call(rbind,status),"validation/runtime/notebook_status.csv",row.names=FALSE)
  if(code!=0)stop("Notebook failed: ",f,". See ",log)
}
source("scripts/reconstruct_starch_states.R")
source("scripts/validate_results.R")
