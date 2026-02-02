## install and attach R packages
pkg <- c("dbplyr", "RSQLite")
install.packages(setdiff(pkg, rownames(installed.packages())))
library(dbplyr)
library(dplyr)

conn <- src_memdb() # create an empty sqlite db in memory
