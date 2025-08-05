#!/bin/bash

# Find all HTML files and replace ./assets with assets
find . -name "*.html" -type f -exec sed -i 's/src=".\/assets/src="assets/g' {} \;
find . -name "*.html" -type f -exec sed -i 's/href=".\/assets/href="assets/g' {} \;

# Fix favicon references
find . -name "*.html" -type f -exec sed -i 's/href=".\/favicon.svg/href="favicon.svg/g' {} \;

# Fix JavaScript file references
find . -name "*.html" -type f -exec sed -i 's/src=".\/assets/src="assets/g' {} \;

echo "Path references have been fixed in all HTML files." 