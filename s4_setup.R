## install and attach R packages
pkg <- c("dbplyr", "RSQLite", "readr")
install.packages(setdiff(pkg, rownames(installed.packages())))

library(dbplyr)
library(dplyr)
library(readr)

read_rds("https://nes-dew.github.io/KIND-training/skills/data/prescribing_data.rds") |>
  list2env(.GlobalEnv)

conn <- src_memdb() # create an sqlite db in memory

# creating several tables
copy_to(conn, ab_city_presc, overwrite = T) # Aberdeen city prescribing data
copy_to(conn, bnf_data, overwrite = T) # British National Formulary data about drugs
copy_to(conn, gp_practices, overwrite = T) # GP practice info
copy_to(conn, hbt, overwrite = T) # NHS Scotland health board info
copy_to(conn, practice_names, overwrite = T) # some GP practice names
copy_to(conn, practice_lists, overwrite = T) # some GP practice list sizes
