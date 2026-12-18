# Exact distinct enumeration for the striped exterior-leaf grid

For the two-row, three-column signed matrix
\[
 \begin{pmatrix}-&+&0\\-&+&-\end{pmatrix}
\]
write \(A=1/D,\ D=\sqrt{(1-2z)(1-3z)(1-5z+2z^2)}\), and
\[
 Z=\frac{2(1-2z)}{D((1+z)(1-2z)+D)},\quad Y=\frac1{1-5z+5z^2},\quad K'=\frac1{(1-z)(1-2z)}.
\]
Then the exact generating function of distinct permutations is
\[
N=\left(1-z\left[1+\frac1{1-z}\right]\right)(A-zZ)
 +zK'+Y\left(-2z+\frac{3z^2}{1-z}-\frac{z^3}{(1-z)^2}\right).
\]
The n=0,...,12 counts are 1,1,2,6,24,116,597,3058,15293,74623,356773,1678868,7805255. This is not in the symmetry orbit of the exterior (++−)/(−−0) signing proved separately: their n=5 counts already differ (116 versus 113), and the usual position/value symmetries preserve counts.

## Global Euler gluing

For the displayed signing let x,w be positional cuts and y the value cut. Define R_y to be the maximum of the last top position and all starting positions of bottom ascents (default zero). The decreasing leaf and absence of any top point there require exactly w≥R_y. At fixed x,y, the least possible w is max(x,R_y); validity of the middle bottom cell only gets harder when w increases. The top constraints give x interval T_y: a top ascent at positions i<j requires x<j because the first column decreases, and a top descent requires x≥i because the middle column increases. The bottom constraints give x interval B_y: any bottom ascent requires x<j, and any bottom descent i<j≤R_y requires x≥i. Hence feasible x are T_y∩B_y. Each feasible w-fiber starts at max(x,R_y), and every two consecutive such x fibers overlap (if the lower endpoint changes, the earlier cut's middle at the later lower endpoint is a singleton at most). Nonempty slices have Euler 1.

As y increases one step, newly bottom point p (write p also for its position in cut comparisons only) is the largest bottom and was the smallest top. The set of bottom points through R_y is nested increasing. In fact R cannot grow: an added bottom ascent ends at p, and its starting position is strictly before p, whose old top status gave pos(p)≤R_y. Indeed R can drop only when the last top point was responsible for the old R and exactly that point is moved to bottom; then the preceding position, if it exists, is either still top or starts a new bottom ascent to the moved point. Thus R drops by at most one, losing no old bottom point. So B_y shrinks, while T_y expands because top constraints are only deleted.

Suppose y is feasible and B_(y+1) is nonempty. I claim T_y intersects B_(y+1). If not, the conflicting bottom bound is a new one (old T_y and B_y intersect).

* Every new upper bottom bound is x<pos(p) from an ascent to p, since all new bottom ascents must end at the largest new bottom value.
* Every new lower bottom bound is x≥r with r=pos(p), since R cannot increase and a new descent must begin with the largest newly bottom point p.

If an old top upper x<v conflicts with a new bottom lower x≥r≥v, take the old top ascent ending at v. It cannot end at p (p was smallest top), so v<pos(p), and the top descent from v to p imposes x≥v, contradicting old top feasibility. If an old top lower x≥u conflicts with new bottom x<pos(p), then u≥pos(p), and the old top descent beginning at u cannot start at p (same smallest-value reason); thus u>pos(p). The old top ascent from p to u imposes x<u, again contradiction. This proves the claimed common x interval. In particular, after first feasibility, every later y with nonempty B_y is feasible, and B_y once empty cannot recover.

For each common x, the common w fiber has minimum max(x,R_y,R_(y+1)). If R stays unchanged, both minima are the same. If R decreases by one, the old minimum adds at most p at the end of the new middle, permissible since p is largest bottom. Their common w intervals overlap at consecutive x by the same singleton argument. Thus every adjacent nonempty y-slice intersection has Euler 1. Slab decomposition gives Euler 1 globally for every griddable permutation (and 0 otherwise).


## Complete cube ledger

Use cuts x,w for columns and y for rows. P,Q,V are respective crossing points. Blocks XP,ZQ,YV consist of a cut immediately followed by its own crossing point, other bare symbols are points or cuts; vertical bars separate refined strips. Fine rectangular coordinates are indexed before the first block by zero. The legal survivors table is:

| Movers | x blocks | y blocks | survivor rectangles | term |
|---|---|---|---|---|
| None | X\|Z | Y | 00,01,10,11,20 | A |
| x | XP\|Z | Y\|P | 00,02,10,12,20 | zA |
| x | XP\|Z | P\|Y | 01,02,11,12,20,21 | zA/(1−z) |
| w | X\|ZQ | Q\|Y | 00,01,02,10,12,20 | zZ |
| x,w | XP\|ZQ | P\|Q\|Y | 01,02,03,11,13,20,21 | z²Z/(1−z) |
| x,w | XP\|ZQ | Q\|Y\|P | 00,01,03,10,13,20 | z²Z |
| y | V\|X\|Z | YV | 01,10,20,21,30 | zY |
| y | X\|V\|Z | YV | 00,01,10,21,30 | zY |
| x,y | R\|XP\|Z | P\|YR | 02,11,21,22,30,31 | z²Y/(1−z) |
| x,y | XP\|R\|Z | P\|YR | 01,02,11,22,30,31 | z²Y/(1−z) |
| x,y | XP\|Z | YP | 01,11,20 | zK' |
| w,y | R\|X\|ZQ | Q\|YR | 02,10,11,20,22,30 | z²Y/(1−z) |
| x,w,y | R\|XP\|ZQ | P\|Q\|YR | 03,11,12,21,23,30,31 | z³Y/(1−z)^2 |

The symbol R is the same as V (distinct y-mover) in rows where multiple movers appear. In the coincident xy case the y-mover is P. Reproduce the table by ordering the x-cut blocks (X before Z), inserting a distinct y-mover in any of their three gaps, and ordering the y-cut block with the remaining x-movers. Allow the y-mover to coincide with either active x-mover. Reject orders where a cube corner puts a mover in a blank cell or an incompatible pair of movers shares a cell. Delete each refined rectangle incompatible with any mover in a shared corner. This is a finite check by signs of horizontal and vertical order; the attached checker runs it without hard-coding this table. Survivor strip word counts are multinomial in base opposite-axis labels, because within any base cell rank order determines all fine segment pairings. In displayed orders, a refined split affects one axis of a given base cell, not both, so no fine-diagonal constraints remain.

A is the unrestricted marked GF. Z splits the BL count \(a=a_0+a_1\), with \(a_1\) in a bottom value stripe alone but still in the left column's ordinary shuffled word. These are exactly the same survivor word weights as for the earlier exterior-leaf signing; its split-cycle / tail constant term calculation in [3734](https://github.com/blakestone-x/math/blob/b53b29f425bac12249df1e95dbd013e4edc3ecd6/Derangement-limits/five-cell-exterior-leaf-exact-enumeration-3734/theorem.md) gives the displayed A and Z. A term \(Y\) drops one of the two full column word factors; signs do not affect the word counts, and counts are symmetric in the first two columns at this level. For example drop the left column factor and use BL=a, BM=b, leaf=c, TL=d, TM=e. Summing a,c in the bottom multinomial gives \((1-2z)^{-b-1}\); summing d in the top multinomial gives \((1-z)^{-e-1}\); sum the remaining \(\binom{b+e}{b}\) with these effective b,e weights, giving \([1-5z+5z^2]^{-1}\). A free extra leaf stripe or a free BL stripe with left column shuffle dropped adds \(1/(1-z)\). The coincident xy case retains only two top cells and a separate leaf of disjoint row/column incidence, giving \(K'\). The table gives the claimed Euler signed sum.

\(\rho=(5-\sqrt{17})/4\) is the dominant singularity. As for the previous signing, \(Z/A\to 2/(1+\rho)\) and the rational terms are analytic at and through the radius. Thus the exact distinct-to-marked asymptotic ratio in coefficients is \((1-3\rho+\rho^2)/(1+\rho)\), with growth \((5+\sqrt{17})/2\).

## Checks and references

Direct fixed-y feasibility and overlap replay through n=9 agrees. The separate BigInt checker recalculates all mover templates and every marked ledger, comparing with its independent algebraic power series through degree 12 (including 328140 full 3-cubes at n=12). Literature context: [Bevan's PP25 slides](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=34) and thesis treat algebraic *marked* unicyclic series, while [Alshammari–Bevan](https://arxiv.org/abs/2408.00607) studies distinct asymptotic enumeration. No general unicyclic theorem or historical priority assertion.
