#!/usr/bin/env bash


if [[ "$1" == "200" ]]; then
  echo "Paslauga veikia"
  exit 0
else
  echo "Paslauga neveikia"
  exit 1
fi
