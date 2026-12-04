test_that("ef_growth() compounds monthly", {
  expect_equal(ef_growth(9600, 0.04, 12), 9600 * (1 + 0.04 / 12)^12)
  expect_equal(round(ef_growth(9600, 0.04, 12), 2), 9991.12)
  expect_equal(ef_growth(9600, 0, 24), 9600)
})
