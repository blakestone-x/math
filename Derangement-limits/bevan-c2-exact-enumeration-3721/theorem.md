# Exact enumeration of Bevan's four-cell class C2

Write the grid in picture order:
\[
M=\begin{pmatrix}-&-\\+&-\end{pmatrix}.
\]
The bottom-left cell must increase, and the other three must decrease. A gridding of a permutation \(p\) of \([n]\) consists of integer cuts \((x,y)\in\{0,\ldots,n\}^2\): positions at most \(x\) are left and values at most \(y\) are bottom. Empty cells and extreme cuts are allowed.

**Theorem.** The number \(N_n\) of distinct permutations of size \(n\) admitting an \(M\)-gridding is
\[
N_n=\binom{2n}{n}-3^n+F_{2n+1}\qquad(n\ge0),
\]
where \(F_0=0,F_1=1\). Equivalently their ordinary generating function is
\[
N(z)=(1-4z)^{-1/2}-(1-3z)^{-1}
        +\frac{1-z}{1-3z+z^2}.
\]

## 1. One Euler count per permutation

For a fixed permutation, make a complex with vertices the legal cuts, edges between unit horizontal or vertical neighbors, and unit squares with all four corners legal. At fixed \(x\), a pair at positions in increasing order contributes the following conditions:
- Left ascent \(u<v\): \(y\ge u\).
- Left descent \(u>v\): \(y<u\).
- Right ascent \(u<v\): \(u\le y<v\).
- Right descent: no condition.

Pairs across the position cut impose no condition. Thus the \(y\)-fiber is an integer interval, possibly empty.

For adjacent \(x\)'s remove the crossing point of value \(p\). The unchanged pairs impose one interval. Reinsertion on the right as first point adds an interval containing \(p\): only right ascents from \(p\) matter. Reinsertion on the left as last point also adds an interval containing \(p\): a preceding value \(v<p\) requires \(y\ge v\), and one with \(v>p\) requires \(y<v\). If both fibers are nonempty, these three intervals intersect pairwise, and hence jointly.

There are no skipped nonempty fibers. Indeed, write the position blocks as \(A\mid B_1\mid B_2\mid C\), with feasible cuts after \(A\) and \(AB_1B_2\) witnessed at \(y_1,y_2\). At the middle cut the left-only interval is nonempty by \(y_2\), and the right-only interval by \(y_1\). If disjoint, there are two ways:
1. A left ascent starts at \(u\) and a right ascent ends at \(v\le u\). The right ascent cannot be wholly in \(C\), since \(y_2\ge u\) would put it entirely in the decreasing bottom-right cell. Its first value lies in \(B_2\) and is less than \(v\le u\). This gives a bottom-left descent with \(u\) at \(y_2\), a contradiction.
2. A left descent starts at \(u\le v\) and a right ascent starts at \(v\). The left descent cannot be wholly in \(A\) because \(y_1\ge v\). Its later value \(w<u\) is in \(B_1\). Then \(w<v\) gives a bottom-right ascent with \(v\) at \(y_1\), a contradiction.

Bounds imposed just by \(0\le y\le n\) cannot separate two nonempty intervals, so these cases suffice. Each nonempty fiber contributes one vertex minus vertical-edge count in total. The overlap of each pair of adjacent nonempty fibers contributes one horizontal-edge minus square count in total, since its consecutive points index the horizontal edges and its consecutive pairs index the squares. Subtraction therefore gives \(V-H-L+Q=1\) for a nonempty cut complex, and zero for an empty one.

## 2. The four marked-plot series

Let \(A(z)\) count all marked plots, \(R(z)\) those whose top row in **increasing value** order has right letters before all left letters, \(T(z)\) those with top-right cell empty, and \(S(z)\) the plots satisfying the restriction of \(R\) together with all right-column top letters before all right-column bottom letters in **position** order. A plot includes its two cuts.

**Horizontal edges.** One point crosses the position divider. If it is bottom, being last in the increasing bottom-left cell and first in the decreasing bottom-right cell forces it to be the highest bottom value. Delete it to get an arbitrary marked plot; insert at the position cut and just below the value divider to invert. If it is top, it must be lower than all top-left values and higher than all top-right values. The reduced plot is precisely of type \(R\); the insertion rank separating those two blocks is unique, including empty-block cases. Thus horizontal edges contribute \(z(A+R)\). Inversion of the permutation transposes the grid, preserves the signing and exchanges the two cut coordinates, so vertical edges give the same series.

**Unit squares.** Write \(P\) for the point crossing the position divider and \(Q\) for the point crossing the value divider. If they coincide, their common point in the top-right cell must be simultaneously first in position and lowest in value. That cell must be empty after deletion. Conversely, from any \(T\)-plot, insertion at the two dividers is unique; in the three other cells the new point is always at the correct extremity. Thus the one-point contribution is \(zT\).

If \(P\ne Q\), then \(P\) lies in the top row. Otherwise on the upper horizontal edge \(Q\) would be bottom and have a larger value than \(P\), which contradicts the bottom-edge rule. By inversion \(Q\) lies in the right column. After deletion, the conditions from moving \(P\) require the top-row restriction of \(R\); those from moving \(Q\) impose the transposed restriction on the right column. Conversely, in an \(S\)-plot put \(P\) at the position divider and at the rank between the old top-right and top-left blocks. Put \(Q\) at the value divider and at the position between the old right-top and right-bottom blocks. These are unique gaps in their respective rows or columns. In the new order \(P\) is left of and higher than \(Q\); thus if both are in the top-right cell their mutual comparison is decreasing. All comparisons with old points follow from the two gap conditions. The four choices of cuts around the two points give the required unit square. Hence the two-point contribution is \(z^2 S\).

The Euler count now gives
\[
N=(1-2z)A-2zR+zT+z^2 S.
\]

## 3. Evaluation by word interleavings

Let \(a,b,c,d\) denote cell sizes in bottom-left, bottom-right, top-left, top-right order. Each row determines a word in column labels ordered by value and each column a word in row labels ordered by position. With cell sizes fixed the words can be chosen independently: match their occurrences within each cell in the order specified by its sign. Thus the marked weight is
\[
\binom{a+b}{a}\binom{a+c}{a}
\binom{b+d}{b}\binom{c+d}{c}.
\]
For \(T\), set \(d=0\); sum \(b,c\) first, using \(\sum_{k\ge0}\binom{a+k}{a}z^k=(1-z)^{-a-1}\), giving \(T=1/(1-3z+z^2)\). For \(S\), remove the two factors involving \(d\), which is free, giving \(S=T/(1-z)\). For \(R\), remove only the factor \(\binom{c+d}{c}\). Summing \(d\), then \(b,c\), gives a contribution \(z^a(1-z)^{-1}(1-2z)^{-a-1}\) for fixed \(a\), so \(R=1/[(1-z)(1-3z)]\).

For \(A\), split the \(d\)-cell into two terminal populations. In a five-edge path with consecutive weights \(s,z,z,z,t\), the interleaving weight for populations \(k_1,\ldots,k_5\) is \(\prod_{i=1}^4\binom{k_i+k_{i+1}}{k_i}\). Sum \(k_1,k_5\) first, then \(k_2,k_4\), then \(k_3\). This gives the reciprocal of
\[
(1-s-z)(1-t-z)-z(1-s)(1-t)
=1-3z+z^2+(-1+2z)(s+t)+(1-z)st.
\]
Indeed the first two sums give \((1-s)^{-k_2-1}(1-t)^{-k_4-1}\); with the adjacent factors involving \(k_3\), the next two sums give \((1-s)^{k_3}(1-t)^{k_3}/[(1-s-z)(1-t-z)]^{k_3+1}\). The final sum is geometric. Impose equality \(k_1=k_5=d\) and weight them together by \(z^d\): take the constant term in \(w\) after \(s=w\sqrt z,\ t=w^{-1}\sqrt z\). This yields exactly the four binomial word factors above. The denominator becomes \((1-2z)[1-\sqrt z(w+w^{-1})]\); taking the constant term gives \(A=[(1-2z)\sqrt{1-4z}]^{-1}\) by the central-binomial series. These operations are degreewise finite in \(\sqrt z\).

Substitution yields \(N=(1-4z)^{-1/2}-2z/[(1-z)(1-3z)]+z/[(1-z)(1-3z+z^2)]\), which equals the displayed answer. The odd Fibonacci subsequence has initial terms \(1,2\) and recurrence \(u_n=3u_{n-1}-u_{n-2}\), from the Fibonacci recurrence. Its series is \((1-z)/(1-3z+z^2)\), proving the coefficient formula, including \(N_0=1\).

## Sources and scope

The signing matches the picture of \(C_2\) in [David Bevan's 2025 Permutation Patterns slides, PDF page 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27), where the generating function is marked unknown. The split-edge technique is that of [Bevan, *On the Growth of Permutation Classes*, Theorems 4.3 and 4.5](https://oro.open.ac.uk/43875/1/PhDThesis.pdf#page=55). For closely related interval/overlap counting in the different double-chevron signing \(C_3\), see the [open-math-agents Lean development for A163824](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean). The result here is the exact enumeration for \(C_2\), not its basis conjecture, a general theorem for all unicyclic grids, a formal proof for \(C_2\), or an external endorsement.
