## install and attach R packages
pkg <- c("dbplyr", "RSQLite", "palmerpenguins")
install.packages(setdiff(pkg, rownames(installed.packages())))

library(dbplyr)
library(dplyr)
library(readr)

r"(C:\non-od\KIND-training\skills\data\prescribing_data.rds)" |>
  read_rds() |>
  list2env(.GlobalEnv)

# read_rds("https://nes-dew.github.io/KIND-training/skills/data/prescribing_data.rds") |>
#   list2env(.GlobalEnv)


conn <- src_memdb() # create an sqlite db in memory
copy_to(conn, penguins, overwrite = T)
copy_to(conn, ab_city_presc, overwrite = T)
copy_to(conn, bnf_data, overwrite = T)
copy_to(conn, gp_practices, overwrite = T)
copy_to(conn, hbt, overwrite = T)
copy_to(conn, practice_names, overwrite = T)
copy_to(conn, practice_lists, overwrite = T)
