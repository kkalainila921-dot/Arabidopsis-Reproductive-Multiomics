# Combine only verified, manually curated candidate evidence.
f <- 'metadata/candidate_genes_template.csv'
x <- read.csv(f,stringsAsFactors=FALSE)
required <- c('Gene_ID','Gene_symbol','Function','Category','Evidence','Notes')
stopifnot(all(required %in% names(x)))
if (!nrow(x)) {message('No verified candidate annotations entered yet; integration not performed.')} else {
  dir.create('results/integration',recursive=TRUE,showWarnings=FALSE)
  write.csv(x,'results/integration/curated_candidates.csv',row.names=FALSE)
}
# Do not claim direct miRNA regulation from inverse abundance alone.
