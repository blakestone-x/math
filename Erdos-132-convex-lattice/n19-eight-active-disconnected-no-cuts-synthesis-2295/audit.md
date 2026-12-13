# Independent interface and coverage audit

**PASS** on the specific three-file synthesis. SHA-256 pins:

    theorem.md d80d07487ea3d3799620aec83c5471f6876b7b7bd34dda4f2a423cd72eb5fba4
    verify.py  afef544daa2036c5db0fb97999a719f0cc94d2f1fd918e4560794e836d8a346f
    replay.txt 7e4d82cb412e9bae18c36fd22c6acbe5251276b5634eaba84c16c1fc8974d452

The original checker reproduced the replay exactly. I compared the
fifteen linked theorem statements with their invocations at
[efc0e7f](https://github.com/blakestone-x/math/tree/efc0e7f9566a125f62faca98a623a543f8e1563c/Erdos-132-convex-lattice).
This checks the synthesis and interfaces, not each underlying proof
or computer-assisted search afresh.

* Diameter-disk tangency gives $H\ge8$. For $H=8$, 2246 requires
  two or more components **containing an edge** and exactly eight
  strict hull vertices; these hold. No connected octagon result is
  needed. For $H=9$, 2240 applies to the entire hull class.
* Under a counterexample, 2199 supplies a forest and three distinct
  largest ranks $D>1>d$ after normalization, with $\delta=1-d^2$
  strictly below $p=D^2-1$. A disconnected forest on the eight
  active vertices has at most six edges. Its diameter is rare, so
  every other realized rank, in particular one, is rich. This gives
  the required premises for the conditional third-rank results.
* For $H\ge10$ write $w=\sqrt{D^2-1/4}-\sqrt3/2$. The strict
  ($m<w$) and weak ($m\ge w$) statements 2288 and 2289 both
  cover a six-vertex tree of graph diameter four plus an edge,
  at nineteen points with no cuts. A five-vertex longest path
  misses exactly one pendant; it cannot attach to an endpoint.
  It attaches either at the center or at one of the two equivalent
  positions next to an endpoint. Both possibilities are included.
  For a six-vertex path plus an edge, 2280 and 2284 have the same
  exhaustive gap split and allow every $H\ge9$.
* For two components, 2215 covers every two-star shape, including
  an edge. The proper double stars here have pendant splits
  $1+2$, $1+3$ or $2+2$; 2228 requires at least three total,
  allows a disjoint single edge, takes no cuts and $\delta\le p$,
  and uses the rich second distance. The bare path on four
  vertices is **not** charged to this theorem: 2244 part 3 handles
  it with a star and 2285 handles two such paths at $H\ge10$ with
  no cuts, without a minimum-gap restriction. For a five-vertex
  path and a three-vertex star, 2264 takes no cuts and $n\ge19$.
* For three components, 2180 permits two single-edge stars beside
  the bare four-vertex path. The all-star cases in 2183 have at
  least one nonsingleton star, so even its low-deficit part
  applies. For four components, 2072 applies because the *entire*
  diameter graph outside the isolates is a matching.

The separate [diagnostic](independent.py) examines subsets of
the edges of the complete graph on eight labels, rather than
decoding tree words. A forest with no isolated vertex here has
two to four components and therefore four to six edges. Rejecting
isolated vertices and cycles leaves six component partitions,
sixteen graph types and 72,233 labeled forests, each assigned
an applicable result. As a count check, the partitions in
the order $2+6,3+5,4+4,2+2+4,2+3+3,2+2+2+2$ contribute
$36288,21000,8960,3360,2520,105$ respectively by the labeled
tree formula. In the output $S_j$ denotes a star on $j$
vertices, $P_j$ a path on $j$, and $D_{ab}$ a double star
with $a,b$ leaves on its two pivots.

Run **python3 -IB independent.py** and compare with
[independent.txt](independent.txt). These graph types are not
claims of geometric realizability. The conclusion concerns two
rare lengths, not a prescribed witness rank. This is internal
review, not formal verification or external peer review.
