test_that("summary_simple rejects matrices without column names", {
  m <- matrix(1:6, nrow = 3)
  expect_error(summary_simple(m))

  colnames(m) <- c("a", "b")
  res <- summary_simple(m)
  expect_named(res, c(
    "a.mu", "b.mu",
    "a.sigma", "b.sigma",
    "a.q25", "b.q25",
    "a.med", "b.med",
    "a.q975", "b.q975"
  ))
})

test_that("summary_mvnorm rejects matrices without column names", {
  skip_if_not_installed("mclust")
  m <- matrix(1:6, nrow = 3)
  expect_error(summary_mvnorm(m))
})
