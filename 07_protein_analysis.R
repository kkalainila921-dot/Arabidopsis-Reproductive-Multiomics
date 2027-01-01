# File discovery only: processed quantitative file and sample design must be verified.
files <- list.files('data/PXD013868',recursive=TRUE,full.names=TRUE)
dir.create('results/protein',recursive=TRUE,showWarnings=FALSE)
writeLines(files,'results/protein/file_inventory.txt')
print(files)
cat('Verify quantitative protein file, tissue labels, replicates, IDs, transformation and missing values before modeling.
')
