#!/usr/bin/env bash

echo "--- Dabartine Git Busena"
git status

read -p "Ar norite testi (y/n)" -n 1 -r atsakymas
echo ""

if [[ $atsakymas == y ]]; then
	echo "pridedama i github.."
	read -p "iveskite commit zinute" commit_zinute
	git add .
	git commit -m "$commit_zinute"
	git push
	
else
	echo "skriptas atsaukiamas"
	exit 1
fi

