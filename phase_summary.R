# Summarise phase-specific results that have already been tested for DE.
results <- read.csv("synthetic_de.csv", na.strings = "NA")
stages <- c("AP1", "AP2", "GP1", "GP2", "GP3")

stopifnot(!anyDuplicated(results[c("gene", "stage")]),
          all(results$stage %in% stages))

significant <- subset(results, !is.na(padj) & padj < 0.05 &
                                !is.na(log2FC) & log2FC != 0)
significant$direction <- ifelse(significant$log2FC > 0, "up", "down")

print(significant, row.names = FALSE)
print(table(factor(significant$stage, levels = stages)))
cat("Significant gene-stage comparisons:", nrow(significant), "\n")
cat("Distinct significant targets:", length(unique(significant$gene)), "\n")
