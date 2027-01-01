f <- 'results/mrna/WT_floral_vs_leaf.csv'
if (!file.exists(f)) stop('Run a validated differential expression analysis first.')
stopifnot(requireNamespace('ggplot2',quietly=TRUE))
x <- read.csv(f)
stopifnot(all(c('log2FoldChange','padj') %in% names(x)))
x <- subset(x,is.finite(log2FoldChange)&!is.na(padj)&padj>=0)
x$significant <- x$padj<0.05 & abs(x$log2FoldChange)>=1
x$minus_log10_padj <- -log10(pmax(x$padj,.Machine$double.xmin))
p <- ggplot2::ggplot(x,ggplot2::aes(log2FoldChange,minus_log10_padj,color=significant)) + ggplot2::geom_point(alpha=.6,size=1) + ggplot2::labs(x='Log2 fold change: floral bud / leaf',y='-log10 adjusted p-value',title='WT floral bud versus leaf')
dir.create('figures',showWarnings=FALSE)
ggplot2::ggsave('figures/mrna_volcano.png',p,width=7,height=5,dpi=300)
