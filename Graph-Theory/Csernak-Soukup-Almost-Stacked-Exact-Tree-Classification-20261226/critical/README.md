# Two diamonds and a path defeat the almost stacked test

Research checkpoint · 26 December 2026 · Proposed computer-assisted theorem

[Paper](paper.pdf) · [LaTeX](paper.tex) · [Construction and upper bound](bridge.md) · [Split pile](hand.md) · [Last restricted failure](restricted.md) · [Project index](../README.md)

**Correction.** In our [earlier checkpoint](https://github.com/blakestone-x/math/commit/b7ba17a28faca2d0ca6c2852737621cb23c1e15e) we called the last-failure question open.
John Fairfax-Ball had already reported the counterexample in October.
His [S015](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S015_G9_COUNTEREXAMPLE.md)
and [S016](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S016_CLEAR.md) cover both goals.
He also identified the family and predicted infinitely many failures.
The contribution proposed here is a proof for every even subdivision count, including exact restricted thresholds.

## Why splitting the pile matters

A move spends two pebbles to put one on a neighboring vertex. Stack by
gathering the survivors at one vertex, or clear by ending with just one
pebble. The destination is free. Test all initial placements of a given
size, or restrict to placements with at most one pile bigger than one.

A large second pile gives you more places to start. That suggests
restricting the test should still detect the worst case. In this family
the second pile is a liability. The player needs to reach a lone pebble
at the opposite end of the graph. Even a transfer across the middle
edge can cost more than the available slack.

Let $T$ be the first size from two onward at which every placement wins.
Write $A$ for the first restricted pass and $B$ for one plus the last
restricted failure. For connected simple graphs of order at least two
(nonbipartite for clearing), Tamás Csernák and Lajos Soukup's
[April Hypothesis 9.1](https://arxiv.org/abs/2604.22341v1) and
[October Hypothesis 3.2](https://arxiv.org/abs/2610.09650v1) ask in
print for $A=T$. Their computations test $B=T$.
See [the authors' reported clarification](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/outreach/2026-10-csernak-soukup/2026-10-13_AUTHOR_REPLY.md)
and [the earlier failures of the printed statement](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/research/S003_AS_GAP_AND_ATTACKS.md).

## The construction

Take two copies of the diamond $K_4$ minus an edge. Join one tip of
each to form an edge and complete that edge to a triangle with vertex 2.
Join the unused tips 5 and 7 by a path with $2j$ internal vertices.
Its middle edge is $mn$ with $m$ nearer 5. The following lists specify
the edges off that path. Each triple spans a triangle.

```text
 left diamond        central triangle       right diamond
 (5,0,3) (6,0,3)         (6,2,8)            (8,1,4) (7,1,4)
```

For every integer $j\ge0$, set $L=2^j$ and $M=16L-2$. On this
two-connected graph with $2j+9$ vertices, for **both goals**,
$$
 A=B=M<T .
$$

| Initial counts, with all others zero | Size | Conclusion |
|---|---:|---|
| $16L-6$ at $m$, one each at 1, 4 and 2 | $M-1$ | Cannot stack |
| Any restricted placement | At least $M$ | Clears |
| $8L-3$ at $m$, $8L$ at $n$, one at 2 | $M$ | Cannot stack |

The [split-pile argument](hand.md) for every $j$ follows the last
departures of each used vertex to the destination. The balance
equations alone allow flows that would have to traverse the whole
added path. Its weighted cost rules them out. For the upper bound,
sending pebbles out on both arms misses some residues modulo three.
Collecting singletons back along one arm supplies the missing options.
The [proof](bridge.md) reduces arbitrarily long arms to a fixed set
of tests by tracking powers of two and residues. For the last restricted failure,
summing the balances with an asymmetric weight on the two ports
leaves a fixed budget of just 14. Six cuts force incompatible
expenditures. This proof works by hand for every length. The
obstruction supplies smaller failures in all three residue classes.

## Exact checks and their role

* [Direct enumeration](g9.cpp) decodes Fairfax-Ball's `HCQTaXi`,
  checks every placement through mass 15 and decides each position
  from all possible first moves. At 14 there are **two** failures
  among 319,770 placements, both reflections of the split pile.
  All 2,304 restricted placements clear. At 15 every one of 490,314
  placements clears. Thus $T=15$ for $j=0$. Together with the
  [earlier census](../census.txt) of 23,971 graph-goal pairs through
  order eight this checks minimum order for $B<T$.
* [The upper tables](upper.py) check 29,184 reduced cases near the
  center, short paths and the fixed core transfers.
  [Direct search](short.cpp) replays 30,720 clearing sequences for
  the remaining pile locations at $j=1,2$. These checks and the
  order-nine calculation are parts of the proof.
* [Integer elimination](restricted.py) considers 56,594 budget
  tuples for each possible final side, with no survivors. This finite
  test independently checks the [new two-case argument](restricted.md). An [independent SMT
  check](restricted-z3.py) keeps the twins distinct. All eight
  choices of final region are unsatisfiable. [A further check](lower.py)
  reproduces relaxed flow constraints for the split pile.
* [Bridge.lean](Bridge.lean) and [Restricted.lean](Restricted.lean)
  check budget, residue, extension and traversal lemmas.
  [Eliminate.lean](Eliminate.lean) checks the arithmetic that
  replaces the finite elimination in the restricted lower bound.
  The graph reductions and the searches remain outside Lean.
  See the [axiom log](lean-check.txt).

Run in this directory with Python 3.12, `z3-solver` (Z3 5.5.0),
G++ with C++17 and Lean 4.19.0. The [script](verify.sh) compares
output against the [recorded checks](checks.txt) and the Lean log.
To run only the essential arithmetic checks, the Python files other
than the SMT cross-check use the standard library. Keep assertions enabled.

```sh
sha256sum -c SHA256SUMS
bash verify.sh
pdflatex paper.tex
pdflatex paper.tex
```

**Remaining question.** Is $T=M+1$ for every $j$? The known small
cases in [Fairfax-Ball's data](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/evidence/S015/cam91/summary.json)
motivate this. The stacking rows there for $j=0,1$ were double checked.
The $j=2$ entry was producer-only and its independent replay ran out of
memory. The neighboring odd subdivisions 1 and 3 had no critical gap.
See also [the earlier Lean work on the nine-vertex case](https://github.com/jfairfaxball-348/Almost-Stacked-Proof/blob/fb60fa6632ae22e167e5606b20c41f33b1e005bd/sessions/S018/CLOSEOUT.md).
Our proof leaves $T$ above the restricted threshold
with no general upper bound of that precision. Even a gap of two
somewhere would change the next question about the size of $T-B$.
