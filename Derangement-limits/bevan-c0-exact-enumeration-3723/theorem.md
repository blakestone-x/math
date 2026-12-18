# Exact enumeration of Bevan's all-decreasing four-cell class C0

Let \(N_n\) be the number of distinct permutations of size \(n\) whose plot admits a position cut \(x\) and value cut \(y\) such that all four cells decrease. Positions at most \(x\) are left, values at most \(y\) are bottom, and \(0\le x,y\le n\). Empty cells are allowed.

**Theorem.** The ordinary generating function is
\[
\sum_{n\ge0}N_n z^n
=\frac{1-z}{(1-2z)\sqrt{1-4z}}
-\frac{4z}{(1-z)(1-3z)}
+\frac{2z}{(1-z)(1-3z+z^2)}
-\frac{z^4}{(1-z)^4(1-2z)^2}
-\frac{z^5}{(1-z)^7}.
\]

## Legal-cut characteristic

Make one vertex for each legal cut, edges for horizontally or vertically neighboring legal cuts, and a unit square when all four corners are legal. A pair on the same side of x that ascends from value a to value b requires a≤y<b. Descents give no restrictions. Thus every vertical fiber is an integer interval (or empty). The count of vertices minus edges plus squares equals the number of connected components: each nonempty fiber contributes one and each consecutive pair with nonempty overlap subtracts one. Accordingly the desired distinct count is the sum of those characteristics minus the number of breaks between consecutive components, over all permutations. Such a break is either between adjacent disjoint fibers or across one or more skipped position cuts. The number of components is not uniformly bounded: for n≥3, the permutation 1,(n−1),(n−2),…,2,n has singleton fibers with y=n−x exactly for x=1,…,n−1. The left and right ascents to the two end extremes enforce these equalities.

## Marked edges and squares

Let A be the series of all marked plots, R the series when any one specified row or column word is required to consist of two successive single-letter blocks in a specified order, T the series of ordinary marks with one specified cell empty, and S the series when one row word and one column word are each required to be separated as in R. The row word is read in increasing value, the column word in increasing position. These count four independent binomial word factors, dropping one for each prescribed order. Using a,b,c,d in bottom-left, bottom-right, top-left, top-right order to get \(\binom{a+b}{a}\binom{a+c}{a}\binom{b+d}{b}\binom{c+d}{c}\). The [direct binomial sums used for C2](../bevan-c2-exact-enumeration-3721/theorem.md#3-evaluation-by-word-interleavings) are independent of signs and give \(A=[(1-2z)\sqrt{1-4z}]^{-1}\), \(R=[(1-z)(1-3z)]^{-1}\), \(T=(1-3z+z^2)^{-1}\), and \(S=T/(1-z)\).

For a horizontal edge, its mover must be lowest within its row on the left and highest in its row on the right. After deleting it, the chosen row has all its right points earlier than all its left points in the value word, leaving R for each choice of row. Its insertion in the separating value gap at the position cut is unique. So horizontal edges contribute 2zR, and permutation inversion gives the vertical count.

For a square whose two movers coincide, the common point is leftmost and lowest when in TR, rightmost and highest when in BL. Both these cells must contain no other points. In TL it is last and lowest; in BR first and highest. Conversely these conditions permit insertion at the two dividers, so the coincident series is \(z/(1-z)^2\); the other two cells have arbitrary sizes.

For distinct movers P (position cut) and Q (value cut), P can be top and Q right, or P bottom and Q left. In the first case P is before and above Q when they share TR; in the second P is after and below Q in BL. Either other combination would create an ascent in the common cell TL or BR, and is impossible. In each allowed case, deleting the two points separates the value word of P's row and the position word of Q's column, as in S. The inverse inserts each at the position and value gaps from the edge rule; if both insertion gaps in either order coincide after deletion, the prescribed order between P and Q uniquely separates them. Their mutual comparison in the common cell is decreasing, and these rules verify all remaining comparisons against the old points. Thus distinct squares contribute \(2z^2 S\).

The total characteristic is \(\chi=A-4zR+z/(1-z)^2+2z^2 S\).

## Adjacent disjoint fibers

For one horizontal move across a point of value p, the unchanged pair constraints give an interval. Inserting p on the left as last point gives an interval containing p−1; it confines y to at most p−1 exactly if there is a lower predecessor. Inserting on the right as first point gives an interval containing p; it confines y to at least p exactly when there is a higher follower. If either restriction is missing, the two insertion intervals intersect and (when both marks are feasible) interval Helly gives a common legal y. If both restrictions are present, the fibers are disjoint; the unchanged interval spans p−1 and p and these are legal witnesses on the respective sides.

At y=p before the move, deleting p from its canonical position gives an unrestricted marked four-cell plot with BL and TR both nonempty. Conversely insert at the two cuts, first and highest in old BR and last and lowest in new TL. The two required cells guarantee both restrictions, so the insertion and its break are unique. Inclusion–exclusion over those two cells gives the break series \(D=z[A-2T+(1-z)^{-2}]\): omitting both leaves two independent decreasing cells. This counts break occurrences even when a permutation has many.

## 1. The canonical old and repaired cuts

Suppose x is feasible, x+1 infeasible, and some later cut feasible. Let A be the prefix at x, let p=π(x+1), and set y0 to the maximum feasible threshold at x. Moving p only relaxes right constraints. If there is a prior point below p, let u be the largest such value; new left bounds are then [u,p−1]. If there is no such prior point, the left remains unchanged and no loss occurs. The left interval at x+1 is itself nonempty by restriction from a later feasible cut. A new upper p−1 cannot conflict with the new right lower bound: if the latter were at least p it would come from an unchanged right ascent r<s with r>p, but the old right would then require y<r from p→r and y≥r from r→s. Consequently the new lower u conflicts with an unchanged right ascent r<v with v≤u. In particular old y0<v≤u<p and r≤y0. The future left lower is permanently u once p moves: any old prefix point above u is greater than p, while the entire old suffix is at most p because the old top (all points above y0) starts at p and decreases, and the old bottom is below y0. Any ascent internal to this old suffix starts at most y0. Hence no future ascent can raise the lower bound beyond u.

At any later feasible x, threshold u itself is legal: left lower exactly u and upper ≥u by feasibility; right lower ≤y0 from all old right ascents, while right upper ≥u by feasibility. The first such x is immediately after the last point r* in the former suffix that begins an ascent to a later point in the value region M=(y0,u]. All such starts lie in L=[1,y0] (since old top decreases), there is at least one, and the right interval first permits u just after r*. Left permits u there by restriction from a known repaired prefix. The suffix left over, C, therefore includes an M point and the moved block D begins with H-point p and ends with L-point r*, where H denotes values above u.

No skipped gap can occur after this one because such a loss would require a fresh rise of left lower, proved impossible after moving p. Nor can an adjacent break coexist. If an earlier adjacent break mover q lies in A, its left ascent upper q−1 persists to the repaired cut, forcing q>u and hence q>p. Its later greater follower must also belong to A (the old suffix is bounded above by p), so this ascent violates decreasing new TL at threshold u. If an adjacent break mover q belongs to the old suffix after x, then q≤u would violate the permanent left lower via its new upper q−1, whereas q>u cannot have a later greater follower since the old top decreases. Thus a skipped gap is unique and contributes exactly one excess component.

## 2. A three-by-three encoding without unbounded multiplicity

Use columns A,D,C delimited by the canonical old and repaired cuts, and rows L,M,H with boundaries y0,u. Four cells are mandatory: A_M (contains u), C_M (contains the later target of r*), D_H (contains p), D_L (contains r*). The old cut pairs the x partition A|DC with the y partition L|MH; the repaired cut pairs AD|C with LM|H. In each individual column both unions H+M and M+L are decreasing, so any column with nonempty M is globally decreasing, with all H before M before L. In particular A and C decrease globally. If D_M is nonempty, D also decreases; if empty, D consists of interleaved H and L decreasing lists, starting with H and ending with L.

In each of the H and L rows, the old and repaired pairings force values in A above D above C because D is nonempty in both. In M, they force A above D above C if D_M is nonempty. If D_M is empty, the A and C values can be assigned by any binary word subject to its highest value going to A (u) and its lowest to C: indeed the least higher endpoint of a right ascent is min C_M, since D_M lies before D_L when present; all higher endpoints in H are larger. The A column has no ascents. Thus maximal legal old threshold is exactly min C_M−1. If D_M is nonempty, remaining compatibility forces A_L=C_H=empty: A_L before D_M would violate repaired BL, and D_M before C_H would violate old TR. The four corner sizes are free when D_M is empty; only A_H and C_L are free when D_M is nonempty.

Conversely these conditions construct both legal marks by checking their four merged cells: besides same-row monotonicity and the within-column M order, the only mixed-row different-column constraints are old TR (D_M before C_H prohibited) and repaired BL (A_L before D_M prohibited). In particular p is first D and largest of its H subcolumn; all A_H values exceed p and u is exactly max A below p. At the old cut maximal y0 is enforced by the final D_L point followed by min C_M, while y0 itself legal. Once p moves, the left lower becomes u and the final D_L point keeps the right upper below u until repaired. At repaired cut u is legal. Thus every such mark has the specified first repair and uniquely specified skipped gap. Reading back the two cuts and the canonical y0,u recovers the encoding, so no quotient multiplicity remains.

When D_M is empty, the four independent corner sizes give (1−z)^−4, and there are two independent arbitrary binary words with specified distinct first/last letters (the D column and the M row read in value order), each of GF z²/(1−2z). When D_M is nonempty, five cells mandatory and two optional are the only choices, giving z⁵/(1−z)^7. Hence the exact skipped gap GF is
\[
 U_0(z)=\frac{z^4}{(1-z)^4(1-2z)^2}+\frac{z^5}{(1-z)^7}.
\]


## Combine the counts

Write U for the skipped-gap series just proved. Then \(N=\chi-D-U=(1-z)A-4zR+2zS-U\), which gives the displayed formula. The term at n=0 is one.

## Source and scope

This is the signing shown as \(C_0\) in [Bevan's 2025 Permutation Patterns slide, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27), where the generating function is marked unknown. It does not establish the separate conjectured basis, or resolve the question of arbitrary unicyclic grid enumeration. The interval-counting idea has an antecedent in the [double-chevron Lean proof](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean). This all-size proof is internally audited, not an external review or formal Lean verification.
