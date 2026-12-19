# Directional scattering has the same first loss below the three-channel limit

Take the assumptions of [the second-order theorem](../2026-12-19-second-order/second-order.md), with one mode per terminal, two individually balanced Fermi probes and arbitrary measurable scattering. Remove reciprocity entirely. In fact allow any measurable nonnegative transmission matrix with all row and column sums one, including reflection.

**Proposed theorem.** The same expansion holds:
$$
 \frac{P_{\max}(\delta)}{K_*\delta^2}
       =3-\mathcal C\sqrt\delta+o(\sqrt\delta),
 \qquad
 8.9168636931798<\mathcal C<8.9168636931799 .
$$
The two probes still have to approach the hot lead to attain the sharp correction. The direct interval still has to lie between the other two productive intervals, with zero limiting gaps in units of their widths. We assume the cited reciprocal proofs. There is no restriction on a rational order and no claim that a particular fixed scatterer attains the expansion.

## A common pair representation

At each energy use the convention $D_{ij}$ from $j$ to $i$ and $j_i=f_i-\sum_j D_{ij}f_j$. At occupation level $0<r<1$ let $e_i=\mathbf1_{\{f_i>r\}}$ and
$$
 u_i=e_i-\sum_j D_{ij}e_j .
$$
The positive and negative parts have equal total by the column sums. By the row sums a positive part lies on an occupied mode and a negative part on an unoccupied mode, each of size at most one. Pair them by a nonnegative array with the given margins, for instance their product divided by the common total or the zero array if this total vanishes. Integrate the array minus its transpose over $r$ to obtain $j_{ij}=-j_{ji}$. Then
$$
 j_i=\sum_j j_{ij},\qquad
 j_{ij}=t_{ij}(f_i-f_j),\qquad
 t_{ij}=t_{ji}\in[0,1],
$$
taking $t_{ij}=0$ at ties. Every step uses measurable operations. The two probe balances, the lead moments and the total entropy are unchanged, the last by testing the terminal currents against the logits with the appropriate sign. This single representation may be used throughout a sequence of estimates.

The array $t$ need not satisfy incident sums at most one. We will use the following surviving constraint. For $i,j$ distinct from one fixed terminal $o$ and distinct from each other, and $m=\pm1$,
$$
    [m j_{io}]_+ + [m j_{jo}]_+
       \le\max\{[m(f_i-f_o)]_+,[m(f_j-f_o)]_+\}.                \tag{1}
$$
Indeed each contributing pair is supported on the interval of occupation levels from $f_o$ toward its other endpoint on the specified side. The union has the length on the right, and at each level the capacity at $o$ is at most one. This also holds for any subset in place of two other terminals.

## Strict selection of one lead

Here are the precise uses of the leading bounds in [the rigidity argument](../2026-12-19-second-order/rigidity.md). In the [outer proof](../2026-12-19-two-probes/outer.md) both dual estimates, both contact moment identities, the escape inequalities and all entropy estimates use only the pair capacities in the common representation. In particular a contact current not on a physical link may be used as one of the $j_{ij}$. Every edge identity there follows by summing to the actual terminal currents. This covers divergent and coalescent slopes as well as vanishing and divergent biases. The strict separated-offset constants of the rigidity argument are unchanged.

In the remaining [four nearby crossing calculation](../2026-12-19-two-probes/analytic.md) the bounds outside the two-G case likewise use only independent pair capacities. They give a strict gap from three in the unit-mode case. In the two-G case the price takes only two values, on $H,A$ and on $B,C$. At fixed energy the sum of currents from the first group is its occupation sum minus the occupation sum arriving in its rows. The smallest possible arriving sum is the sum of the two smallest occupations since each incoming occupation has weight at most one and the weights sum to two. The largest uses the two largest occupations. Both choices are attained by exchanging the unwanted members of the first group with the desired members outside, reflecting all others. Thus either sign of the two-level price objective is maximized by an involution, pointwise on the **actual occupations**. This fact bounds that particular objective without changing the representation used in any other estimate. The two-G calculation with simultaneous capacities therefore applies, giving at most two. Positivity supports remain bounded as in that proof.

Consequently both probes approach the same lead in slope along any sequence approaching three. The quantitative prices in the rigidity proof through its estimate (2) again use only the separate bounds $0\le t_{ij}\le1$, including for the near-coalescing slopes. In particular for a sequence within $O(\sqrt\delta)$ of three its estimates apply without change to the projected pair currents.

## Separation and the return currents

Use the dimensionless $z,\eta$, group $G=\{0,A,B\}$, isolated lead $o$, sign $m$ and crossing starts $z_i$ of the second-order proof. We have $v\to v_*$, the group states converge to the state of lead $0$, and $S_{\rm int}=O(\eta^{7/2})$ for the projected internal pairs. On bounded sets in $\tau=(z-z_i)/\eta$ the projected transmission $t_{io}$ tends in $L^1_{\rm loc}$ to $\mathbf1_{[0,1]}$ by the weighted deficit estimate and the bound by one. Also
$$
       m(f_i-f_o)/\eta=g(v_*)\tau+o(1)
$$
uniformly there.

Suppose along a subsequence $(z_j-z_i)/\eta\to a$ with $|a|<1$. Choose a nonempty closed interval of positive length strictly inside $(0,1)\cap(a,1+a)$. On this interval both signed occupation differences divided by $\eta$ are bounded below by a fixed positive constant, and both transmissions tend to one in local mean. This contradicts (1), since the sum of the two deficits from their positive occupation differences is pointwise at least their minimum. Thus
$$
                         |z_i-z_j|\ge(1-o(1))\eta .
$$

These are all inputs to the remaining upper bound. For clarity, the connected internal graph is formed from the **projected** absolute currents. The cut condition uses their exact divergence and the three saturated external currents. Integration of the affine logit differences on the entropy sublevels uses only $t_{ij}\le1$. The shell estimate excluding hidden first moments on escaping crossings likewise has the same exponential bound. Thus equations (1)–(5) of the second-order proof give its same three distinct nonzero return crossings, the opposite intercept offsets $d,-d$ with $d\ge1$, and the same return currents parametrized by $F,r$. On each projected internal pair the sharp entropy inequality (6) there follows by integrating a positive quadratic with $t_{ij}\le1$. The summed affine-price estimate uses those same currents and the original entropy sum. Equations (7)–(9) therefore give exactly the same lower bound on the second-order loss and the same equality conditions.

The six-interval reciprocal construction is itself directional-admissible. It gives the reverse bound with exact balances. No approximate equality of the actual directed transmissions was assumed.

## Physical interpretation of the windows

On any compact subinterval of a productive window in its scaled coordinate strictly away from the two endpoints, the actual scattering probabilities tend in local mean to the indicated swap with all other modes reflected. Indeed the normalized occupations have pairwise gaps bounded below in units of $\eta$ there: the group slopes coalesce and the three starts are separated by at least $(1-o(1))\eta$. At the second-order scale they are all at distance $O(\eta)$ from one another by equation (2) of the second-order proof. The projected external currents differ from the intended swap currents by $o(\eta)$ in scaled local mean, using the limiting window profiles. Each internal current also has this bound since its logit gap there is at least $c\eta$ and its integrated entropy is $O(\eta^{7/2})$. Write $\pi$ for the swap. Then $j_i-(f_i-f_{\pi(i)})=o(\eta)$ in scaled local mean at every terminal. By the two stochastic sums,
$$
 \sum_{i,j}D_{ij}(f_j-f_{\pi(i)})^2
 = 2\sum_i (f_{\pi(i)}-f_o)
                \left(f_{\pi(i)}-\sum_jD_{ij}f_j\right).
$$
The right side is $o(\eta^2)$ in scaled local mean. Each wrong entry on the left has a weight at least $c'\eta^2$, proving the assertion.

The expansion also holds under the [single prescribed pole location restriction](../2026-12-19-prescribed/one.md) with unbounded multiplicity. Indeed apply that result to the reciprocal six-interval construction with a common fractional loss $o(\sqrt\delta)$ in the currents. This preserves all balances and the efficiency, and changes the normalized power only by $o(\sqrt\delta)$.
