#!/usr/bin/env bash

S=./failo-patikra.sh

PASS=0
FAIL=0

OUT1=$(./failai/failo-patikra.sh README.md)
KODAS1=$?

if [ "$OUT1" == "failas yra" ] && [ "$KODAS1" -eq 0 ]; then
	echo "✅ README.md Failas yra"
	echo "Kodas: $KODAS1"
	PASS=$((PASS + 1))
else
	echo "Skripte ivyko klaida, bet failas README.md yra"
	echo "Kodas: $KODAS1"
	FAIL=$((FAIL + 1))
fi

OUT2=$(./failai/failo-patikra.sh failaskurionera.txt)
KODAS2=$?

if [ "$OUT2" == "failo nera" ] && [ "$KODAS2" -eq 1 ]; then
	echo "Patikra suveike: failo README.ME nera"
	echo "Kodas: $KODAS2"
	PASS=$((PASS + 1))

else
	echo "Skripte ivyko klaida"
	echo "Kodas: $KODAS2"
	FAIL=$((FAIL + 1))
fi

echo "Islaikyta: $PASS / $((FAIL + PASS))"
if [ "$FAIL" -gt 0 ]; then
	exit 1
fi
exit 0


