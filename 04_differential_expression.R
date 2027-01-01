# Requires verified unnormalized integer count columns; fail closed otherwise.
stopifnot(requireNamespace('data.table',quietly=TRUE),requireNamespace('DESeq2',quietly=TRUE))
source('scripts/03_import_mrna.R')
config <- read.csv('config/mrna_columns.csv',stringsAsFactors=FALSE)
meta <- read.csv('metadata/mrna_sample_metadata.csv',stringsAsFactors=FALSE)
stopifnot(identical(config$sample,meta$sample),!anyNA(config$column_name),
          all(nzchar(config$column_name)),!anyDuplicated(config$column_name),
          all(config$column_name %in% names(x)))
if (!all(config$measurement_type=='raw_integer_counts')) stop('DESeq2 disabled: config must explicitly confirm raw_integer_counts for every sample. Verify source processing first.')
# The first column must be verified as unique gene identifiers before proceeding.
stop('STOP: Review the source file gene ID column and edit this script to set gene_id_col after verification.')
# After verifying gene_id_col, replace the stop above with:
# gene_id_col <- 'VERIFIED_GENE_ID_COLUMN'
# stopifnot(gene_id_col %in% names(x), !anyNA(x[[gene_id_col]]), !anyDuplicated(x[[gene_id_col]]))
# counts <- as.matrix(x[, ..config$column_name]) # use the next safe extraction instead
# counts <- as.matrix(x[, config$column_name, with=FALSE])
# storage.mode(counts) <- 'numeric'
# stopifnot(all(is.finite(counts)), all(counts>=0), all(counts==round(counts)))
# rownames(counts) <- x[[gene_id_col]]; colnames(counts) <- config$sample
# wt <- meta[meta$genotype=='WT',]; rownames(wt) <- wt$sample
# wt$tissue <- factor(wt$tissue,levels=c('leaf','floral_bud'))
# dds <- DESeq2::DESeqDataSetFromMatrix(countData=counts[,wt$sample,drop=FALSE],colData=wt,design=~tissue)
# dds <- dds[rowSums(DESeq2::counts(dds)>=10)>=2,]
# dds <- DESeq2::DESeq(dds)
# res <- as.data.frame(DESeq2::results(dds,contrast=c('tissue','floral_bud','leaf')))
# res$gene_id <- rownames(res)
# write.csv(res,'results/mrna/WT_floral_vs_leaf.csv',row.names=FALSE)
# saveRDS(dds,'results/mrna/dds_WT.rds')
