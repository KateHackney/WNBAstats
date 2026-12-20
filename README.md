
<!-- README.md is generated from README.Rmd. Please edit that file -->

# WNBAstats

<!-- badges: start -->

[![R-CMD-check](https://github.com/KateHackney/SDS270_Final/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/KateHackney/SDS270_Final/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

The purpose is to provide organized and neatly reported WNBA standings
data across seasons (2001–2026), even with franchise relocations,
expansion, and changing season lengths. The package also adds analytical
tools like Pythagorean expectation and season-length-adjusted win
percentage.

## Installation

You can install the development version of WNBAstats from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("KateHackney/WNBAstats")
```

## Data Overview

The package includes one built-in dataset, `WNBA_stats`, which contains
team-level WNBA regular season and playoff statistics from 2001 to 2026.

- **Season types:** Includes both regular season (334 rows) and playoff
  (208 rows) entries, identified by `season_type` (`"Regular"` or
  `"Playoffs"`).
- **Franchise tracking:** Covers 20 unique `team_id` values (1–20)
  across 25 team names. Each franchise keeps the same `team_id` through
  relocations and rebrands, making it easy to track team history and
  expansion over time.
- **Key variable groups:**
  - **Identifiers & context:** `id`, `team`, `team_id`, `conf`, `year`,
    `season_type`, `season_length`, `conf_rank`, `made_playoffs`,
    `champion`
  - **Record & scoring:** `gp`, `w`, `l`, `win_pct`, `min`, `pts`,
    `opp_pts`, `plus_minus`
  - **Shooting & efficiency:** `fgm`, `fga`, `fg_pct`, `fg3m`, `fg3a`,
    `fg3_pct`, `ftm`, `fta`, `ft_pct`, `efg_pct`, `ts_pct`
  - **Rebounding, playmaking & defense:** `oreb`, `dreb`, `reb`, `ast`,
    `tov`, `stl`, `blk`, `blka`, `pf`, `pfd`

You can inspect the dataset directly after loading the package:

``` r
library(WNBAstats)
dim(WNBA_stats)
#> [1] 542  39
head(WNBA_stats)
#>   id                   team team_id conf year season_type gp  w  l win_pct  min
#> 1  1          Atlanta Dream       1 East 2026     Regular 44 30 14   0.682 40.1
#> 2  2            Chicago Sky       3 East 2026     Regular 44 16 28   0.364 40.2
#> 3  3        Connecticut Sun       5 East 2026     Regular 44 11 33   0.250 40.1
#> 4  4           Dallas Wings       6 West 2026     Regular 44 27 17   0.614 40.2
#> 5  5 Golden State Valkyries       7 West 2026     Regular 44 32 12   0.727 40.1
#> 6  6          Indiana Fever       9 East 2026     Regular 44 28 16   0.636 40.5
#>    pts  fgm  fga fg_pct fg3m fg3a fg3_pct  ftm  fta ft_pct oreb dreb  reb  ast
#> 1 91.3 31.6 71.5   44.2  9.0 27.5    32.5 19.2 24.4   78.6 10.6 25.0 35.6 21.5
#> 2 86.8 31.1 69.8   44.5  7.3 23.3    31.5 17.3 22.6   76.5  7.7 25.3 33.0 21.6
#> 3 78.9 29.1 68.5   42.5  5.9 20.1    29.5 14.7 20.7   70.9  9.1 23.5 32.6 19.1
#> 4 89.4 33.3 71.0   46.8  8.3 23.8    34.6 14.6 18.6   78.7  8.5 26.1 34.6 22.3
#> 5 82.2 28.7 68.0   42.2 10.4 30.3    34.4 14.3 18.4   77.4  9.1 24.2 33.3 19.3
#> 6 96.0 33.7 69.2   48.7 10.3 26.6    38.6 18.2 22.6   80.7  7.9 25.5 33.4 20.7
#>    tov stl blk blka   pf  pfd plus_minus season_length conf_rank made_playoffs
#> 1 13.4 9.1 3.3  5.2 19.6 21.2        6.9            56         1          TRUE
#> 2 13.3 7.0 4.7  5.0 21.1 19.3       -3.9            44         5         FALSE
#> 3 14.6 7.9 4.4  4.5 22.3 19.7       -9.2            44         6         FALSE
#> 4 12.1 6.8 4.2  3.5 18.3 18.4        4.1            47         4          TRUE
#> 5 11.5 7.8 4.0  3.6 19.2 18.9        7.0            57         2          TRUE
#> 6 14.3 7.0 3.8  3.9 21.3 22.1        5.5            47         2          TRUE
#>   opp_pts efg_pct ts_pct champion
#> 1    84.4    50.5   55.5    FALSE
#> 2    90.7    49.8   54.4    FALSE
#> 3    88.1    46.8   50.8    FALSE
#> 4    85.3    52.7   56.5    FALSE
#> 5    75.2    49.9   54.0     TRUE
#> 6    90.5    56.1   60.6    FALSE
```

## Key Functions

The package provides functions organized into three main workflows:

### Data & Filtering

- `season_filter(year, season_type = "Regular")`: Returns team
  statistics for a single season (`"Regular"` or `"Playoffs"`).
- `franchise_filter(team_id, season_type = "Regular")`: Returns every
  season of statistics for a single franchise using its persistent
  `team_id`.
- `panel(seasons = 2001:2026)`: Combines regular season and playoff
  results into a single team-season panel (one row per team per season),
  adding `po_w` and `po_l` for playoff wins and losses.

### Statistical Modeling & Summaries

- `team_averages(team_id, data = WNBAstats::WNBA_stats)`: Computes a
  team’s average regular-season wins, losses, and winning percentage.
- `regression_model(panel, ..., response = "win_pct", team_effect = FALSE)`:
  Fits a multiple linear regression model on standardized team-season
  variables, with an optional franchise fixed effect.

### Visualization

- `plot_trend(data = WNBA_stats, x = "year", y)`: Draws a `ggplot2` line
  plot of a team statistic over time.
- `plot_dot(data, x, y)`: Creates a `ggplot2` dot plot to compare teams
  against a chosen statistic (such as `win_pct`).

## Example

Here is a quick workflow to filter a franchise’s history, check its
average performance, and visualize its scoring trend:

``` r
library(WNBAstats)

# 1. Get regular season data for franchise 1 (Atlanta Dream)
dream <- franchise_filter(1, season_type = "Regular")

# 2. Check average wins, losses, and win percentage
team_averages(1)
#>   team_id          team avg_wins avg_losses avg_win_pct
#> 1       1 Atlanta Dream 16.52632   18.52632   0.4625263

# 3. Plot points per game over time
plot_trend(dream, x = "year", y = "pts")
```

<img src="man/figures/README-example-1.png" alt="" width="100%" />

For more detailed guides and examples for every function (including
`season_filter()`, `panel()`, `regression_model()`, and `plot_dot()`),
see the package vignettes with `browseVignettes("WNBAstats")`.

## Data Sources

The `WNBA_stats` dataset was compiled from two official WNBA sources:

- **Season standings:** [WNBA Official
  Standings](https://www.wnba.com/standings)
- **Team statistics:** [WNBA Official Team
  Stats](https://stats.wnba.com/teams/)

The dataset covers the 2001–2026 regular seasons and playoffs, and was
last updated in December 2026.
