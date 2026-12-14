#!/usr/bin/env bash

FAIL=0
PASS=0

OUT1=$(./projekto-patikra.sh projektas README.md config.txt > /dev/null 2>&1)
KODAS1=$?

if [ "$KODAS1" -eq 0 ]; then
	echo "Islaikyta"
	PASS=$((PASS + 1))
else
	echo "Klaida, aplankalas ir failai yra bet neveikia: Kodas: $KODAS1"
	FAIL=$((FAIL + 1))
fi

OUT2=$(./projekto-patikra.sh aplankalaskurionera README.md config.txt > /dev/null 2>&1)
KODAS2=$?

if [ "$KODAS2" -eq 1 ]; then
	echo "Testas pavyko, bet nurodyto aplankalo nera"
	PASS=$((PASS + 1))
else
	echo "Nurodyto aplankalo nera, kodas: $KODAS2"
	FAIL=$((FAIL + 1))
fi

echo "Išlaikyta: $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
        exit 1
fi
exit 0
