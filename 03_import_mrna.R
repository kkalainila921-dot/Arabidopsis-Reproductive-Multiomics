stopifnot(requireNamespace('data.table',quietly=TRUE))
f <- 'data/GSE98553/GSE98553_master_genes_Araport.txt.gz'
if (!file.exists(f)) stop('Download the official GEO supplementary mRNA file into data/GSE98553 first.')
x <- data.table::fread(f)
dir.create('results/mrna',recursive=TRUE,showWarnings=FALSE)
writeLines(names(x),'results/mrna/column_names.txt')
utils::write.csv(utils::head(as.data.frame(x),6),'results/mrna/column_preview.csv',row.names=FALSE)
cat('Dimensions:',nrow(x),'rows x',ncol(x),'columns
')
print(names(x))
cat('Inspect column_names.txt and the source methods. Do not assume these values are raw counts.
')
