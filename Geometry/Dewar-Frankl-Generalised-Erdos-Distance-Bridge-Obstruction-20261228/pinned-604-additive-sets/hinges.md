# Comparing both arms of a hinge at once

Blake Stone research repository · 27 December 2026 · Proposed extension of the [equal-distance matrix paper at d601803](https://github.com/blakestone-x/math/blob/d6018036/Geometry/Dewar-Frankl-Generalised-Erdos-Distance-Bridge-Obstruction-20261228/beyond-bridgeless/operator.tex)

## Result

Let $P$ be any set of $n$ distinct points in the Euclidean plane and $L=\log(2n)$. A hinge has a center and two labeled endpoints, each different from the center. Compare two hinges with the same ordered pair of arm lengths. Each arm comparison determines a unique direct motion taking one directed segment to the other and a unique orientation-reversing motion. Choose either orientation separately for each arm. A motion has **richness** $k$ when it maps exactly $k$ points of $P$ to points of $P$. Its scale is $h=2^{\lfloor\log_2 k\rfloor}$.

For each pair $z$ of centers prescribe an arbitrary relation $R_z$ on the two dyadic scales. Suppose each row and each column has at most $B$ entries, with $B\ge1$. The proposed bound for the number of ordered equal-record comparisons obeying this relation is

$$
                  O(B n^4 L).                                      \tag{1}
$$

For example the second scale can be any permutation of the first, chosen separately for every pair of centers. Richnesses within a factor of two are another example with $B\le3$. Allowing all four choices of orientations costs only a factor four.

Use any family $\mathcal H$ of $m\ge\delta n^3$ positive-arm hinges with $H$ distinct records. Choose a uniform family member, then a uniform family member with the same record. If the probability of satisfying the relation is $q$, then

$$
                   H\gg_\delta \frac{q^2 n^2}{B L}.                 \tag{2}
$$

In particular constant probability and bounded $B$ give the **sharp hinge lower bound on that class**. The unrestricted second moment has size $O(n^4 L^2)$, attained on grids. No positive lower bound on $q$ for arbitrary sets is asserted.

## Geometric input

Use the projective lines for ordered point matches from §§2–3 of the linked manuscript. For direct motions use $P\times P$. For reverse motions reflect the second copy before applying the same construction, using the caps for the union of both copies. In each family of $n^2$ lines a point of concurrence represents a motion, including translations via the projective chart. The total number of lines through a point is at most $n$. A pair of different meeting lines gives a positive-length comparison. We use just the following two inputs from the manuscript.

* For any $s$ lines, the set of intersection points incident to one of them and at least one other line has at most $C n^2\sqrt{s}$ incidences with the **full** family. This is its incidence lemma with $m=n^2$.
* For any $s$ lines, the number of points on at least $t$ of them, $t\ge t_0$ for an absolute constant $t_0$, is at most $C(s^{3/2}/t^2+ns/t^3+s/t)$. This is the rich-point estimate there, from the Guth–Katz incidence bound. For the full family at $2\le h\le n$ the number of points with total multiplicity at least $h$ is $O(n^3/h^2)$. For bounded $h$ use the first input with the whole family.

This note is conditional on these geometric inputs. In particular the first estimate is part of the concurrent research draft. The full-family tail implies that on any $u$ distinct intersection points the **sum** of total multiplicities is $O(n^{3/2}\sqrt u)$, by summing the decreasing rearrangement.

## A square sum over the scales

For either line family let $d_h(z)$ be the number of other lines meeting line $z$ at a point of full multiplicity in $[h,2h)$. We prove

$$
              \sum_{z,h} d_h(z)^2\ll n^4 L .                       \tag{3}
$$

For each $h$ choose a subset $\mathcal B_h$ of lines, of size $s_h$, with repetitions across scales allowed. Write $S=\sum_h s_h$. We first show

$$
 \sum_h\sum_{z\in\mathcal B_h}d_h(z)
 \ll n^2\sqrt S+n^{3/2}\sum_h s_h^{3/4}.                            \tag{4}
$$

At a point of full multiplicity $k\in[h,2h)$, let $r_h$ count the lines of $\mathcal B_h$ incident there. Its contribution is $r_h(k-1)$. If $r_h<t_0$, apply the incidence lemma once to the **union** of the selected line sets. Every point belongs to just one full scale and its contribution is at most $t_0 k$. This costs $O(n^2\sqrt S)$.

For the rest use doubling ranges $t\le r_h<2t$ starting at $t_0$ (take $t_0$ a power of two). For each $(h,t)$ the number of such points is at most

$$
 C\left[\min\{n^3/h^2,\ s_h^{3/2}/t^2\}
                   + n s_h/t^3+s_h/t\right].
$$

Assign the points to three groups of these respective capacities, with a harmless factor of two. To avoid any rounding issue one can assign fractional masses adding to one per point, with the indicated upper bounds on group totals. The decreasing-rearrangement estimate holds also for point weights at most one by filling the largest multiplicities first.

For the first group use contribution $O(ht)$ per point. At fixed $h$ the sum is at most

$$
 C\sum_t\min\{ n^3 t/h,\ h s_h^{3/2}/t\}
                 \ll n^{3/2}s_h^{3/4} .
$$

The two geometric sequences cross at $t=h s_h^{3/4}/n^{3/2}$, and restricting the sum only decreases it. **For the other groups fix $t$ first.** Pool all $h$. Full scales are disjoint and the pooled mass is $O(nS/t^3+S/t)$. The full-family rearrangement, using contribution at most $2tk$, gives

$$
 O\left(n^2\sqrt{S/t}+n^{3/2}\sqrt{St}\right).
$$

Summing over doubling values to $n$ costs $O(n^2\sqrt S)$. This proves (4). In particular the lower-order terms in the incidence estimate have been paid for just once across the full scales.

There are $J=O(L)$ scales. For the $S$ largest entries of the single array indexed by $(z,h)$, use $\sum s_h^{3/4}\le J^{1/4}S^{3/4}$ in (4). Thus entry number $S$ in decreasing order is at most

$$
 C(n^2 S^{-1/2}+n^{3/2}J^{1/4}S^{-1/4}).
$$

Squaring and summing up to $n^2 J$ costs $O(n^4\log(2n^2J)+n^4 J)$, giving (3).

This order cannot be improved in general. The square-grid construction in §4 of the matrix paper gives $\sum_{z,h}d_h(z)\gg n^3 L$ for direct motions. Cauchy–Schwarz on the $O(n^2 L)$ entries gives the matching lower bound in (3), even for the scale equality relation with repeated endpoints allowed.

## Consequences and the open step

For each center pair $z$, the number of comparisons respecting $R_z$ is at most $\sum_{(h,l)\in R_z}d_h^1(z)d_l^2(z)$, with the two orientation choices indicated by superscripts. Apply $2ab\le a^2+b^2$ and the two degree bounds. Summing (3) gives (1). In the sampling scheme each ordered comparison of a record of multiplicity $a$ has probability $1/(ma)$. The sum of the squared probabilities is $H/m^2$. Cauchy–Schwarz on (1) proves (2).

If $H=o(n^2/L)$ then even the **best** such relation of any fixed degree captures vanishing probability. In particular the logarithmic richnesses of the two arms separate by more than any fixed distance in probability, for all four choices of orientations simultaneously. This still permits the two scales to vary nearly independently. The following sections relax the degree condition.

For the family of all injective hinges, such a failure also forces $\max_xD_x(P)=o(n/\sqrt L)$, since distinct radii at one center give $D_x(P)(D_x(P)-1)$ records. By [the additive argument](extensions.md), it forces $E^+(P)=o(n^3)$. These conclusions hold on every fixed positive-density subset with the corresponding comparison law recomputed there. By the earlier motion theorem in the matrix paper all four richnesses must individually tend to infinity in probability as well. Ruling out this joint behavior for a counterexample, or proving the sharp support bound without doing so, remains open.

## Arbitrary sparse lists of scale pairs

We can allow **any** global list $R$ of $m_0$ pairs of scales, without row or column bounds. The number of comparisons whose two scales belong to this list is

$$
                   O\big(n^4(J+m_0)\big),                         \tag{5}
$$

where $J=\lfloor\log_2 n\rfloor$ for $n\ge2$. The list can depend on the point set and the orientations. The same bound holds if each center pair chooses any subset of that list. In particular one scale may predict the other by an arbitrary global function. This differs from (1), where the entire list itself may vary with the centers.

Here and below a star denotes decreasing rearrangement, with ties broken arbitrarily. Put $D(z)=\sum_h d_h(z)$, the same for both orientations. By the degree bound in §5 of the matrix paper,

$$
 D^*(j)\ll n^2 j^{-1/2}+n^{3/2}Jj^{-1/4}.                       \tag{6}
$$

For completeness, take the same $s$ selected lines at every scale in the proof of (4). The small multiplicity term costs $O(n^2\sqrt s)$ using the union. At fixed $t$ the number of points over **all** full scales is at most $C(s^{3/2}/t^2+ns/t^3+s/t)$ because the selected multiplicity is independent of the full scale. Pool these points before assigning capacities. The last two terms again cost $O(n^2\sqrt s)$ in total. The first group at each $h$ still has both bounds $O(n^3/h^2)$ and $O(s^{3/2}/t^2)$, so costs $O(n^{3/2}s^{3/4})$ per scale after summing over $t$. Divide by $s$ for (6).

In each orientation split $d_h=a_h+b_h$ as follows. At rank $j$ of scale $h$ set

$$
 a_h(z)=\big(d_h(z)-C_1 n^{3/2} j^{-1/4}\big)^+,\qquad b_h=d_h-a_h ,
$$

with $C_1$ larger than the implied constant in (4). Thus $b_h^*(j)\ll n^{3/2}j^{-1/4}$. The array of all $a_h$ together satisfies $a^*(j)\ll n^2 j^{-1/2}$. Indeed at threshold $t>0$ take $s_h$ equal to the **last** rank where $a_h>t$, or zero. The sum over the first $s_h$ entries of $d_h$ is at least $ts_h+C_1n^{3/2}s_h^{3/4}$. Apply (4) to those initial segments to get $tS\ll n^2\sqrt S$, proving the assertion without needing monotonicity of the remainders.

Discard the largest $\lfloor n^2/J^4\rfloor$ entries of $D$. Their entire contribution is $O(n^4 J)$ by summing the squares in (6). On the rest $a_h\le D\ll nJ^2$. Hence

$$
 \sum_{z\ {\rm remaining}}\sum_h a_h(z)^2
 \ll\sum_{j\le n^2J}\min(n^2J^4,n^4/j)
 \ll n^4\log(2J).
$$

The $a,a$ contribution uses the matrix with ones on $R$ and zeros elsewhere. Its norm is at most its Frobenius norm $\sqrt{m_0}$. Apply this pointwise in $z$, then Cauchy–Schwarz across $z$, for cost $O(n^4\sqrt{m_0}\log(2J))$. For any single allowed pair the mixed contribution is bounded by rearranging the two factors, giving $O(n^{7/2}\sum_{j\le n^2}j^{-3/4})=O(n^4)$. The $b,b$ term costs $O(n^3\sum_{j\le n^2}j^{-1/2})=O(n^4)$ per pair. Since $\sqrt{m_0}\log(2J)\ll m_0+J$, this proves (5).

Thus the probability on **any** $m_0$ scale pairs is $O_\delta(\sqrt{H(J+m_0)}/n)$ under the earlier sampling law. In particular if $H=o(n^2/L)$, the most probable $O(\log n)$ pairs together carry vanishing probability. For any fixed positive captured probability, the required list size is then $\gg_\delta n^2/H$, with a constant also depending on that probability.

## What if the centers choose an arbitrary function?

Suppose the second scale must equal $f_z(h)$ for a function that may depend on both centers and need not have bounded preimages. Let $M_h$ count the different possible outputs at $h$ across all centers. The following bound includes a loss for unrestricted variation.

$$
              O\left(n^4\left[J+\sum_h M_h^{1/4}\right]\right)
                        \ll n^4 J^{5/4}.                          \tag{7}
$$

Put $w_l(z)=\sum_{h:f_z(h)=l} d_h^1(z)$. Apply (4) with weights $w_l(z)$ to the second orientation by integrating threshold sets. Since $\sum_{j\le s}j^{-\gamma}\asymp s^{1-\gamma}$ for $0<\gamma<1$, the count is at most a constant times

$$
 n^2\sum_j j^{-1/2}w^*(j)+n^{3/2}\sum_l T(w_l),
 \qquad T(g)=\sum_j j^{-1/4}g^*(j).
$$

The $k$ largest entries of the entire $w$ array sum to at most the sum of the $k$ largest entries of $D$ padded by zeros, by grouping entries at a common center pair. Partial summation and (6) bound the first term by $O(n^4J)$. The functional $T$ is subadditive by rearrangement. Using (4) on just one scale gives $T(d_h^1)\ll n^{5/2}$. Splitting that function into $M_h$ disjoint restrictions multiplies the sum of $T$ by at most $O(M_h^{1/4})$. Indeed integrate the threshold-set inequality $\sum_i s_i^{3/4}\le M_h^{1/4}(\sum_i s_i)^{3/4}$. Sum over $h$ and apply subadditivity to obtain (7).

An abstract example explains the loss. Distribute $n^2$ indices $z$ as evenly as possible among labels $h_z$ from the $J$ scales. Take both arrays equal to $d_h(z)=n+nJ^{1/4}{\bf1}_{h=h_z}$. They satisfy (3), (4) and (6) up to constants. In (4) the extra contribution per scale is bounded by $nJ^{1/4}\min(s_h,\lceil n^2/J\rceil)\ll n^{3/2}s_h^{3/4}$. Yet $f_z(h)=h_z$ captures order $n^4J^{5/4}$. This is a limitation of those inequalities alone. No planar realization of this example is claimed.

## A sufficient condition using ordinary equal-distance comparisons

Write $Q$ for the number of ordered pairs of positive-length directed segments of equal length, allowing common points. There is a further sufficient condition for sharp hinge support that does not assume any scale prediction. In either orientation let $M_h$ count motions in the dyadic range $[h,2h)$ for $h=2,4,\ldots,2^J$. Set $\tau_h=h^2M_h/n^3$. The equality $Q=\sum_g k_g(k_g-1)$ over motions of richness $k_g\ge2$ gives $\sum_h\tau_h\asymp Q/n^3$. We have

$$
 \sum_z D(z)^2\ll n^4\left(L+\left(\sum_h\tau_h^{2/3}\right)^2\right).
                                                                    \tag{8}
$$

In particular $\sum_h\tau_h^{2/3}=O(\sqrt L)$ in **either** orientation gives $H\gg_\delta n^2/L$ for every dense family of hinges. This includes every set satisfying $Q=O(n^3 L^{1/4})$, since Hölder gives $\sum_h\tau_h^{2/3}\le J^{1/3}(\sum_h\tau_h)^{2/3}$. Equivalently, a failure of the sharp hinge bound forces $Q/(n^3 L^{1/4})\to\infty$. This is a necessary condition, with no claim of sufficiency for failure.

To verify (8), repeat the proof of (6) with $s$ selected lines. In the first group at scale $h$ replace the full-family bound by the actual count $M_h$. Its cost at that scale is at most

$$
 C\sum_{t\le 2h} ht\min(M_h,s^{3/2}/t^2)
 \ll\min(n^3\tau_h,n^{3/2}\sqrt{\tau_h}\,s^{3/4}),
$$

where the sum is dyadic. The first estimate uses $\sum t\ll h$ and the second sums the two geometric series around their crossing. Pool the other terms exactly as for (6). Divide by $s$ to obtain

$$
 D^*(s)\ll n^2s^{-1/2}
   +\sum_h\min(n^3\tau_h/s,n^{3/2}\sqrt{\tau_h}\,s^{-1/4}).
$$

The first term has Euclidean norm $O(n^2\sqrt L)$ over the ranks. For each $h$ with $\tau_h>0$ split the sum of squares at $s_0=n^2\tau_h^{2/3}$. Below that point the sum is at most $O(n^3\tau_h\sqrt{s_0})$, above it at most $O(n^6\tau_h^2/s_0)$. Both are $O(n^4\tau_h^{4/3})$. The triangle inequality gives (8). Finally, $\sum_zD(z)^2$ counts every positive-arm comparison allowing repeated endpoints. Cauchy–Schwarz on record multiplicities proves the support claim.

A useful check is a grid of size $m\asymp n/L^{1/4}$ augmented by generic points. The added points can be chosen sequentially so that new positive lengths are distinct from one another and from all old ones at each step, by avoiding finitely many circles and lines. Thus $Q\asymp m^3\log m+n^2\asymp n^3 L^{1/4}$. The grid alone contributes $\gg m^4(\log m)^2\asymp n^4 L$ hinge comparisons. More generally with $m\asymp n/L^a$, $0<a<1/4$, the hinge energy exceeds $n^4 L$ by an unbounded factor. Thus the exponent $1/4$ in this sufficient condition cannot be increased if one insists on controlling the entire second moment in this way. The example has many distinct records outside its grid.
