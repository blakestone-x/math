# A single open path attains inverse-linear loss

Use [the matched engine](../2026-12-19-disconnected/pairs.md) with unrestricted probe temperatures. For $N$ one-mode probes whose only internal links form a path, we propose
$$
                       \Delta_N\asymp N^{-1}.
$$
The same order therefore holds for arbitrary forests. The lower bound already follows from [the forest theorem](../2026-12-19-ring/forest.md). We give the construction. All constants below are independent of the large integer $n$, and $\epsilon=1/n$. We use $O(n)$ probes, exact balances, and power loss $O(\epsilon)$ under either matched heat convention.

Order a path from left to right. Let $J_i,W_i$ be the cumulative particle and energy demands from external contacts through vertex $i$, using coordinates $(1,x)$. These are the required currents on edge $(i,i+1)$, oriented to the right. Write the probe logits as $A_i+B_i x$. Our construction has two outer portions with $J_i=0$ and a middle with
$$
 |J_i|\asymp\epsilon,\qquad W_i\asymp1.
$$
Two disjoint contact bands on opposite leads can inject energy with zero net particle current, making the first portion possible. The middle portion operates at either sign of the small particle current.

## 1. Preparing the contact amounts

Use the matched saddle at voltage $v_m$ and the same notation as in [the cone proof](../2026-12-19-disconnected/cone.md). Here both leads have their original sign. Write $j_l=F(a_l)-F(Z_l)$ and use the three ideal coordinates $(q,m,zq)$ of a labeled contact bin, meaning the integral of $(1,x,Z_l)$ against its assigned current. When $q\ne0$ denote its mean abscissa by $\xi=m/q$ and mean logit by $z$. We use only bins of one current sign. The full ideal contact integrals of the three coordinates sum to zero.

We first describe signed contact amounts to be realized later by actual transmissions. Take a small depletion of the ideal densities on their two rays. Put $u=1+|x|$, $r_l=\min(1,|x-x_l^0|)$. Delete $r_l<\sqrt\epsilon$ and $|x|>C_0\log n$, choosing $C_0$ large so that the omitted absolute moments are $O(\epsilon)$ by simple zeros and exponential decay. Use on the rest densities with the sign of $j_l$, at most
$$
                     (1-A\epsilon u^4/r_l)|j_l|                    \tag{1}
$$
in magnitude, for a fixed large $A$. We will arrange this margin for any prescribed $A$. These weights cost $O_A(\epsilon)$ in absolute moments by the simple zeros. The densities on the retained regions can be kept at least $|j_l|/2$ for sufficiently large $n$.

**Reserved pairs of contacts.** On small intervals of the return coordinate $z$ about $-2$ and $1$, both leads have unique contact points $x_H(z)<x_C(z)$ before the direct interval. This follows from monotonicity and the strict separation on the left in the cone proof. The hot current is negative on the first interval and positive on the second, and the cold one has opposite sign on each. At each return interval reserve equal constant absolute densities in $dz$ from the two leads, sufficiently small and positive to use less than one eighth of the available density on either. These are the two outer portions. Their total particle and third coordinates vanish separately, and their energy coordinates are $W_->0$ and $-W_+<0$. Divide each interval into $n$ equal subintervals. Each subinterval gives one vertex, combining its two lead contacts with opposite particle amounts and equal mean $z$. Each contributes energy of the same sign throughout its portion. Order the subintervals consecutively.

On a further small compact interval of $z$ with the same properties reserve $L_0 n$ additional pairs of this kind, by equal subdivision, each of the two contact amounts of absolute size $\lambda\epsilon$. The integer $L_0$ can be any sufficiently large fixed constant and $\lambda>0$ sufficiently small depending on it. These will be used as **two consecutive vertices** per pair in the middle, with one contact at each vertex. Their total absolute energy contributions are less than $\min(W_-,W_+)/100$. Their three-coordinate sums within each pair have zero first and third entries. They will allow corrections of the probe logits while keeping all contact amounts unchanged.

**Three individual contacts.** Reserve three more compact single contacts with particle amounts $+\epsilon,-2\epsilon,+\epsilon$. The first and last have mean $z$ within $O(\epsilon)$ of the last left outer subinterval and the first right outer subinterval respectively. Use the lead with positive current at each required return. The middle negative contact can be anywhere in a fixed compact interval of negative current. All these reservations use intervals of length $O(\epsilon)$ with fixed slack, by taking sufficiently large width constants. The combined reserved absolute densities, including the outer portions and additional pairs, can everywhere be kept below $|j_l|/3$. The three individual contacts have aggregate first coordinate zero and other coordinates $O(\epsilon)$.

**Remaining contacts.** Make the total first and second coordinates of all contact amounts zero, and the total third coordinate of the remaining contacts zero. These conditions are achieved by starting with total densities
$$
 (1-D\epsilon-A\epsilon u^4/r_l)j_l
$$
on the retained regions including the reservations. Add multiples of $j_H$ on three fixed disjoint compact hot intervals. The integrated three-coordinate columns are independent by nonaffinity as in [the pair proof](../2026-12-19-disconnected/pairs.md). The corrections are $O_A(\epsilon)$ independently of fixed $D$ for sufficiently large $n$, because the full ideal integrals vanish, and the only nonzero prescribed third coordinate is $O(\epsilon)$ from the individual contacts. These constants can be chosen before assigning the correcting shifts on the probes below. As in the pair proof the separate ideal contacts give positive hot heat. Thus taking $D$ sufficiently large gives (1) and heat below the target, with both power and heat deficits $O(\epsilon)$.

Split the remaining contacts into bins of lengths at most $C\epsilon u^3$ by partitioning in the coordinate with derivative $u^{-3}$ at spacing $\epsilon$. This gives
$$
 \sum_{\rm bins}(1+|\xi|+|z|)=O(n).
$$ Indeed lengths are $o(1)$ uniformly by the cutoff, and $\int_\mathbb R u^{-2}\,dx<\infty$. Include the endpoints of the retained regions and the finitely many cuts below. The absolute values of the three coordinates per bin are at most $C\epsilon e^{-\sigma|\xi|}$ for some fixed $\sigma>0$ by exponential tails. Use a sufficiently small fixed mesh factor, or split individual bin densities proportionally, to bound every particle amount by $\epsilon/20$. All count and size estimates hold independently of the fixed constants $A,D$ and the number of reserved correcting pairs for sufficiently large $n$.

## 2. Small groups balancing particles and the logit coordinate

Partition the remaining bins, splitting amounts proportionally when needed, into groups of at most three cells satisfying
$$
                    \sum q_i=\sum z_i q_i=0.                        \tag{2}
$$
We require the sum over all resulting cells of $1+|\xi_i|+|z_i|$ to be $O(n)$, and any one group to contain at most one cell outside a fixed compact interval. The total absolute energy contributions from groups with a cell outside that compact interval should be less than $\min(W_-,W_+)/100$. We verify these requirements explicitly.

Keep aside four compact collections of bins at two separated small return intervals on which both leads have opposite nonvanishing currents. At each of the two returns make both signs available. They retain a fixed positive total of each sign after all reservations, and use meshes of full bins with absolute amount between $c\epsilon$ and $\epsilon/20$, adjusting the subdivisions of the fixed intervals by rounding. A large cutoff $T$ separates $|\xi|>T$ from the compact cells. Include cuts at $\pm T$. Each far cell can be combined with two of the compact bins to give (2), using one bin at each return. Indeed $z_i$ of the far cell lies outside both small return intervals. Linear interpolation extended to $z_i$ determines the required signed amounts in the two bins. Their signs depend only on the sign and side of the far cell, and both magnitudes are at most $C(1+|z_i|)|q_i|$.

For sufficiently large fixed $T$ the bound per far cell is below $c\epsilon/2$ and the required totals are arbitrarily small by exponential decay. These groups have the asserted small total absolute energy, including the compact allocations. Use the first available bin of each required sign, exhausting a fraction of the far cell if necessary before switching compact bins. Each far cell can exhaust at most one initially partial bin of each kind, as any full bin can accommodate the remaining amount. Thus the splitting factor is bounded. After these groups are removed the compact bins still sum to zero in the two coordinates. Split them by successive minimal positive dependences of the signed columns $(1,z_i)$, as in the planar decomposition of [the pair proof](../2026-12-19-disconnected/pairs.md). Each dependence uses at most three bins and exhausts at least one. This proves the assertions, since all compact coordinates are bounded.

## 3. Ordering and the two scales of cumulative current

Place the first individual positive contact after the left outer portion. Then place all compact groups, ordered with nonnegative total energy first, then negative. Add the groups with a far cell of negative return, then the individual negative contact, then the groups with a far cell of positive return. Close with the last individual positive contact and the right outer portion.

Insert the additional correcting pairs inside this middle portion. Before and after each group put at least one such pair and use a total number for that group comparable to $1+\sum_{i\text{ in group}}|z_i|$. Call the group with those pairs a block. Use any spare pairs in separate single-pair blocks inside the middle. The count estimates allow a sufficiently large fixed $L_0$. They are independent of $L_0$ by the bounds on the remaining densities, which only require the correcting pairs to use a sufficiently small total mass. Each block has the two zero sums (2).

The cumulative amounts satisfy
$$
 \tfrac12\epsilon\le |J_i|\le2\epsilon,\qquad
 c\le W_i\le C                                                       \tag{3}
$$
on every edge between the first and last individual contacts. The particle estimate follows from (2), the three individual amounts and the small sizes of all cells within a group or a correcting pair. The sign of $J_i$ is positive until the negative individual contact and negative thereafter. In particular $J_i z_i\le0$ on leaving any far cell. For the energy bound the two ends of the middle have positive cumulative energies $W_-,W_+$. The energy change within a group is $O(\epsilon)$ and all cumulative changes from far groups, individual contacts and correcting pairs together are small compared to both end values. The ordering of the compact groups therefore gives (3). The upper bound also follows from the total absolute moments.

On the edges before and after this middle the cumulative particle current is zero, and the energy current is positive and bounded. All the properties so far describe contact amounts, before realizing the probes themselves.

## 4. Positive temperatures with controlled internal occupations

In this section indices $i=1,\ldots,m$ refer only to the middle vertices, starting and ending with the two individual positive contacts. Put $J_0=0,W_0=W_-$ and $J_m=0,W_m=W_+$. Each middle vertex has one contact with amount $q_i$, mean energy $\xi_i$ and original mean return $z_i$. Prescribe entropy on each middle edge $i<m$ by
$$
                  R_i=L\epsilon^2(1+|z_i|+|z_{i+1}|)                \tag{4}
$$
for a large fixed $L$. Its sum is $O_L(\epsilon)$. Assign the edge costs to blocks so that the total allocated to a block with $s$ correcting pairs is at most $C L\epsilon^2 s$. Internal edges of a block go to that block. Each boundary edge has bounded return coordinates and may be charged to either adjacent block, or to a neighboring block if two individual contacts happen to be consecutive. There are at most three individual contacts.

Replace $z_i$ by $\widehat z_i=z_i+\delta_i$ on just the first vertex of each correcting pair. Choose $q_i\delta_i$ equal to minus the allocated cost of its block divided by the number of correcting pairs in that block. All other shifts are zero. Thus $|\delta_i|\le C L\epsilon/\lambda$ and within any prefix of the middle
$$
                  \sum_{j\le i}\widehat z_j q_j+\sum_{j<i}R_j
                         =O(\epsilon).                              \tag{5}
$$
The constant here can be chosen independently of fixed $L$ for sufficiently large $n$. Indeed the original partial sums in (2) cost $O(\epsilon)$ even within a group, by the cell bounds, the individual contacts and the consecutive pairing. The corrections and costs cancel exactly on complete blocks up to boundary edges. Each block has $O(1+\log n)$ correcting pairs, so the unmatched cost at a partially traversed block is $O(L\epsilon^2(1+\log n))=o(\epsilon)$.

Choose a sufficiently large fixed $K$ independently of $L$, and put
$$
 \begin{aligned}
 H_i &= K\epsilon+\sum_{j\le i}\widehat z_j q_j+\sum_{j<i}R_j,\\
 B_i &=\frac{H_i-\widehat z_i J_i}{W_i-\xi_i J_i},\qquad
 A_i=\widehat z_i-B_i\xi_i .
 \end{aligned}                                                      \tag{6}
$$
The denominator stays bounded below since $|\xi_i|=O(\log n)$ and (3) holds, including the terminal energy $W_m$. The numerator is positive and of size at most $C\epsilon(1+|z_i|)$ by (5), the choice of $K$ and the sign property on far cells. This yields
$$
             0<B_i\le C\epsilon(1+|z_i|),\qquad |H_i|\le C\epsilon,  \tag{7}
$$
with constants independent of the fixed $L$ for sufficiently large $n$.

For the affine logit $L_i(x)=A_i+B_i x$ one has
$$
 A_iJ_i+B_iW_i=H_i,\qquad
 A_iJ_{i-1}+B_iW_{i-1}=H_i-\widehat z_i q_i.
$$
Subtracting at the two ends of an edge gives exactly
$$
 (A_{i+1}-A_i)J_i+(B_{i+1}-B_i)W_i=R_i.
$$
Moreover at the required mean energy $X_i=W_i/J_i$ the two logits are
$$
                        H_i/J_i,\qquad (H_i+R_i)/J_i .
$$
They stay uniformly bounded by (3) and (7), even for a vertex assigned a far external contact. Their difference has sign $J_i$ and magnitude at least $L\epsilon(1+|z_i|+|z_{i+1}|)/2$ there. By (7), choosing $L$ sufficiently large preserves at least half this difference throughout $|x-X_i|\le1$. The logits on these windows stay bounded independently of $L$ for sufficiently large $n$. Thus each half-window at full transmission carries particle current of the required sign and absolute size at least $c L\epsilon$. Choose $L$ sufficiently large for this to exceed $2\epsilon$. The two mean energies bracket $X_i$, so coefficients in $[0,1]$ give exactly $(J_i,W_i)$. The shifts in (5) are crucial for choosing this large constant without losing the occupation lower bound.

## 5. The outer portions

Assign to each outer vertex intercept $A_i$ equal to the shared mean logit $z$ of its two contacts. Continue the middle slopes to the left and right, increasing by $\epsilon^2$ at each edge in path order, including the interfaces. In (6), $B_1=K\epsilon/W_-$, since $J_0=0$. Taking $K>2W_-$ in addition to the earlier conditions ensures all slopes remain positive. They are $O(\epsilon)$ in both outer portions. Consecutive intercepts differ by $O(\epsilon)$, including at the interfaces by the choice of the first and last individual contacts.

On each of these edges the two lines cross at $X=O(1/\epsilon)$ with bounded logit. Use the two windows
$$
                a\epsilon^{-2/3}\le\pm(x-X)\le2a\epsilon^{-2/3}
$$
for sufficiently large fixed $a$. The logits remain bounded independently of fixed $a$ for sufficiently large $n$. Their difference is $\epsilon^2(x-X)$. The two full windows thus carry opposite particle currents and positive moments relative to $X$, each at least $c a^3$ by the Fermi derivative on the bounded logit range. Choose $a$ large enough to exceed the required energy current on every such edge. Positive coefficients at most one realize zero particle current and exactly that energy current by combining the two moment columns. This finishes every internal demand.

## 6. External realization and one-mode routing

The logit on every assigned bin differs from its ideal return by at most
$$
                         C\epsilon(1+|x|)^3 .
$$
Indeed on a middle bin this follows from its width, the bounded derivative of the ideal profile, (7) and the correction shifts. On an outer bin both contacts have the same mean logit and width $O(\epsilon)$ on compact sets, and the slope is $O(\epsilon)$. Each individual contact and each reserved correcting contact also has width $O(\epsilon)$ on a compact set. All constants are independent of the initial margin $A$ for sufficiently large $n$.

Uniformly $|j_l|\ge c\,r_l g(Z_l)$ with $g=-F'$, by simplicity of the zero, nonvanishing elsewhere and the tail asymptotics. Since $|(\log g)'|\le1$, the relative error in each occupation difference is therefore at most $C\epsilon u^3/r_l=o(1)$ uniformly. Choose $A$ large enough in (1). Divide each prescribed signed density by the actual occupation difference on its assigned probe. The resulting transmission is nonnegative and total usage at each lead is at most one. Thus all assigned amounts and hence the balances and the heat and power estimates hold exactly.

For clarity, the fixed constants do not require a circular choice. The outer return intervals, their fixed weights, compact supplies and cutoffs are chosen first. The uniform cell bounds and count constants use only a total magnitude between $|j_l|/2$ and $|j_l|$ on retained intervals and the one-third bound for reservations. Thus $L_0$ and then $\lambda$ can be fixed, followed by $K,L,a$ using the estimates above. Finally choose $A$ and then $D$, and take $n$ sufficiently large for these constants.

Use a fixed number of identical copies of the entire path, dividing every transmission by the copy count, say sixteen. At each energy in the contact region the leads are assigned probes by a mixture of bipartite matchings using the external marginals. The total external usage at any probe is at most $2/16$. Each internal edge has prescribed usage at most $1/16$. Process internal edges in any order, allocating the required measure of times in the mixture when both endpoints are free. At most $4/16$ is lost at the external contacts and at most $2/16$ to previously allocated neighboring edges. Thus there is always enough room. On the direct interval the direct swap is independent of every internal operation. These finite mixtures may be selected measurably and purified exactly as in [the pair proof](../2026-12-19-disconnected/pairs.md), preserving every individual integrated transfer. To obtain exact heat mix with a bounded-support direct-only operation of strictly larger heat at the same voltage before purification. Its weight is $O(\epsilon)$ as there.

Finally concatenate the copies in alternating orientations by joining identical terminal probes on fresh bounded intervals above all existing operations. Their occupations are identical, so full swaps change no currents. These links have positive transmission, as do all original path edges since each carries positive integrated energy current. The graph is a single path. There are $O(n)$ one-mode probes in all, proving the upper bound after rescaling the input count by a fixed factor.
