# Disconnected pairs suffice for the full reciprocal limit

At the [matched saddle](../2026-12-19-support/matched_saddle.md), allow arbitrarily many one-mode floating probes. Require their internal graph to have maximum degree one, so that no probe communicates with more than one other probe. Each lead still has just one mode. Optimize reciprocal measurable unitary scattering on the whole line. Every probe separately balances particle and energy current. Count no external heat or work beyond the leads at temperatures 2 and 1, potentials $0,v$, with $k_B=h=1$.

**Proposed theorem.** Even with all probe temperatures strictly between 1 and 2 and the above degree restriction, the power supremum at the direct maximum-power heat $Q_*=1.520925068455\ldots$ or under that cap is precisely the unrestricted value
$$
                     .43162296413<P_m<.43162296414 .
$$
The approximating sequence may use the fixed optimal bias $v_m$. Each scattering operation is a collection of disjoint swaps. No finite probe count attains the value. The [forest bound](../2026-12-19-ring/forest.md) limits the rate of approach. By contrast, with no internal link at all even a growing number of one-mode probes cannot approach the limit.

The two probes of a pair can separately meet either lead. Different pairs share the external leads but have no internal connection. They need not form balanced engines when considered with a full copy of the lead spectra. Lead capacity must instead be allocated at each energy. We give an exact allocation and restore exact heat at the end.

## 1. A signed planar decomposition

Take two finite lists of points $(x_i,z_i)$, each strictly increasing in both coordinates in its own order. Let every secant slope within either list lie in $(1/2,1)$. Give each point a nonzero signed weight $q_i$. Within a list the signs may change at most once, in either direction. Suppose
$$
                 \sum_i q_i(1,x_i,z_i)=0.                 \tag{1}
$$
We can divide these weights without reversing any sign into groups, each satisfying (1) on at most four points. In each group the points can be assigned to two nonempty blocks of size at most two so that each block lies on an affine line of slope strictly between $1/2$ and 1.

For the first assertion repeatedly choose a nonzero nonnegative dependence among the signed columns $\operatorname{sign}(q_i)(1,x_i,z_i)$ with minimal support. It uses at most four columns, since otherwise two independent null vectors would permit shifting to the boundary of the positive orthant on its support. Subtract the largest feasible multiple from the available absolute weights. At least one point disappears each time. Every group contains both signs.

Within each group of two or three points the claim follows by pairing points on the same list if necessary and giving a singleton any admissible slope. For four points we need only treat three from one list and a fourth $c$ from the other. The first three have total weight $S=-q_c\ne0$. Reverse all signs if needed to take $S>0$. If the first three are positive, their weighted center $c$ has an admissible secant to the leftmost of them. Otherwise among the three choose a negative point $i$ adjacent to the change of sign. All the nonzero terms $q_j(x_j-x_i)$ for the other two have the same sign. Thus
$$
 (x_c-x_i,z_c-z_i)=S^{-1}\sum_{j\ne i,c}q_j(x_j-x_i,z_j-z_i)
$$
has slope a convex combination of two admissible slopes. Pair $c$ with $i$ and the remaining two together. This proves the assertion.

## 2. Source of the signed points

Use $x=E-v_m$, the optimal open contact region $\Omega$ outside the direct interval, the lead logits $a_H=(x+v_m)/2,a_C=x$ and optimizing return logits $Z_l(x)$. Put $F(a)=(1+e^a)^{-1}$ and $j_l=F(a_l)-F(Z_l)$ for $l=H,C$. The saddle gives
$$
        \sum_l\int_\Omega (1,x,Z_l)j_l\,dx=0.                 \tag{2}
$$
The first two equations are balance and the third is zero internal entropy reserve. The optimal shifts have the signs of affine prices so each $j_l$ changes sign at most once. The [temperature bounds](../2026-12-19-thermal/thermal.md), Section 6, give $1/2<Z_l'<1$ on the full line. The curves are analytic and nonaffine. In particular the hot shift is unbounded but sublinear at positive infinity. All three moments converge absolutely.

For $0<\delta<1/4$ retain direct transfer and aim for contact densities $(1-2\delta)j_l$. Truncate the contacts to compact finite unions of intervals lying in $\Omega$ away from zeros of $j_l$, then correct the densities so that (2) holds exactly. More precisely use $h_l=\alpha_l j_l$ on these compact sets and zero elsewhere, with
$$
                        1-3\delta\le\alpha_l\le1-\delta .
$$
The omitted absolute moments can be made arbitrarily small. Three small disjoint hot intervals in the retained set give independent moment columns by nonaffinity and continuity. Fix them before truncation and solve the three linear equations for a constant change of $\alpha_H$ on each. Hence the achieved lead moments can be arbitrarily close to the targeted ones.

Split each retained set into bins of length at most $s$, with fixed current sign on each bin. Take as its weight $q_i=\int h_l$ and as $(x_i,z_i)$ the mean of $(x,Z_l(x))$ weighted by $|h_l|$. The two lists obey (1). Between two distinct bins on the same list the slope is the weighted mean of secant slopes, with an additional positive weight given by the distance in $x$. On the full compact hull of both sets all such slopes stay a fixed positive distance from both endpoints. Apply Section 1. Each fractional share of a bin inherits the same fraction of its current density.


## 3. A single link per group

In a group put one probe on each of the two affine lines through its blocks, using slope $3/4$ for singletons. Write $L_i(x)$ for the two logits, $i=1,2$. The demands from the assigned contacts, in units of particle and $x$ moments, are $b=(J,W)$ and $-b$ by (1). For an affine function $L=A+Bx$ use $L[b]=AJ+BW$. The construction gives
$$
                         (L_2-L_1)[b]=0 .
$$
Indeed each assigned bin share has the same average of its probe's affine logit as of the prescribed return logit. If $b\ne0$, replace $L_2$ by $L_2+\epsilon(J+Wx)$ for sufficiently small $\epsilon>0$. This preserves the strict slope range and gives
$$
                      (L_2-L_1)[b]=\epsilon(J^2+W^2)>0            \tag{3}
$$
for the new lines. Keep both lines if $b=0$.

Realize every assigned current density at the lead by dividing it by the occupation difference with the actual probe. Before the perturbation, $|L_i-Z_l|\le2s$ on an assigned bin by the slope bounds and the common mean. For small enough $s$ and then small perturbations the occupation differences have the required signs and magnitude at least $(1-\delta/2)|j_l|$. Here $|j_l|$ has a strictly positive minimum on the retained sets. Thus external transmissions are nonnegative and the total per lead on the contact region is at most $(1-\delta)/(1-\delta/2)\le1-\delta/2$. This step preserves every assigned current exactly.

For $b\ne0$ one bounded nonnegative internal transmission with compact support, possibly exceeding one, can realize $b$ flowing out of probe 1. Indeed the occupation difference $f_1-f_2$ has the sign of $L_2-L_1$. If this affine difference has no slope, take two short bands on opposite sides of $W/J$, with the same occupation sign as $J$. Positive multiples of their moment vectors give $b$. Otherwise let $u$ be its root and $d$ its slope. By (3), $d(W-uJ)>0$. On each side of $u$ take a short interval and normalize its vector of integrated moments of $f_1-f_2$ to have second component one in coordinates $(1,d(x-u))$. Its first component can be made arbitrarily large with either sign by taking intervals close enough to $u$. Bracket $J/[d(W-uJ)]$ and combine the two positive multiples exactly. This includes $J=0$. For $b=0$ use no link.

## 4. One-mode realization and exact heat

Duplicate each pair sufficiently many times, dividing all its external and internal transmissions equally among its copies. Each copy stays balanced. Make the internal transmissions at most $\delta/2$ and the external sums at each individual probe at most $1-\delta/2$. On the contact region allocate fraction $1-\delta/2$ of the probability to a bipartite matching of leads to probes. This works by the row and column bounds and the bipartite matching polytope, including partial matchings. Use the remaining fraction for internal swaps, which share no vertices across links. On the direct interval use full direct transmission, with disjoint internal swaps as required. The finite mixtures may be selected measurably, for example by enumerating the finitely many affinely independent vertex sets of the polytope and taking the first valid barycentric representation. The [atomless purification argument](../2026-12-19-current-projection/README.md) gives a single measurable schedule preserving every integrated particle and energy current. Unused modes reflect. No coupling between different pairs is introduced.

The hot heat on the original separate contacts is strictly positive. Their power is positive since the direct part alone cannot exceed the direct maximum, and the contact entropy inequality with (2) then gives positive heat. By taking the omitted moments and corrections small enough relative to $\delta$, the constructed heat is therefore strictly below $Q_*$, with heat and power tending to $Q_*,P_m$ as $\delta\downarrow0$. For exact heat, mix with a direct swap on $E<0$ at the same bias, reflecting all probes. This has hot heat at least $\pi^2/3-e^{-v_m}>Q_*$ by particle-hole reflection in the Fermi integrals. Its weight tends to zero. Purify this last mixture as above. This proves the lower bound at equality and under the cap. The reverse inequality is the unrestricted saddle theorem.

Finally, a network with no internal links has internal capacity sum zero in the [forest theorem](../2026-12-19-ring/forest.md), giving a uniform positive gap. This identifies one as the least possible maximum internal degree for convergence. The proof can require many copies when the excess in (3) is tiny. It supplies no useful finite rate, stability margin, pole count or experimental operating tolerance.
