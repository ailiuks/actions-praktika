#!/usr/bin/env bash

failas=$1

if [ -e "$failas" ]; then
	echo "failas yra"
	exit 0
else
	echo "failo nera"
	exit 1
fi
