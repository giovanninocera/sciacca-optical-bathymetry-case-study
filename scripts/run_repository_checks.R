# Repository-level checks for the public Sciacca workflow.
#
# Run from the repository root:
#   Rscript scripts/run_repository_checks.R

source(file.path("tests", "test_confidence_band.R"))
source(file.path("tests", "test_repository_contract.R"))

message("Repository checks completed.")
