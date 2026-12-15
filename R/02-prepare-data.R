# 02-prepare-data.R ----------------------------------------------------------
# Reads the CalEnviroScreen 4.0 results sheet, keeps the variables used in the
# report, and writes the analysis data set to data/processed/ces.rds.
# Run from the project root after 01-download-data.R.

suppressPackageStartupMessages({
  library(readxl)
  library(dplyr)
})

ces_file <- file.path("data", "raw", "calenviroscreen40resultsdatadictionary_f_2021.xlsx")

# The first sheet holds one row per census tract. Some indicator columns mix
# numbers and "NA" text, so read_excel warns while coercing them; those
# warnings are expected and the "NA" entries become missing values.
raw <- suppressWarnings(read_excel(ces_file, sheet = "CES4.0FINAL_results"))

all_tracts <- raw %>%
  transmute(
    tract = as.character(`Census Tract`),
    county = `California County`,
    population = `Total Population`,
    asthma = Asthma,       # age-adjusted asthma ED visits per 10,000 people
    pm25 = `PM2.5`,        # annual mean PM2.5 concentration (ug/m^3)
    poverty = Poverty      # % of people below 2x the federal poverty level
  )

# Tracts with all three model variables; the rest are mostly tracts with very
# few residents, where OEHHA does not report rates.
analysis <- all_tracts %>%
  filter(!is.na(asthma), !is.na(pm25), !is.na(poverty))

processed_dir <- file.path("data", "processed")
dir.create(processed_dir, recursive = TRUE, showWarnings = FALSE)
saveRDS(
  list(all_tracts = all_tracts, analysis = analysis),
  file.path(processed_dir, "ces.rds")
)

message(nrow(analysis), " of ", nrow(all_tracts), " tracts kept for the analysis.")
