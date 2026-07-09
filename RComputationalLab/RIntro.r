library(tidyverse)

counts <- read_csv("GSE60450_GeneLevel_Raw_data.csv")
sampleinfo <- read_csv("GSE60450_filtered_metadata.csv")

seqdata <- pivot_longer(counts,
                        cols = starts_with("GSM"),
                        names_to = "Sample",
                        values_to = "Count")

subset_counts <- head(counts, n = 20)

allinfo <- full_join(seqdata, sampleinfo, by = join_by(Sample == sample_id))

allinfo <- mutate(allinfo,
                  Group = case_when(str_detect(characteristics, "basal.*virgin") ~ "bvirg",
                                    str_detect(characteristics, "basal.*preg") ~ "bpreg",
                                    str_detect(characteristics, "basal.*lact") ~ "blact",
                                    str_detect(characteristics, "luminal.*virgin") ~ "lvirg",
                                    str_detect(characteristics, "luminal.*preg") ~ "lpreg",
                                    str_detect(characteristics, "luminal.*lact") ~ "llact"))

mygenes <- c("Csn1s2a",
             "Csn1s1",
             "Csn2",
             "Glycam1",
             "COX1",
             "Trf",
             "Wap",
             "Eef1a1")
mygenes_counts <- filter(allinfo, gene_symbol %in% mygenes)

mycolours <- c("#999999",
               "#E69F00",
               "#56B4E9",
               "#009E73",
               "#F0E442",
               "#0072B2",
               "#D55E00",
               "#CC79A7")

ggplot(data = mygenes_counts,
       mapping = aes(x = Group, y = log2(Count + 1), colour = Group)) +
  geom_jitter() +
  facet_wrap(~ gene_symbol) +
  scale_color_manual(values = mycolours) +
  labs(x = "Cell type and stage",
       y = "Count",
       title = "Mammary gland RNA-seq data") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 90))

ggsave("plot.png", width = 8, height = 10, dpi = 300)