# Bioinformatics

R-based data analysis project using gene expression datasets, metadata joins, tidy data reshaping, filtering, and plots for comparing biological samples.

## Course Context

Course: Honors Data Structures  
School: The Harker School  
Term: Fall 2025  

Honors Data Structures covered object-oriented programming, data organization, and algorithmic problem solving. This project applies data-processing ideas to a bioinformatics dataset using R and tabular gene expression data.

## What This Demonstrates

- Reading and joining CSV datasets
- Reshaping wide expression data into tidy format
- Filtering genes and samples for focused analysis
- Creating publication-style plots with R
- Working with real biological metadata and count data

## Project Structure

- `RIntro.r` - introductory R exercises
- `RComputationalLab/RIntro.r` - gene expression preprocessing and plotting
- `RComputationalLab/Challenge.r` - challenge analysis script
- `RComputationalLab/*.csv` - gene expression and metadata inputs
- `RComputationalLab/*.png` - generated plots

## Run

```bash
cd RComputationalLab
Rscript RIntro.r
Rscript Challenge.r
```

The scripts expect the included CSV files to remain in the same folder.
