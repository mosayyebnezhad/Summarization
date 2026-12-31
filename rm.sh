#!/usr/bin/env bash

WITH_PDF=false

for arg in "$@"; do
    case "$arg" in
        --pdf)
            WITH_PDF=true
            ;;
        *)
            echo "Unknown option: $arg"
            exit 1
            ;;
    esac
done

PATTERNS=(
    "*.aux" "*.log" "*.out" "*.toc"
    "*.synctex.gz" "*.fls" "*.fdb_latexmk"
    "*.bbl" "*.blg" "*.bcf" "*.run.xml" "*.xdv"
)

if [[ "$WITH_PDF" == true ]]; then
    PATTERNS+=("*.pdf")
fi

for pattern in "${PATTERNS[@]}"; do
    find . -type f -name "$pattern" -print -delete
done

echo "Cleanup completed."