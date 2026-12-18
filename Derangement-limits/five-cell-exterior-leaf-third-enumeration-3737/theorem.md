# Third inequivalent exterior-leaf grid, and a joint y-gluing criterion

Let \(M\) have top row \((-,+,0)\) and bottom row \((+,+,-)\). Define
\[
\begin{gathered}
D=\sqrt{(1-2z)(1-3z)(1-5z+2z^2)},\qquad A=1/D,\qquad
Z=\frac{2(1-2z)}{D((1+z)(1-2z)+D)},\\
R_B=\frac1{(1-2z)(1-4z+2z^2)},\quad
Y=\frac1{1-5z+5z^2},\quad
W=\frac1{(1-z)(1-2z)(1-3z)},\quad
K''=\frac1{(1-z)(1-3z)}.
\end{gathered}
\]
The exact ordinary GF for distinct permutations is
\[
 N=(1-2z)(A-zZ)-z(1-z)R_B-zY+z^2W+zK''.
\]
Coefficients at n=0,...,12: 1,1,2,6,24,114,580,2982,15131,75266,367066,1759309,8310877. At n=5 this count is different from 113 and 116 for the other two exterior-leaf classes, so the three are not related by the usual permutation plot symmetries (which preserve counts).

## One y-gluing argument for both top (−,+,0) exterior-leaf cases

Write cuts \(x,w,y\) as in the earlier exterior theorem (x first positional cut, w second, y value). In both matrices with top \((-,+,0)\), middle bottom positive, leaf negative, let \(R_y\) be max of last top position and starting positions of bottom ascents. At fixed x,y the feasible w are an interval starting at \(\max(x,R_y)\), if that smallest w works. The feasible x form intersection \(T_y\cap B_y\): top ascents require x less than their end position; top descents require x at least their start. For bottom pairs, descents ending in prefix \(R_y\) require x at least their start (middle bottom increases). Prefix bottom constraints require x less than the end of every bottom ascent if BL is negative, or of every bottom descent if BL is positive. Consecutive x-fibers overlap at the larger minimum w since, when it increases, the earlier x cut admits the middle singleton. Thus each nonempty fixed y slice has Euler 1.

As y rises by one, let p denote the newly bottom point and j its position. The bottom set in prefix \(R_y\) is nested: R can fall only if the newly bottom p was the last top at old R, and then R falls at most one because the position immediately before p is either a top point or gives a bottom ascent to p. The bound R cannot increase: any newly added bottom ascent ends at p and therefore starts before its position j, which was no later than the old last top. Hence the bottom cutoff interval shrinks and top cutoff interval expands. Any newly imposed lower bottom bound has x≥j: an old descent cannot newly enter prefix R and a newly added descent starts at p (largest new bottom). A newly imposed upper x<s comes from an ascent ending at p (\(s=j\), negative BL) or a descent starting at p (\(s>j\), positive BL). Suppose y feasible and \(B_{y+1}\) individually nonempty. If old \(T_y\) is disjoint from it due to upper \(x<v\) from top ascent and new lower \(r\ge v\), then \(v\le j\) and actually \(v<j\) because old p is smallest top and cannot be the larger ascent endpoint. The old top descent from position v to p mandates \(x\ge v\) as well, contradiction to old T feasibility. If disjoint due to old top lower x≥u and new upper x<s≤u, then \(u\ge j\) and actually \(u>j\) because old p is smallest top and cannot start a descent. The old top ascent from p to position u mandates \(x<u\), contradiction. Thus a common x exists. Feasible y are consecutive because B shrinks and the induction from any feasible y continues until B itself is empty. At each common x the common w minimum is \(\max(x,R_y,R_{y+1})\). If R is unchanged the minima agree. If it falls, applying the old minimum adds at most p to the end of the new middle, where its largest bottom value fits. Common w fibers again overlap for adjacent x. Hence the Euler characteristic is one per griddable permutation, by slicing across y. Same proof gives the previous stripe case BL negative.

## Cube ledger

Conventions as in the first exterior-leaf note. X,Z,Y are the two positional and one value divider tokens; XP,ZQ,YR attach the responsible mover directly after its divider. P and Q are positional movers; R means distinct y-mover and YP in the coincident xy case uses P as y-mover. Refined strip indices start at 0. Empty rows (no legal template) not listed.

| Moving cuts | x blocks | y blocks | survivor rectangles | term |
|---|---|---|---|---|
| None | X\|Z | Y | 00,01,10,11,20 | A |
| x | XP\|Z | Y\|P | 00,02,10,12,20 | zA |
| x | XP\|Z | P\|Y | 00,02,11,12,20,21 | zR_B |
| w | X\|ZQ | Q\|Y | 00,01,02,10,12,20 | zZ |
| x,w | XP\|ZQ | P\|Q\|Y | 00,03,11,13,20,21 | z²R_B |
| x,w | XP\|ZQ | Q\|Y\|P | 00,01,03,10,13,20 | z²Z |
| y | R\|X\|Z | YR | 00,01,20,21,30 | zA |
| y | X\|R\|Z | YR | 00,01,10,21,30 | zY |
| x,y | XP\|R\|Z | P\|YR | 00,02,11,22,30,31 | z²W |
| x,y | XP\|Z | YP | 00,01,11,20 | zK'' |
| w,y | R\|X\|ZQ | Q\|YR | 00,01,02,20,22,30 | z²Z |

No xyz cube. To reproduce, permute the mover blocks as in the first exterior ledger, check signs and blanks at every cube corner, and delete survivor rectangles incompatible with any colocated mover. Fine strip words shuffle only their base opposite-axis labels; rank order pairs the same-label letters inside each original cell. All allowed tables here split a cell along at most one axis; no extra fine-diagonal restrictions. A is the unrestricted marked series; \(R_B\) is its split-leaf constrained bottom word and Z its split-left-bottom constrained word, with exactly the same multinomial definitions and evaluated formulas as in the [first exterior-leaf theorem](https://github.com/blakestone-x/math/blob/b53b29f425bac12249df1e95dbd013e4edc3ecd6/Derangement-limits/five-cell-exterior-leaf-exact-enumeration-3734/theorem.md). \(Y\) is the marked word series dropping one full-column factor: sum free BL and leaf components in the bottom word, free TL in the top word, then the remaining middle-column binomial, yielding \(1/(1-5z+5z²)\) as in the [stripe theorem](https://github.com/blakestone-x/math/blob/1c5f11268876c157a2b81e9ee6d1c85359d36b06/Derangement-limits/five-cell-striped-exterior-leaf-enumeration-3736/theorem.md). \(W\) is \(R_B\) dropping the middle-column shuffle. Explicitly, after summing the two leaf fractions put \(q=z/(1-z)\), then sum the free bottom-middle count b (factor \(1/(1-q)\)), and sum a,e independently from the two remaining factors \(\binom{a+d}{a}\binom{d+e}{d}\). This gives
\[
(1-z)^{-2}(1-q)^{-1}
\sum_{d\ge0}\frac{z^d}{(1-q)^{d+1}(1-z)^{d+1}}
=\frac1{(1-z)(1-2z)(1-3z)}.
\]
\(K''\) is the four-edge path with bottom-middle absent, whose weighted matching denominator is \(1-4z+3z^2\). The signed cube ledger simplifies to the displayed N.

The same unique dominant root \(\rho=(5-\sqrt{17})/4\) gives exact leading distinct-to-marked coefficient ratio \((1-2\rho)(1-\rho)/(1+\rho)\), since \(Z/A\to2/(1+\rho)\) and rational contributions have larger radii. The dependency-free BigInt checker generates each cube and its survivor multinomial series separately, and agrees with the eight closed-form ledgers through degree 12. Primary context: [Bevan’s marked unicyclic classification discussion](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=34) and [Alshammari–Bevan](https://arxiv.org/abs/2408.00607) on distinct asymptotic enumeration. This exact theorem is for the displayed signing, not a claim of a complete 2×3 classification or historical priority.
