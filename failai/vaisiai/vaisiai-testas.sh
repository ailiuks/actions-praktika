#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

OUT=$("$S" Obuolys 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Pasirinktas vaisius: Obuolys' ] && [ "$KODAS" -eq 0 ]; then
        echo "✅Yra vaisius"
        PASS=$((PASS + 1))
else
        echo "❌ Vaisius (kodas $KODAS): $OUT"
        FAIL=$((FAIL + 1))
fi

echo "Išlaikyta: $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
        exit 1
fi
exit 0
