#!/bin/bash

# Fix asset paths for GitHub Pages deployment
echo "Fixing asset paths for GitHub Pages..."

# Fix CSS paths in index.html
sed -i 's|href="assets/|href="./assets/|g' index.html
sed -i 's|src="assets/|src="./assets/|g' index.html

# Fix favicon path
sed -i 's|href="favicon.svg"|href="./favicon.svg"|g' index.html

# Fix paths in all HTML files in pages directory
for file in pages/*.html; do
    echo "Processing $file..."
    
    # Fix relative paths to assets (they should go up one level)
    sed -i 's|href="assets/|href="../assets/|g' "$file"
    sed -i 's|src="assets/|src="../assets/|g' "$file"
    
    # Fix favicon path
    sed -i 's|href="favicon.svg"|href="../favicon.svg"|g' "$file"
done

echo "Path fixing completed!"
echo "Make sure to:"
echo "1. Check that all image files exist in assets/images/"
echo "2. Verify Firebase configuration is correct for your domain"
echo "3. Test the site locally before deploying"
