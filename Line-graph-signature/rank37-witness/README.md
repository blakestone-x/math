# Rank-37 lower witness: eighteen square–pentagon modules

Start with one pentagon and append eighteen modules, each a square followed by a pentagon. Adjacent polygons are joined by one bridge. Number each polygon cyclically, with offsets starting at zero. Every bridge enters its next polygon at offset 0 and leaves the previous polygon at offset 1, except that the first pentagon uses offset 0 for its only bridge. This extends the [immutable rank-35 witness](https://github.com/blakestone-x/math/tree/134740cba053da4509016e4ac8c86cee52952fb6/Line-graph-signature/rank35-witness) by one module.

The resulting graph is finite, simple, and connected. It has $5+18(4+5)=167$ vertices and $5+18(4+5+2)=203$ edges, hence cyclomatic number $203-167+1=37$. The adjacency matrix of its line graph has inertia **(111 positive, 0 zero, 92 negative)** and signature **19**. This proves a lower bound of 19 on the rank-37 maximum; no upper bound is claimed here.

* `verify_rank37_witness.py` uses only the Python standard library. It constructs the graph module by module, forms line-graph adjacency by pairwise endpoint intersection, and computes exact rational symmetric congruence. A nonzero diagonal pivot contributes its sign; if every diagonal entry of the remaining matrix vanishes, a nonzero off-diagonal entry gives a nonsingular two-by-two pivot with signs (+,−). The remainder is the exact Schur complement.
* `verify_rank37_witness_charpoly.py` separately constructs consecutive cyclic blocks and bridge ports and builds line-graph adjacency from per-vertex incidence lists. SymPy computes the exact integer characteristic polynomial. It counts zero multiplicity and applies Descartes' rule to the nonzero factor and its sign-alternated coefficients. The two sign-variation bounds sum to the degree of the nonzero factor; since the matrix is real symmetric, both bounds are exact, including multiplicities.

Replay with Python 3 and SymPy:

```sh
set -eu
python3 verify_rank37_witness.py | diff -u rational.txt -
python3 verify_rank37_witness_charpoly.py | diff -u polynomial.txt -
```

The canonical sorted edge stream consists of ASCII `a,b` followed by LF per edge. Both methods give SHA-256:

```text
2cfbd8b7193a4013c9829482c4e11b2dd0d02146291feaee445ebddbaa9cba99
```

The characteristic polynomial's descending coefficients are decimal integers separated by ASCII commas and followed by LF. Their SHA-256 is:

```text
47dd63b232e8e2036b8caf1e5af3930fab0b98ab84a62f672ac161306a88dc78
```
