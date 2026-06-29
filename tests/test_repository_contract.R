# Public-repository contract checks.

assert_true <- function(condition, message) {
  if (!isTRUE(condition)) {
    stop(message, call. = FALSE)
  }
}

required_files <- c(
  "README.md",
  "CITATION.cff",
  "DESCRIPTION",
  "LICENSE",
  file.path("docs", "data-governance.md"),
  file.path("results", "baseline_metrics.csv"),
  file.path("results", "freo_conservative_metrics.csv")
)

for (path in required_files) {
  assert_true(file.exists(path), paste("Missing required repository file:", path))
}

private_entries <- list.files(file.path("data", "private"), all.files = TRUE, no.. = TRUE)
assert_true(identical(private_entries, ".gitkeep"), "data/private should contain only .gitkeep in the public repository.")
