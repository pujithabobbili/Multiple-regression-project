# Fine-Particle Pollution, Poverty, and Asthma Emergency Visits in California

A multiple regression study of asthma emergency department (ED) visits across
California census tracts, prepared for MATH 261A (Regression Theory) Paper 2.

- **Author:** Pujitha Bobbili
- **Date of submission:** December 15, 2026

## Research question

Do California census tracts with higher fine-particle pollution (PM2.5) have
higher asthma ED visit rates when their poverty levels are similar, and is that
association stronger in poorer tracts?

The final model regresses the log of the asthma ED visit rate on PM2.5 and the
log of the poverty rate for 7,960 census tracts, with standard errors clustered
by county. Doubling a tract's poverty rate goes with about 39% more asthma ED
visits. Once poverty is included, each extra microgram per cubic meter of PM2.5
goes with about 1.1% more visits, which is not distinguishable from zero
(95% CI -1.8% to 4.1%). A model with a PM2.5 x poverty interaction was
considered and not kept.

## Data source and license

The data are the **CalEnviroScreen 4.0** results, released in October 2021 by
California's Office of Environmental Health Hazard Assessment (OEHHA). The file
`calenviroscreen40resultsdatadictionary_f_2021.xlsx` (results and data
dictionary) is downloaded from the California Open Data Portal:
<https://data.ca.gov/dataset/calenviroscreen-4-0>. More information about
CalEnviroScreen is at
<https://oehha.ca.gov/calenviroscreen/report/calenviroscreen-40>.

**License.** The California Open Data Portal does not list a specific license
for this dataset. OEHHA publishes it publicly for anyone to download and use.
The data are used here for non-commercial academic coursework, and OEHHA is
credited as the source in the report and its reference list.

**Redistribution.** No raw or processed data files are stored in this
repository. `R/01-download-data.R` downloads the file at run time, and `data/`
is listed in `.gitignore`.

## Use of external resources

I used Claude, an LLM-based assistant from Anthropic, throughout this project,
with my instructor's permission. In detail:

- **Dataset and question:** Claude suggested CalEnviroScreen 4.0 and the
  research question, and drafted my project proposal, which I revised.
- **Code:** Claude wrote all of the R code in this repository (download,
  data preparation, model fitting, tables, and figures). I reviewed it and ran
  it myself.
- **Analysis choices:** Claude ran the diagnostics and proposed the main
  analysis choices, including logging poverty and clustering standard errors
  by county. I checked these against the results.
- **Report text:** Claude wrote the first draft of every section of the
  report. I reviewed and edited it.
- **References:** Claude found the references, and the citation details were
  checked against the published records.

The report ends with the same statement. No other external tools or
collaborators contributed. I am responsible for the final content.

## Repository structure

```
paper2-asthma-pm25/
├── README.md                    This file
├── paper2-asthma-pm25.Rproj     RStudio project file
├── run-all.R                    Runs the full pipeline end to end
├── .gitignore                   Excludes data/ and render artifacts
├── R/
│   ├── 01-download-data.R       Downloads the CalEnviroScreen 4.0 file into data/raw/
│   ├── 02-prepare-data.R        Selects and cleans the variables; writes data/processed/
│   └── 03-fit-models.R          Model fitting and inference helper functions
├── report/
│   ├── paper.qmd                Source of the report (Quarto)
│   ├── paper.pdf                Rendered report
│   └── references.bib           BibTeX bibliography
└── data/                        Created at run time; not tracked by git
    ├── raw/                     Downloaded spreadsheet
    └── processed/               Analysis data set (ces.rds)
```

## Reproducing the analysis

Open `paper2-asthma-pm25.Rproj` in RStudio (or set the working directory to the
project root) and run:

```r
source("run-all.R")
```

This downloads the data, builds the analysis data set, and renders
`report/paper.pdf`. The steps can also be run one at a time in the order shown
above.

### Requirements

R (version 4.3.3 was used) with the packages `readxl`, `dplyr`, `ggplot2`,
`patchwork`, `knitr`, `kableExtra`, `sandwich`, and `lmtest`. The report is
written in Quarto and is rendered from RStudio or with
`quarto render report/paper.qmd`. Rendering to PDF also needs a LaTeX
installation, such as TinyTeX:

```r
install.packages("tinytex")
tinytex::install_tinytex()
```
