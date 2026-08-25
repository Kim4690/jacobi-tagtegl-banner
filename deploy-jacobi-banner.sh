#!/bin/bash
# Deploy Jacobi Tagtegl topbanner (980x540) til GitHub Pages
# Bruger: kim4690
#
# FØRSTE GANG:
#   1. Opret et nyt repo på github.com under kim4690, fx "jacobi-tagtegl-banner"
#   2. Slå GitHub Pages til: Settings -> Pages -> Branch: main / (root)
#   3. Læg denne fil (deploy-jacobi-banner.sh) og index.html i samme mappe
#
# BRUG:
#   chmod +x deploy-jacobi-banner.sh
#   ./deploy-jacobi-banner.sh

set -e

REPO_NAME="jacobi-tagtegl-banner"
GITHUB_USER="kim4690"
COMMIT_MSG="Update Jacobi Tagtegl banner $(date '+%Y-%m-%d %H:%M')"

if [ ! -f "index.html" ]; then
  echo "Fejl: index.html findes ikke i denne mappe."
  exit 1
fi

if [ ! -d ".git" ]; then
  echo "Initialiserer nyt git-repo..."
  git init
  git branch -M main
  git remote add origin "https://github.com/${GITHUB_USER}/${REPO_NAME}.git"
fi

git add index.html
git commit -m "$COMMIT_MSG" || echo "Ingen ændringer at committe."
git push -u origin main

echo ""
echo "Deployet. Banner-URL (iframe src til bansys):"
echo "https://${GITHUB_USER}.github.io/${REPO_NAME}/"
