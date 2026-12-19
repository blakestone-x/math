# Matching components force an inverse-square loss in probe count

Use the matched engine of [the temperature and link proof](../2026-12-19-thermal/thermal.md). If the internal graph has maximum degree one, then with $N$ separately balanced Fermi probes and arbitrary mode counts, temperatures and potentials,
$$
 \boxed{\Delta\gtrsim N^{-2}.}
$$
Combine this with the [diameter bound](diameter.md) for components of diameter at most one. Permitting $M\ge N$ total probe modes and arbitrary positive probe temperatures therefore forces
$$
 \Delta\gtrsim \max\{N^{-2},M^{-1/2}\}.
$$
Indeed the sum of internal capacities cannot exceed $M/2$. Both heat conventions apply. Below we prove that the second bound is attained up to constant factors.

## Contact concentrations

Suppose to the contrary that $N^2\Delta\to0$. Use the variables $x=E-v$, $z_i=A_i+B_i x$, the contact currents $j_{li}=T_{li}(F(a_l)-F(z_i))$ and limiting returns $Z_l(x)$ of [the forest proof](../2026-12-19-ring/forest.md), Sections 1 and 3. The bias approaches $v_m$. The total internal entropy $R$ and integrated contact score shortfall are both $O(\Delta)$. Equation (5) of that proof and its derivation give
$$
 \lim_{X\to\infty}\limsup\sum_{l,i}\int_{|x|>X}
 (1+|x|+|z_i|)|j_{li}|\,dx=0.                                  \tag{1}
$$
Indeed on the tails either the occupations differ by at most $e^{-c|x|}$ or the negative contact score pays a constant times $|x||j_{li}|$. That proof's equation (4) controls $|z_i||j_{li}|$ as well.

On any fixed compact interval the contact transmission measure concentrates on the limiting tangent signatures
$$
 (A_i,B_i)\simeq \mathcal T_l(x):=(Z_l(x)-xZ_l'(x), Z_l'(x)).
$$
This is the tangent estimate in Section 3 of [the resource theorem](../2026-12-19-resource-rates/resources.md). Explicitly choose $\eta$ with $\Delta/\eta^2\to0$ and $N\eta\to0$. The integrated transmission where logit error exceeds $\eta$ from the optimizing contact at the actual bias tends to zero by strict score loss. Away from small neighborhoods of the finitely many zeros of $Z_l''$, the actual optimizing derivatives are strictly monotone on a bounded number of intervals. For each probe the set there with logit error at most $\eta$ and derivative error at least any fixed $\delta>0$ has length $O(\eta/\delta)$ per interval. Summing over probes and then shrinking the neighborhoods gives the claim by smooth convergence. Both limiting returns are nonaffine by the nonzero price slopes and contact stationarity. On compact intervals, discarded contacts with vanishing transmission have vanishing $(1+|x|+|z_i|)$-weighted current by equation (4) of the forest proof.

The tangent map on the two labeled lines of energies is injective except for a countable set of energies, by the argument at (11) of the resource theorem. Its regular pieces are analytic graphs in slope with intercept derivative $-x$. Coincidence on an arc would force identical energies there, and thus identical contact curves for any two labels. This is impossible since $Z_H\ne Z_C$ on the selected hot interval of the forest proof. Isolated intersections are countable, as are the critical points, and each critical value has at most countably many preimages on the regular pieces.

## Affine interpolation on every component

Take a bounded Lipschitz function $\chi(z)$ supported inside $(2.41,2.44)$, nonnegative and nonzero. The ideal contact test
$$
 \sum_l\int_\Omega \chi(Z_l(x)) j_l^*(x)\,dx
$$
is strictly positive by Section 4 of the forest proof. Its equation (6) proves convergence of the actual integrated contact test to this value.

Fix $X$ and $\epsilon>0$. On $[-X,X]$ in both labels delete an open cover of all the exceptional energies of total length below $\epsilon$. The tangent map is continuous and injective on the remaining compact labeled set, so its inverse there is uniformly continuous. Thus for some fixed $\delta>0$, whenever two retained contacts on the same probe have both signatures within $\delta$ of their respective ideal tangents, their actual logits differ by at most $\epsilon$. Indeed the two tangents are within $2\delta$, their limiting returns are uniformly close by inverse continuity, and both actual returns are within $(1+X)\delta$ of those limiting returns.

For each probe supporting any retained contact within that tolerance choose one such logit $z_i^0$ as representative. Use zero for every other probe. On each component choose an affine function $p(z)$ interpolating $\chi$ at its one or two representative logits. If there is only one distinct argument take the constant value. Its slope is bounded by $\mathrm{Lip}(\chi)$ and its intercept is bounded independently of $X,\epsilon$ and the network. In fact it either vanishes identically or passes through a graph point with argument in the fixed compact support of $\chi$.

On the retained close contacts the test error is at most $2\epsilon\,\mathrm{Lip}(\chi)$. On compact discarded contacts its integrated absolute contribution is $O_X(\epsilon)+o(1)$ by the contact estimates, capacity and the length bound on the deleted cover. Outside the compact interval use (1) since the coefficients are uniformly bounded. Consequently the integrated contact test with these component-dependent affine functions has the same limit as the original test, taking first the sequence limit, then $\epsilon\downarrow0$ and $X\to\infty$.

But an affine test common to a component integrates to minus its slope times that component's internal entropy. This follows by particle and energy balance at each probe, since the test evaluated at its logit is affine in energy. Therefore the absolute total integrated test is at most $\mathrm{Lip}(\chi) R\to0$, contradicting the strictly positive ideal value.

## Reaching the lower bounds with temperatures between the leads

We prove the joint order $\max\{N^{-2},M^{-1/2}\}$ for a matching of probes with temperatures strictly between 1 and 2. The construction uses [the two-cone lemmas](cone.md). Every probe meets just one lead. The key is to correct two integrated bin currents at once. Enforcing their densities pointwise would lose the second-order accuracy.

Take $k\to\infty$, $h=1/k$ and fix $v=v_m$. We will use $O(k)$ probes and $O(k^4)$ total probe modes for loss $O(h^2)$. Maintain the optimal direct interval throughout the construction up to a final exact heat adjustment. As in the cone lemmas write $j_l^*=F(a_l)-F(Z_l)$, with the sign reversed on the cold side when forming columns. Use
$$
 r(x)=\min(1,|x-x_l^0|),\qquad u(x)=1+|x|,\qquad g=-F'.
$$
Uniformly on each lead,
$$
 |j_l^*|\ge c\,r(x)g(Z_l(x)),\qquad
 |(j_l^*)'|\le C |j_l^*|/r(x) \quad(x\ne x_l^0).                    \tag{2}
$$
Indeed the zero is simple by the displacement equation. At infinity $|Z_l-a_l|\to\infty$, the occupations approach the same endpoint, and $|j_l^*|$ is comparable to the larger of $g(Z_l)$ and $g(a_l)$. The derivatives of the logits are bounded. On the rest use continuity away from the zero.

### Bins and prescribed columns

Restrict each contact ray to $|x|\le C_2\log k$ and $|x-x_l^0|\ge h$ with $C_2$ large enough for omitted tails of all moments to be $O(h^2)$. The omitted neighborhoods of the zeros also cost $O(h^2)$ by simplicity. Use $O(k)$ bins with lengths
$$
 \ell_i\le C h\, r(x)^{1/2}u(x)^{5/4}
 \qquad\text{for every }x\text{ in bin }i.                          \tag{3}
$$
For example partition in the coordinate with derivative $r^{-1/2}u^{-5/4}$ using spacing $h$, including the finitely many endpoints of all prescribed cuts. The coordinate has finite total length. The resulting widths are $o(1)$ uniformly by the logarithmic cutoff. Near a zero the variation of $\sqrt{|x-x_l^0|}$ in a bin is $O(h)$ and its value is at least $\sqrt h$. Thus $r,u$ are comparable throughout each bin and (3) follows. In particular $\ell_i/r(x)=o(1)$ uniformly.

Denote by $(\xi_i,\zeta_i)$ the bin mean of $(x,Z_l(x))$ with weight $|j_l^*|$. Put $r_i=r(\xi_i)$, $u_i=u(\xi_i)$ and $w_i=u_i^4/r_i$. We will multiply the ideal signed bin densities by constants $\alpha_i$ with
$$
 0<\alpha_i\le 1-A h^2 w_i                                             \tag{4}
$$
for a sufficiently large fixed $A$. These constants will preserve the equality of the total hot and reversed cold columns while keeping the heat just below the target.

Indeed start with $\alpha_i=1-Dh^2-Ah^2w_i$. The weighted losses from the $A$ term in all moments including power and heat are $O_A(h^2)$ since $\int (1+|x|)|j_l^*|u^4/r$ is finite. Correct the three total column errors by adding a constant to every bin of each of three fixed disjoint hot intervals, with endpoints included among the cuts. Their three integrated columns are independent by nonaffinity as in [the pair construction](pairs.md). The changes are $O_A(h^2)$ independently of $D$ for sufficiently large $k$, because the uniform multiplier $1-Dh^2$ multiplies zero full column imbalance. The ideal separate hot contacts carry strictly positive heat by that construction. Thus sufficiently large fixed $D$ ensures both (4) and heat below $Q_*$ with deficit $O(h^2)$. Positivity holds for all sufficiently large $k$ since $\max_i h^2w_i\to0$. The power loss at these densities is $O(h^2)$.

### Chords and actual full-transmission moments

Apply Lemma 4 of the cone proof. In each group there are two bins from each lead, with fractional shares allowed. The common moments are $(J,W,U)$ with $J>0$ and $X=W/J\in(2.86,15.2)$. The chord through the two hot points $(\xi_i,\zeta_i)$ has slope in $(.5,.56)$ and the chord through the two cold points has slope in $(.57,.90)$. Both contain $(X,U/J)$. Use the hot chord unchanged and shift the cold chord up by $h^2$. These are the two probe logits of the group.

Fix one lead and its two bins $i,j$ in this group. Temporarily use the lead's original sign on the cold side as well. Let $Z=Z_l$, $L$ be the chord before shifting, and
$$
 J_i=\int_i j_l^*(x)\,dx,\qquad
 J_i'=\int_i j'(x)\,dx,\qquad
 \xi_i'=(J_i')^{-1}\int_i x j'(x)\,dx,
$$
where $j'(x)=F(a_l)-F(L(x)+\sigma)$, with $\sigma=0$ on the hot lead and $\sigma=h^2$ on the cold. The prime here denotes the actual full-transmission value. All estimates are independent of the leading constants $A,D$ in (4).

Let $s_i=\sup_i|L'-Z'|$ on the bin. Then $s_i\le C$ and $|L-Z|\le s_i\ell_i$ since its ideal weighted mean is zero. Since $|(\log g)'|\le1$, equation (2) gives
$$
 |j'-j_l^*|\le C |j_l^*|(s_i\ell_i+h^2)/r_i = o(|j_l^*|).
$$
Thus the full-transmission densities have the prescribed signs. We claim
$$
 \left|J_i'/J_i-1\right|\le C h^2 w_i,\qquad
 |\xi_i'-\xi_i|\le C\ell_i(s_i\ell_i+h^2)/r_i
                 \le C h^2 u_i^{5/2}.                              \tag{5}
$$
For the first bound expand in the displacement $L-Z+\sigma$. The linear term from $L-Z$ is $\int_i g(Z)(L-Z)\,dx$. Write it with density $|j_l^*|$ and subtract the constant $g(Z(\xi_i))/|j_l^*(\xi_i)|$ from the multiplier by the weighted mean identity. The multiplier varies by at most $C\ell_i/r_i^2$ by (2). The constant shift costs $O(h^2/r_i)$ relative to $|J_i|$ and the quadratic remainder costs $O((\ell_i+h^2)^2/r_i)$ by $|F''|\le g$. These and the linear error $O(\ell_i^2/r_i^2)$ give (5) by (3). For the mean bound integrate the density error against $x-\xi_i$ and divide by $J_i'$.

When $u_j>4u_i$ the mean bound on the far bin improves to
$$
 |\xi_j'-\xi_j|\le C h^2 u_j^{7/4}.                               \tag{6}
$$
Indeed there is a slope $p_l$ with
$$
 |Z_l(x)-p_l x|\le C\log(2+|x|),\qquad
 |Z_l'(x)-p_l|\le C/(1+|x|),
$$
by [the contact asymptotics](../2026-12-19-resource-rates/resources.md), Section 4, with $p_H=1/2$ and $p_C=1+s$. Since $|\xi_j-\xi_i|\ge 3u_j/4$, the chord between the weighted means has slope within $C\log(2u_j)/u_j$ of $p_l$, by averaging the first estimate. The second estimate then gives $s_j\le C u_j^{-3/4}$. Apply the middle inequality of (5) on bin $j$, where $r_j$ is bounded below since $|\xi_j|$ is large. If $u_j$ is bounded, (6) simply follows by increasing the constant in (5).

### Correction of the two contact fractions

The [direct endpoint certificate](../2026-12-19-pair/pair.md), Section 2, places the direct interval endpoints in $[2.846,2.848]$ and $[16.08,16.10]$. Thus
$$
 |X-\xi_i|\asymp u_i,\qquad |\xi_i-\xi_j|\ge c(r_i+r_j).             \tag{7}
$$
For the second estimate, bins on different rays have fixed separation. On the same ray the common mean $X$ outside it requires opposite signs of the two weights, so the bins straddle the current zero. The same estimates hold for the primed means since those are within the same bins.

Let $q_i,q_j$ be the two assigned bin masses, using the reversed cold sign if needed, so their sum is $J$ and their first moment is $W$. To keep these two group moments exactly, the actual masses must be
$$
 q_i'=J\frac{X-\xi_j'}{\xi_i'-\xi_j'},\qquad
 q_j'=J\frac{X-\xi_i'}{\xi_j'-\xi_i'}.
$$
The same formulas without primes hold for the assigned masses. Therefore
$$
 \left|\frac{q_i'}{q_i}-1\right|
 \le C\left(
 \frac{|\xi_i'-\xi_i|}{|\xi_i-\xi_j|}
 +\frac{|\xi_j'-\xi_j|\,|X-\xi_i|}{|X-\xi_j|\,|\xi_i-\xi_j|}
 \right)\le C' h^2 w_i .                                           \tag{8}
$$
In fact the numerator before taking absolute values is
$(X-\xi_i)(\xi_j'-\xi_j)-(X-\xi_j)(\xi_i'-\xi_i)$ with denominator $(X-\xi_j)(\xi_i'-\xi_j')$. The two bin separations are comparable by the widths in (3) and (7). For $u_j\le4u_i$ use (5) and (7) in both terms. For $u_j>4u_i$ the second term is at most $C h^2 u_j^{7/4}u_i/u_j^2$ by (6) and the far-bin separation. This is why no extra logarithmic factor is needed at the cutoff.

For a share $f_i$ of bin $i$ the assigned mass has magnitude $f_i\alpha_i|J_i|$. Use constant contact transmission $|q_i'/J_i'|$. By (5) and (8) this is at most
$$
 f_i\alpha_i(1+C h^2 w_i)\le f_i
$$
when $A$ in (4) is large enough, independently of the group. The signs are preserved since $h^2 w_i=o(1)$ uniformly. The shares of each bin sum to one. Consequently external capacity is respected and the two corrected lead moments are exact on each group. Their totals give exactly the power and heat prescribed before the chord replacement.

### Internal exchange, counting modes and exact heat

The assigned demands on the two probes are now $(J,JX)$ and its negative. At $X$ the cold probe logit exceeds the hot one by $h^2$. The common value before the shift is uniformly bounded since $U/J$ lies between the two hot cone lines evaluated at the bounded $X$. Throughout $|x-X|\le h^2/2$ the cold probe logit still exceeds the hot by at least $h^2/2$ because the slopes differ by less than one. The hot probe occupation therefore exceeds the cold probe occupation by at least a fixed constant times $h^2$. On each half of this interval the full-transmission particle current is at least $c h^4$ and the two means bracket $X$ strictly. Positive multiples thus realize the demand with at most $C(1+J h^{-4})$ parallel modes per probe.

Use separate modes for the lead contact and the internal exchanges. Each lead chooses at most one contact at each energy according to the prescribed fractions. The two leads contact disjoint probes, so both selections can occur independently. Internal operations are reciprocal two-mode blocks on their own modes. Finite mixtures can be purified to disjoint swaps exactly as in the pair construction. There are $O(k)$ groups and their positive $J$ sum to $O(1)$ by the absolute contact integrals. Thus the total mode count is $O(k^4)$. The power loss and heat deficit are $O(k^{-2})$. For exact heat mix with a direct-only exchange above the target heat at the same voltage, with weight $O(k^{-2})$, and purify. This changes no probe counts or states.

Taking $k$ a sufficiently small constant times $\min\{N,M^{1/4}\}$ rounded down gives the stated upper bound. In particular for $M=N$ the construction meets a total mode cap and may group those modes into fewer probes. The one-mode-per-probe version at the same order follows by duplicating each pair with its external fractions divided equally so that each copy has at most half external use per pair and needs at most half internal transmission. This costs $O(1+J h^{-4})$ copies per group. Match the leads to the available pair copies with those external marginals. Each copy is free at least half of the time, sufficient for its internal exchange. Purification preserves the individual balances, as in the pair construction.
