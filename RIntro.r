install.packages("tidyverse")
library(tidyverse)

counts <- read_csv("GSE60450_GeneLevel_Raw_data.csv")
sampleinfo <- read_csv("GSE60450_filtered_metadata.csv")

seqdata <- pivot_longer(counts, cols = starts_with("GSM"), names_to = "Sample", values_to = "Count")
seqdata <- pivot_longer(counts, cols = GSM1480291:GSM1480302, names_to = "Sample", values_to = "Count")