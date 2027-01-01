# Inspect matched atlas RNA files. Do not assume column/sample correspondence.
stopifnot(requireNamespace('data.table',quietly=TRUE))
files <- c('data/EMTAB7978/RNAseq.gene.abundance.txt','data/EMTAB7978/RNAseq.gene.counts.txt')
for (f in files) {
  if (!file.exists(f)) {message('Missing: ',f); next}
  x <- data.table::fread(f,nrows=6)
  message(f); print(names(x)); print(x)
}
cat('Next: verify sample IDs, tissues and compatible gene-to-protein mapping using original atlas documentation.
')
