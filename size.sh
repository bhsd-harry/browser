#!/usr/bin/env bash
awk -v a="$(gzip -n -c < "$1" | wc -c)" -v p="${2:-0}" 'BEGIN { printf "\n%.*f kB\n", p, a / 1024 }'
