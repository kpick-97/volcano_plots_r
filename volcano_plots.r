# Loading relevant libraries 
library(tidyverse) # includes ggplot2 for data visualisation and dplyr for data manipulation
library(RColorBrewer) # for a colourful plot
library(ggrepel) # for nice annotations

# Set input path
path <- "[your_file_path_here]"
setwd(path)

# Import differential gene expression analysis results
# This code requires that your data frame contains a column named 'genes' with gene names, a column named 'log2FC' with log2 fold change values, and a column named 'FDR' with false discovery rates. The 'genes' column should be the first column, so that the gene names will be used as row names when importing the CSV file.
df <- read.csv(paste0(path, '[differentially_expressed_genes.csv]'), row.names = 1)

# Add a column to the data frame to specify if they are UP- or DOWN- regulated
  df$diffexpressed <- "NO"
  # if log2FC > 1 and FDR < 0.05, set as "UP"
  df$diffexpressed[df$log2FC > 1 & df$FDR < 0.05] <- "UP"
  # if log2FC < -1 and FDR < 0.05, set as "DOWN"
  df$diffexpressed[df$logFC < -1 & df$FDR < 0.05] <- "DOWN"

# Add a column to the data frame with gene names for 10 most strongly up- and down-regulated genes
  df$delabels <- NA
  # get top 10 UP genes by log2FC
  up_rows <- df %>% filter(diffexpressed == "UP") %>% arrange(desc(log2FC)) %>% slice(1:10)
  df$delabels[rownames(df) %in% rownames(up_rows)] <- rownames(up_rows)
  # get top 10 DOWN genes by log2FC
  down_rows <- df %>% filter(diffexpressed == "DOWN") %>% arrange(asc(log2FC)) %>% slice(1:10)
  df$delabels[rownames(df) %in% rownames(down_rows)] <- rownames(down_rows)

# Aesthetics for the plot
theme_set(theme_classic(base_size = 12) +
            theme(
              axis.title.y = element_text(hjust = 0.5, color = 'black'),
              axis.title.x = element_text(hjust = 0.5, color = 'black'),
              plot.title = element_text(hjust = 0.5, color = 'black'),
              legend.position="none"))

# Create the volcano plot
ggplot(data = df, aes(x = log2FC, y = -log10(FDR), col = diffexpressed, label = delabels)) +
  geom_vline(xintercept = c(-1, 1), col = "grey", linetype = 'dashed') +
  geom_hline(yintercept = -log10(0.05), col = "grey", linetype = 'dashed') + 
  geom_point() +
  scale_color_manual(values = c("#9B2226", "grey", "#005F73")) +
  coord_cartesian(ylim = c(0, 6), xlim = c(-10, 10)) +
  labs(x = expression("log"[2]*"FC"), y = expression("-log"[10]*"FDR")) + 
geom_text_repel(max.overlaps = Inf, box.padding = 0.4, fontface = "italic") 