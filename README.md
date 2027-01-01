# Arabidopsis Reproductive Multi-Omics

## Multi-Omic Analysis of mRNA, Small RNA and Protein Expression in Arabidopsis Floral Buds and Leaves

**Researcher:** U. Kalainila  
**Research Type:** Independent Computational Research  
**Status:** Research in Progress

## 1. Research Overview

Plant reproductive development involves coordinated regulation of gene expression at transcriptional, post-transcriptional, and protein levels.

This project aims to investigate mRNA, small RNA, and protein abundance patterns in Arabidopsis thaliana reproductive and vegetative tissues using publicly available sequencing and proteomics datasets.

The analysis focuses on identifying tissue-associated molecular patterns and exploring potential RNA-mediated regulatory relationships.

## 2. Research Question

How do mRNA, small RNA, and protein abundance patterns differ between vegetative and reproductive tissues in Arabidopsis thaliana, and what do these differences suggest about RNA-mediated gene regulation?

## 3. Research Objectives

1. Analyze mRNA expression in floral buds and leaves.
2. Investigate miRNA and siRNA abundance.
3. Characterize protein abundance in reproductive and vegetative tissues.
4. Identify genes associated with reproductive development and RNA silencing.
5. Explore potential relationships between mRNA, small RNA, and protein abundance.
6. Interpret findings in the context of plant reproductive biology.

## 4. Public Datasets

### GSE98553
- Database: NCBI Gene Expression Omnibus
- Data: mRNA-seq and small RNA-seq
- Organism: Arabidopsis thaliana
- Conditions: Wild-type leaves, wild-type floral buds, and dcl234 mutant floral buds
- Biological replicates: Two per condition

Dataset:
https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE98553

### PXD013868
- Database: PRIDE
- Data: Arabidopsis proteomics tissue atlas

Dataset:
https://www.ebi.ac.uk/pride/archive/projects/PXD013868

### E-MTAB-7978
- Database: ArrayExpress/BioStudies
- Data: Transcriptomic tissue atlas associated with the proteomics study

Dataset:
https://www.ebi.ac.uk/biostudies/ArrayExpress/studies/E-MTAB-7978

## 5. Research Workflow

### Module 1: mRNA Analysis
- Sample metadata preparation
- Expression matrix inspection
- Data quality assessment
- Differential-expression analysis where statistically appropriate
- Expression visualization

### Module 2: Small RNA Analysis
- miRNA abundance analysis
- siRNA abundance analysis
- Tissue-associated small RNA comparisons
- Investigation of candidate regulatory relationships

### Module 3: Proteomics
- Protein abundance data inspection
- Floral and leaf tissue comparisons
- Identification of candidate proteins
- Protein abundance visualization

### Module 4: Multi-Omics Integration
- Transcript-protein comparison
- Candidate miRNA-target associations
- Functional annotation
- Integration of molecular evidence

## 6. Computational Tools

- R and RStudio
- DESeq2
- limma
- ggplot2
- data.table
- pheatmap
- clusterProfiler
- org.At.tair.db

## 7. Repository Contents

- R scripts for computational analysis
- mRNA and small RNA sample metadata
- Candidate-gene annotation template
- Configuration files
- Research documentation

## 8. Research Limitations

- GSE98553 contains two biological replicates per condition.
- Different omics datasets may have different tissue definitions.
- Independent studies cannot be treated as biologically paired experiments.
- Normalized expression values must not be treated as raw sequencing counts.
- Correlation does not establish direct RNA-mediated regulation.
- Experimental validation would be required to confirm proposed mechanisms.

## 9. Research Status

This project is currently under development.

The repository contains research metadata, analysis scripts, and workflow templates.

Biological data analysis, result validation, scientific visualization, and multi-omics integration are ongoing or planned.

## 10. Researcher

**U. Kalainila**

M.Sc. Biotechnology  
Vels Institute of Science, Technology & Advanced Studies (VISTAS), India

Research interests:
- Plant molecular biology
- Functional genomics
- Small RNA biology
- RNA-mediated gene regulation
- Plant reproductive development
- Computational multi-omics
