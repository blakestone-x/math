# Exact enumeration of Bevan's checkerboard class C9

The grid in picture order is
\[
M=\begin{pmatrix}+&-\\-&+\end{pmatrix}.
\]
A size-\(n\) permutation is griddable if cuts \((x,y)\in\{0,\ldots,n\}^2\) make the indicated cells increase or decrease; positions at most \(x\) are left and values at most \(y\) bottom. Cells may be empty.

**Theorem.** If \(N_n\) counts distinct griddable permutations, then
\[
\sum_{n\ge0}N_nz^n=\frac{1-2z}{\sqrt{1-4z}}+z-\frac{2z^3}{(1-z)^3}.
\]
The griddable permutations with more than one component of legal cuts have exactly two components, and are precisely \(\delta_a\oplus\iota_b\oplus\delta_c\), \(a,b,c\ge1\), and their position reversals. Here \(\delta_j\) and \(\iota_j\) are decreasing and increasing blocks of length \(j\), and in a direct sum every value of a preceding block is lower than every value of a following block.

## Cut characteristic and the marked series

The legal cuts form the vertices of a complex with nearest-neighbor edges and a square for each four legal unit corners. Within the left column, an ascent ending at value v requires y<v, and a descent ending at v requires y≥v. Within the right column, an ascent starting at u requires y≥u, and a descent starting at u requires y<u. Thus the vertical fibers are integer intervals. In vertices minus edges plus squares each nonempty fiber contributes one, and each nonempty overlap of adjacent fibers subtracts one. This gives the number of components.

Let A be the series of all marked plots. Given the four cell sizes, the value word in each row and position word in each column may be chosen independently, since within each cell the ordering is prescribed by its sign. Thus the marked count is independent of the signs, and the [four-cell binomial evaluation for C2](../bevan-c2-exact-enumeration-3721/theorem.md#3-evaluation-by-word-interleavings) gives \(A=[(1-2z)\sqrt{1-4z}]^{-1}\).

A horizontal edge moves one point across the position divider. In the top row it must be the maximum top value: last in increasing TL and first in decreasing TR. In the bottom row it must be the minimum bottom value: last in decreasing BL and first in increasing BR. Arbitrary marked plots uniquely extend by the appropriate extreme insertion at the position divider, giving 2zA. Transposition preserves the signing, so the vertical count is the same.

In a square with one common mover, the point is last and lowest in TL, first and lowest in TR, last and highest in BL, and first and highest in BR. Each of these placements is incompatible with another point in the respective cell. Thus the original plot is empty after deletion, yielding z. For distinct movers P in position and Q in value, there are four choices of the fixed row of P and fixed column of Q. Each pair shares a cell in exactly one corner:
- P top, Q right: P is before and above Q in TR.
- P top, Q left: P is after and above Q in TL.
- P bottom, Q right: P is before and below Q in BR.
- P bottom, Q left: P is after and below Q in BL.

Every one is compatible with the cell sign. Relative to all other points the insertion follows the two edge rules, which are unrestricted extreme insertions at the dividers; these cases specify the unique order even when the two insertion ranks or positions in the reduced plot coincide. Each of the four choices extends any marked plot. Thus the distinct-mover series is \(4z^2 A\) and the total marked characteristic is \((1-2z)^2A+z\).

## When the cut set is disconnected

For a break, take the last feasible position cut of a component and move the first right point, of value p, across it. The next fiber is either disjoint and nonempty, or empty with an eventual feasible cut. The constraints not involving p only relax on the right. At the old cut the right insertion conditions on p are y≥p if it has any greater follower and y<p if it has any smaller follower; hence it cannot have both. On the new left, its insertion conditions are y<p if it has any smaller predecessor and y≥p if it has any greater predecessor; hence it cannot have both if there is ever a feasible new or later cut. If one insertion is unrestricted or both impose the same inequality, the pairwise interval intersection property gives a common threshold when both neighboring cuts are feasible. If the next cut were empty in this case, feasibility of a later cut implies the left interval with p is nonempty, and the old threshold already fits its newly added p condition unless the old insertion is unrestricted. The latter would mean p has no followers, so no later cut can repair an empty next cut. Similarly p with no predecessors adds no left restriction. Therefore a break requires opposing conditions.

Reversing positions preserves the signing (it swaps columns and flips the signs), and interchanges the two opposite cases. It suffices to handle every predecessor below p and every follower above p, each nonempty. The old threshold is at least p, so the prefix of predecessors A is decreasing. At any later feasible cut the threshold is below p, so all points from p onward are top: the newly moved block B must increase and the remaining suffix C must decrease.

In the old right suffix beginning with p, let q be the last starting point of an adjacent ascent. It exists because p and its first follower ascend. A repair must move at least as far as q, since before that point this adjacent ascent remains in the decreasing TR. The block from p through q is increasing by restriction from any repair; the rest decreases by the choice of q. Immediately after q, y=p−1 thus works, so this is the first repair. Its remaining suffix C is nonempty. The adjacency from q to the first point of C is an ascent, so the old witness was at least q. Any point of C below q would have been bottom at the old witness and would follow the bottom point q as a descent in BR. This proves A<B<C in value, with the declared monotonicities.

Conversely, for \(\delta_a\oplus\iota_b\oplus\delta_c\) with positive sizes, at x=a and x=a−1 the threshold max B works. For earlier cuts, at least two decreasing A points remain right before B; the greater of those A points simultaneously gives an ascent into B and a descent within A, requiring both y≥that value and y below it. Once p moves the left ascent into p imposes y<p. Until all of B moves an ascent from a remaining B point to C then violates decreasing TR. At x=a+b and x=a+b+1 the threshold p−1 works. Every later cut has a decreasing C pair in TL and is impossible. Thus the two pairs of feasible fibers are each connected. When b≥2 they are separated by skipped cuts. When b=1 the end and start fibers are adjacent but disjoint: the old one enforces y≥p from the ascent into C, while the new one enforces y<p from the ascent into p.

The maximal initial and terminal decreasing runs determine a,c, and the leftover size determines b. The forward and reversed families are disjoint (their first and last values have opposite relative order). Thus the total extra component count has series \(2z^3/(1-z)^3\). Its adjacent-break part is \(2z^3/(1-z)^2\) and its skipped-gap part is \(2z^4/(1-z)^3\). Subtraction gives the theorem.

## Source and scope

The signed picture exactly matches \(C_9\) in [Bevan's 2025 Permutation Patterns slides, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). The theorem supplies the exact generating function marked unknown there. It does not prove the conjectured basis, or a general result for all unicyclic grids. For related cut-interval methods see the [double-chevron Lean development](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean) and the [C2 proof](../bevan-c2-exact-enumeration-3721/theorem.md). This is an internally audited mathematical proof, not external peer review or Lean formalization.
