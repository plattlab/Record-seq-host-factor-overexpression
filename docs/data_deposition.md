# Data deposition

The counts and metadata remain in the private GitHub repository. Nothing has been deposited or released publicly as part of this update.

## Planned archive

GEO accepts processed counts and sample metadata for sequencing-based functional genomics studies, with raw sequencing reads submitted to SRA through the GEO submission. GEO submissions can be held private and shared with reviewers using a reviewer token. Confirm the submission format for Record-seq with GEO before depositing the study.

The code will remain on GitHub. At submission, prepare a GEO deposit containing the processed count matrices and metadata for each experiment, linked to the raw sequencing files. Keep the submission private until the authors approve release. Store reviewer tokens outside Git.

## Downloads

Until an accession is assigned, the input files are supplied in `data/` and the figure source tables in `reference/`.

After deposition, add the accession, file URLs, destination paths and SHA-256 checksums to a download manifest. The download script should retrieve that version of the files, check their checksums and recreate the existing directory structure. It must not use a reviewer token stored in the repository. Test the notebooks with the downloaded files before removing the packaged copies.

Keep raw FASTQ and BAM files out of Git. Retain sample metadata, the download manifest and small annotation tables with the code. Archive the approved code release separately with a persistent identifier. Removing data from a later commit does not remove it from Git history.

## Guidance

- [Submitting high-throughput sequence data to GEO](https://www.ncbi.nlm.nih.gov/geo/info/seq.html)
- [GEO frequently asked questions](https://www.ncbi.nlm.nih.gov/geo/info/faq.html)
