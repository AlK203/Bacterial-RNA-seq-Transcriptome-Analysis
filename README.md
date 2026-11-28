diff --git a/devcontainer.json b/.devcontainer.json
similarity index 100%
rename from devcontainer.json
rename to .devcontainer.json
diff --git a/README.md b/README.md
index c35dad6..d311c9a 100644
--- a/README.md
+++ b/README.md
@@ -1,2 +1,31 @@
-# Bacterial-RNA-seq-Transcriptome-Analysis
-Analysing bacterial RNA-seq data
+# Which genes respond at more than one stage of a bacterial life cycle?
+
+This R example illustrates a question from the *Bdellovibrio bacteriovorus* merRNA project. When a gene responds to merRNA deletion at two stages, it contributes to both stage counts but only once to the number of distinct responding genes.
+
+The repository uses **synthetic data**. It illustrates a downstream analysis step using previously calculated differential-expression statistics.
+
+## Run the example
+
+Open a terminal in the repository folder and run:
+
+```sh
+Rscript phase_summary.R
+```
+
+Alternatively, open the folder in RStudio, set it as your working directory and source `phase_summary.R`. Only base R is required. For GitHub Codespaces, the repository includes an R container configuration.
+
+## Follow the code
+
+1. [Inspect the input](synthetic_de.csv). Each row represents one gene at one stage. A positive log2FC means higher expression in the deletion mutant relative to wild type at the same stage.
+2. [Read the R script](phase_summary.R). It checks that each gene–stage pair occurs once, selects rows with an available adjusted P value below 0.05 and a nonzero fold change, and labels the direction of change.
+3. Compare the number of selected rows with the number of unique gene IDs. Gene_A appears at AP1 and GP3. It contributes two rows and one distinct gene.
+
+| Stage | AP1 | AP2 | GP1 | GP2 | GP3 |
+|---|---:|---:|---:|---:|---:|
+| Significant targets in the example | 1 | 1 | 0 | 0 | 2 |
+
+**Expected output:** 4 significant gene–stage comparisons and 3 distinct significant targets. Gene_D illustrates two boundary cases: a missing adjusted P value and one exactly equal to 0.05. Both are excluded by the stated rule.
+
+## Connection to the research
+
+AP denotes attack phase and GP denotes growth phase. The research analysis compared the deletion mutant with wild type within each stage and examined FliA targets across the life cycle. The small example here makes the counting logic visible without distributing the research dataset.



