# Five fixed words ruled out on the quaternary edit boundary (12,10)

The [previous symmetry reduction](plotkin-boundary-rigidity-806.md) showed that a hypothetical nine-word code is either asymmetric or has a unique symmetry of the form $g=\sigma R$, with $R$ reversal and $\sigma$ an alphabet involution. Seven and nine fixed words have already been ruled out. Here we exclude exactly five. This leaves one or three fixed words for a symmetric code; no general nonexistence is asserted.

Let $T(u)=\sigma R(u)$ on six-letter strings. A fixed word is $uT(u)$. A two-element orbit consists of $xT(y),yT(x)$ for distinct six-letter $x,y$; orient by $x<y$. Every distinct pair in a boundary code has Hamming distance exactly ten and edit distance exactly ten, by the tight column-agreement count. In particular $x$ and $y$ agree exactly once. Enumerate these orbits and retain only those whose internal edit distance is ten. For each half-word $u$ store all retained orbits compatible with $uT(u)$: Hamming and edit distance ten from one representative suffice, since $g$ fixes the word.

Enumerate five mutually compatible fixed words as cliques on the 4096 half-words. They agree once on the left, and their full edit distance is ten. Prune a clique prefix if a symbol would occur four times in a column of its left halves (all full columns have profile 3,2,2,2), there are not enough remaining fixed neighbors, or fewer than two two-element orbits remain compatible with all fixed words chosen so far. The least of the five left halves can be restricted to a representative under the centralizer of $\sigma$ on the alphabet; choose a lexicographically minimal representative of the whole code to justify the restriction. The same group safely transfers each fixed-to-orbit compatibility list by permuting both half-words. These reductions need not count each class exactly once.

For each five-clique, consider each unordered pair of surviving two-element orbits with representatives $a,b$. The four cross-orbit distances reduce by $g$ to the two distances from $a$ to $b$ and $g(b)$. First require both Hamming distances to be ten; then require both edit distances to be ten. These tests are sufficient and exhaustive, since internal distances and all pairs with fixed words have already been checked.

| Alphabet involution | Admissible two-element orbits | Five-cliques having ≥2 compatible orbits | Cross pairs passing both Hamming tests | Passing both edit tests |
|---|---:|---:|---:|---:|
| Identity | 449,700 | 38,140 | 7 | 0 |
| One transposition | 483,944 | 9,012 | 0 | 0 |
| Two transpositions | 523,284 | 233 | 0 | 0 |

The middle columns are search counts under the stated canonical-minimum restriction, not counts modulo all isomorphisms. Build with `g++ -O3 -std=c++17 folded-five.cpp -o folded-five` and run `./folded-five 0`, `./folded-five 1`, and `./folded-five 2`; allow about half a GB of RAM per run.

[Native checker](folded-five.cpp) · [Exact replay](plotkin-boundary-five-fixed-807.out).
