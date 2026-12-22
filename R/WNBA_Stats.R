#' WNBA team statistics, 2001-2026
#'
#' Team statistics for the WNBA from the 2001 through 2026 seasons,
#' including win-loss records, shooting, rebounding, and other box score
#' totals, along with conference standing and postseason results.
#'
#' @format A data frame with 542 rows and 39 variables:
#' \describe{
#'   \item{id}{Unique row identifier}
#'   \item{team}{Team name}
#'   \item{team_id}{Unique franchise identifier (to help connect franchises with name changes)}
#'   \item{conf}{Conference (East or West)}
#'   \item{year}{Season year}
#'   \item{season_type}{Type of season, either Regular or Playoffs}
#'   \item{gp}{Games played}
#'   \item{w}{Wins}
#'   \item{l}{Losses}
#'   \item{win_pct}{Winning percentage}
#'   \item{min}{Minutes played}
#'   \item{pts}{Points scored}
#'   \item{fgm}{Field goals made}
#'   \item{fga}{Field goals attempted}
#'   \item{fg_pct}{Field goal percentage}
#'   \item{fg3m}{Three-point field goals made}
#'   \item{fg3a}{Three-point field goals attempted}
#'   \item{fg3_pct}{Three-point field goal percentage}
#'   \item{ftm}{Free throws made}
#'   \item{fta}{Free throws attempted}
#'   \item{ft_pct}{Free throw percentage}
#'   \item{oreb}{Offensive rebounds}
#'   \item{dreb}{Defensive rebounds}
#'   \item{reb}{Total rebounds}
#'   \item{ast}{Assists}
#'   \item{tov}{Turnovers}
#'   \item{stl}{Steals}
#'   \item{blk}{Blocks}
#'   \item{blka}{Shots attempted by the team that were blocked}
#'   \item{pf}{Personal fouls committed}
#'   \item{pfd}{Personal fouls drawn}
#'   \item{plus_minus}{Point differential while on the court (points scored minus points allowed)}
#'   \item{season_length}{Total games the team played that year, regular season plus playoffs}
#'   \item{conf_rank}{Final regular season rank within the conference}
#'   \item{made_playoffs}{Whether the team made the playoffs that season (TRUE or FALSE)}
#'   \item{opp_pts}{Points allowed to opponents}
#'   \item{efg_pct}{Effective field goal percentage, (FGM + 0.5 * FG3M) / FGA}
#'   \item{ts_pct}{True shooting percentage, PTS / (2 * (FGA + 0.44 * FTA))}
#'   \item{champion}{Whether the team won the WNBA championship that season (TRUE or FALSE)}
#' }
#' @source <https://stats.wnba.com>
"WNBA_stats"
