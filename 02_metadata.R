# Verify sample metadata and preserve originals.
for (assay in c('mrna','srna')) {
  f <- sprintf('metadata/%s_sample_metadata.csv',assay)
  x <- read.csv(f,stringsAsFactors=FALSE)
  stopifnot(nrow(x)==6, !anyDuplicated(x$GEO_ID), !anyDuplicated(x$sample),
            all(x$tissue %in% c('leaf','floral_bud')),
            all(x$genotype %in% c('WT','dcl234')))
  print(x)
}
