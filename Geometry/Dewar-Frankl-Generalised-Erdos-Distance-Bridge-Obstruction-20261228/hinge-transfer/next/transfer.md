# Transfer for a chain between two bridges

This is a conditional extension of the [hinge reduction](../README.md). We retain its intermediate hypotheses from [Liam Price, v1](https://hexagonmath.org/pdf/2612.03581v1) and its companion arguments. Section numbers of the form §x.y below refer to Price. We additionally use [the two-terminal drawing lemma](coredomains.md). The aim here is to identify and replace the uses of the hinge count. The ordinary distinct-distance assertion and the hinge assertion as black boxes would not justify this reasoning.

Take $C,J,F,H_C$ as in [Alternating walks](alternating.md), abbreviated AW. Suppose along a sequence that

$$
 F\le A n^{w+1}/L,\qquad L=\log(2n),\qquad W=\log L . \tag{P}
$$

A restriction to a fixed positive fraction and a similarity preserve (P) with a changed constant. We will obtain a subset of positive density in a box of bounded parameter, as well as $F\gg_A n^{w+1}/L$. Constants also depend on the graph.

## 1. From segments to comparisons

For a directed nonzero segment family $U$ write $\alpha=|U|/n^2$, $m_r$ for the multiplicities at length $r$, $q=n^{-3}\sum_r m_r^2$. Use AW (3) with $\omega=1$ and AW (4) with one choice, no auxiliary labels. The matrix of $U$ is dominated entrywise by the comparison matrix on $U\cup U^t$, whose energy parameter is at most $4q$. Thus [the restricted norm bound](../hinges.pdf) gives $N\ll n(\sqrt L+L^{2/3}q^{1/3})$. The selected multiplicities are bounded by the original ones. For $\alpha\ge L^{-1/4}$ we obtain, even without (P),

$$
 H_C\gg\frac{n^2\alpha^{4.004}}{q(\sqrt L+L^{2/3}q^{1/3})}. \tag{1}
$$

The argument works for any fixed inverse power cutoff, enlarging $D_1$ in AW if necessary. In particular a single dense family with $q=O(L^{1/4})$ suffices at the desired order, conditional only on the geometric inputs.

Under (P), write $p=3.003=(3/4)\cdot4.004$. For $\alpha\ge L^{-1/4}$,

$$
 \alpha^{4.004}\ll_A L^{-1/2}q+L^{-1/3}q^{4/3}.
$$

For $t=\max(1,N_0/n^3)$ and $n^3q\le N_0$, this implies
$\alpha\ll_A (L^{-1/4}t)^{1/p}$, including smaller $\alpha$ trivially. In particular if $\alpha\gg L^{-u}$ with $0\le u<0.083$, then $q\gg_A L^{1/4}\alpha^p$. The floor cannot contribute in that range.

Classes of multiplicity at most $nK$, $K\ge1$, have combined area $\beta\ll_A (L^{-1/4}K)^{1/(p-1)}$. Indeed substitute $q\le\beta K$ for that subfamily in the two-term estimate. The first term gives $\beta\ll_A (L^{-1/2}K)^{1/3.004}$, which is stronger for $1\le K\le L^{1/4}$, and larger $K$ are trivial. If at most $N_0$ same-length comparisons are forbidden, sum over lengths the **mean** number of forbidden partners per reference, and divide by $n^2$. The low classes contribute at most $\beta$ and the high ones at most $t/K$. Taking $K=L^{1/(4p)}t^{1-1/p}$ bounds the result by

$$
 O_A\left((L^{-1/4}t)^{1/p}\right). \tag{2}
$$

This also bounds the cost of least-conflicted references. With all nonzero segments and the factor $n/(n-1)$ it bounds the original comparison probability. In particular probability bounded below by a positive constant still implies $\gg_A n^3 L^{1/4}$ comparisons.

## 2. Through §21.4

First remove at most $n/10$ points using AW §1. Relabel the size. The pin cap $O_A(n/\sqrt L)$ now holds everywhere and persists on restrictions in these units. This gives the straight line and proper subfield tests of [compression](../compression.md) with normalization repeated as needed. This first removal costs a fixed fraction. Subsequent losses to §21.4 cost $o(n)$.

Apply that note with the following changes to its estimates.

* A budget $O(n^3L^v)$, $0\le v<0.25$, costs $O_A(L^{-(0.25-v)/p})$ in area or probability.
* Area $\gg L^{-u}$, $0\le u<0.083$, supplies $\gg_A n^3L^{0.25-pu}$ comparisons.

Keep both orders, segment deletions and motion cutoffs as in that note.

| Use | Sufficient estimate in this transfer |
|---|---|
| §§2–5 | Constant area supplies exponent $0.25>0.2$. Use (2) for the law and the first rule for the self-comparison of violators. |
| §§6.1–6.3 and §10.2 | The $O(n^3 W)$ cost loses $O_A(L^{-0.08})$ in area. For $v=0.15$ take $O_A(L^{-0.033})$ per test. |
| §§6.4 and 7.2–7.4 | Keep $\epsilon=L^{-0.012}$. Area $\gg\epsilon^2$ supplies exponent $0.177928>0.16$ and $\gg\epsilon$ gives $0.213964$. |
| §§7.1–7.4 | For $v=0.16$ take $O_A(L^{-0.029})$ in both area and probability. This is $o(\epsilon^2)$ even with fixed powers of $W$. Proposition 7.1 still loses $O_A(L^{-0.01})$. |
| §8 | A budget $O(n^3)$ costs $O_A(L^{-0.083})$ before square roots. The $O_A(L^{-0.0025})$ loss persists. Low classes with $K=1$ cost $O_A(L^{-0.124})$. The conditional atom bound is unchanged. |
| §§10.3–10.9 | For $v=0.10$ take $O_A(L^{-0.049})$, negligible at inverse powers of $W$. Area $\gg W^{-10}$ gives $\gg_A n^3 L^{0.25}/W^{30.03}$. |
| §§11–17 | Area $L^{-0.02}$ gives exponent $0.18994>0.18$. Keep the modified $0.18$ threshold. In §15.4 area $\gg L^{-0.04}$ gives $0.12988>0.10$. The §16.1 reference loss is $O_A(W L^{-0.049})=o(L^{-0.04})$. |
| §§18–21.4 | The $O_A(n^3 W)$ witness cost and the low classes at $K=1$ lose $o(1)$ in area. At most $n$ lengths survive. In §21.3 replace the final loss by $O_A(L^{-(0.25-3\tau)/p})=o(1)$ for the same $\tau<0.01$. |

Thus the generation at richness $\exp(L^{0.2})$ and (21.1) with an arbitrarily small fixed compression exponent follow under the cited intermediate arguments.

## 3. First sieve and both box constructions

Use the parameters in [the first sieve](../direct-sieve.md), §§1–2 and 5. In the large-discriminant case (2) applies with $t=O(R^{0.09})$ and costs $o(1)$. In the small-discriminant case take the restricted marks of [short scales, §5](../short-scales.md). They have $q\ll R^{0.09}$, at most $B=2^{\mu/2+10\eta W+o(W)}$ labels per length and colored norm $N\ll nR^3$. These bounds concern the entire indicated family before selecting the rectangle. For $\alpha\ge L^{-1/4}$ apply AW (3)–(4) with one choice. This gives

$$
 \alpha^{4.004}\ll_A L^{-1} B R^{3.09}.
$$

Since $\mu\le W+O(1)$, $R=L^a$, $0<a\le10^{-5}$ and $\eta=a/10^5$, we have
$(1-(1/2+10\eta)\log 2-3.09a)/4.004>0.16$.
Thus $\alpha=o(L^{-0.16})$ in either size range. This controls the marks in the original family, since the lower bound on the selected size was used in deriving the inequality. The Hölder estimate and the remaining tests of the first sieve give its retention and rotation lists.

In both applications of [the box construction](../improve.md), keep §§1–3 and 5 there with (P) in place of its hinge hypothesis. Replace §4 as follows. Take $U=Z\setminus\mathcal E$ there and $|U|=\rho\omega_*n^2$. Assume $\rho\ge R^{-0.05}$. In AW §2 the maximizing rectangle has both side fractions at least $e^{-R^{0.32}}$. Otherwise the last line of (22.2) gives
$m_0/(\omega_* n^2 z^\theta)\le R^{C_0}\exp(-(0.95-\theta)R^{0.32})<\rho$.
Thus the first line of (22.2) applies at that rectangle. We obtain (3) of AW with constants independent of $R$. Its size requirements hold since $R\le L^{0.01}$ and $\omega_*\sqrt L\ge R^{0.4}$.

Use AW (6) with the squared sum of paired-center counts bounded by $O(\omega_*^2n^4R^{0.42})$ in (7) of the box construction, and $B\le R^{0.04}$. We get

$$
 H_C\gg \rho^{4.004}\omega_*^2 n^2 R^{-0.50}
 \ge (n^2/L)R^{0.30-0.05\cdot4.004}.
$$

This contradicts (P) for large $R$. Thus the exceptional mass is $O(\omega_*n^2 R^{-0.05})$. This is weaker than the $R^{-0.075}$ result there but suffices both for positive retention and the stronger version requiring total exceptional fraction $O(R^{-0.04})$. This yields the first box with exactly the parameters in §5 of the first sieve, taking $\delta_0=10^{-13}$ and $a=\delta_0/1000$.

## 4. Bounds inside the box

Follow [the iteration](../iteration.md), using its notation $T,\omega,\omega_*,G,S,Q_w,\eta$ in this section. The line bound from §2 still applies at every positive-density stage. In particular a real field cannot host this full configuration for large $n$.

For the family of [the terminal estimate](../terminal-hinges.md), $|U|\gg\omega n^2$, use (26.6) for AW (2) with $\zeta=0.95$. In AW (6) use bounded $B$ and $\sum D^2\ll\omega^2 n^4 T^{232}$. This gives

$$
 H_C\gg\omega^2 n^2 T^{-232}\gg n^2/(LT^{132}). \tag{3}
$$

Thus $\omega\ll_A T^{116}/\sqrt L$ and (27.2) follows as in §1 of the iteration.

For §28, take a union of rectangles of area $\rho\ge S^{-0.02}$ as in §3 of the iteration. Denote this segment family by $\mathcal R$ to distinguish it from the record count $F$. Keep the mass and upper energy estimates (28.3) and (3) of that note. Use the random sieve choices at $T'=T^{10}$, the numerical cutoffs and the §27.1 exclusions, but keep the directed segments of $\mathcal R$ without adding reversals. Write $U_i$ for the resulting families, $\lambda_i=|U_i|/(\omega_* n^2)$. Before selecting a rectangle,

$$
 \mathbb E_\nu\lambda_i\ge c\rho,\qquad
 \mathbb E_\nu m_r(U_i)\le \sum_{e\in\mathcal R:\,|e|=r} w(e).
$$

Here and below $w(e)$ is the sieve weight. Make choices with $\lambda_i<c\rho/2$ empty and apply AW §2 to the others with (26.6) at $T'$. Their side sizes are at least a constant times $n\rho^{1.06}$, since the passing bound has a uniform constant. In particular $S\le L^{0.001}$ ensures the AW size requirements. Convexity gives $M\gg \omega_* n^2\rho^{1.001}$ and the averaged multiplicities only decrease. The [weighted norm bound](../boxnorm.md) gives $N\ll n\omega_*T^{1160}$ separately for each choice, with $B$ bounded. AW (4) and (P) imply

$$
 Q_w\gg_A \rho^{4.004} n^3 L \omega_*^3 T^{-1160}.
$$

Since $0.02\cdot4.004+1160/G=0.0800916<0.12$ with $G=10^8$, the upper bound still forces $\eta>S^{-0.60}$. All later applications of the rectangle estimate use the original box-regime threshold.

## 5. Reaching bounded parameter

Use §29 and §§30.1–30.2 as in §4 of the iteration. In §30.3 return to the original $T$ and $\omega$. In the passing family after §27.1, let $U$ be the union of classes of size at most $nT^{-500}$. Write $|U|=\rho\omega n^2$. If $\rho<T^{-100}$ the loss is negligible. Otherwise apply AW (3) with (26.6), and AW (4) with one choice. Here the averaged energy sum is at most $|U|nT^{-500}$, $N\ll n\omega T^{116}$ and $B$ is bounded. Hence

$$
 \rho^{3.004}\ll_A T^{116-500}/(L\omega^2)\ll T^{-484}.
$$

This suffices for the same deletion and the $O(n\omega T^{500})$ surviving lengths. Use the displacement list allowance and two common-neighbor counts in §4 of the iteration. In §§31–32 use the second application of §3 above. This gives a step from $T$ to $\sqrt T$ with relative loss $O_A((\log T)^{-4})$.

If the initial box has at least $cn$ points in the original units, take $A(2/c)^{w+1}$ for the uniform bound in (P) as long as at least $cn/2$ points remain, allowing a further fixed factor for internal relabelings. This is where we use monotonicity of $F$. The summable-loss argument of §6 of the iteration now reaches a constant parameter on at least $cn/2$ points. Formula (3) in those units gives the claimed lower bound on $F$, and the same norm and packing argument there gives bounded additive doubling.

Taking $A=1$ rules out a sequence with $F=o(n^{w+1}/L)$. Taking any fixed $A$ gives the inverse statement under (P). Both implications depend on the cited intermediate arguments.

