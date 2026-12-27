# From the first box to the sharp hinge count

**Proposed conditional proof · 27 December 2026**

This note assumes the reductions in [compression](compression.md), [short scales](short-scales.md), [the direct sieve](direct-sieve.md), [the modified box construction](improve.md), and the indicated arguments of [Liam Price, v1](https://hexagonmath.org/pdf/2612.03581v1). The source's sections and equations are referred to by their numbers. We use arguments internal to the manuscript, including its two-orientation estimate in §28. We have not independently certified all those arguments. The asserted theorem on ordinary distances alone does not imply the estimates below.

Let $H$ count the ordered arm-length pairs of injective hinges. Assume $H\le C n^2/L$, $L=\log(2n)$, for fixed $C$. The proposed conclusion is a subset of at least $c(C)n$ points in a box of bounded parameter. This will imply the desired lower bound. All constants and thresholds in a step may depend on a fixed upper bound for $C$. We track that upper bound through the iteration.

## 1. Inside one box

Take the box in Price's Definition 1.2 with parameter $T$, $d\le(\log T)^3$, $T$ sufficiently large, $T\le L^{\delta_0}$, $\delta_0=10^{-13}$. The field is nonreal since a collinear set has at least $(n-1)(n-2)$ hinge records. The [paired-center count](terminal-hinges.md), using §§26–27, gives

$$
 H\gg \omega^2 n^2 T^{-232}\gg n^2/(L T^{132}).
 \tag{1}
$$

Here $\omega$ is the product for the one-sided test at $X=T^{100}$. The calculation uses only the definitions and estimates preceding the pigeonhole argument of §27.3. It follows that $\omega\ll_C T^{116}/\sqrt L$. Consequently the precise bounds of (27.2) still hold for sufficiently large $T$, including $\log L-341\log T\le\mu\le\log L+O(1)$. Use $\log\omega=-\mu/2+O(de^{-X})$ and (23.1) as in §27.3.

## 2. A mixture of stationary walks

We need a lower bound for the energy of **averaged** multiplicities. Averaging lower bounds for the individual energies would have the wrong direction.

Let $i$ have a finite law $\nu$ on choices of a symmetric segment family $U_i$ in $P$. Let $M_i=|U_i|$, $m_{ir}$ count its directed segments of length $r$, $M=\mathbb E_\nu M_i>0$ and $\bar m_r=\mathbb E_\nu m_{ir}$. Suppose for each $i$ the segments have an auxiliary label with at most $B$ choices at a length and with the same value on reversal. Suppose the equal-color comparison matrix for $U_i$ has norm at most $N$. Then

$$
 \boxed{\quad \sum_r\bar m_r^2\ \ge\
 \frac{M^4}{2H n^2 B N} .\quad} \tag{2}
$$

Draw $i$ with probability $\nu_i M_i/M$, ignoring empty choices, and then take a stationary walk on $U_i$ as in [the walk proof](hinges.pdf). Write $Y_j$ for its successive lengths. The first length has law $\bar m_r/M$, so

$$
 \mathsf H(Y_1)\ge \log\left(M^2/\sum_r\bar m_r^2\right).
$$

For a fixed nonempty $i$ the color entropy rate is at least $2\log(M_i/n)-\log N$ by the walk collision inequality in [§4 of the colored proof](short-scales.md). The length entropy rate loses at most $\log B$, since any length word of size $b$ has at most $B^b$ color lifts. By stationarity, the conditional entropy of the second length given the first is at least this rate. Conditioning further on the choice cannot increase entropy, so

$$
 \mathsf H(Y_2\mid Y_1)\ \ge\
 \sum_{i:M_i>0}\frac{\nu_i M_i}{M}\left(2\log(M_i/n)-\log(BN)\right)
 \ \ge\ 2\log(M/n)-\log(BN)
$$

by convexity of $x\log x$. Even after mixing, the two lengths have at most $2H$ possible records by the backtracking argument. Adding the two entropy bounds proves (2). In particular we never compare a segment from one choice of sides to a segment from another using the common rotation list.

## 3. Recovering Proposition 28.1

Use Price's $S=T^G$, $G=10^8$, $Y=T^{1000}$, and let $F$ be the nonzero segments of a union of at most $\exp(T^{200})$ disjoint rectangles, of area $\rho=|F|/n^2\ge S^{-0.02}$. Write $\mu_*$ for the sum in (28.2), and $\omega_*$ for the product at cutoff $Y$. We have $\omega_*\asymp e^{-\mu_*/2}$, $\omega_*\gg L^{-1/2}$, and (28.2) by §1 above. Use the same absolute $\theta$ throughout. Let $w$ be the weight of §28.1, equal to $2^{-J}$ with the no-double, hit-count and line cutoffs there, and zero otherwise. Put

$$
 Q_w=\sum_r\left(\sum_{e\in F:\,|e|=r} w(e)\right)^2,\qquad
 \eta=\frac{\#\{(e,e')\in F^2:|e|=|e'|\}}{n^3 L}.
$$

We use two inputs from §28.

1. $\sum_F w\gg \rho n^2\omega_*$ from (28.3). The line-size bound there holds up to a constant by $M_x(M_x-1)\le H$ for the number $M_x$ of radii at any point, applied to an extreme pin of the line. The other estimates use the box and (28.2). The cutoff loss is negligible since $\rho^{-1}\le S^{0.02}$, $S\le L^{0.001}$ and $-0.17+1/2-0.495\log 2<-0.013$.
2. The upper bound from (28.13) and the following estimate of §28.7 on comparisons with both multiplicities small,

   $$
    Q_w\ll n^3 L\omega_*^3\left(\eta^{1/5}+e^{-T^3}+L^{-0.015}\right).
    \tag{3}
   $$

   These are the two-orientation, domain-sieve and incidence arguments of §§28.2–28.7 before the final use of Cauchy–Schwarz on length classes. They use the actual unweighted comparison count $\eta n^3L$ and the cutoff on the weight. In particular they do not require the sought rectangle lower bound.

Here is the replacement for that final Cauchy–Schwarz step. Use §27 and [the weighted norm lemma](boxnorm.md) with the **enlarged** parameter $T'=T^{10}$ for this application only. The same physical box meets the weaker hypotheses at $T'$, including $(T')^{112}\le\sqrt L$. The lower cutoff is now $(T')^{100}=Y$, exactly the one in the definition of $w$. This avoids imposing additional tests below $Y$ on a union with as many as $\exp(T^{200})$ rectangles.

Choose independently and uniformly which side of each pair of ideals to avoid. Start with $F$, require passage and the two numerical cutoffs defining $w$ (on $J$ and line size), and make the §27.1 exclusions at $T'$. Include also all reversals. The tests and colors in §27.2 are invariant under reversing the displacement. Before the exclusions and adding reversals, the probability of keeping a segment is exactly $w(e)$. The exclusions cost at most $O(\omega_* n^2e^{-T'})$ for each choice, negligible even at $\rho=S^{-0.02}$. Thus for these $U_i$,

$$
 M\gg \rho n^2\omega_*,\qquad
 \bar m_r\le 2\sum_{e\in F:\,|e|=r} w(e).
$$

The number of labels per length is at most $2^{2/\theta}$, and the norm is $O(n\omega_* T^{1160})$. These bounds hold for each choice separately. Consequently (2) gives

$$
 Q_w\gg_C \rho^4 n^3 L\omega_*^3 T^{-1160}.
$$

Combining with (3) forces $\eta>S^{-0.60}$ for sufficiently large $T$. Indeed the lower side after normalization is $\gg_C S^{-0.08-1160/G}$, whereas under the opposite assumption the right side is $O(S^{-0.12})$ since $S\le L^{0.001}$. This proves precisely the original rectangle bound in the box regime. The relaxed threshold used earlier in the unrestricted regime is no longer needed.

## 4. Degree and small doubling inside the box

Apply §29 using §3 with the whole square. The argument starts with at least $n^3 L T^{-0.60 G}$ comparisons. Restriction to middle multiplicities and deletion of the small archimedean cells have the same negligible cost as in §29.1. Thus the uniform comparison law there satisfies (2.4) with entropy cost $O(\log T)$. The coordinate and entropy argument of §29.2 yields $d\ll\log T$.

In §30 return to the **original** $T$, $X=T^{100}$ and $\omega$. Apply §§30.1–30.2 with the rectangle bound of §3 and the original constants in the box regime of §§11–17. The enumerations there are per length, using the valuation sums at a fixed squared length. We change the step in §30.3 that sums over lengths.

Start with all nonzero passing segments satisfying §27.1 for this fixed choice of sides. Discard whole length classes of size at most $nT^{-500}$ within this family. For the discarded family let $m$ denote its size. It is symmetric, its uncolored energy is at most $mnT^{-500}$, and the colored norm is at most $O(n\omega T^{116})$. By (2) for a single choice with the labels of §27.2,

$$
 \left(\frac{m}{\omega n^2}\right)^3
 \ll_C \frac{T^{116-500}}{L\omega^2}\ll T^{-484}.
$$

The last step uses (26.6). The zero case is immediate. Thus the loss is negligible compared to $\omega n^2/(\log T)^{14}$. Since the full passing family has size $O(\omega n^2)$, only $O(n\omega T^{500})$ lengths remain. Impose the further restrictions of §§30.1–30.2 on the surviving segments. This order of taking the intersection only decreases the number of segments lost to the further restrictions.

The polynomial factor $T^{500}$ fits inside the list allowance of §30.3. For instance apply those estimates with the auxiliary exponent $\xi/2$ instead of the desired $\xi$, giving
$O(n\omega T^{500})\exp(T^{\xi/20})\le n\omega\exp(T^{\xi/10})$
for large $T$. The loss constants may depend on $\xi$. Hence the set of retained displacements has the required size and the same two common-neighbor counts of §30.3 give (30.1), after discarding $O_\xi(n/(\log T)^{12})$ points. The first count uses the two-edge estimate of §26.6 on the full passing graph, bounding triples lost to all discarded edges by the passing degree cutoff. The second uses ordinary common neighbors to cover all differences of the surviving points.

## 5. Improving the parameter

Take $a=10^{-4}$, $\nu=a/10^5$ and a fixed $0<\xi<\nu/10^6$ as in §31. After the point restriction above relabel $n,L$ and set $T=2T_{\rm old}$. The box conditions persist, $d\le(\log T)^{3/2}$ for large $T$ by §29, $R=T^a$ and $T^{120}\le L^{1/2}$. The hinge hypothesis persists with at most a factor of two increase in its constant at this internal relabeling. The ordinary distance bound in the introductory display of §31 is omitted.

Apply the progression, order-list and exclusion estimates of §31, starting afresh with the high passing test of §27 at this new $T$. Apply the rotation exclusions of §§32.1–32.3 and the joint product estimates of §32.4. Orders at fixed squared length and the bounded number of labels per length in §27.2 still give the same rotation lists. We use the [modified box construction](improve.md) at the point where §32.4 invokes Proposition 22.1. Its estimate outside (22.12) replaces the count using the total number of colors. In particular it uses the actual savings in the exceptions, not a general estimate for arbitrary exceptional sets of comparisons.

We obtain an $R^{20}$ box on all but $O(nR^{-0.03})$ points in a conjugation-stable subfield. As in §32.4 we can increase its parameter by one for the volume normalization at the new cardinality. Since $R^{20}+1\le\sqrt{T_{\rm old}}$ and $(\log T)^{3/2}\le(\log\sqrt{T_{\rm old}})^3$, this gives a step from $T_{\rm old}$ to $\sqrt{T_{\rm old}}$ with loss at most $C_1 n_{\rm old}/(\log T_{\rm old})^4$. All exponents in the step are fixed. In particular $G$ and $\xi$ do not depend on the number of iterations.

## 6. Iterating to a constant

Suppose for a sequence of unbounded sizes $N$ the initial hinge count is at most $C N^2/\log(2N)$. The [first box](direct-sieve.md) has size $n_0\ge cN$ for some fixed $c>0$ and parameter $T_0=(\log(2n_0))^{\delta_0/2}$. Along the iteration use a single upper bound $4C/c^2$ for the hinge constant whenever the current size is at least $cN/2$, by monotonicity under subset restriction and invariance under similarity. Allow twice that bound for internal relabelings. Thus the threshold and loss constant $C_1$ in §5 can be fixed once.

Choose a sufficiently large **constant** $B_0$ above the thresholds such that
$C_1\sum_{k\ge0}2^{-4k}/(\log B_0)^4<1/2$.
Take successive square roots until the first $T_j\le B_0$. For all preceding parameters the relative losses have sum at most this display by summing backwards from the last input. Thus the size remains at least $cN/2$ by induction. Also $T_i\le(\log(2n_i))^{\delta_0}$ throughout for large $N$, and the final parameter exceeds $\sqrt{B_0}$, which can be taken above the threshold in (1).

The resulting positive-density subset lies in a box of bounded parameter and degree. By (1), the original $H$ is at least a fixed positive multiple of $N^2/\log(2N)$. In particular an alleged sequence with $H=o(N^2/\log(2N))$ is impossible under the stated inputs, by taking $C=1$. Bounded sizes are absorbed directly since $H\ge1$ for $N\ge3$.

There is also an inverse consequence. The last subset has bounded additive doubling. Indeed multiply by the least common multiple of the positive integers up to $\lfloor e^{B_0}\rfloor$ to clear its denominators. All sums then belong to the fractional ideal and have each conjugate bounded by a fixed multiple of the corresponding box radius. The product of these bounds divided by the ideal norm is $O_{B_0}(n_j)$. After scaling the radii to one, distinct sums have separation at least a constant times $n_j^{-1/d}$ by the ideal norm of a nonzero difference. Packing in real dimension $d$ gives $O_{B_0}(n_j)$ sums. Similarities preserve the doubling cardinality ratio. If this inverse conclusion failed uniformly for a fixed $C$, a sequence with no subset of size at least $N/i$ and doubling at most $i$ as $i\to\infty$ would contradict the argument.

Together with the separate [external-pin draft](exterior.md), the inverse conclusion would yield the full graph lower bound and typical sharp pins on configurations with $H=O(N^2/\log(2N))$. This last implication needs the additional results cited there. None of the arguments shows the sharp pinned bound for sets with arbitrarily many hinge records.
