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

A large language model (Claude, by Anthropic) was used in preparing this
project, with my instructor's permission. It helped choose the CalEnviroScreen
4.0 dataset and refine the research question, and it drafted my project
proposal, which I revised. It wrote the R code that downloads and prepares the
data, fits and compares the regression models, and makes the tables and
figures; I reviewed this code and ran it myself. It also ran the model checks
that led to logging poverty and clustering standard errors by county, and it
drafted every section of the report, which I reviewed and edited, along with
formatting the tables and figures and proofreading. Every number in the report
is computed directly from the fitted models when the report is rendered, not
typed in by hand, and the references were checked against the published
records. I am responsible for the accuracy, interpretation, and final
presentation of the submitted work. No other external tools or collaborators
contributed.

## Repository structure

```
multiple-regression-project/
├── README.md                    This file
├── multiple-regression-project.Rproj     RStudio project file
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

Open `multiple-regression-project.Rproj` in RStudio (or set the working directory to the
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
