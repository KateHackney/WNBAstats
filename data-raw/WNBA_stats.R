## code to prepare `WNBA_stats` dataset goes here
WNBA_stats <- read.csv("data-raw/WNBA_stats.csv")

usethis::use_data(WNBA_stats, overwrite = TRUE)
