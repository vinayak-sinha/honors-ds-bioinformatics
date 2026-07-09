library(tidyverse)

challenge_counts <- read_csv("GSE100007_GeneLevel_Raw_data.csv")
challenge_sampleinfo <- read_csv("GSE100007_filtered_metadata.csv")

challenge_seqdata <- pivot_longer(challenge_counts,
                                  cols = starts_with("GSM"),
                                  names_to = "Sample",
                                  values_to = "Count")

challenge_allinfo <- full_join(challenge_seqdata, challenge_sampleinfo,
                               by = join_by(Sample == sample_id))

challenge_allinfo <- mutate(challenge_allinfo,
                            Group = case_when(str_detect(`cell type`, "hESC") ~ "hESC",
                                              str_detect(`cell type`, "NPC") ~ "NPC",
                                              str_detect(`cell type`, "14") ~ "ncult(14)",
                                              str_detect(`cell type`, "50") ~ "ncult(50)"))

challenge_mygenes <- challenge_allinfo |>
  group_by(gene_symbol) |>
  summarise(Total_count = sum(Count)) |>
  arrange(desc(Total_count)) |>
  head(n = 8) |>
  pull(gene_symbol)

challenge_mygenes_counts <- filter(challenge_allinfo,
                                   gene_symbol %in% challenge_mygenes)

challenge_mycolours <- c("#999999",
               "#E69F00",
               "#56B4E9",
               "#009E73",
               "#F0E442",
               "#0072B2",
               "#D55E00",
               "#CC79A7")

ggplot(data = challenge_mygenes_counts,
       mapping = aes(x = Group, y = log2(Count + 1), colour = Group)) +
  geom_jitter() +
  facet_wrap(~ gene_symbol) +
  scale_color_manual(values = challenge_mycolours) +
  labs(x = "Cell type and differentiation stage",
       y = "Count",
       title = "Gene expression during human neuronal differentiation") +
  theme_bw() +
  theme(axis.text.x = element_text(angle = 90))

ggsave("challenge_plot.png", width = 8, height = 10, dpi = 300)