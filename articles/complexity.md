# Code complexity

Test coverage shows which lines run during the tests. It doesn’t show
where the code is hardest to read and change.
[`glockr::glockr_report()`](https://mjfrigaard.github.io/glockr/) fills
that gap: it counts the lines, comments, and cyclomatic complexity of
each source file with [scc](https://github.com/boyter/scc), then checks
which functions are named in `tests/`.

``` r

report <- glockr::glockr_report(rprojroot::find_package_root_file())
```

## Metrics and thresholds

The table below compares each metric to the threshold that raises a
flag.

| Metric                   | Value                 | Flag when        |
|:-------------------------|:----------------------|:-----------------|
| Source files             | 53                    |                  |
| Source lines of code     | 407                   |                  |
| Comment %                | 246                   | \< 15            |
| Test:Code                | 1.01                  | \< 0.5           |
| Untested functions       | 5/58                  | \> 30%           |
| Complexity per 100 SLOC  | 6.9                   |                  |
| Top 20% complexity share | 100%                  |                  |
| Most complex file        | `pay_frequency.R` (8) | complexity \> 60 |
| Files over 300 SLOC      | 0                     | \> 0             |
| DRYness                  | 0.79                  | \< 0.6           |

Flags: none.

## Most complex files

The table below lists the ten source files with the highest cyclomatic
complexity (the number of independent paths through the code). A short
file near the top is dense; a long one is a candidate to split.

| File                  | Code | Comments | Complexity | DRYness |
|:----------------------|-----:|---------:|-----------:|--------:|
| pay_frequency.R       |   38 |       69 |          8 |    0.58 |
| payoff_vs_invest.R    |   15 |       19 |          6 |    0.85 |
| months_to_payoff.R    |   18 |       20 |          3 |    0.87 |
| first_payment_split.R |   15 |       19 |          3 |    0.82 |
| income_tax.R          |   13 |       22 |          2 |    0.83 |
| check_numeric.R       |    9 |        2 |          2 |    1.00 |
| apply_rules.R         |   17 |       26 |          1 |    0.86 |
| beneficiary_share.R   |    9 |       18 |          1 |    0.81 |
| check_positive.R      |    7 |        2 |          1 |    1.00 |
| annuity_factor.R      |    6 |        3 |          1 |    1.00 |

## Untested functions

Any function or R6 class whose name never appears in a file under
`tests/` is listed below.

- `annuity_factor`
- `check_positive`
- `pay_frequencies`
- `check_frequency`
- `check_numeric`

This list comes from a name match, not line coverage. A function called
only through another function is listed, and so is a Shiny module tested
with `testServer()` under a different name. Use
`covr::package_coverage()` to measure line coverage.

## Reproducing the report

To run the report yourself, install glockr from GitHub and point it at
the package root:

``` r

# install.packages("pak")
pak::pak("mjfrigaard/glockr")
glockr::glockr_report(".")
```

glockr needs `scc` on the `PATH`. If `scc` lives somewhere else, set
`options(glockr.scc_path = "/path/to/scc")`.
