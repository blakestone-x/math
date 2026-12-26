#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
{
  python3 check-constant-finite.py
  python3 check-constant-finite.py 2048 256
  python3 check-constant-finite.py 4096 256
  python3 check-constant-finite.py 8191 384
} | diff -u check-constant-finite.txt -
python3 slit.py | diff -u slit.txt -
echo 'All five calculations reproduce the certificate transcripts.'
