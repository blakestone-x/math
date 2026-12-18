# Exact enumeration of Bevan's four-cell class C1

Write the grid in picture order:
\[
M=\begin{pmatrix}-&-\\-&+\end{pmatrix}.
\]
A permutation of \([n]\) belongs to the class if integer cuts \((x,y)\in\{0,\ldots,n\}^2\) make the bottom-right cell increasing and the other three decreasing. Positions at most \(x\) are left, and values at most \(y\) are bottom. Empty cells are allowed.

**Theorem.** The ordinary generating function for the number of distinct permutations is
\[
N(z)=\frac{(1-z)^2}{(1-2z)\sqrt{1-4z}}
-\frac{2z}{1-3z}+\frac{2z}{1-2z}
-\frac{z}{1-3z+z^2}-\frac{z^4}{(1-z)^5}.
\]
The legal cuts of a griddable permutation have at most two components in the graph of unit cut moves. The two kinds of disconnected cut sets are exactly the adjacent break and the skipped gap described below.

## Cut-complex characteristic

Make vertices of the legal cuts, edges of their neighboring horizontal or vertical pairs, and unit squares of every four legal corners. For fixed \(x\), a left ascent \(a<b\) imposes \(a\le y<b\); a left descent imposes no restriction. A right ascent \(a<b\) imposes \(y\ge a\); a right descent \(a>b\) imposes \(y<a\). Thus each vertical fiber is an integer interval. In \(V-H-L+Q\), where \(H,L\) denote the edge counts and \(Q\) the square count, each nonempty fiber adds one and each nonempty adjacent overlap subtracts one. This is exactly the number of components, including zero for the empty cut set.

## The total marked characteristic

Write \(A\) for the series of all marked plots, and \(R\) for the series when one specified row or column word has all letters of one cell before all letters of the other. With counts \(a,b,c,d\) in bottom-left, bottom-right, top-left, top-right order, every row word (in value order) and column word (in position order) can be chosen independently and the sign in each cell specifies the matching. Thus each unconstrained word gives one binomial factor and the marked weight is
\[
\binom{a+b}{a}\binom{a+c}{a}\binom{b+d}{b}\binom{c+d}{c}.
\]
The factors are sign independent, so the [direct evaluations in the C2 proof](../bevan-c2-exact-enumeration-3721/theorem.md#3-evaluation-by-word-interleavings) give
\(A=[(1-2z)\sqrt{1-4z}]^{-1}\) and \(R=[(1-z)(1-3z)]^{-1}\). The series for an L of three cells is \(T=(1-3z+z^2)^{-1}\), by the same binomial sum.

A position-cut edge moves a single point \(P\). If it is bottom, it must be the lowest bottom value (last of decreasing BL and first of increasing BR); deleting \(P\) leaves any marked plot. If top, it must be lower than TL and higher than TR; deletion leaves the corresponding sorted row word. In both cases the rank and position are uniquely prescribed when putting it back. A value-cut edge moves \(Q\). If right, it is rightmost in the entire right column: it must be last of increasing BR as its highest value, and last of decreasing TR as its lowest. If left, it must be after all TL points and before all BL points. Thus each direction contributes \(z(A+R)\), with the second restriction in the value-edge case applied to a column instead of a row.

If the two movers in a square coincide, the other points of TR, BL and BR must be absent. In TR the mover is first in position and lowest in value, in BL it is last and highest, and in BR it is first and highest, all incompatible with another point of the specified sign. In TL it is last and lowest, consistent. Therefore the coincident-mover series is \(z/(1-z)\). For distinct movers, the following table lists the possibilities:
 
| Location of \(P\) by row | Location of \(Q\) by column | Reduced marked plot |
|---|---|---|
| top | right | sorted top row |
| bottom | left | sorted left column |
| bottom | right | unrestricted |
| top | left | impossible |

Indeed, the last case puts them both in TL in one corner with \(Q\) before and below \(P\), contrary to its decreasing sign. In the first case \(P\) is before and above \(Q\) in their shared TR corner; in the second \(P\) is after and below \(Q\) in BL; in the third \(P\) is before and below \(Q\) in BR. These are the only comparisons between the two movers in a common cell. Relative to all other points the two gaps for each insertion are the gaps from the two edge rules. If their gaps coincide in the order of the surviving points, the specified order of \(P,Q\) uniquely breaks the tie. Thus these rules truly invert simultaneous deletion. Therefore the square series is \(z/(1-z)+z^2(A+2R)\), and the total characteristic is
\[
\chi=A-2z(A+R)+\frac z{1-z}+z^2(A+2R)
=(1-z)^2A-\frac{2z}{1-3z}+\frac z{1-z}.
\]

## Adjacent breaks (downward)

Move current first-right point p across the x-divider. Unchanged constraints give an interval. The old reinsertion interval contains p−1 unless a later point is greater than p (then it requires y≥p); if a later lesser point also existed, the old mark would be impossible. The new reinsertion interval contains p−1, unless there are no earlier lower points, in which case it is unrestricted. Conditional on both fibers being nonempty, the interval Helly property gives overlap except when there is an earlier smaller point and at least one later greater point (with no later lesser point). In that exceptional case the two fibers have opposite requirements y≥p and y≤p−1; the later suffix is all above p and, at the new cut, lies in the decreasing TR cell, so is decreasing. Hence there is at most one such adjacent break: no later nonfinal point can have all followers greater.

The two same-plot marks at y=p before and y=p−1 after are legal: their common unchanged interval spans both endpoints. Deleting p in the first mark gives an L-shaped marked template with BR empty and BL and TR nonempty. Conversely any such L mark inserts p as the highest bottom point and first right point, creating the adjacent break, hence recovers the L mark uniquely. Thus the exact number of downward adjacent breaks has GF
\[
 D(z)=z \left(\frac1{1-3z+z^2}-\frac2{1-2z}+\frac1{1-z}\right).
\]
Here the full L template GF follows from its weighted path; excluding either BL or TR gives a two-cell skinny grid, excluding both leaves one decreasing cell.

## Skipped indices (upward): necessity

Suppose cut x is feasible, x+1 infeasible, and a later cut is feasible. Put p=π(x+1), A=the prefix before p, and choose a legal old threshold y0. At the first step, right constraints only relax, so infeasibility must arise from a strengthened left bound. First, a new upper bound p−1 could be lower than the new right lower bound. Then the old threshold y0≥p. If p had a smaller follower old right would require y0<p, impossible. Every follower therefore exceeds p; moreover there is a follower (otherwise new right lower is zero and cannot exceed p−1). Any later repair would move the immediate follower too, giving a left ascent beginning at p and hence permanent lower bound p contradicting the permanent upper p−1. Thus an upper-bound loss cannot be repaired.

There must instead be a new left lower bound u=max{v∈A:v<p} that is above the new right upper bound. Since the new right interval is individually nonempty (a later feasible cut and the old feasible cut ensure left and right individually feasible at all intervening cuts), the upper bound comes from an unchanged right descent r>s with r≤u; r<u since u lies in A. The old right implies y0<r<u<p. Since there is a later point r smaller than p, old right implies p has no larger follower, so p is the suffix maximum.

At any later feasible cut the threshold y is at least u. To repair the descent r>s, r must have moved to the left (otherwise both remain bottom-right). A value of A at most y0 would form a new BL ascent with r; therefore A is entirely above y0 and decreasing in its old TL cell, and nonempty. Put a=min A and b=p. Since a≤u, the decreasing repaired BL also forces a>r. Every suffix value strictly between a and b is above r in the old decreasing right-top word, so it precedes r and must have moved. Any such value at most u would create a late BL ascent from a and is impossible. Hence A contains all values greater than b and the first s consecutive values above a below b (up to u), with no others; the remaining t middle values are in the suffix.

One may use threshold exactly u at a repaired cut. The new left lower bound is u and cannot grow after moving p: any old prefix value higher than u exceeds b and thus begins no ascent into the old suffix; any ascent wholly in that suffix begins at most y0 by the old right constraints. Left upper remains ≥u at a known repaired cut. Right lower is at most y0, while right upper is ≥u there. In the low suffix (values below a), let r* be the last left endpoint, in positions, of a descent of two such values. Such a point exists by r>s. It is above y0 because both low endpoints were in old right. All middle suffix values precede r≤r* in old top-decreasing order. The first repair is just after r*: any earlier position leaves that descent in BR since the threshold is ≥u; just after r* the right suffix consists only of low values in increasing order and accepts u, and the left accepts u by restriction from a known repaired cut. Any old bottom point at most y0 before r* would form an invalid BL ascent with r* there. Consequently all moved low values R belong to the old top and decrease; all unmoved low values S increase. S is nonempty since r* was an actual descent left endpoint. Any old top point in S is above y0, and R exceeds it by old top decreasing order; R also exceeds every old bottom point in S by threshold. Thus every R value exceeds every S value.

Altogether every skipped gap yields the canonical consecutive shape:
- A: decreasing list of all r values above b, the lowest s of the middle values strictly between a and b, and a itself;
- then b, then the remaining t middle values in decreasing order;
- then the largest |R| low values (<a) in decreasing order, then the smallest |S| low values in increasing order, where |R|,|S|≥1. In particular a=|R|+|S|+1 and b=a+s+t+1.

## Skipped indices (upward): sufficiency and uniqueness

For this shape, at the cut before b use y=|S|; the right top b, middle tail, R decreases and the right bottom S increases. At any earlier cut the right has an ascent from an A value at least a to b, plus a descent from R to S whose high point is below a, so is impossible. Once b is moved, the left permanently requires y≥u=max(A<b)≥a. Until all R has been moved, there remains a descent from R to S with both values below a, impossible. The cut after R is legal at y=u, because left top is A's values above b, then b and the middle tail; left bottom is A's remaining values then R; and right S increases. The cut after moving just the first S point remains legal at this y. Moving any further S point creates a left ascent whose upper endpoint is below a, permanently contradicting y≥u. Thus exactly two components occur, the same gap is unique, no adjacent break coexists, and the parameters (including u from the canonical old prefix) are intrinsically determined. The count is the number of weak compositions r+s+t+(|R|−1)+(|S|−1)=n−4, yielding
\[
 U(z)=\frac{z^4}{(1-z)^5}.
\]

## Combine the counts

Each griddable permutation contributes one plus the number of its breaks or gaps. These two families are disjoint, and each member has exactly one defect, by the arguments above. Consequently \(N=\chi-D-U\), which simplifies to the stated formula. The empty permutation gives \(N_0=1\). An independent exact replay checks both types of defect separately, not only their sum.

## Source and scope

The signing is exactly the second row, \(C_1\), of [Bevan's 2025 slide on four-cell exact enumeration, PDF page 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27), where the generating function is marked as unknown. This proves that exact count. It does not establish the separate conjecture about the basis of \(C_1\), or solve general unicyclic enumeration. For antecedents on cut interval counting see the [double-chevron Lean proof](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean) and this project's [C2 proof](../bevan-c2-exact-enumeration-3721/theorem.md). This paper proof is not a formal Lean verification or externally reviewed.
