#!/bin/bash
#
# Generate the autocomplete search data JSON file
# from the Mau documentation pages.
#
# Usage: ./generate_search_data.sh
#
# This reads all .mau files in content/pages/, extracts
# page titles and section headers, and writes the JSON
# file used by the search bar in the documentation theme.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PAGES_DIR="${SCRIPT_DIR}/content/pages"
OUTPUT_FILE="${SCRIPT_DIR}/docs-ui/static/include/json/autocomplete-data-for-documentation-search.json"

# Pelican slug: lowercase, replace spaces with dashes,
# keep only alphanumeric and dashes.
slugify() {
    echo "$1" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g'
}

echo "[" > "$OUTPUT_FILE"

first=true

# Process files in sorted order so the output is deterministic.
for mau_file in $(find "$PAGES_DIR" -name '*.mau' -not -name 'index.mau' -not -name 'demo.mau' | sort); do
    # Extract the page title from :pelican.title: on line 1.
    title=$(head -1 "$mau_file" | sed -n 's/^:pelican\.title://p')
    [ -z "$title" ] && continue

    slug=$(slugify "$title")

    # Add the page entry.
    if [ "$first" = true ]; then
        first=false
    else
        echo "," >> "$OUTPUT_FILE"
    fi
    printf '  {"category": "Pages", "label": "%s", "url": "%s.html"}' \
        "$title" "$slug" >> "$OUTPUT_FILE"

    # Extract section headers (== Header) and add them
    # as sub-entries linking to the page.
    while IFS= read -r line; do
        # Match lines starting with "== " (level 2 headers only,
        # to keep the search data concise).
        header=$(echo "$line" | sed -n 's/^== \(.*\)/\1/p')
        [ -z "$header" ] && continue

        echo "," >> "$OUTPUT_FILE"
        printf '  {"category": "%s", "label": "%s", "url": "%s.html"}' \
            "$title" "$header" "$slug" >> "$OUTPUT_FILE"
    done < "$mau_file"

done

echo "" >> "$OUTPUT_FILE"
echo "]" >> "$OUTPUT_FILE"

echo "Generated search data: $OUTPUT_FILE"
