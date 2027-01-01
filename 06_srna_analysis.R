# Inventory and inspect processed small-RNA files before selecting an abundance table.
stopifnot(requireNamespace('data.table',quietly=TRUE))
files <- list.files('data/GSE98553',recursive=TRUE,full.names=TRUE)
files <- files[grepl('\\.(txt|tsv|csv|gz)$',files,ignore.case=TRUE)]
dir.create('results/srna',recursive=TRUE,showWarnings=FALSE)
writeLines(files,'results/srna/file_inventory.txt')
print(files)
cat('Select a verified miRNA/siRNA abundance table and document normalization and sample mapping. No statistical test is run automatically.
')
