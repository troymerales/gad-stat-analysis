# GAD - Statistical Analysis

Small repository containing an Excel dataset and three R analysis scripts plus a Pearson correlation helper.

## Repository contents

- `dataset.xlsx` — primary data used by the R scripts (expected to be in the repo root).
- `model1.R` — analysis script 1 (see header comments for details).
- `model2.R` — analysis script 2.
- `model3.R` — analysis script 3.
- `pearson.R` — helper script for Pearson correlation calculations.

## Overview

These scripts perform exploratory and inferential statistical analyses on `dataset.xlsx`. Each `model*.R` is intended to be runnable from the project root and will read the Excel file, perform analysis, and (typically) write results or plots to disk or print summaries to the console. Inspect each script's header for specifics about input columns and outputs.

## Requirements

- R (recommended >= 4.0)
- Recommended R packages: `readxl`, `dplyr`, `tidyr`, `ggplot2`, `psych`, `stats`

Install packages in R with:

```powershell
R -e "install.packages(c('readxl','dplyr','tidyr','ggplot2','psych'))"
```

or inside an R session:

```r
install.packages(c('readxl','dplyr','tidyr','ggplot2','psych'))
```

## How to run

From a PowerShell prompt in the repository root:

```powershell
# Run a model script with Rscript
Rscript model1.R
Rscript model2.R
Rscript model3.R

# Or open scripts in RStudio and source them
# In R: source('model2.R')
```

Make sure `dataset.xlsx` is in the same directory or adjust the path inside the scripts.

## Notes and assumptions

- The scripts assume specific column names exist in `dataset.xlsx`. If you modify the dataset, update the scripts accordingly.
- If a script expects command-line arguments, check the top of the script for usage examples.

## Reproducibility

To reproduce results, use the same R version and package versions. Consider using renv or packrat for strict dependency management.

