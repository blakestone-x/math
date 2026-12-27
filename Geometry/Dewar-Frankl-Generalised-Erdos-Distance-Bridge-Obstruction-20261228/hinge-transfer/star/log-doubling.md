# A logarithmic dependence on additive doubling inside an arithmetic box

**Conditional research draft · 27 December 2026.** This is a direct use of the pin inverse argument **inside** a box. It does not need the short-list condition or the graph argument. It uses (5.3) and the estimates of §§22–27 and §§31–32 of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) specified below, with the changes in [weighted completion](weighted.md), [fine pins](fine-pins.md), [the displacement estimate](box-four.md) and [the inverse proof](pin-inverse.md). It assumes [Zou v1, Corollary 1.2](https://www.proofforum.org/abs/PF:2026.000053). Neither candidate preprint has been independently certified here. Equation numbers above 10 in cross-references refer to Price.

## 1. Proposed result

Let $P$ consist of $n\ge2$ distinct planar points in a [Price box](../terminal-hinges.md) up to similarity, with parameter $T\le L^{1/300}$, $L=\log(2n)$, and with field degree bounded by a fixed $d_0$. Write
$$
            \kappa=1+\log(|P-P|/n).
$$
We propose, for some absolute finite exponent $C$,
$$
       \boxed{\displaystyle\sum_{x\in P}D_x(P)
                 \gg_{d_0} \frac{n^2}{\sqrt L\,\kappa^C}.}        \tag{1}
$$
The bound is uniform over the fields and the shapes of the boxes. The same dependence holds with $1+\log(|P+P|/n)$ in place of $\kappa$, by the difference triangle inequality. No practical exponent is claimed. In particular for any fixed $A$ a set in such a box with $|P-P|\le n(\log(2n))^A$ has the sharp pin scale up to a power of $\log\log(3n)$. The power of $\kappa$ does not have to include the log of the ambient box density.

For example take any subset of a square integer grid of $N$ sites with $\log(N/n)\le \tfrac12 L^{1/300}$. Use $K=\mathbb Q(i)$, unit ideal, integer denominators one and radii at most $2\sqrt N$ after translation. The volume bound holds with $T=\log(4N/n)+O(1)$, including the field discriminant by a fixed increase of $T$. Thus (1) applies even if $N/n$ greatly exceeds $|P-P|/n$.

We prove the following one-step alternative for all sufficiently large $T$ depending on $d_0$. We allow $T\le 2L^{1/300}$ to give room for restrictions. There are absolute $c_0,c_2,c_3>0$ such that if $\kappa\le T^{c_0}$ then either
$$
      \sum_{x\in P}D_x(P)\gg n^2 T^{c_2}/\sqrt L                 \tag{2}
$$
or at least $(1-O(T^{-c_3}))n$ points are in a box of parameter $\sqrt T$ after a similarity in a conjugation-stable subfield. This is stronger than just finding one positive fraction.

## 2. Parameters and clean edges

We can assume a nonreal field since a collinear set already gives (2) for small $c_2$. Use
$$
 a=10^{-4},\quad R=T^a,\quad 0<\sigma<0.01/(4+C_{\rm p}),\quad
 Q=R^\sigma,\quad Z=Q^{0.02},\quad
 \nu=a\sigma/10^8,\qquad c_0=\nu/10^6.
$$
Fix $\sigma=1/(200(4+C_{\rm p}))$ once and for all. Here $C_{\rm p}$ is the fixed exponent used in [weighted §1](weighted.md). By (5.3), applied to $P$ itself, we have a proper progression inside $2(P-P)$ and a cover by translates of its double, with rank, log offset count and absolute log size ratio $O(\kappa^6\log(2+\kappa))$. Hence (31.1) holds with $T^{\nu/100}$. This is where we enter §31, with no use of §§28–30. We have $T^{120}\le\sqrt L$, $d\le(\log T)^{3/2}$ eventually and $X=T^{100}$. Use the high test of §27 with product $\omega_{\rm h}$.

Use the main test of §32 on top of the high test. If $\log D_K<R^{0.8}$ this additionally avoids one member of every exchanged degree-one pair off $S_0$ at $R<\log p\le X$. Otherwise there are no additional main tests. Here $S_0$ is defined by §31.1. The colors are length and the high allocation of §27.2, at most $O(1)$ per length. Use the displacement exclusions of [the four-leaf note §2](box-four.md) for ratios failing (22.3) in §§32.1–32.3. The list for very small primes will be refined below. All remaining comparisons within colors have height $\le R^2$. Throughout this note a negligible edge loss means
$$
                      O_D(\omega_{\rm h} n^2 T^{-D})
$$
for every fixed $D$. All preliminary and displacement exclusions just made have this saving. We only need the displacement estimate of that note, never its fourth moment.

Take $P_*=Q$ if $\log D_K\le Q^{0.1}$ and $P_*=Z$ otherwise. Also apply §§31.2–31.3 with $P_*$ as justified in [fine pins §1](fine-pins.md). The list for orders at $p\le R^J$, $J=(d+2)^{10}\lceil\log R\rceil$, has log size $\le P_*^{0.1}$ even for ratios, since $J\log R=P_*^{o(1)}$. Use the proof of (31.6) with this cutoff. Keep the preliminary exclusions at the main and smaller scales together.

At the smaller scale impose the extra band $Q^{0.1}<\log p\le Q^{0.6}$ of full degree-one avoidance off $S_0$ **only** in the case $P_*=Q$. It is used for choosing seeds, never to restrict comparison partners. Write $\omega$ for the product of all tests including this band. Then
$$
          \omega\sqrt L\gg R^{1/2}Q^{-1/2},\qquad
          \omega_{\rm h}/\omega\le T^{O(1)}.                     \tag{3}
$$
In the case with no main test below $X$, use $\omega_{\rm h}\gg\sqrt{X/L}$. Otherwise apply (23.1) to the main interval with the half sum and, when present, to the band with the full sum. The lower log cutoffs satisfy the discriminant hypothesis in both uses.

Before exclusions the fraction passing all tests is comparable to $\omega$ on any product of subsets with masses at least $s_0=\exp(-P_*^{0.02})$. Use (26.5) in the high-only case, and the proof in [fine pins §2](fine-pins.md) on the required union of intervals in the other cases. The new tests below $X$ have log primes at least $P_*^{0.1}$. The additional subset cost $1/s_0$ in (32.4) and in the high replacement errors is absorbed. Two upper estimates for smaller products of masses $b,c$ follow by keeping just the high test. In units of $\omega n^2$ the cost is at most $T^{O(1)}bc$ for $b,c\ge\exp(-R^{30})$ by (26.5), and at most $T^{O(1)}(bc)^{0.95}$ for all masses by (26.6).

## 3. All rotation and scalar exclusions in high-test units

Use the significant rotations and field $E$ of §22.2. Remove from the clean family of main-test edges all displacements in $U\cap u^{-1}U$, $U=P-P$, for nonsignificant rotations $u$ of height $\le R^2$. As in [pin inverse §2](pin-inverse.md) the sum of their sizes is
$$
         \le n\exp(O(\kappa+d^2(R^2+1))-R^4).
$$
Thus [fine pins (2)](fine-pins.md) gives a negligible loss. This conversion is essential because a bare factor $e^{-R^4}$ need not be small compared with $\omega$.

Use §22.3 unchanged. Apply §§22.4–22.5 with middle heights $P_*^{0.2}<h(u)\le R^2$ and the smaller log list cost $P_*^{0.1}$ from §2 above. Remove the exceptional source displacements as in [the four-leaf note §2](box-four.md). To check the changed scales, the homogeneous groups there still number at most $\exp(O(R^{11}))$ in the projection argument. Their doubling logs are $O(r+\kappa)=O(T^{\nu/100})$. The saving before summing the rotation ideals is $\exp(-c P_*^{0.2}/(8d))$, with the product over prescribed primes unchanged since $dR^{12}(R^J)^{-c/(8d)}=o(1)$. The other factors have log cost
$$
 O(P_*^{0.1}+d^2+d\log(2+R^2)+r+\kappa+T^{\nu/100})
                      =o(P_*^{0.2}/d).
$$
As in that note the number of projections cancels the inverse projection count in the fiber estimate, and the offset choices are included via (31.1). This gives total group size at most $n e^{-P_*^{0.17}}$. In the counting device (4) there use the actual log doubling bound $O(T^{\nu/100})$ in place of its coarser bound $O(R^{0.01})$. Then $P_*^{0.17}$ absorbs this and the polynomial factor in (4), and the group count is absorbed by $T^{112}$ in the error. Hence the deletion is negligible.

For the remaining clean main-test edges outside (22.12), every comparison to a clean edge of the same color has significant ratio of height $\le P_*^{0.2}$. Form the enlarged relation $\mathcal E^+$ of [pin inverse (3)](pin-inverse.md). No change of its lifting thresholds is made.

## 4. Completing the neighborhoods

Use clean edges satisfying also the band when present and outside $\mathcal E^+$ as seeds. We show that if there are at least $\omega n^2 R^{-0.05}$ ordered seeds then (2) holds.

* For $P_*=Q$ use the key consisting of the affine $E$-line and the vector of relative orders off $S_0$ above log prime $Q^{0.6}$. The empty band and the list through $Q^{0.1}$ give log count $\le Q^{0.15}$ for the joint list of ratios of two seed displacements in any one layer as in [fine pins §2](fine-pins.md). This count uses only the empty band and the orders in the key. The primes in the gap between $Q^{0.6}$ and $R$ have no additional avoidance test.
* For $P_*=Z$, let $F\subseteq E$ be generated by significant rotations of height $\le Z^{0.2}$. This is proper in $K$ by the discriminant comparison of [pin inverse §4](pin-inverse.md). Use the key consisting of the affine $F$-line and the vector of relative orders over $\log p>X$. Even when the main test includes avoidance below $X$, the argument of [fine pins §3](fine-pins.md) applies. In particular all seed differences in one layer agree in relative orders off $S_0$ down to log prime $Z^{0.1}$ by the proper-subfield observation. The log count for their scalar ratios is $\le Z^{0.15}$.

In both cases use the scalar estimate and [fine pins (2)](fine-pins.md) to delete displacements on that list with ratio height above $P_*^{0.25}$ from all clean edges. The cost is negligible so at least half the hypothesized seeds remain. By [weighted §3](weighted.md) the completed sets have size at most $\exp(Q)$ and their new pairs have the same orders off $S_0$ above log prime $P_*^{0.6}$ as their seeds. In particular they still pass the main test including the high test. They specify their generating key, even if not clean. Every such new pair lies outside (22.12) by the implication at the end of [pin inverse §3](pin-inverse.md), since both $F$ and $E$ scalars used for the completion are in $E$. Pairs involving the center already have this property.

For any pin and radius, any two clean generated pairs of the same color have a ratio in $E$ of height at most $P_*^{0.2}$, and in $F$ in the second case. Thus they have the same key. Notice that the comparison uses the main-test family and permits the generated pairs to fail the extra band. For nonclean generated pairs their unique keys allow individual charges, costing a negligible amount. The number of colors per radius is bounded. By [weighted (1)](weighted.md), followed by (3),
$$
 \sum_{x\in P} D_x(P)
    \gg \omega n^2 R^{-0.05} Q^{-C_{\rm p}}
    \gg n^2 L^{-1/2}R^{0.45} Q^{-C_{\rm p}-1/2}
    \gg n^2 L^{-1/2}R^{0.4}.
$$
This proves (2) with $c_2=0.4a$.

## 5. A box for almost all points

Otherwise at most $O(\omega n^2R^{-0.05})$ pairs passing all tests lie outside $\mathcal E^+$, by the negligible losses. This forces the one-dimensional case of §22.3 since the whole square supplies $\gg\omega n^2$ passing pairs. Partition by $(s_p,\psi([x_p]))$ as in [pin inverse §3](pin-inverse.md). There are at most $\exp(O(R^{11}))$ parts, by the short widths of §22.3. The relation is a union of products with at most $\exp(O(T^{\nu/100}))$ partner parts in each direction.

We give the transfer because the minimum allowed mass $s_0$ in §2 is larger than the original one in §22.6. For products inside the relation with a side smaller than $\exp(-R^{30})$, the all-sizes estimate of §2 after summing over all part pairs costs $o(R^{-1})$ in normalized units. The remaining products with a side below $s_0$ have total ordinary area bounded by $2s_0\exp(O(T^{\nu/100}))$, by summing over the opposite sides. Even multiplied by $T^{O(1)}$ this is $o(R^{-1})$. If the union of parts below $s_0$ has mass at least $s_0$, apply the lower product bound to it against the whole set. The preceding estimates and the small passing mass outside the relation force the union to have mass $O(R^{-0.05})$, which also holds if it is smaller than $s_0$. Summing the lower product bound on remaining part pairs outside the relation gives
$$
                  |\mathcal E^+|\ge (1-O(R^{-0.05})) n^2.
$$
Fixing one endpoint and using §22.7 with the enlarged lifting bounds as in [pin inverse §3](pin-inverse.md) now gives the box on this proportion with parameter at most $R^{20}+O(1)\le\sqrt T$. This proves the alternative with $c_3=0.05a$.

## 6. Iterating in terms of the original difference set

Take the original $\kappa$ and put $T_{\rm stop}=C_0(2+\kappa)^{1/c_0}$ with $C_0$ a sufficiently large constant depending on $d_0$ and the fixed inputs. If the initial parameter is below this threshold, keep that parameter, increasing it to a sufficiently large **fixed** minimum when necessary. Otherwise take square-root steps while the current parameter exceeds $T_{\rm stop}$. At sizes at least $n/2$ the current log doubling in our difference convention is at most $\kappa+\log 2$, since each working set is similar to an original subset. The field degrees never increase, and the log size remains comparable with $L$. Thus the alternative applies. The fractional losses are summable uniformly by the square-root recurrence. Indeed measured backwards from the last nonterminal parameter they are bounded by a constant times $\sum_{j\ge0}T_{\rm stop}^{-c_3 2^j}$, below $1/2$ for a sufficiently large minimum. This verifies the half-size condition inductively.

If (2) ever holds we have the desired bound on the original set. Otherwise the final parameter $T_f$ is at most $T_{\rm stop}$ and also at most $2L^{1/300}$ for sufficiently large $n$. Increase it by a fixed factor if necessary to satisfy the degree condition of [box localization §2](box-local.md). Its estimate (5) gives
$$
            \sum_{x\in P}D_x(P)\gg
           n^2 L^{-1/2} T_f^{-(11+111C_{\rm p})}.
$$
This proves (1), for example with $C=(11+111C_{\rm p})/c_0$. Small sizes are covered by adjusting the constant. The argument also works on any fixed positive fraction.

The [parallel sparse rectangle argument](../../pin-fibers/sparse-iteration.md) gives a gain when additive energy is sufficiently low. A lower bound on that energy is compatible with many differences of small multiplicity. It does not supply the small difference set in §2 here. Conversely a loss by a fixed power of $\kappa$ in (1) cannot simply be dropped when $\kappa$ grows. The two estimates leave a genuine intermediate case.
