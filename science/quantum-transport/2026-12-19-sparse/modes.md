# Many modes and a bound on the number of neighbors

Keep the [rational reciprocal model](selector.md), allowing each probe an arbitrary positive number of modes. The graph is now on reservoirs. One off-diagonal amplitude between any modes of two probes is enough for an edge. Bound the number of probes by $N$, the sum of their mode counts by $M\ge N$, and the largest internal degree by $k$. Write
$$
                 L=\min(N,k^2),\qquad d_*=\min(k,N).
$$

**Proposed theorem.** As $\min(k,N)$ tends to infinity at any rates, the optimal loss from $P_m$ satisfies
$$
 \boxed{\displaystyle
 \Delta^{\rm rat}_{N,M,k}\asymp
 \max\left\{L^{-4},\min\left(L^{-2},(M d_*)^{-1/2}\right)\right\}.}       \tag{1}
$$
This holds at exact heat or under the cap. With unlimited modes the best loss is of order $L^{-4}$. Improving in order on the rate $L^{-2}$ available with one mode at each probe requires $M d_*/L^4$ to tend to infinity. Reaching order $L^{-4}$ costs order $L^8/d_*$ total modes.

## 1. The two lower bounds

At one energy with the common support, choose from each contacting probe a column with nonzero lead projection. The proof of the [packing bound](selector.md) still applies since different disjoint probe supports are disjoint even after expanding the modes. Thus at most $K\le\min(N,2+2k^2)$ probes can contact the leads.

Apply [the resource theorem](../2026-12-19-resource-rates/resources.md), Sections 2 and 3. The approximation bound there counts only the affine lines at contacts, giving $\Delta\gtrsim(K+1)^{-4}$. For the second obstruction the sum of endpoint capacities is now
$$
                 \sum_{ij\ {\rm edges}}\min(M_i,M_j)
                     \le M d_*/2 ,
$$
where $M_i$ is the mode count at probe $i$. If both $(K+1)^2\Delta$ and $M d_*\Delta^2$ tend to zero, the argument through (11) of that theorem gives a contradiction. In detail the tangent concentration requires only $(K+1)\sqrt\Delta\to0$. The test current in (9) is bounded by $C(t\Delta+M d_*/t^2)$ for all sufficiently large $t$. Take $\sqrt{M d_*}\ll t\ll1/\Delta$ in the sense of vanishing ratios, forcing the nonzero limiting test to vanish. This proves the lower half of (1).


## 2. Why two partitions are useful

We adapt the many-mode construction in Sections 4, 6 and 7 of the resource theorem. A single complete auxiliary graph uses too many neighbors. Disjoint smaller graphs would require a separate particle, energy and entropy constraint on each group. Instead give each auxiliary probe two overlapping groups of partners, on separate sets of modes. The groups are chosen so that averaging within the first partition and then the second produces a global average in two steps.

For this construction use integers $r,d$ with $r\mid d$, $1\le r\le d$, and set $p=rd$. Ultimately $p$ has order $L$ and $d$ has order $d_*$. We obtain loss $O(\rho)$ with $O(p)$ probes, $O(d)$ neighbors each, and $O(1/(d\rho^2))$ total modes whenever
$$
                             p^{-4}\le\rho\le p^{-2}.                 \tag{2}
$$

Choose the tangent approximation of the resource theorem with mesh parameter a sufficiently small fixed multiple of $p$ and reserve $\rho$. Insert the two endpoints of the direct interval. As in the [selector construction](selector.md), there is a common pair of contact labels per used cell, one per lead. At most $p$ cells suffice. If fewer are used, bisect longest used cells until exactly $p$ cells are obtained, before setting the tangent lines and sorting the lists. The mesh length estimates persist since each original length tends uniformly to zero. In this chapter private particle demands may be zero.

Use the crossing separation adjustment in Section 6 of the resource theorem on the resulting cells, with denominator $p^2$ in the rank adjustment. Its proof needs the length upper bound, the ordering and the common shift on each list, with no lower bound on a cell length. The four controls still have an invertible derivative. They give the external targets $(0,0,\rho,Q_*)$, loss $O(p^{-4}+\rho)$ and demand vectors $b_i$ of size at most $C_H(1+|t_i|)^{-H}/p$ for any fixed exponent $H$, where $t_i$ is the cell center. All contact slopes remain bounded above and away from zero.

Use $2p$ contact probes and $6p$ auxiliary probes. Arrange each of the eight types on the array of positions $(a,j)$ with $0\le a<r$, $0\le j<d$. Use matching positions for the hot and cold private probes on each common cell. Within each of the six auxiliary types use its own fixed center signature $Y_\ell$ as in Section 6, with the same noncollinearity and slope gaps. The actual signature $y_i=(-A_i,-B_i)$ has its intercept coordinate displaced by offsets evenly spaced over $[-\delta,\delta]$ indexed by $j$, with fixed sufficiently small $\delta>0$. Repeated auxiliary states are allowed. There are two partitions into blocks of $d$ positions each.

* A row block fixes $a$.
* A second block fixes $a+j\bmod r$.

Each block uses every $j$ once and any two blocks from different partitions intersect in exactly $d/r$ positions. In each partition connect all distinct auxiliary types within each block by all possible edges. Regard repeated edges as two independent channels. In the row blocks alone, connect each contact to all members of the three auxiliary types selected by the sign of its $t_i$, as in the resource theorem. There are $O(pd)$ channels of this description before assigning parallel mode multiplicities.

## 3. Supplying the currents

Use $w_i=(1+|t_i|)^{-H}$ for contacts, with $H$ sufficiently large, and $w=1$ on auxiliary pairs. Assign a positive entropy amount to each channel proportional to $\rho w/(pd)$, using $w=w_i$ at contact $i$. The common normalization to total $\rho$ stays between fixed positive constants by the auxiliary channel count. On each channel start with the current parallel to $y_i-y_j$ of that pairing, then make only corrections perpendicular to $y_i-y_j$. As in the resource theorem, the residual demands sum to zero with zero total signature pairing.

At any contact distribute its residual over $d$ triples of auxiliary partners in its row, one triple per index $j$. The two best perpendicular directions in each triple have an inverse bound $C(1+|y_i|)^2$ by the area of the triangle of its signatures. Using the demand estimate with $H+3$ and the bound $\rho(1+|y_i|)^2=O(1)$ gives total current on each such channel of size at most $Cw_i/(pd)$. The residual auxiliary loads are now $O(1/p)$ at every vertex, with zero sum and pairing.

Here is the right inverse needed for these loads. First use the exact group centers, and suppose the auxiliary loads $b$ have zero total and zero center pairing. Denote by $A$ the average over a row **within each type**, and by $C$ the analogous average over the second partition. Then $C A b$ is constant within each type at its global mean by the intersection counts. Split
$$
                   b=(b-A b)+(A b-C A b)+C A b .
$$
The first term has zero sum in each type of each row. The second has zero sum in each type of each second block. In the respective blocks resolve each load into two independent perpendicular directions toward other types and spread each coefficient evenly over its $d$ partners. The two directions are fixed for the source type. The arrivals cancel at every receiving vertex by the zero sums. The remaining type means have zero total and zero center pairing. In each row solve the fixed six-center complete graph problem for the six means and put $1/d$ of each solution current on each corresponding pair. This gives exactly the type mean at each probe. If $B$ denotes the maximum input norm, every channel carries a correction of size at most a fixed multiple of $B/d$.

Pass to the actual offsets as in the resource theorem. A load with zero actual pairing misses zero center pairing by at most $O(p\delta B)$. Correct this by subtracting a scalar multiple of $Y_\ell-\bar Y$ at every member of type $\ell$, with $\bar Y$ the mean of the six centers. This changes each load by $O(\delta B)$ because the squared deviations of the six centers sum to a fixed positive number. Apply the centered solve, then rotate its perpendicular directions to the actual ones. The residual has zero sum and zero actual pairing and norm at most $C'\delta B$ per vertex, since each vertex has $O(d)$ channels. Choose $\delta$ for contraction and iterate. The resulting exact corrections have norm $O(B/d)$ on each channel. Thus the final auxiliary currents have size $O(1/(pd))$.

## 4. Realization and budget

At the crossing $X$ on each channel use two windows at displacements $[h,2h]$ and $[-2h,-h]$, $h=c_0\rho$. For its current vector $c$ the combination $q=c_2-Xc_1$ equals the prescribed entropy divided by the signed slope difference. Hence $|q|\asymp\rho w/(pd)$ and $|c_1/q|=O(1/\rho)$. The corresponding ratios on the windows have opposite signs and absolute values at least $1/(2h)$. For small enough fixed $c_0$ this gives a strictly positive combination of their columns. At unit transmission each window supplies at least $c' w h^3$ in absolute $q$, since the auxiliary crossings are bounded and the contact crossings are $O(\log(2+|t_i|))$, with fixed slope gaps. Here $H$ is chosen sufficiently large as in Section 6 of the resource theorem. Thus the window coefficients are $O(1/(pd\rho^2))$.

For each probe, separate mode sets by partition and partner type, splitting contact partners further by their finitely many ordering lists. Within a set, the same modes can be reused because the crossings are separated by at least a constant times $p^{-2}$ for contact lists and $d^{-1}$ for auxiliary lists, using the distinct offsets within every block. Shrink $c_0$ if necessary. Allocate a common integer multiplicity strictly above the coefficient bound, with equal interior transmissions on the parallel pairs. This takes $O(1/(pd\rho^2))$ modes per vertex, since $pd\rho^2\le1$. The full internal graph is connected, because each pair of blocks from different partitions has a common position and each auxiliary block is connected.

Give each contact one additional mode for the lead selector alone. Use the grid in [Sections 2 and 4](selector.md) with dimensions $r,d$ in place of $m,m$, taking $P=aa^\top\otimes I_d$, $Q=I_r\otimes bb^\top$. No cycle layer is needed. This rational approximation costs at most $r+d-2$ internal neighbors per contact. On internal modes apply the [rational gate construction](../2026-12-19-contacts/rational.md) **separately within each block and partition**. Arbitrary filling of a block costs at most $8d-1$ neighbors. Take the direct sum of all these matrices. Sharing a probe state between its mode sets couples their currents while preserving the structural zeros of the direct sum. Thus the largest internal degree is at most $18d$, independently of approximation order.

As in [the exact balance proof](selector.md), use the four grouped intercept shifts, together with two window coefficients per edge of a spanning tree of the internal construction. For repeated edges select just one of their copies in the tree. The internal derivative is invertible on the reduced balances by strict bracketing and leaf elimination. The external targets do not depend on the internal controls in the ideal device. Approximation is uniform in the integrated moments on a sufficiently small compact parameter ball. In particular the lead selector may introduce extra internal currents on the contact modes, but these vanish in the limit. Brouwer restores the exact balances and heat with power change below $\rho$. The number of modes is at most $C/(d\rho^2)$ after including the $2p$ contact modes.

Finally let $d$ be the largest power of two below $d_*/32$ and $r$ the largest power of two at most $\min(d,N/(8d))$. Then $8p\le N$, $18d\le k$, $p\asymp L$ and $d\asymp d_*$. If $M\ge Cp^4/d$, take $\rho=\max(p^{-4},\sqrt{C/(Md)})$, which satisfies (2). Otherwise the one-mode result attains loss $O(L^{-2})$, the required order in this range. This completes the proof.
