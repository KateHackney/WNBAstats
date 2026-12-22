# check the data looks the same as the snapshot

    Code
      cat(format(dplyr::as_tibble(WNBA_stats)[1:3, 1:5])[-3L], sep = "\n")
    Output
      # A tibble: 3 x 5
           id team            team_id conf   year
      1     1 Atlanta Dream         1 East   2026
      2     2 Chicago Sky           3 East   2026
      3     3 Connecticut Sun       5 East   2026

