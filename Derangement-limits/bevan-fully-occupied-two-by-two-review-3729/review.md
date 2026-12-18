## Abstract

We give the exact ordinary generating functions for the four fully occupied signed \(2\times2\) monotone grid classes marked unknown in David Bevan's 2025 Permutation Patterns table. The legal cuts of a permutation form a cubical complex whose vertical fibers are integer intervals. The Euler characteristic counts their components; the distinction between marked and distinct permutations is thus an exact count of adjacent breaks and skipped fibers. We determine these corrections in each of the four signings. We also obtain explicit upper bounds for the size of a minimal nongriddable pattern in the five signings for which the same table marks the basis as conjectural. These bounds turn finite searches into completeness proofs. With the previously known double-chevron and skew-merged enumerations and the skew-merged basis, this gives both an exact enumeration and an explicit basis for every fully occupied \(2\times2\) monotone grid, up to plot symmetry.

## Notation, statement, and prior results

Use picture order (top-left, top-right)/(bottom-left, bottom-right). A grid cut is an integer pair \((x,y)\) with \(0\le x,y\le n\); positions at most \(x\) are left, and values at most \(y\) are bottom. Cell signs indicate increasing or decreasing subsequences. Empty cells and extreme cuts are allowed. Let \(N_i(z)=\sum_{n\ge0} N_{i,n}z^n\) enumerate distinct permutations in Bevan's class \(C_i\).

Define \(A=[(1-2z)\sqrt{1-4z}]^{-1}\), \(R=[(1-z)(1-3z)]^{-1}\), \(T=(1-3z+z^2)^{-1}\), and \(S=T/(1-z)\). All radicals denote formal series with constant term 1. The four new exact enumeration formulas are
\[
\begin{aligned}
N_0&=(1-z)A-4zR+2zS-\frac{z^4}{(1-z)^4(1-2z)^2}-\frac{z^5}{(1-z)^7},\\
N_1&=(1-z)^2A-\frac{2z}{1-3z}+\frac{2z}{1-2z}-zT-\frac{z^4}{(1-z)^5},\\
N_2&=(1-4z)^{-1/2}-(1-3z)^{-1}+(1-z)T,\\
N_9&=(1-2z)(1-4z)^{-1/2}+z-\frac{2z^3}{(1-z)^3}.
\end{aligned}
\]
The two separately established enumerations are \(N_3=(1-4z)^{-1/2}-z(1-z)/[(1-2z)(1-3z)]\) for the double-chevron and \(N_6=(1-3z)/[(1-2z)\sqrt{1-4z}]\) for the skew-merged class. The former is catalogued in A163824 and has a separate public Lean development; the latter is due to Atkinson.

The six representative signings exhaust the 16 possibilities. Horizontal reflection swaps columns and flips all signs; vertical reflection swaps rows and flips signs; inverse reflection exchanges the top-left and bottom-right signs and preserves the bottom-left and top-right signs. These operations preserve counts and take pattern bases to the image bases. The four-sign strings in picture order have orbits
\[
\begin{array}{c|l}
C_0 & ----,\ ++++\\
C_1 & ---+,\ +---,\ ++-+,\ +-++\\
C_2 & --+-,\ -+--,\ +++-,\ -+++\\
C_3 & --++,\ ++--,\ +-+-,\ -+-+\\
C_6 & -++-\\
C_9 & +--+
\end{array}
\]
The basis is the set of minimal nongriddable permutations under deletion and rank standardization. The effective witness bounds for \(C_0,C_1,C_2,C_3,C_9\) are respectively 16, 15, 8, 7, and 14. The separate exact replays return basis sizes 35, 36, 10, 14 and 32 respectively. The two classical skew-merged basis patterns in the pictured orientation are \(2143,3412\). The candidate double-chevron basis list was previously recorded, in reverse orientation, by the OEIS; our contribution for that case is the bounded completeness proof. General finite basing is due to Albert and Brignall; for the all-decreasing orbit it also follows by symmetry from Waton's earlier all-increasing result. The row-column incidence graph of these filled grids is one 4-cycle; nothing here asserts a general unicyclic counting formula.

## Common cut-complex and word series

For a fixed permutation, make a vertex for each legal cut; add unit edges between adjacent vertices and a square for each four legal unit corners. Every condition on a threshold y from a pair within a fixed column is an interval. Thus each fixed-x fiber is an integer interval or empty. For each nonempty fiber, vertices minus vertical edges equals one; between each adjacent overlapping pair of fibers, horizontal edges minus squares equals one. Consequently the cut characteristic is
\[
\chi=\#\{\text{nonempty fibers}\}-\#\{\text{nonempty adjacent overlaps}\}.
\]
It equals the component count after collapsing each interval to a vertex on a path. For every griddable permutation, the excess over one counts adjacent disjoint fibers and maximal gaps of missing fibers between nonempty fibers. Each gap counts once, not once per skipped x-coordinate.

With cell sizes \(a,b,c,d\) in bottom-left, bottom-right, top-left, top-right order, the number of marked plots with those sizes is
\[
\binom{a+b}{a}\binom{a+c}{a}\binom{b+d}{b}\binom{c+d}{c}.
\]
Indeed, independently choose the column-label word along each row in increasing value order and the row-label word down each column in increasing position order. The sign then specifies the internal rank correspondence. Setting \(d=0\) and summing in \(b,c,a\) gives \(T=1/(1-3z+z^2)\); requiring the incident top and right words to be sorted leaves \(d\) free, yielding \(S=T/(1-z)\). If only the top word is prescribed, summing over \(d\), then \(b,c\), yields the contribution \(z^a(1-z)^{-1}(1-2z)^{-a-1}\) at fixed \(a\); summing gives \(R\). Plot symmetries give the same series for choosing any single row/column or any incident pair of words.

To obtain \(A\), split one cell into the two terminal populations of a five-edge path. With edge weights \(s,z,z,z,t\), sum the product \(\prod_{i=1}^4 \binom{k_i+k_{i+1}}{k_i}\) over all nonnegative edge populations with the prescribed monomial weights. Summing first the two terminal populations, then their neighbors, then the central population gives the reciprocal of
\[
(1-s-z)(1-t-z)-z(1-s)(1-t).
\]
In fact the first sums give \((1-s)^{-k_2-1}(1-t)^{-k_4-1}\); the next sums contribute \((1-s)^{k_3}(1-t)^{k_3}/[(1-s-z)(1-t-z)]^{k_3+1}\). Now take the constant term in \(w\) after substituting \(s=w\sqrt z\), \(t=w^{-1}\sqrt z\). This forces the two terminal populations to agree, counts them together only once and recovers the four original binomial factors. The denominator becomes \((1-2z)(1-\sqrt z(w+w^{-1}))\); its reciprocal has constant term \(A=[(1-2z)\sqrt{1-4z}]^{-1}\). This is the split-edge approach of Bevan's thesis, with the path series evaluated by direct binomial summation.

## Marked edges and squares

A separated row or column word means that its two cell letters occur in a specified block order. For horizontal edges the point mover is compared with points in its row on both sides of the position cut. In \(C_0\), either row is decreasing on both sides: its right block must be lower in value than its left block, giving \(zR\) per choice. In \(C_1\), a bottom mover must be the lowest bottom value and a top mover requires that same separated word in the top row, giving \(z(A+R)\). In \(C_2\) the bottom mover is instead the highest bottom value; the top case is unchanged, so its count agrees. In \(C_9\) the top mover must be highest top and the bottom mover lowest bottom, giving \(2zA\). The count of vertical edges agrees by a symmetry that exchanges the coordinate axes; use inversion for \(C_0,C_2,C_9\) and reflection across the other diagonal for \(C_1\). Each edge inverse inserts the removed point at the divider, in the unique separating or extreme rank. 

In a square, let \(P\) be the position mover and \(Q\) the value mover. If they are one point, at respective placements TL, TR, BL, BR it is last and lowest, first and lowest, last and highest, first and highest. A cell whose sign disagrees with that corner condition must be empty after deletion. This leaves TL/BR only for \(C_0\), TL only for \(C_1\), all except TR for \(C_2\), and no other points for \(C_9\). Insertion at both dividers is unique.

If they are distinct, \(P\) is either top at both horizontal cuts or bottom at both, and \(Q\) is either left at both vertical cuts or right at both. They share one cell among their possible common positions. The required shared sign is decreasing for top/right or bottom/left, increasing for top/left or bottom/right: their forced relative orders are respectively before-and-above, after-and-below, after-and-above, and before-and-below. For \(C_0\) the two surviving cases each require two incident separated row/column words. For \(C_1\), top/left is impossible; top/right and bottom/left each require one separated word, while bottom/right is free. For \(C_2\), \(P\) cannot be bottom: when \(Q\) joins bottom, it exceeds \(P\) and violates the rule that a bottom horizontal mover is highest bottom. By inversion \(Q\) must be right. That surviving case requires both incident separated words. All four cases in \(C_9\) are unrestricted. In each allowed case the two edge insertion rules prescribe the unique position and value gaps relative to the old points; the forced relative order above resolves ties if those gaps coincide after deletion. It also verifies the sole additional same-cell comparison between the two movers. The resulting ledger is:
\[
\begin{array}{c|c|c|c}
&\text{each axis of edges}&P=Q& P\ne Q\\
C_0&2zR&z/(1-z)^2&2z^2S\\
C_1&z(A+R)&z/(1-z)&z^2(A+2R)\\
C_2&z(A+R)&zT&z^2S\\
C_9&2zA&z&4z^2A
\end{array}
\]
The total marked characteristic for each signing is \(A\) minus twice its edge series plus the two square series.


## Corrections to the marked count

### The connected class C₂

At fixed \(x\), a pair at positions in increasing order contributes the following conditions:
- Left ascent \(u<v\): \(y\ge u\).
- Left descent \(u>v\): \(y<u\).
- Right ascent \(u<v\): \(u\le y<v\).
- Right descent: no condition.

Pairs across the position cut impose no condition. Thus the \(y\)-fiber is an integer interval, possibly empty.

For adjacent \(x\)'s remove the crossing point of value \(p\). The unchanged pairs impose one interval. Reinsertion on the right as first point adds an interval containing \(p\): only right ascents from \(p\) matter. Reinsertion on the left as last point also adds an interval containing \(p\): a preceding value \(v<p\) requires \(y\ge v\), and one with \(v>p\) requires \(y<v\). If both fibers are nonempty, these three intervals intersect pairwise, and hence jointly.

There are no skipped nonempty fibers. Indeed, write the position blocks as \(A\mid B_1\mid B_2\mid C\), with feasible cuts after \(A\) and \(AB_1B_2\) witnessed at \(y_1,y_2\). At the middle cut the left-only interval is nonempty by \(y_2\), and the right-only interval by \(y_1\). If disjoint, there are two ways:
1. A left ascent starts at \(u\) and a right ascent ends at \(v\le u\). The right ascent cannot be wholly in \(C\), since \(y_2\ge u\) would put it entirely in the decreasing bottom-right cell. Its first value lies in \(B_2\) and is less than \(v\le u\). This gives a bottom-left descent with \(u\) at \(y_2\), a contradiction.
2. A left descent starts at \(u\le v\) and a right ascent starts at \(v\). The left descent cannot be wholly in \(A\) because \(y_1\ge v\). Its later value \(w<u\) is in \(B_1\). Then \(w<v\) gives a bottom-right ascent with \(v\) at \(y_1\), a contradiction.

The trivial bounds cannot separate two nonempty intervals. Thus \(\chi\) is one for a nonempty cut complex and zero otherwise.

### Checkerboard disconnections in C₉

For a break, take the last feasible position cut of a component and move the first right point, of value p, across it. The next fiber is either disjoint and nonempty, or empty with an eventual feasible cut. The constraints not involving p only relax on the right. At the old cut the right insertion conditions on p are y≥p if it has any greater follower and y<p if it has any smaller follower; hence it cannot have both. On the new left, its insertion conditions are y<p if it has any smaller predecessor and y≥p if it has any greater predecessor; hence it cannot have both if there is ever a feasible new or later cut. If one insertion is unrestricted or both impose the same inequality, the pairwise interval intersection property gives a common threshold when both neighboring cuts are feasible. If the next cut were empty in this case, feasibility of a later cut implies the left interval with p is nonempty, and the old threshold already fits its newly added p condition unless the old insertion is unrestricted. The latter would mean p has no followers, so no later cut can repair an empty next cut. Similarly p with no predecessors adds no left restriction. Therefore a break requires opposing conditions.

Reversing positions preserves the signing (it swaps columns and flips the signs), and interchanges the two opposite cases at an adjacent break. For a skipped gap, throughout its missing fibers the individual intervals are nonempty by restriction from the two feasible end cuts. The left interval shrinks and the right expands, so their strict disjoint orientation cannot switch: a point in the later left interval and a point in the earlier right interval would otherwise satisfy two opposite orders. At the first missing fiber this orientation is determined by the opposing bounds at p, since the old witness remains in the expanded right interval while the new left constraint puts its entire interval on the other side of p. Reversal exchanges the sides and hence swaps the orientation across the whole skipped gap, including the new first loss. Thus in either kind of break we may assume every predecessor is below p and every follower above p, each nonempty. The old threshold is at least p, so the prefix of predecessors A is decreasing. At any later feasible cut the threshold is below p, so all points from p onward are top: the newly moved block B must increase and the remaining suffix C must decrease.

In the old right suffix beginning with p, let q be the last starting point of an adjacent ascent. It exists because p and its first follower ascend. A repair must move at least as far as q, since before that point this adjacent ascent remains in the decreasing TR. The block from p through q is increasing by restriction from any repair; the rest decreases by the choice of q. Immediately after q, y=p−1 thus works, so this is the first repair. Its remaining suffix C is nonempty. The adjacency from q to the first point of C is an ascent, so the old witness was at least q. Any point of C below q would have been bottom at the old witness and would follow the bottom point q as a descent in BR. This proves A<B<C in value, with the declared monotonicities.

Conversely, for \(\delta_a\oplus\iota_b\oplus\delta_c\) with positive sizes, at x=a and x=a−1 the threshold max B works. For earlier cuts, at least two decreasing A points remain right before B; the greater of those A points simultaneously gives an ascent into B and a descent within A, requiring both y≥that value and y below it. Once p moves the left ascent into p imposes y<p. Until all of B moves an ascent from a remaining B point to C then violates decreasing TR. At x=a+b and x=a+b+1 the threshold p−1 works. Every later cut has a decreasing C pair in TL and is impossible. Thus the two pairs of feasible fibers are each connected. When b≥2 they are separated by skipped cuts. When b=1 the end and start fibers are adjacent but disjoint: the old one enforces y≥p from the ascent into C, while the new one enforces y<p from the ascent into p.

The maximal initial and terminal decreasing runs determine a,c, and the leftover size determines b. The forward and reversed families are disjoint (their first and last values have opposite relative order). Thus the total extra component count has series \(2z^3/(1-z)^3\). Its adjacent-break part is \(2z^3/(1-z)^2\) and its skipped-gap part is \(2z^4/(1-z)^3\). Subtraction gives the theorem.

### The two disconnections of C₁

### Adjacent breaks (downward)

Move current first-right point p across the x-divider. Unchanged constraints give an interval. The old reinsertion interval contains p−1 unless a later point is greater than p (then it requires y≥p); if a later lesser point also existed, the old mark would be impossible. The new reinsertion interval contains p−1, unless there are no earlier lower points, in which case it is unrestricted. Conditional on both fibers being nonempty, the interval Helly property gives overlap except when there is an earlier smaller point and at least one later greater point (with no later lesser point). In that exceptional case the two fibers have opposite requirements y≥p and y≤p−1; the later suffix is all above p and, at the new cut, lies in the decreasing TR cell, so is decreasing. Hence there is at most one such adjacent break: no later nonfinal point can have all followers greater.

The two same-plot marks at y=p before and y=p−1 after are legal: their common unchanged interval spans both endpoints. Deleting p in the first mark gives an L-shaped marked template with BR empty and BL and TR nonempty. Conversely any such L mark inserts p as the highest bottom point and first right point, creating the adjacent break, hence recovers the L mark uniquely. Thus the exact number of downward adjacent breaks has GF
\[
 D(z)=z \left(\frac1{1-3z+z^2}-\frac2{1-2z}+\frac1{1-z}\right).
\]
Here the full L template GF follows from its weighted path; excluding either BL or TR gives a two-cell skinny grid, excluding both leaves one decreasing cell.

### Skipped indices (upward): necessity

Suppose cut x is feasible, x+1 infeasible, and a later cut is feasible. Put p=π(x+1), A=the prefix before p, and choose a legal old threshold y0. At the first step, right constraints only relax, so infeasibility must arise from a strengthened left bound. First, a new upper bound p−1 could be lower than the new right lower bound. Then the old threshold y0≥p. If p had a smaller follower old right would require y0<p, impossible. Every follower therefore exceeds p; moreover there is a follower (otherwise new right lower is zero and cannot exceed p−1). Any later repair would move the immediate follower too, giving a left ascent beginning at p and hence permanent lower bound p contradicting the permanent upper p−1. Thus an upper-bound loss cannot be repaired.

There must instead be a new left lower bound u=max{v∈A:v<p} that is above the new right upper bound. Since the new right interval is individually nonempty (a later feasible cut and the old feasible cut ensure left and right individually feasible at all intervening cuts), the upper bound comes from an unchanged right descent r>s with r≤u; r<u since u lies in A. The old right implies y0<r<u<p. Since there is a later point r smaller than p, old right implies p has no larger follower, so p is the suffix maximum.

At any later feasible cut the threshold y is at least u. To repair the descent r>s, r must have moved to the left (otherwise both remain bottom-right). A value of A at most y0 would form a new BL ascent with r; therefore A is entirely above y0 and decreasing in its old TL cell, and nonempty. Put a=min A and b=p. Since a≤u, the decreasing repaired BL also forces a>r. Every suffix value strictly between a and b is above r in the old decreasing right-top word, so it precedes r and must have moved. Any such value at most u would create a late BL ascent from a and is impossible. Hence A contains all values greater than b and the first s consecutive values above a below b (up to u), with no others; the remaining t middle values are in the suffix.

One may use threshold exactly u at a repaired cut. The new left lower bound is u and cannot grow after moving p: any old prefix value higher than u exceeds b and thus begins no ascent into the old suffix; any ascent wholly in that suffix begins at most y0 by the old right constraints. Left upper remains ≥u at a known repaired cut. Right lower is at most y0, while right upper is ≥u there. In the low suffix (values below a), let r* be the last left endpoint, in positions, of a descent of two such values. Such a point exists by r>s. It is above y0 because both low endpoints were in old right. All middle suffix values precede r≤r* in old top-decreasing order. The first repair is just after r*: any earlier position leaves that descent in BR since the threshold is ≥u; just after r* the right suffix consists only of low values in increasing order and accepts u, and the left accepts u by restriction from a known repaired cut. Any old bottom point at most y0 before r* would form an invalid BL ascent with r* there. Consequently all moved low values R belong to the old top and decrease; all unmoved low values S increase. S is nonempty since r* was an actual descent left endpoint. Any old top point in S is above y0, and R exceeds it by old top decreasing order; R also exceeds every old bottom point in S by threshold. Thus every R value exceeds every S value.

Altogether every skipped gap yields the canonical consecutive shape:
- A: decreasing list of all r values above b, the lowest s of the middle values strictly between a and b, and a itself;
- then b, then the remaining t middle values in decreasing order;
- then the largest |R| low values (<a) in decreasing order, then the smallest |S| low values in increasing order, where |R|,|S|≥1. In particular a=|R|+|S|+1 and b=a+s+t+1.

### Skipped indices (upward): sufficiency and uniqueness

For this shape, at the cut before b use y=|S|; the right top b, middle tail, R decreases and the right bottom S increases. At any earlier cut the right has an ascent from an A value at least a to b, plus a descent from R to S whose high point is below a, so is impossible. Once b is moved, the left permanently requires y≥u=max(A<b)≥a. Until all R has been moved, there remains a descent from R to S with both values below a, impossible. The cut after R is legal at y=u, because left top is A's values above b, then b and the middle tail; left bottom is A's remaining values then R; and right S increases. The cut after moving just the first S point remains legal at this y. Moving any further S point creates a left ascent whose upper endpoint is below a, permanently contradicting y≥u. Thus exactly two components occur, the same gap is unique, no adjacent break coexists, and the parameters (including u from the canonical old prefix) are intrinsically determined. The count is the number of weak compositions r+s+t+(|R|−1)+(|S|−1)=n−4, yielding
\[
 U(z)=\frac{z^4}{(1-z)^5}.
\]

### Finish the C₁ count

Each griddable permutation contributes one plus the number of its breaks or gaps. These two families are disjoint, and each member has exactly one defect, by the arguments above. Consequently \(N=\chi-D-U\), which simplifies to the stated formula. The empty permutation gives \(N_0=1\). An independent exact replay checks both types of defect separately, not only their sum.

### Unbounded components in C₀

For \(n\ge3\), the permutation \(1,n-1,n-2,\ldots,2,n\) has singleton fibers \(I_x=\{n-x\}\) at \(1\le x\le n-1\), and no others. At an interior cut the left ascent from 1 to the smallest transferred interior value sets the upper bound, and the right ascent from the largest remaining interior value into \(n\) sets the lower bound. At the first feasible cut the right-column ascents alone give both bounds, and at the last the left-column ascents alone do. The endpoint cuts contain a same-column 123 and are infeasible. Thus there can be \(n-1\) components.

### Adjacent disjoint fibers

For one horizontal move across a point of value p, the unchanged pair constraints give an interval. Inserting p on the left as last point gives an interval containing p−1; it confines y to at most p−1 exactly if there is a lower predecessor. Inserting on the right as first point gives an interval containing p; it confines y to at least p exactly when there is a higher follower. If either restriction is missing, the two insertion intervals intersect and (when both marks are feasible) interval Helly gives a common legal y. If both restrictions are present, the fibers are disjoint; the unchanged interval spans p−1 and p and these are legal witnesses on the respective sides.

At y=p before the move, deleting p from its canonical position gives an unrestricted marked four-cell plot with BL and TR both nonempty. Conversely insert at the two cuts, first and highest in old BR and last and lowest in new TL. The two required cells guarantee both restrictions, so the insertion and its break are unique. Inclusion–exclusion over those two cells gives the break series \(D=z[A-2T+(1-z)^{-2}]\): omitting both leaves two independent decreasing cells. This counts break occurrences even when a permutation has many.

### 1. The canonical old and repaired cuts

Suppose x is feasible, x+1 infeasible, and some later cut feasible. Let A be the prefix at x, let p=π(x+1), and set y0 to the maximum feasible threshold at x. Moving p only relaxes right constraints. If there is a prior point below p, let u be the largest such value; the newly added left constraints from p are then [u,p−1]. If there is no such prior point, the left remains unchanged and no loss occurs. The left interval at x+1 is itself nonempty by restriction from a later feasible cut. A new upper p−1 cannot conflict with the new right lower bound: if the latter were at least p it would come from an unchanged right ascent r<s with r>p, but the old right would then require y<r from p→r and y≥r from r→s. Consequently the new lower u conflicts with an unchanged right ascent r<v with v≤u. In particular old y0<v≤u<p and r≤y0. The future left lower is permanently u once p moves: any old prefix point above u is greater than p, while the entire old suffix is at most p because the old top (all points above y0) starts at p and decreases, and the old bottom is below y0. Any ascent internal to this old suffix starts at most y0. Hence no future ascent can raise the lower bound beyond u.

At any later feasible x, threshold u itself is legal: left lower exactly u and upper ≥u by feasibility; right lower ≤y0 from all old right ascents, while right upper ≥u by feasibility. The first such x is immediately after the last point r* in the former suffix that begins an ascent to a later point in the value region M=(y0,u]. All such starts lie in L=[1,y0] (since old top decreases), there is at least one, and the right interval first permits u just after r*. Left permits u there by restriction from a known repaired prefix. The suffix left over, C, therefore includes an M point and the moved block D begins with H-point p and ends with L-point r*, where H denotes values above u.

No skipped gap can occur after this one because such a loss would require a fresh rise of left lower, proved impossible after moving p. Nor can an adjacent break coexist. If an earlier adjacent break mover q lies in A, its left ascent upper q−1 persists to the repaired cut, forcing q>u and hence q>p. Its later greater follower must also belong to A (the old suffix is bounded above by p), so this ascent violates decreasing new TL at threshold u. If an adjacent break mover q belongs to the old suffix after x, then q≤u would violate the permanent left lower via its new upper q−1, whereas q>u cannot have a later greater follower since the old top decreases. Thus a skipped gap is unique and contributes exactly one excess component.

### 2. A three-by-three encoding without unbounded multiplicity

Use columns A,D,C delimited by the canonical old and repaired cuts, and rows L,M,H with boundaries y0,u. Four cells are mandatory: A_M (contains u), C_M (contains the later target of r*), D_H (contains p), D_L (contains r*). The old cut pairs the x partition A|DC with the y partition L|MH; the repaired cut pairs AD|C with LM|H. In each individual column both unions H+M and M+L are decreasing, so any column with nonempty M is globally decreasing, with all H before M before L. In particular A and C decrease globally. If D_M is nonempty, D also decreases; if empty, D consists of interleaved H and L decreasing lists, starting with H and ending with L.

In each of the H and L rows, the old and repaired pairings force values in A above D above C because D is nonempty in both. In M, they force A above D above C if D_M is nonempty. If D_M is empty, the A and C values can be assigned by any binary word subject to its highest value going to A (u) and its lowest to C: indeed the least higher endpoint of a right ascent is min C_M, since D_M lies before D_L when present; all higher endpoints in H are larger. The A column has no ascents. Thus maximal legal old threshold is exactly min C_M−1. If D_M is nonempty, remaining compatibility forces A_L=C_H=empty: A_L before D_M would violate repaired BL, and D_M before C_H would violate old TR. The four corner sizes are free when D_M is empty; only A_H and C_L are free when D_M is nonempty.

Conversely these conditions construct both legal marks by checking their four merged cells: besides same-row monotonicity and the within-column M order, the only mixed-row different-column constraints are old TR (D_M before C_H prohibited) and repaired BL (A_L before D_M prohibited). In particular p is first D and largest of its H subcolumn; all A_H values exceed p and u is exactly max A below p. At the old cut maximal y0 is enforced by the final D_L point followed by min C_M, while y0 itself legal. Once p moves, the left lower becomes u and the final D_L point keeps the right upper below u until repaired. At repaired cut u is legal. Thus every such mark has the specified first repair and uniquely specified skipped gap. Reading back the two cuts and the canonical y0,u recovers the encoding, so no quotient multiplicity remains.

When D_M is empty, the four independent corner sizes give (1−z)^−4, and there are two independent arbitrary binary words with specified distinct first/last letters (the D column and the M row read in value order), each of GF z²/(1−2z). When D_M is nonempty, five cells mandatory and two optional are the only choices, giving z⁵/(1−z)^7. Hence the exact skipped gap GF is
\[
 U_0(z)=\frac{z^4}{(1-z)^4(1-2z)^2}+\frac{z^5}{(1-z)^7}.
\]


### Finish the C₀ count

Write U for the skipped-gap series just proved. Then \(N=\chi-D-U=(1-z)A-4zR+2zS-U\), which gives the displayed formula. The term at n=0 is one.

## Effective bounds for the pattern bases

These arguments concern ordinary permutation patterns. They do not require the marked enumeration. Restricting a gridded permutation to any subpattern preserves griddability, with the separators induced by the old cuts.

### A bound of eight for C₂

Write \(L_x\) and \(R_x\) for the legal bottom thresholds if one considers respectively only positions \(\le x\) and only positions \(>x\). For a left ascent \(u<v\) the constraint is \(y\ge u\); for a left descent \(u>v\) it is \(y<u\). For a right ascent \(u<v\) it is \(u\le y<v\); right descents impose none. The intervals \(L_x\) are nested decreasing with \(x\), and \(R_x\) nested increasing. Cuts and thresholds can be empty/full at edges.

A single left column is feasible iff it avoids 213 and 231. If an ascent lower endpoint \(a\) is at or above a descent upper endpoint \(p\), their two intervals conflict. At equality the shared first point gives 213 or 231. In the strict case the smaller decreasing pair and larger increasing pair form one of 2134,2314,2341,3214,3241,3421, each containing 213 or 231. Conversely either triple's two pairs conflict. A single right column is feasible iff it avoids 123,3142,3412. An empty intersection arises from two ascents whose lower endpoint in one is at or above the higher endpoint in the other. At equality they form 123. Otherwise the two disjoint-value ascents have one of order types 1234,1324,1342,3124,3142,3412, and the first four contain 123; the last two are recognized by the two obstructing pairs. Thus a left-column witness needs at most three points and a right-column witness at most four.

### Bounded nongriddability witness

Let \(a\) be the first cut with \(R_a\) nonempty and \(b\) the last with \(L_b\) nonempty. If \(a>b\), choose a left-column obstruction among positions \(\le b+1\) and a right-column obstruction among positions \(>b\). In their union, any cut either has all of the left obstruction left of it, or has all of the right obstruction right of it: the last position of the former is no later than the first position of the latter. The union of at most seven points is therefore nongriddable.

Suppose \(a\le b\) and the permutation admits no full gridding. At cut \(a\), both intervals are nonempty and disjoint. (In particular \(a>0\), since \(L_0\) allows every threshold.) We construct two obstructing pairs \(P,Q\) wholly among positions \(\le a\) and positions \(>b\), respectively.

* If \(L_a\) is below \(R_a\), take a left descent \(P=(h,v)\) with \(h-1=\max L_a\), and a right ascent \(Q=(r,s)\) with \(r\ge h\). Such pairs exist because the strict separation must come from an actual upper bound on the left and an actual lower bound on the right. Every point moved from right to left between \(a\) and \(b\) has value below \(h\): otherwise \(P\) and that point would form 213 within the individually feasible left column at \(b\). Consequently \(Q\) stays wholly after \(b\). Its lower bound \(y\ge r\) conflicts with \(P\)'s upper bound \(y<h\).
* If \(L_a\) is above \(R_a\), take a left ascent \(P=(u,v)\) with \(u=\min L_a\), and a right ascent \(Q=(r,s)\) with \(s\le u\). Every moved point between \(a\) and \(b\) has value above \(u\): otherwise it and \(P\) form 231 in the individually feasible left column at \(b\). Thus \(Q\) stays wholly after \(b\). Its upper \(y<s\) conflicts with \(P\)'s lower \(y\ge u\).

Finally include one right-column obstruction \(W\) from positions \(>a-1\), possible by minimality of \(a\); it has at most four points. Work in the induced subpermutation on \(P\cup Q\cup W\). Any cut before the last point of \(P\) leaves all of \(W\) on the right, because \(P\) ends at or before position \(a\), while all of \(W\) begins at or after \(a\). Any cut from the last point of \(P\) through just before the first point of \(Q\) has \(P\) wholly left and \(Q\) wholly right, with their contradictory bounds. Any remaining cut has \(P\) and the first point of \(Q\) wholly on the left, giving 213 in the first case or 231 in the second. Thus all cuts are excluded. The union has size at most \(2+2+4=8\). No relative orientation assumption across different cuts is needed: only their individual left feasibility at \(b\) was used.

### A bound of seven for C₃

A position cut x gives a left prefix and a right suffix. For either one separately, an ascent starting at value u requires a threshold y≥u, and a descent starting at v requires y<v. A single column can be gridded if and only if it avoids 213 and 231. Indeed, a point with both a higher and lower follower immediately gives those incompatible requirements. Conversely, if every point is an extreme among its followers and the lower and upper bounds conflict, take an ascent starter u and a descent starter v with u≥v. If they coincide, the point is not extreme. If u precedes v, it has the later lower value v and a higher follower. If v precedes u, it has the later higher value u and a lower follower. Both contradict extremality.

Let a be the first cut with an individually feasible right suffix, and b the last with individually feasible left prefix. If a>b, take a column obstruction on at most three points from positions ≤b+1 and another from positions ≥b+1. Their union cannot avoid both obstructions at any cut, giving a witness of size at most six.

Otherwise let the whole permutation be nongriddable. At cut a both intervals are nonempty but disjoint, and a>0 because the empty left prefix imposes no bound. Choose a left pair P and right pair Q as follows.

- If the left interval is below the right one, take a left descent with high value h witnessing its upper bound y<h. Take a right ascent with low value at least h. If any point newly moved between a and b exceeded h, it would form 213 with P and would violate individual prefix feasibility at b. Therefore Q is wholly to the right of b.
- If the left interval is above the right one, take a left ascent with low value u witnessing its lower bound y≥u. Take a right descent with high value at most u. If a newly moved point between a and b were below u, it would form 231 with P, again impossible. Thus Q is wholly to the right of b.

The two pairs conflict whenever all of P is left and all of Q is right. After the first point of Q moves left, that point together with P makes a forbidden left triple (213 or 231 according to the case). Add one right-column obstruction of size at most three in the suffix beginning at position a, which exists by minimality of a. Whenever a cut is before the last point of P, all of this suffix obstruction is to its right. These three cases cover every cut of the restricted permutation on the two pairs and added obstruction. The full nongriddable witness has at most seven points.

### A bound of fourteen for C₉

C9 has top (+,−), bottom (−,+); positional reversal preserves it. At vertical cut \(x\) the legal left thresholds \(L_x\) obey: left ascent ending at \(v\) requires \(y<v\), left descent ending at \(v\) requires \(y\ge v\). Right thresholds \(R_x\) obey: right ascent starting at \(u\) requires \(y\ge u\), right descent starting at \(u\) requires \(y<u\). Thus \(L_x\) shrink and \(R_x\) expand as intervals.

**Column witnesses.** A left-only permutation fails iff it contains 132 or 312. Equivalently each new endpoint must be an extreme of its prefix: a middle endpoint produces one of those triples using an earlier smaller and earlier greater value. Conversely, if each endpoint is extreme but the two interval bounds conflict, there is a new maximum \(v\) (upper bound \(v-1\)) with a new minimum \(w\) (lower bound \(w\)) satisfying \(w\ge v\). If the maximum was earlier, the subsequent minimum is below it; if minimum earlier, the subsequent maximum is above it. Thus they never conflict. The same argument scanning from the other end gives the right-only basis 213,231. Each column obstruction therefore has size at most three.

**Theorem.** Every permutation outside C9 contains a subpermutation outside C9 of length at most fourteen.

Let \(a\) be the earliest right-feasible cut, \(b\) the latest left-feasible cut. If \(a>b\), include a left witness up through \(b+1\) and right witness from \(b+1\) onward. Their supports overlap only possibly at that one position or are separated; no cut can avoid both, giving size ≤6. Otherwise fix witnesses \(W_R,W_L\) for the infeasible right cut \(a-1\) and left cut \(b+1\), respectively. These indices exist for a nongriddable permutation because \(L_0\) and \(R_n\) allow every threshold. All cuts in [a,b] have both intervals individually nonempty. Their strict relative orientation is the same throughout: if it changed at consecutive cuts, choose one point in the later, smaller left interval and one point in the earlier, smaller right interval. Both opposite orderings would apply to that pair. By reversal assume left below right. Thus at each relaxed cut, with left upper \(h-1\), there is a left ascent ending at \(h\) and a right ascent whose starting value is ≥\(h\).

Write \(B\) for the consecutive band of positions \(a+1,\ldots,b\). This band lies in the right column at cut \(a\) and in the left column at cut \(b\), so it avoids 132,312,213,231. If it has size ≥3 all its triples are monotone, hence the entire band is monotone; sizes ≤2 are trivially monotone as well. Track the minimum upper-end value \(h\) of all left ascents. It is initially \(h_0\) at \(a\) and can only decrease as band points move left.

If \(h\) does not decrease, take one left ascent \(P_0\) witnessing \(h_0\) at cut \(a\) and one right ascent \(Q\) with low endpoint ≥\(h_0\) at cut \(b\). Together with \(W_R,W_L\) these are a size ≤10 certificate: before \(P_0\)'s last point all of \(W_R\) stays right; once \(P_0\) is left and \(Q\) remains right their bounds conflict; after \(Q\)'s first point all of \(W_L\) is left. The support claims follow from \(P_0\) ending at or before \(a\), \(W_R\) starting at or after \(a\), \(Q\) starting after \(b\), and \(W_L\) ending at or before \(b+1\).

Suppose \(h\) first drops upon moving the point at position \(d\in[a+1,b]\). If the band is decreasing, choose \(Q\) witnessing right low≥\(h_0\) at cut \(d-1\). Its first point cannot be in the remaining band, all of whose values are ≤\(p_d<h_0\); it is wholly after \(b\). Then the same one-pair-per-side argument applies even though \(h\) drops later, since the fixed initial \(P_0\) alone supplies upper \(h_0-1\) in the restricted permutation.

If the band is increasing, after the first new ascent-ending point of the band, all subsequently introduced upper endpoints increase. Thus the minimum can decrease only once (and if it does, at the first or second band point). Take \(P_0\) at \(a\) with high \(h_0\); take \(P_1\) ending at position \(d\) with the new high \(h_1<h_0\). Take \(Q_0\) at \(d-1\) with low≥\(h_0\), and \(Q_1\) at \(b\) with low≥\(h_1\). Then \(Q_0\) begins at or after \(d\), exactly where \(P_1\) ends. Consequently all cuts between the end of \(P_0\) and just before \(d\) conflict via \(P_0,Q_0\), and from \(d\) through before the beginning of \(Q_1\) conflict via \(P_1,Q_1\). Cuts outside these ranges are excluded by \(W_R,W_L\) for the same support reason as above. These cases cover every cut in the restriction to the four pairs and two column witnesses, at most 14 points, irrespective of overlaps. This proves the theorem.

### Bounds of sixteen and fifteen for C₀ and C₁

Use the signings of [Bevan's PP25 slide, PDF page 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27). Both C0 (all decreasing) and C1 (top --, bottom -+) have two decreasing cells on the left. Their right-top cell is also decreasing. A single left column admits exactly Av(123,3142,3412): conflicting ascent intervals either touch at a shared point, yielding 123, or are disjoint in value, whose shuffles avoiding 123 are 3142 and 3412. C0 has same right-only witnesses; C1's right-only basis is 213,231 (old right starts of ascents impose y≥u; starts of descents impose y<u; a first value with both larger and smaller followers gives exactly these triples, and if every start is extreme of its suffix the bounds cannot conflict). Thus left obstruction costs at most 4; right obstruction at most 4 or 3 respectively.

Write L_x,R_x for thresholds allowed individually on each side, and a,b for first right-feasible and last left-feasible cut. If a>b, choose a left obstruction ending at/before b+1 and right obstruction beginning at/after b+1. Every cut of the restricted pattern sees one complete obstruction, so witness size at most 8 or 7. If a≤b but no joint gridding, all relaxed cuts [a,b] have disjoint nonempty interval pairs, with constant strict orientation: L shrinks, R expands, so two consecutive opposite orderings would apply to any point in the smaller L and a point in the smaller R, a contradiction. Since cut a=0 or b=n would permit a common threshold, both outer witnesses exist. Include outer witnesses W_R from the suffix beginning a and W_L from the prefix ending b+1. These exclude all cuts before any chosen left pair ending by a, and after any chosen right pair beginning after b.

**Left below right.** Choose a left ascent P at cut a with high h equal to one plus the left upper bound. Choose a right ascent Q at a with low≥h, using the right lower bound (both C0 and C1 impose y≥low on right ascents). Every moved point between a and b is below h; a larger point after P would create 123 in the individually feasible left column at b. Hence Q is wholly after b. Fixed P,Q witness incompatibility between the positions of the two outer witnesses. Only four extra points needed.

**Left above right.** Choose a right-feasible threshold y0 at a. For every cut in [a,b], the maximum left ascent lower endpoint u(x) is strictly above y0, since u(x) is above right upper and that upper is nondecreasing from a. Therefore any ascent determining u(x) has both points above y0. In the moved band (positions a+1 through b), all values above y0 form a decreasing sequence, because this is a subsequence of the old top-right decreasing column. Thus no such ascent lies wholly in the moved band. Every new qualifying ascent must begin in the fixed prefix A of length a and end in the moved high subsequence. Its largest possible lower endpoint is achieved as soon as the first high point moves, since that high point is the largest. Therefore u(x) changes at most once. If no change, use any P at a witnessing initial u, and Q at b witnessing right upper <u. For C0 Q is an ascent whose high endpoint ≤u; for C1 it is a descent whose high endpoint ≤u. If the jump occurs at point d, choose initial left witness P0 at a and right witness Q0 at d−1; choose new left witness P1 ending at d and fixed right witness Q1 at b. Q0 begins at/after d, so the two pair regimes cover all cuts between P0 and Q1, even after all other points are deleted. This costs eight extra points. No comparison depends on the unmarked positions removed: pair inequalities use relative order only.

Hence exact basis elements have sizes at most 16 (C0), 15 (C1). The resulting bounds make the exact pruned search conclusive. Every griddable permutation remains griddable after any point deletion. Starting at the empty permutation, insert a new maximum in each possible position from every griddable parent and recurse only into griddable children. A basis element is necessarily reached, because its maximum-deleted parent is griddable, and it is reached once. For each rejected child, test all one-point deletions other than the known griddable parent. This exactly recognizes minimal failures. Standardization is unnecessary for threshold testing, because all constraints use pair comparisons and legal integer gaps.


## Computation and the exact bases

The verified search depths were 16 for C₀, 15 for C₁, 8 for C₂, 7 for C₃, and 14 for C₉. For C₂ and C₃ the finite part enumerates all permutations through the proved bound and checks every one-point deletion of each rejection. For C₀, C₁, and C₉ the exact pruned search inserts a new maximum into each relative position of each griddable parent and recurses only into griddable children. A minimal nongriddable permutation must be generated since its maximum-deleted parent belongs to the class, and the maximum gives a unique parent. Every other deletion is checked on each rejected child. The complete final depths attempted respectively 3,400,473,344, 634,772,430, and 69,890,184 such insertions. For every depth the reported griddable count agrees with the separate exact generating function. Independent pairwise cut oracles cross-check the optimized membership logic on smaller depths. These are bounded exact certificates backed by the witness theorems, not empirical truncations of an unbounded search.

The complete lists in the pictured orientation are:

**C₀.** Length 4: 1234. Length 5: 34512, 45123. Length 6: 246135, 415263, 563412. Length 7: 1574263, 1574623, 1674253, 2574163, 2574613, 2674153, 5174263, 5174623, 5264137, 5264173, 5274136, 5274163, 5274613, 5364127, 5364172, 5374126, 5374162, 5624137, 5624173, 5724136, 5724163, 5724613, 6174253, 6274153, 6374152. Length 8: 68527413, 68572413, 74863152, 75863142.

**C₁.** Length 5: 12435, 12453, 13245, 13425, 13452, 23145, 23415, 23451, 34521, 45231. Length 6: 146325, 146352, 156324, 246315, 246351, 256314, 415326, 415362, 416325, 416352, 425316, 425361, 426315, 426351, 451326, 451362, 461325, 461352, 516324, 526314, 561324, 562143. Length 7: 5741632, 5746132, 6375214, 6475213.

**C₂.** Length 4: 2134. Length 5: 34125, 34152, 34512, 35124, 45123. Length 6: 463152, 463512, 563142, 563412.

**C₃.** Length 5: 21435, 21453, 31425, 31452, 32145, 32415, 32451, 34215, 34251, 34521, 35214, 35241, 45213, 45231.

**C₆.** Length 4: 2143, 3412.

**C₉.** Length 5: 12435, 13245, 14325, 14352, 15324, 15342, 24315, 24351, 25314, 25341, 41325, 41352, 42315, 42351, 51324, 51342, 52314, 52341, 53421, 54231. Length 6: 125634, 231645, 236145, 312564, 341256, 365214, 412563, 436521, 465213, 541632, 546132, 652143.

## Verification records

Pinned proof packets, checkers and exact outputs: [C₂ exact count](https://github.com/blakestone-x/math/tree/518fa2c0297c2adb70039615ff8a0de67cbaaea1/Derangement-limits/bevan-c2-exact-enumeration-3721); [C₁ exact count](https://github.com/blakestone-x/math/tree/539f279c8dfd65897252a8ce8d3f6fec08b92a06/Derangement-limits/bevan-c1-exact-enumeration-3722); [C₀ exact count](https://github.com/blakestone-x/math/tree/1b40a69a071e066a05efffb6c6cb28174fa529cc/Derangement-limits/bevan-c0-exact-enumeration-3723); [C₉ exact count](https://github.com/blakestone-x/math/tree/3e748a2904a78f3903e915e95486d8a6ddd46571/Derangement-limits/bevan-c9-exact-enumeration-3724); [C₂ basis](https://github.com/blakestone-x/math/tree/3e758d2f80668f65243c4e1b8b9e644b6309b98c/Derangement-limits/bevan-c2-ten-pattern-basis-3725); [C₉ basis](https://github.com/blakestone-x/math/tree/99ca81c22fe2dabaea5c48616e85049867b628a3/Derangement-limits/bevan-c9-32-pattern-basis-3726); [C₃ basis](https://github.com/blakestone-x/math/tree/f058924b64dea6c87e876a2a3484b129096f7956/Derangement-limits/bevan-c3-14-pattern-basis-3727); [C₀/C₁ bases and complete table](https://github.com/blakestone-x/math/tree/24c25695eefb5a64042c4bd7b00124f53edd3fce/Derangement-limits/bevan-c0-c1-exact-bases-3728).

## References

David Bevan, *Monotone Grid Classes: Limit Shapes and Enumeration*, Permutation Patterns 2025, [PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27).

David Bevan, *On the Growth of Permutation Classes*, PhD thesis, The Open University, 2015, [DOI](https://doi.org/10.21954/ou.ro.0000ab63).

Michael Albert and Robert Brignall, *2×2 monotone grid classes are finitely based*, DMTCS, 2016, [article](https://dmtcs.episciences.org/1378).

Stephen Waton, *On permutation classes defined by token passing networks, gridding matrices and pictures: three flavours of involvement*, PhD thesis, University of St Andrews, 2007, [repository](https://research-repository.st-andrews.ac.uk/handle/10023/237).

M. D. Atkinson, *Permutations which are the union of an increasing and a decreasing subsequence*, Electronic Journal of Combinatorics 5 (1998), R6, [article](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v5i1r6).

OEIS A163824, [double-chevron permutation grid class](https://oeis.org/A163824), and the separately available [Lean proof of exact enumeration](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean).

