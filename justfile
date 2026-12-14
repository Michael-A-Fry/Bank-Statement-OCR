# Task runner: `just <recipe>`. CI runs `just check`. Needs R 4.x with the packages in scripts/install-offline.R,
# plus tesseract and poppler (on Debian: apt install r-base-core r-cran-{testthat,yaml,jsonlite,openxlsx,readxl,
# pdftools,magick,openssl,digest,zip,shiny,dt,htmltools} tesseract-ocr poppler-utils).

default: check

# Install the git hooks (pre-commit, pinned; uv fetches it).
setup:
    uvx pre-commit@4.5.1 install

# Start the app (Shiny).
run:
    Rscript scripts/run_app.R

# The full testthat suite; fails on any failure, error or skip.
test:
    Rscript tests/run_tests.R

# Everything CI checks: hooks on all files (incl. gitleaks secret scan), then the suite.
check:
    uvx pre-commit@4.5.1 run --all-files --show-diff-on-failure
    Rscript tests/run_tests.R
