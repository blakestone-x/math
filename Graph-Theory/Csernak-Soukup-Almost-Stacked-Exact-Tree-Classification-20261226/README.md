# Which sizes fool the almost stacked test?

Research checkpoint · 26 December 2026

[Paper](paper.pdf) · [Editable LaTeX](paper.tex) · [Editable main proof](manuscript.md) · [Diamond construction](diamond.md) · [Verification](#verification) · [Problem selection and failed approaches](research.md)

**Correction and continuation, 26 December.** John Fairfax-Ball
already gave the path and bull counterexamples in October and reported
a nine-vertex failure of $B=T$ for both goals. Our earlier open-status
statement was wrong. We reproduced his computation and now propose a
proof that **every graph in his even-subdivision family** fails the
critical test, with $A=B=16\cdot2^j-2<T$ for both goals at subdivision
count $2j$. The [bridge paper](critical/README.md) gives the evidence,
attribution and proof. The [rook paper](rook/README.md) proves an
unconditional version of Csernák and Soukup's Theorem 6.11 and gives
the exact thresholds on all nonbipartite rectangular rook graphs.
Only the triangular prism requires two pebbles beyond its order.

**A five-vertex example.** Line up five vertices in a path. Each move
spends two pebbles to place one on a neighboring vertex. You win if you
can gather the surviving pebbles at one vertex of your choice.
Suppose at most one pile may start with more than one pebble.
Will *every* such placement win?

| Starting size | 25 | 26 | 27 | 28 | 29 | 30 | 31 and higher |
|---|---|---|---|---|---|---|---|
| Restricted test | Yes | No | No | Yes | No | No | Yes |
| Unrestricted test | No | No | No | No | No | No | Yes |

For instance $(1,0,0,2,22)$ has size 25 and cannot stack.
It is a descendant of Eriksson's obstruction $(1,0,0,2,25)$.
Send two pairs from the last vertex to its neighbor, then one pair back.
A winning continuation would win from the earlier obstruction too.

## The proposed results

The [main proof](manuscript.md) concerns finite connected simple graphs
of order $n\ge2$. Stacking requires one occupied vertex. Clearing
requires one pebble and is considered on nonbipartite graphs. The
restricted test permits at most one initial pile exceeding one.
For sizes starting at two let $A$ be its first pass, $B$ the first
size from which it always passes, and $T$ the first unrestricted pass.

1. **All graphs, either applicable goal.** Two consecutive restricted
   passes determine $B$ by taking the first such pair. A premature
   restricted pass can occur only at $B-2,B-3,B-6$. The bound
   $B-A\le6$ is sharp. We have no example of $B-2$ passing.
2. **Every tree, stacking.** The previously proved equality $T=B$
   permits an exact description of the entire test. Stars never pass
   early. On the remaining trees a formula in the leaf distances and
   degrees decides exactly which of $T-3,T-6$ pass. No other size below
   $T$ passes. On paths of order at least five both do. The key is
   to price each deviation from the extremal leaf placement, then
   trace how small negative scores can turn positive two or three
   edges away from the large pile.
3. **Both goals on the same infinite family.** Attach an $m$-edge
   path at a degree-two vertex of a diamond ($K_4$ minus an edge),
   with $m\ge4$. We get $T=B=8\cdot 2^m-1$ and $A=T-6$. The
   [companion proof](diamond.md) classifies every failure in the last
   seven levels for both goals using one weighted sum.

These are proposed proofs with internal review. The number six controls
the discrepancy between the two **restricted** thresholds. A universal
bound on $T-A$ would require additional work.

## What was known

Tamás Csernák and Lajos Soukup proposed $A=T$ in
[April 2026, Hypothesis 9.1](https://arxiv.org/abs/2604.22341v1)
and [October 2026, Hypothesis 3.2](https://arxiv.org/abs/2610.09650v1).
Another large pile allows more moves. Isolated pebbles can be costly to
absorb. Sjöstrand's theorem makes a related reduction work for cover
pebbling. The [implementation cited by the authors](https://github.com/lajossoukup/pebbling/blob/701cdd93dd19869a9b90947edd6361efd81cfc1f/pebbling.py#L178-L225)
checked for a restricted failure at $T-1$. This tests $B=T$. It can
miss an earlier pass followed by another failure.

**Both versions were already refuted.** See John Fairfax-Ball's
[October S003](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S003_AS_GAP_AND_ATTACKS.md) for $P_4$,
the bull, $T=B$ on trees and the path prediction CLM-0024.
[S015](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S015_G9_COUNTEREXAMPLE.md) and
[S016](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S016_CLEAR.md) give the critical failures.
For the printed hypotheses see also Salem
Levinstein's [25 November report](https://doi.org/10.5281/zenodo.24519728)
and [source](https://github.com/s66lem/conjectures/tree/43c9941b7c035462c70621511691bae594f87596/results/csernak-soukup-tree-stacking)
for the four-vertex path, the triangle with a two-edge tail and the
census. See Lluis Eriksson's [29 November report](https://doi.org/10.5281/zenodo.24731571),
Theorem 1.2, for the $2^k-4$ level on paths. John Fairfax-Ball's
[tree formula and transfer criterion](https://arxiv.org/abs/2609.31811v2)
are essential inputs. No priority claim is made for these results
or the distinction between the two tests. Priority of the extensions
remains provisional.

## Verification

**Formal proofs.** On the bull graph (path $a,b,c,d$ and triangle
$b,c,e$) all 80 restricted placements of size 12 clear. The placement
with nine at $a$ and three at $d$ cannot even stack. [Bull.lean](Bull.lean)
defines the ten directed moves, proves the finite search sound and
complete at the required depths, verifies obstructions at every size
2 through 12, and proves both threshold equalities false.
[Levels.lean](Levels.lean) proves the two-consecutive-pass rule for
an arbitrary goal and checks local arithmetic for the two manuscripts.
These files use Lean 4.19.0 with its standard library. They do not
formalize the full tree or diamond classification. See the
[axiom log](lean-check.txt).

```sh
lean --version
lean -DwarningAsError=true Levels.lean
lean -DwarningAsError=true Bull.lean
```

**Finite computations.** Run from this directory with Python 3.12,
NetworkX 3.7 and a C++17 compiler. Keep assertions enabled. The tree
check uses the Fairfax-Ball criterion at candidate destinations, separate
from the classification algorithm. On every one of the 2,275 nonstar
tree shapes on 4 through 13 vertices it checks the nine sizes $T-1$
through $T-9$, stopping a level on the first failure. There were
466,763,031 nontrivial placements inspected and no discrepancies.
The respective counts for $T-A=0,3,6$ are 20, 798, 1,457.

```sh
mkdir -p build
g++ -O3 -std=c++17 audit_trees.cpp -o build/audit_trees
python3 -B inputs.py trees | build/audit_trees
python3 -B verify_diamond.py
python3 -B check_cut.py
python3 -B examples.py
```

[Tree and diamond output](tree-and-diamond-checks.txt) includes a
compressed count of 309,319,296 path configurations at $m=4$ and
direct moves on the bare diamond. The path calculation tests the
reduction numerically. The proof that it handles every sequence in
the full graph is in the manuscript. [The cut test](check_cut.py)
records a failed strategy for odd cycles. [Inverse moves](examples.py)
independently reconstruct the five-vertex path table and the eight-vertex
example in the research notes.

**Census replication.** [layers.cpp](layers.cpp) computes the complete
sets of losing configurations by total size. Seed each size with
terminal failures. Every other failure has a losing child obtained
by moving from its first large pile to its first neighbor. Reverse
that move on the previous losing layer to generate candidates,
exclude immediate wins and require *every* legal child to lose.
The first empty layer gives $T$. This avoids the tree score entirely.

```sh
mkdir -p build
g++ -O3 -std=c++17 layers.cpp -o build/layers
python3 -B inputs.py atlas | build/layers > build/atlas
curl -fLsS https://users.cecs.anu.edu.au/~bdm/data/graph8c.g6 -o build/graph8c.g6
sha256sum build/graph8c.g6
build/layers < build/graph8c.g6 > build/order8
cat build/atlas build/order8 | python3 -B census.py | diff -u census.txt -
```

The order-eight input from [Brendan McKay's collection](https://users.cecs.anu.edu.au/~bdm/data/graphs.html)
has SHA-256 `0002354f1ab3344a2706626a037ad15367bf23a2163aa68f552c3a169ca9a036`.
Rows list the graph6 code, goal (0 stack, 1 clear), $A,B,T$.
The [summary](census.txt) reproduces 2,580 cases with $A<T$ among
23,971 graph-goal pairs through order eight. None has $B<T$.
The smallest orders for $A<T$ are four and five respectively.
For the bull both goals give $(12,15,15)$ by computation.

## What remains

Can $T-B$ be arbitrarily large? A different question is whether
the exceptional position $B-2$ ever passes the restricted test.
The proof forces every maximal restricted obstruction in such an
example to have its large pile at a nonleaf with every neighbor occupied.

## Manuscript files

The linked Markdown sections are editable. The combined [LaTeX source](paper.tex)
was generated with Pandoc. Run `pdflatex paper.tex` twice with TeX Live
to rebuild the PDF from that source. [Checksums](SHA256SUMS) cover the release files.
