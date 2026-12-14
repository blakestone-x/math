#!/bin/sh
# Run on a clean working copy with assertions ON. Generated data stay there.
set -eu
for x in cliques affine parallelograms; do
    g++ -std=c++17 -O3 -Wall -Wextra -pedantic "$x.cpp" -o "$x"
done
python3 -IB profiles.py
python3 -IB fullcarry.py
./cliques carry < whole.dat 2>&1 > whole.out
test ! -s whole.out
python3 -IB small.py
./cliques local < low-local.dat 2>&1 > low-local.out
./cliques carry < low-carry.dat 2>&1 > low-carry.out
test ! -s low-local.out
test ! -s low-carry.out
./cliques tangent < tangent.dat 2>&1 > tangent.out
./affine < tangent.dat
./parallelograms
./cliques local < local.dat 2>&1 > local.out
./cliques carry < carry.dat 2>&1 > carry.out
test ! -s local.out
test ! -s carry.out
./cliques red < red.dat 2>&1 > red.out
python3 -IB terminals.py
