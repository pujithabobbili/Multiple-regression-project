# 01-download-data.R ---------------------------------------------------------
# Downloads the CalEnviroScreen 4.0 results spreadsheet (with its data
# dictionary) from the California Open Data Portal into data/raw/.
# Run from the project root.

raw_dir <- file.path("data", "raw")
dir.create(raw_dir, recursive = TRUE, showWarnings = FALSE)

ces_url <- paste0(
  "https://publish.data.ca.gov/dataset/11eb2b90-f3c1-46b4-bdf2-ba1dab939dac/",
  "resource/9a90474a-3912-4955-9552-457ee41cea51/download/",
  "calenviroscreen40resultsdatadictionary_f_2021.xlsx"
)
ces_file <- file.path(raw_dir, "calenviroscreen40resultsdatadictionary_f_2021.xlsx")

# Skip the download if the file is already present.
if (!file.exists(ces_file)) {
  utils::download.file(ces_url, ces_file, mode = "wb", quiet = TRUE)
}

message("CalEnviroScreen 4.0 file: ", ces_file)
