# Run from the repository root.
folders <- c('data/GSE98553','data/PXD013868','data/EMTAB7978','results/mrna','results/srna','results/protein','results/integration','figures','report')
invisible(lapply(folders, dir.create, recursive=TRUE, showWarnings=FALSE))
packages <- c('data.table','ggplot2','DESeq2','limma','pheatmap','clusterProfiler','org.At.tair.db')
print(data.frame(package=packages,installed=vapply(packages,requireNamespace,logical(1),quietly=TRUE)))
capture.output(sessionInfo(),file='results/session_info.txt')
# Install missing packages manually from CRAN/Bioconductor after checking R compatibility.
