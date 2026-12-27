# Two bridges with no restriction on their attachment vertices

**Proposed conditional result · 27 December 2026**

Write $\mathcal D_G(P)$ for the set of labeled edge-length lists from injective drawings of a fixed finite connected simple graph $G$ on $P\subset\mathbb R^2$. Let $N=|P|$ and $L_N=\log(2N)$.

**Claim.** Subject to the inputs in §1, for every fixed $G$ on $v$ vertices with exactly two bridges, for sufficiently large $N$,

$$
                 |\mathcal D_G(P)|\gg_G N^{v-1}/L_N.              \tag{1}
$$

The square grid gives the matching worst-case order. There is also an inverse statement. If $|\mathcal D_G(P)|\le C N^{v-1}/L_N$, then $P$ contains a subset of size at least $c_{G,C}N$ with bounded additive doubling. In fact, for every fixed $\eta>0$ there is a subset of size at least $(1-\eta)N$ with $O_{G,C,\eta}(N/\sqrt{L_N})$ ordinary distances.

The [hinge draft](../hinge-transfer/README.md) treats the case when the bridges meet at a common vertex. The new case includes, for example, a triangle with one leaf at each of two different corners. Neither its two arms nor a spanning path of three bridges are a hinge. This note addresses the former graph. The three-bridge path remains outside the conclusion.

## 1. What is assumed

* The path, cycle and rotation results of the [dense drawing draft](../beyond-bridgeless/dense.tex), including its weak pinned input, and the proposed [mixed terminal extension](mixed-terminals.md) and [two-arm estimates](connector.md) here.
* The geometric inputs to the [restricted operator estimate](../hinge-transfer/hinges.tex) and [colored comparison estimate](../hinge-transfer/short-scales.md).
* The intermediate arguments of [Price v1](https://hexagonmath.org/2612.03581v1) and the proposed adaptations in the [hinge proof map](../hinge-transfer/README.md). More precisely, we import the implications described in §§3–5 below with their numerical hypotheses on segment counts, admissible comparisons, line sizes, prime tests, rotations and boxes. We use neither an implication from the number of ordinary distances alone nor a black-box implication from the scalar lower bound for hinges.
* For the near-full inverse assertion we also use sharp pins on bounded-doubling sets, as in the [arithmetic argument](../pinned-604-additive-sets/bounded-doubling.md).

This is a substitution argument. The longer imported arguments and their parameter uniformity remain open to review. We explain why the numerical information required of the hinge count can be provided by graph support instead. A failure of an imported implication can invalidate the conditional conclusion.

## 2. Preparation with one fixed ambient set

Delete the bridges. The middle component $B$, of order $w$, is connected and bridgeless. Let $A_1,A_2$ be the end components of orders $w_1,w_2$. Singletons are allowed. Mark the terminal or terminals where the bridges were attached.

Work along a sequence satisfying the upper bound with fixed $C$ in the inverse statement. No line contains a positive fraction of the points along any subsequence, since drawing a spanning tree entirely on such a line, with the root fixed, already gives $\gg_G N^{v-1}$ records.

For each end component, all but an arbitrarily small fixed fraction of points support $\gg_G N^{w_i-1}$ local records with that point as the marked terminal, even when any fixed bounded number of other points is forbidden. Indeed use the dense theorem with sufficiently small loss, discard pins missing over half their assignments, and note that forbidden positions cost $O_G(N^{w_i-2})$ assignments. A singleton gives one record. Intersect the two good sets and take the resulting set as the new ambient $P$, relabeling $N$ and changing constants by fixed factors. An injective drawing in this ambient set of $B$ with a leaf at each attachment can be completed in the original set by inserting the end components successively. Each chosen local record has a drawing avoiding previous positions except its own pin. Distinct choices give distinct lists. Hence the number $J$ of records for $B$ with the two leaves satisfies

$$
                  H_B:=J/N^{w-1}\ll_{G,C} N^2/L_N.                \tag{2}
$$

At least a fixed fraction, say $9/10$, of points see at most $C' N/\sqrt{L_N}$ positive radii into this ambient set. Otherwise draw $B$ inside the high-pin set. It admits $\gg_G N^{w-1}$ lists by the dense theorem. For each choose one placement, then each leaf has at least $C' N/\sqrt{L_N}-O_G(1)$ successive choices. This contradicts (2) for a sufficiently large fixed $C'$. This argument also works for coinciding terminals.

If the two attachment vertices coincide, restrict the centers of hinges to typical pins for $B$ as in the earlier proof. On the common good subset each hinge record can be extended to $\gg_G N^{w-1}$ distinct enlarged records, even with the two other hinge points forbidden. Thus an ordinary hinge upper bound holds on a positive-density subset. Apply the conditional hinge inverse and lower bound directly. For the remainder take distinct terminals.

Fix the good subset $P_0$ from the connector argument and intersect it with the low-pin set above. Throughout the reductions use working sets $Q\subseteq P_0$ of size $n\ge cN$ for a fixed $c>0$, allowing similarities and relabeling $L=\log(2n)$. **Keep $P$ for filling in the middle component.** A similarity of $Q$ can always be applied to all of $P$. Thus $J$ is unchanged, $H_B\ll_{G,C,c}n^2/L$ and every pin in $Q$ has $O_{G,C,c}(n/\sqrt L)$ distances into $Q$. In particular the line bound and the proper subfield line bound in the compression argument hold with their original exponents. We use no assertion that the enlarged graph has relatively few records after restriction to sublinear sets.

## 3. Numerical interface for compression and the first sieve

For a directed segment family $U$ in $Q$ put $\alpha=|U|/n^2$ and $q=n^{-3}\sum_r m_r(U)^2$. If $\alpha\ge L^{-2}$, the connector mixture bound with one family, one label and the restricted operator bound gives

$$
        \alpha^4\ll \frac{H_B}{n^2}\,
                       q(\sqrt L+L^{2/3}q^{1/3}).                 \tag{3}
$$

One can symmetrize by adding reversals, increasing $q$ by at most a factor four. In the mixture bound the operator can be padded by zero on all pairs outside $Q^2$. The threshold is met since $n^2 L^{-2}\ge N^2 L_N^{-3}$ eventually. Replacing the ambient size by $n$ in a bound costs only fixed factors depending on $c$.

This gives exactly the following forms from [compression](../hinge-transfer/compression.md). If there are at most $t n^3$ comparisons, $t\ge1$, then $\alpha\ll L^{-1/12}t^{1/3}$. At areas $\alpha L^{1/12}\to\infty$, $q\gg L^{1/4}\alpha^3$. Segments in classes of size at most $nK$ for $K\ge1$ have area $O(L^{-1/8}K^{1/2})$, by applying (3) to that family. If the family tested in either upper bound has area below $L^{-2}$ the bound is immediate. The reference and probability bounds follow by splitting at $K=L^{1/12}t^{2/3}$ as in equations (4)–(5) of compression.

Consequently the compression inputs in §§2–21 there are unchanged. In particular area at least $L^{-0.02}$ gives $q\gg L^{0.19}$, above the modified $L^{0.18}$ requirement in §§11–17. At area $\gg L^{-0.04}$ we still have $q\gg L^{0.13}$. Point restrictions cost fixed factors as described in §2. We assume the cited compression argument then gives its (21.1) configuration, with the same field generation and height controls.

The marked family in [the first sieve](../hinge-transfer/direct-sieve.md) has $q\ll R^{0.09}$ before adding the order labels. Apply the one-family mixture inequality with the colored operator bound from [short scales, (4)](../hinge-transfer/short-scales.md). In that note's notation, with $b$ labels per length and exceptional count $\delta n^3$, the resulting inequality is

$$
       \alpha^4\ll L^{-1} q b
               (1+V+\sqrt{U_{\rm cap}}+L^{2/3}\delta^{1/3}).
$$

This uses a single power of $b$. For the indicated restricted marks, $b\le 2^{\mu/2+o(\log L)+10\eta\log L}$, $V=R^3$, $U_{\rm cap}=R$ and the exceptional term is negligible. The same $o(L^{-0.16})$ conclusion follows, again trivial if $\alpha<L^{-2}$. Thus the expected marked loss after the one-sided tests remains negligible. We import the remaining arithmetic estimates and the large-product estimate of the first sieve without changing any power.

## 4. Construction and improvement of boxes

In [the box construction](../hinge-transfer/improve.md) use its §§1–3. The number of outgoing same-color comparisons at each pair of centers is exactly $D_U$ in (2) of the connector note, for $U=Z\setminus\mathcal E$. Write $m=\rho\omega_* n^2$. The bound there is

$$
                  \|D_U\|_2^2\ll\omega_*^2 n^4 R^{0.42}.
$$

If $m\ge n^2 L^{-2}$, apply the outward-arm estimate with $b\le R^{0.04}$, obtaining

$$
     H_B\gg \rho^4\omega_*^2 n^2 R^{-0.50}
            \gg \rho^4 n^2 R^{0.30}/L .
$$

It follows that $\rho\ll R^{-0.075}$, just as required in §4 of that construction. If $m<n^2 L^{-2}$, the same conclusion follows from $\omega_*\sqrt L\ge R^{0.4}$ and $R\ge1$. This step does not require reversal symmetry of the relation $\mathcal E$. The first-box application in §25 and the improvement application in §32 thus use the same count. We import the remaining box arguments, including their exceptional-comparison estimates and summable losses.

In [the terminal estimate](../hinge-transfer/terminal-hinges.md), the family of passing arms has size $\gg\omega n^2$, with $\omega\gg T^{50}/\sqrt L$, and boundedly many labels. Its squared outgoing count is $O(\omega^2 n^4 T^{232})$. Apply the outward-arm estimate to obtain

$$
           H_B\gg \omega^2 n^2 T^{-232}
                 \gg n^2/(L T^{132}).                            \tag{4}
$$

Hence (2) supplies the needed upper estimate on $\omega$ and the bounds of Price (27.2), with constants absorbed at sufficiently large $T$ as in the hinge iteration.

## 5. Mixtures and iteration

Use [the hinge iteration](../hinge-transfer/iteration.md), §§3–6. For its weighted comparison test on a union of rectangles use its law on side choices and *its same families*, including the symmetric closure. In its notation $S=T^{10^8}\le L^{0.001}$, $\rho\ge S^{-0.02}$, and the mean segment count $M\gg \rho\omega_* n^2$, with $\omega_*\gg L^{-1/2}$. Thus $M\ge n^2 L^{-2}$ for large sizes. The operator norm bound on each choice is $O(n\omega_* T^{1160})$ by the enlarged-parameter calculation, with a bounded label count. The averaged length counts are bounded by twice the weighted length counts in the original rectangles. Formula (1) in the connector note therefore gives, with $Q_w$ as in the iteration,

$$
 Q_w\gg\frac{M^4}{H_B n^2(n\omega_*T^{1160})}
     \gg\rho^4 n^3 L\omega_*^3 T^{-1160}.
$$

No step pairs arms from different choices of sides. This is the lower bound needed against the conditional two-orientation upper bound in §28. The original comparison threshold $\eta>S^{-0.60}$ in the box regime follows as there.

For the discard in §30 with at most $nT^{-500}$ segments per length, the single-family version gives $(m/(\omega n^2))^3\ll T^{-484}$ exactly as in §4 of the iteration. When $m<n^2 L^{-2}$ this follows directly from $\omega\gg T^{50}/\sqrt L$ and $T\le L^{10^{-13}}$. Thus the loss still fits the displacement-list argument. The degree, progression, order and exceptional-list estimates are the imported ones. In particular the proof requires the asserted improvement to the square root of the old parameter with loss $O(n/(\log T)^4)$.

After the first box fix a lower relative-size bound equal to half the guaranteed first-box fraction of the ambient $N$. Use it for $c$ in all further applications, decreasing by another factor of two for internal relabelings if necessary. All connector constants and graph support constants are now fixed across steps. As in the iteration, stop repeated square roots at a sufficiently large constant so that the sum of the relative losses is below $1/2$. The proof gives a positive fraction of $P$ in a bounded-parameter, bounded-degree box and hence with bounded doubling. Applying (4) there proves $H_B\gg N^2/L_N$.

The end components restore the factor $N^{w_1+w_2-2}$, proving (1). Formally, if the uniform lower bound failed, apply the upper-bound argument on a sequence with the normalized count tending to zero, taking $C=1$. All constants are then fixed. Likewise failure of the uniform inverse statement at any fixed $C$ would give a sequence where no subset of size $N/j$ has doubling at most $j$ as $j\to\infty$, contradicting the bounded-parameter conclusion.

## 6. A nearly full set with few ordinary distances

Return to the original $P,N$, under the fixed upper bound for $G$. Every fixed positive-density subset satisfies the same upper bound in its own size with a changed fixed constant. Thus all but any prescribed small fraction of pins see at least $cN/\sqrt{L_N}$ distances into $P$. Otherwise apply the just-proved conditional inverse on the bad subset, then the bounded-doubling pin result there. Choose the cutoff $c$ smaller than the resulting constant.

We need the other arm to reach good pins for $A_2$. First take a set $Y$ of such good pins missing at most a small fixed fraction. Apply the same bad-subset argument **inside $Y$**. Obtain a set $Z$ missing at most twice that fraction in $P$ on which pins see $\gg N/\sqrt{L_N}$ distances into $Y$.

For all but an arbitrarily small fixed fraction of first attachment points $x$, there are $\gg N^{w-1}$ middle records with the other attachment in $Z$, even after forbidding one additional point. Indeed start with the dense drawing theorem at the first attachment and take the two error fractions small. Restricting the other attachment loses at most $|P\setminus Z|N^{w-2}$ assignments per pin when the positions are distinct. A further forbidden point costs $O_G(N^{w-2})$ assignments. When the attachments coincide simply require $x\in Z$. This includes a singleton middle component.

Intersect these first-attachment pins with the good pins for $A_1$, giving $S$ of size at least $(1-\eta)N$ by the choices of fractions. For each ordinary distance in $S$ fix one representing pair $(x,y)$, using it as the first bridge. Put the middle component at $x$ avoiding $y$. For each chosen middle record fix one placement, then take the second bridge into $Y$ avoiding used points. Insert both end components as in §2. Thus for each first length we have at least a constant times

$$
        N^{w-1}\,(N/\sqrt{L_N})\,N^{w_1+w_2-2}
                    = N^{v-2}/\sqrt{L_N}
$$

different records. These lists are disjoint for different first lengths. Dividing the assumed upper bound proves the near-full ordinary-distance assertion. This last argument makes no assertion that distances between the discarded points and the rest are few.
