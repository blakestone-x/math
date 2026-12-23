# Seven distinct cyclic race profiles need exactly 36 bits

Complete answer to the finite-minimum part of Riis Question 4: no strict closed walk of common length 34 or 35 visits at least seven distinct profiles. Riis's known bounds and 36-bit witness therefore give N7=36.

Full author exact sweep/refinement/crossing PASS at both lengths; independent mathematical and source-code audit, constants, final compact survivor gates and upper witness PASS. Independent length-34 first-pass sweep matched; complete independent coverage runs were interrupted by executor availability before final refinement, and are not claimed complete. Not Lean formalized or externally peer reviewed.

[PDF](Riis-Seven-Profile-Exact-Minimum-36-Review.pdf) · [TeX](Riis-Seven-Profile-Exact-Minimum-36-Review.tex) · [Author replay](author-replay.md) · [Cold audit](cold-audit.md)

## Reproduction
Python 3, python-flint 0.9.0, GNU C++17 and GMP; assertions enabled.

```sh
python constants.py
python source-positive-witness.py
g++ -O3 -ffp-contract=off -std=c++17 -fsanitize=signed-integer-overflow,shift -fno-sanitize-recover=all sweep.cpp -lgmpxx -lgmp -o sweep
for n in 34 35; do
 python prepare.py "$n"
 ./sweep "$n"
 python refine7.py "$n"
 python finish7.py "$n"
done
```
Expect EXCLUSION PASS 34/35, largest SCC 6. For a fast final-only sign check copy survivor34.txt/35.txt to fine34.txt/35.txt and run finish7.py; this does not replace full coverage. Source and original 36-bit witness credited to Søren Riis, arXiv:2612.33153v1, Appendix N/O/P, https://doi.org/10.5281/zenodo.25448693; Apache-2.0 redistributed code, see [NOTICE](NOTICE.md). General growth remains separate.
