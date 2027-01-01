# Run only after creating verified TAIR gene IDs and a defensible tested-gene universe.
stopifnot(requireNamespace('clusterProfiler',quietly=TRUE),requireNamespace('org.At.tair.db',quietly=TRUE))
genes_file <- 'metadata/enrichment_genes.txt'
universe_file <- 'metadata/enrichment_universe.txt'
if (!all(file.exists(c(genes_file,universe_file)))) stop('Provide validated one-TAIR-ID-per-line files: enrichment_genes.txt and enrichment_universe.txt')
genes <- unique(readLines(genes_file)); universe <- unique(readLines(universe_file))
stopifnot(length(genes)>0,length(universe)>0,all(genes %in% universe))
res <- clusterProfiler::enrichGO(gene=genes,universe=universe,OrgDb=org.At.tair.db::org.At.tair.db,keyType='TAIR',ont='BP',pAdjustMethod='BH')
dir.create('results/integration',recursive=TRUE,showWarnings=FALSE)
write.csv(as.data.frame(res),'results/integration/go_enrichment.csv',row.names=FALSE)
