# Restarting the sieve after a coarse box

**Conditional argument for review.** This strengthens the [tilted sieve](tilt.md). All the dependencies of [entry](entry.md) and that sieve remain in force, including the specified intermediate proofs of [Price v1](https://hexagonmath.org/pdf/2612.03581v1). Section numbers above 10 refer to Price. The first box here can be much too large for the iteration. It supplies a different piece of information. At every fixed length, the displacements collectively have at most **two** different lists of orders at primes larger than $n^{1-o(1)}$ in the next sieve. This permits a new start at a much smaller parameter without paying for the discarded groups.

Write $L=\log(2n)$ and use the graph and record conventions of [entry §1](entry.md). We propose the following replacements of the sufficient conditions in those notes.

* For the **three-arm star** a fixed positive fraction of pins each seeing $\gg n/L^{3/4}$ radii into the full set suffices for the lower bound $\gg n^3/L^{3/2}$. The same change to $r=3/4$ applies to the three-bridge graph result of [branching §1](branching.md) with its stated distinction between singleton and nonsingleton outer components.
* For **any fixed path or subdivided three-arm star of $k\ge3$ bridges**, either of these tests on a fixed positive fraction suffices for $\gg n^{v-1}/L^{k/2}$ records. Test A asks for $O(n/L^{0.24})$ distinct positive distances. Test B asks for $O(n^{u-1}/L^{3/4})$ records of a fixed connected simple graph on $u$ vertices with two bridges. The auxiliary graph need not be a subgraph. Test C of entry is unchanged.

As there, a matching upper bound under these hypotheses implies bounded additive doubling on a positive fraction. We do not show that arbitrary sets meet a test. The hypotheses for the three-bridge case imply test B by the projection in [branching §1](branching.md) or [start §1](start.md) at a matching upper bound. In the singleton star case each hinge witness on the high pins extends at that center by $\gg n/L^{3/4}$ choices for the last arm in the original set. It therefore suffices to prove the two tests.

## 1. Preparing the first pass

Assume the upper bound on the target graph by any fixed multiple of the proposed scale. Make the initial good-root and minimal-connector reductions of [entry §2](entry.md), with its notation $J,j$ for the reduced target graph and its order. Work on the common positive fraction and relabel $n,L$. All test bounds and the target upper bound persist through positive-density restrictions.

In test A, Cauchy–Schwarz gives $\alpha^2\ll L^{-0.24}q$ for area $\alpha$ and energy $q n^3$ of any directed segment family. In test B use (2) of [branching §2](branching.md) with loss $\delta_1=0.001$ and $r=3/4$. This inequality before its compression step uses only the auxiliary graph bound and the connector count. In particular take the ordinary rectangle loss $0.001$ as in [the repeated list §1](../next/longer.md). We do not impose the later restriction on this loss in terms of $\Delta$, which here would be negative. Nor do we use the $r<7/10$ compression inequality of start. With $f$ the normalized comparison norm,
$$
                    \alpha^{4.004}\ll L^{-3/4} q f                 \tag{1}
$$
for $\alpha\ge L^{-1}$, using the ordinary kernel or the symmetric restricted marks with grouped kernel. For the ordinary estimate $f\ll\sqrt L+L^{2/3}q^{1/3}$ use reversal closure as there. For $u\ge\max(1,q)$, (1) gives $\alpha^{4.004}\ll L^{-1/12}u^{4/3}$. Hence in both tests
$$
       \alpha\ll (S^{-0.1}u)^{1/3.6036},\qquad S=L^{1/2}.          \tag{2}
$$
Indeed for B the bound before weakening is $(L^{-1/16}u)^{1/3.003}$. Use the trivial bound when $u\ge L^{0.05}$, and (2) is automatic for $\alpha<L^{-1}$. Use [longer paths §§2–4](../next/longer.md) starting from its (4) with $\lambda=1/2$, obtaining (21.1) with an arbitrarily small fixed height exponent and generation at richness $\exp(L^{0.025})$. This argument will also be used on a subsequent positive fraction of the same set.

## 2. Parameters for the coarse box

Take
$$
 a=0.0098,\qquad R=L^a,\qquad \eta=a/10^5,\qquad
 X=L^{1-\eta},\qquad t=0.553.
$$
Choose the height exponent $0<\rho<\eta/10^4$ also satisfying the compression restrictions. Here $a$ exceeds the small cutoff used to reach the iteration directly. We stop this pass at the **first** conclusion of §22. The following checks justify the changed ranges.

* The original §22 permits $R\le L^{0.01}$. The input (22.1) follows from (21.1), since $L^\rho<R^{10^{-9}}$. The §21.5 coset argument works for wide indices of width at least $\exp(R^{0.4})$ and for the larger cutoff $\exp(R^{1.2})$ used below. Indeed $1.2a+\rho<0.025$, so the square of the count $\exp(O(L^\rho(1+R^{1.2})))$ of cosets is below the generating richness.
* In §§25.1–25.2 the factorial deletions use log moduli at most $O(R^{1.01})=o(L^{1-2\rho})$. The repeated-prime estimate uses $R^{0.4}$, and (25.2) uses $\lambda_{\rm ar}=R^{0.07}$ and degree bound $\lceil dW^5\rceil$, with $W=\log L$ and $d\le200W^2$. Its required overhead $\kappa+\log(2Lr_{\rm rank})+(\lceil dW^5\rceil+1)\log(2dH_*)$ is $o(\lambda_{\rm ar})$, and $r_{\rm rank}\lambda_{\rm ar}=o(L)$, with $H_*=\exp(2L^\rho)$. Thus $\log Y\sim L$ and (25.3) still gives the $O(R^{0.09})$ energy parameter of the marks. The symmetric radial deletion at $e^R$ has negligible cost by [short scales §1](../short-scales.md).

* In the large-discriminant case use the argument of [the first sieve §2](../direct-sieve.md), with (2) for the deletion since $0.09a<0.05$. The range for §23.3 holds since $\log D_K\le H_*^2\le\exp(R^{0.01})$, $d=R^{o(1)}$, $\log Y=O(R^{1/a})$ and the hit bound is below $R^{0.005}$. The fixed polynomial power $1/a$ is allowed there. This gives the complete passing relation of parameter one.
* For small discriminant, [the tilted sieve §§2–3](tilt.md) applies unchanged. In particular the exact-count Bonferroni sums require $W^3X=o(L)$ and $r_{\rm rank}R^{0.5}=o(L)$, the product-set use costs $\exp(2R^{0.32})$ against the repetition saving $\exp(-R^{0.4}/2)$, and the short prefixes use $R<L^{0.1}/(2W^5)$. In the use of (25.2) the monomial coefficients $\exp(O(W^3))$ are absorbed by $\exp(-R^{0.07}/3)$. For (23.1) on the tested interval, $d+\log D_K\ll R$ in this case.

## 3. Estimates for the marks

Use $\mu,I(t),P(t),G(t),h$ and the exact hit count $\lfloor t\mu\rfloor$ of [the tilted sieve](tilt.md). Put $\omega=\omega_t$. The bound $\mu\le(1-a)W+O(1)$ and (2) there give
$$
 \omega\sqrt L\ge R^{0.22},\qquad
 \frac{1/2-(1-a)P(t)}a>0.225 .                              \tag{3}
$$
For the group comparison bound in §4 there, use the **shorter interval** of discarded log primes through $R^{1.2}$ instead of $R^6$, and the product size cutoff $ne^{-v}$ with $v=R^{1.13}$ instead of $R^3$.

Here are the independent parameters of this relaxed estimate. In §24 take $s=2R^{1.13}$, $\lambda'=R^{1.16}$ and $b=2\lceil W^3\rceil+10$. Then
$$
 \kappa+s+\log(2Lr_{\rm rank})+(b+1)\log(2dH_*)=o(\lambda'),
 \quad r_{\rm rank}\lambda'+bX=o(L).
$$
The tested primes exceed $\exp(\lambda')$. As in [the relaxation check](../direct-sieve.md) §3, repeat §25.1(3) using widths at least $\exp(R^{1.2})$. The exceptional rational primes $S_0$ from the wider collection of indices still cover the required exclusions, and generation was checked above. The repetition error is at most $\exp(-R^{1.2}/2)$ in full-square area, absorbing $\exp(2v)(1+O(dH_*))^{b+1}$. This proves the same thinned moment estimate on the required products. The omitted mean is at most $0.2\log R+O(1)$, so the density bound becomes
$$
                 O(R^{0.2(1-t)}e^{-I(t)\mu}).
$$
The matching group and allocation list has size $\le\exp(R^{1.1})=\exp(o(v))$. The distinct-group part uses the same short-motion estimate. Consequently (4) of the tilted sieve holds with $R^{11/2}$ replaced by $R^{1.13+0.2(1-t)}$.

Now put $\alpha$ equal to the area of the restricted marks. In test A use $\alpha^2\ll L^{-0.24}R^{0.09}$. In test B insert the last norm bound in (1) and use $q\ll R^{0.09}$. The required strict inequalities are
$$
 \begin{aligned}
  2I(t)(1-a)+0.09a &< 0.238<0.24,\\
  \big(G(t)+0.004I(t)\big)(1-a)
       +a\big(1.13+0.2(1-t)+0.09+10h/10^5\big)
        &<0.748<3/4.
 \end{aligned}
$$
Thus $\alpha e^{I(t)\mu}\ll L^{-\epsilon}$ for some fixed $\epsilon>0$, also in the small-area case. The end of [tilt §4](tilt.md) gives $\gg\omega n^2$ retained segments for one choice. Use the actual label bound $2^{10\eta W}\le R^{0.001}$ per length, rather than rounding the exponent up to $0.04$.

## 4. Coarse construction at the lower density

We verify the first use of §22 with (3) replacing $\omega\sqrt L\ge R^{0.4}$. Use (22.2) on the full passing relation. Its first bound is the exact-count result above and the other upper bounds are trivial since $1/\omega\le R^{O(1)}$. The height removal and small-prime lists are as in [the first sieve §5](../direct-sieve.md). Indeed $\log M_1\ge L^{1-2\rho}$ dominates $R^2$, and $\exp(2R^{1.1}+O(\kappa)-cR^2/d)$ beats any inverse power of $R$. All comparisons of one color have multipliers on the full list of size at most $\exp(2R^{1.1})$, including the exceptions.

The lower bound on $\omega\sqrt L$ in §22 is needed at the support argument of §22.6, which we replace. In detail, the single-rotation deletions of §22.2 carry the factor $\omega$ from (22.2) and use $\sum_t k_{u,t}=n^2$. The module, lifting and exceptional displacement arguments of §§22.3–22.5 precede any passing test. The first paragraph of §22.6 again carries $\omega$ in the product estimates. The terms with savings $\exp(-R^{0.18})$ or $\exp(-cR^{30})$ there absorb every fixed polynomial. Thus the main and arbitrary-power error bounds of [the construction §§1–3](../improve.md) hold, with $v=R^{0.21}$ in the main bound and $V=R^3=o(L)$ for the full list. No subsequent second conclusion on almost all the points is needed.

For the ordinary star take the calculation of [after §3](after.md). For a general target use the argument of [entry §3](entry.md), including the minimal connectors and the [parallel forest count](../../branching-and-pins/spider.md) §5. Here the notation $j=|V(J)|$ is back in force. Put $\lambda_0=|Z\setminus\mathcal E|/(\omega n^2)$. If $\lambda_0\ge R^{-0.002}$ the same maximizing rectangle has relative side sizes $\gg\lambda_0^{1.01}$, hence above the required fixed inverse logarithmic thresholds. In particular the all-sizes bound in (22.2) still excludes a side smaller than $ne^{-R^{0.32}}$. In the main comparison the cost per arm is $O(R^{0.21})$, and $R^{O(1)}$ on the full list. The interpolation of error terms therefore still applies. With the smaller label exponent this gives
$$
 |\mathcal D_J|\gg n^{j-1}L^{-k/2}
       \big(\lambda_0^{2.02}R^{0.22-0.21-0.001}\big)^k .
$$
This contradicts the upper bound because $0.009-2.02\cdot0.002>0$. For the plain star the same conclusion uses the third moment and $2$ in place of $2.02$. Thus $\lambda_0=o(1)$, which suffices for the original positive-mass conclusion of §§22.6–22.7. We get a positive fraction in a box of parameter $T=R^{20}=L^{0.196}$ up to fixed factors. In particular $T=o(L)$ and the box field $E$ has degree $D\le200W^2$ in the current units. This box is **not** used as the input of the iteration.

## 5. Why a second pass needs no marks

Retain the positive fraction in this coarse box. We prove an elementary fact about its displacements. In box coordinates, use [the box definition](../terminal-hinges.md), with fractional ideal $\mathfrak a$, radii $R_\sigma$ and positive integer denominators $m_x\le e^T$. For a nonzero displacement $v=x-y$ write
$$
 \mathfrak b_v=(m_xm_y v)\mathfrak a^{-1}.
$$
It is an integral ideal of $E$, and
$$
 N\mathfrak b_v\le e^{2DT}2^D n e^T=n^{1+o(1)} .
$$
Here $\prod_\sigma R_\sigma\le ne^TN\mathfrak a$ and $DT=o(L)$. Fix a length and one reference displacement $v_0$ at that length. For any threshold $Y'=n^{1-o(1)}$ the ideal $\mathfrak b_{v_0}$ has at most one prime ideal factor over a rational prime $>Y'$, counted with multiplicity, since $(Y')^2>n^{1+o(1)}$ in the preceding bound. The denominators $m_x$ are below $Y'$. Hence the negative orders of $u=v/v_0$ above $Y'$ are either empty or consist of order $-1$ at this one prescribed ideal. Because $u\bar u=1$, the positive orders are then forced by conjugation. The entire vector of orders of $u$ over $Y'$ has at most two possibilities as $v$ varies at this length. This is a statement about all realizations together.

Use (2) on the retained fraction and repeat the compression through (21.1), now with parameters suitable for [entry §§2–3](entry.md), in particular $a'\le10^{-17}/(k+1)$ and sufficiently small fresh height exponent. Translate and normalize two points as in §21.4. The minimal field $K$ in that assertion is generated by ratios of differences and lies in $E$. The ratios $v/v_0$ are unchanged by a common direct similarity. The two possibilities over $E$ still give at most two over $K$, since each valuation of a member of $K$ is recovered from an extension by dividing by the ramification index. Multiplication by the fixed reference in the new coordinates shifts the vectors by a constant at each length. The claim holds with the new sieve threshold $Y'$, since $\log Y'\sim\log n$ on any fixed positive fraction.


In the small-discriminant case of this fresh §25 use the ordinary one-sided test and all its preliminary and excess-hit exclusions, with **no** removal for disagreements over $Y'$. Use the vector just bounded as one extra binary label at each length. Together with the usual at most $2^{10\eta' W}$ allocation choices this gives at most $2\cdot2^{10\eta' W}\le (R')^{0.04}$ eventual labels per length for $R'=L^{a'}$, $\eta'=a'/10^5$. Equal labels force agreement at the very large primes exactly as the marks deletion previously did. The large-discriminant case simply uses (2) as before.

We now have the usual retained family and product estimates for [entry §3](entry.md), with $\omega'\sqrt L\ge(R')^{0.4}$. Use that construction to enter the **small** box and the cited parallel proof to complete (1) there. For the ordinary star one may instead use [the continuation](after.md). The same monotone counts control both positive-density restrictions, so constants change only by fixed factors.

The argument addresses reaching the box. It gives no new verification of the later box iteration. [Finite checks](check_tilt.py) record the numerical margins and elementary sieve calculations, separately from the conditional inputs.

