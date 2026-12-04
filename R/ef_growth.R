#' Emergency fund balance after interest
#'
#' Compounds a balance monthly at `annual_rate / 12` for a number of
#' months. From the *Emergency fund* chapter.
#'
#' @param balance Starting balance.
#' @param annual_rate Annual interest rate, as a decimal.
#' @param months Number of months.
#'
#' @return A numeric vector of balances.
#'
#' @family emergency fund
#'
#' @examples
#' # $9,600 at a 4% annual rate for 12 months
#' ef_growth(balance = 9600, annual_rate = 0.04, months = 12)
#'
#' @export
ef_growth <- function(balance, annual_rate, months) {
  check_numeric(balance)
  check_numeric(annual_rate)
  check_numeric(months)
  balance * (1 + annual_rate / 12)^months
}
