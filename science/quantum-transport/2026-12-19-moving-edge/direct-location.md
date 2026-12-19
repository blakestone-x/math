# Repetition at direct contacts and at a normalized switch

The [uniform covering argument](../2026-12-19-locations/uniform.md) gives two different laws even for an ordinary two-terminal engine, depending on whether maximum power is required at an interior heat cap or at the end where the upper edge escapes to infinity.

Use $k\ge1$ distinct lower half-plane determinant poles at most, rational inner scattering, and determinant degree $d$ with multiplicity. Put $L=\log(1/\epsilon)$, $k'=\min(k,\lceil L\rceil)$ and let $d_k$ be the least degree achieving the indicated loss $\epsilon$. Constants below do not depend on $k$. They can depend on the fixed thermodynamic data.

**Proposed theorem.** For the one-mode [direct heat frontier](../2026-12-19-direct/direct.md) at fixed temperatures, optimize bias and scattering under the hot heat cap $q$ and use absolute power loss in its normalization. Let $q_*$ be the heat of the maximum-power step. For every fixed $0<q<q_*$,
$$
 \boxed{\displaystyle d_k(\epsilon)\asymp
 k' L \left(\frac{1}{L\sqrt\epsilon}\right)^{1/k'}.}          \tag{1}
$$
For $q=q_*$ the law instead is
$$
 \boxed{\displaystyle d_k(\epsilon)\asymp
 k' L\,\epsilon^{-1/(4k')}.}                                 \tag{2}
$$
Both rates permit exact heat equality. Equation (2) applies also under any heat cap $q\ge q_*$. Equation (1) holds as well for the [normalized four-port switch](../2026-12-19-delay/delay.md) with loss $1-R$ of its power coefficient. In all cases the same degree order permits peak proper delay $O(1/\sqrt\epsilon)$, which is also a necessary order. The delay is in the direct energy coordinate at fixed temperatures, or the normalized switch coordinate, respectively.

Thus for fixed $k$ the best loss has order $d^{-2k}(\log d)^{2k-2}$ for an interior optimum or a switch, and $d^{-4k}(\log d)^{4k}$ at maximum direct power. At one location the latter comparison is $d^{-4}\log^4 d$ versus $d^{-2}$. The constants in these inverse estimates may depend on $k$. No claim of uniformity as $q$ approaches $q_*$ from below is made.

## 1. Loss near the active changes

Use the direct paper's coordinates $T_H=T$, $T_C=rT$, $s=1-r$, $V=sTv$, $E=T(v+x)$ and $H(v,x)=F(v+x)-F(v+x/r)$. Divide power and heat by $T^2$. For a price $c$ the reward density at unit transmission is
$$
 g(v,x)=((s-c)v-cx)H(v,x).
$$
For the fixed interior cap choose its exposing $0<c<s$. For $q\ge q_*$ take $c=0$. Passivity gives $0\le W(x)\le1$ for the transmission. The gap to the optimum is at least the deficit in the optimized linear objective at the chosen bias plus
$$
 \int |g(v,x)|\,|W(x)-\mathbf 1_{\{g(v,x)>0\}}|\,dx .
$$
Indeed the heat slack term $c(q-Q)$ is nonnegative. By uniqueness, continuity and the bias endpoint estimates of the direct paper, $v$ tends to its finite strictly positive optimizer along approaching sequences, up to particle-hole reflection. That reflection preserves the rational budgets by using $\overline{S(-\bar z)}$. At interior caps both changes $0,(s/c-1)v$ are simple and their limiting positions distinct. For $c=0$ just the finite change at zero remains. Near each such change $p$ this gives
$$
 \int |x-p|\,|W-\mathbf1_{\{g>0\}}|\,dx \lesssim\epsilon .
$$

For the one-window four-port switch, let $M=\int W$, and normalize its mean to zero and its variance to $1/3$. The [mass-to-spread formula](../2026-12-19-resonances/sharp-order.md) then gives $R=M/2$ and
$$
 \int |x^2-1|\,|W-\mathbf1_{[-1,1]}|\,dx
 =\frac43(1-R).
$$
Thus both changes are simple in the same weighted-error sense. In every case the probability occupies a row which is a pure transmission or its complement in the ideal limit. Consequently (3) of [the location proof](../2026-12-19-locations/locations.md) applies with $\sigma=\sqrt\epsilon$. This uses the Poisson argument on the two sides of the cut, with a fixed multiple of $\epsilon$ in the error estimates. Integrating the determinant loss over log height on $[L/6,L/3]$ measured from $\sigma$ gives $d\gtrsim L^2$ in every case. The upper bound per pole is the integral $\pi^2/2$ of $\log((1+e^{-|u|})/(1-e^{-|u|}))$ over the whole line in logarithmic height.

Also a transition through a fixed probability range is necessary inside an interval of length $O(\sqrt\epsilon)$. Indeed on each side between distances $B\sqrt\epsilon$ and $2B\sqrt\epsilon$ the average wrong probability is $O(B^{-2})$ for sufficiently large fixed $B$. Apply the [column speed estimate](../2026-12-19-delay/free.md) to get the delay lower bound.

## 2. Two simple changes

For two simple changes the minimization (1) of [the location proof](../2026-12-19-locations/locations.md) has the explicit value
$$
 D=L H_0^{1/k},\qquad H_0=\frac1{L\sqrt\epsilon}.
$$
To see this write $R_0=D/L$, $G=R_0^{-\alpha}$, $0\le\alpha\le1$. The two capacities $1+2n_1+\alpha,1+2n_2-\alpha$ sum to $2k$, so $\log_{R_0}H_0\le k$. Equality is feasible. For odd $k$ take equal counts and $\alpha=0$. For even $k$ take $n_1=k/2-1$, $n_2=k/2$ and $\alpha=1$.

The [uniform proof](../2026-12-19-locations/uniform.md) with these two cuts and common height $T=L/2$ applies in its covering estimates. In detail $R_0\le\exp(L/(2k))$ and $\log R_0\gtrsim L/k$ for small $\epsilon$, so the bounds on $D$ used there hold. The bounded-$k$ argument uses the same separated neighborhoods and scale test. For $k$ large but at most $c_0L$, the initial middle-third estimate gives $2\log(d/(kL))\gtrsim L/k$ and the two counts are both at least a constant times $k$ if $d\le kD$. Equation (13) there becomes
$$
 L/2\le\log(dA_i)+2n_i\log(d/(kL))+O(k),
 \qquad A_1=1/G,\quad A_2=G .
$$
Adding cancels $G$ and gives $L\le2k\log(d/(kL))+2\log(kL)+O(k)$. This implies $d\gtrsim k L H_0^{1/k}$ since $\log k=O(k)$. The general $L^2$ estimate handles all larger $k$.

Conversely take these same allocations with budget $k'$ and the circular indicator construction from Sections 4–5 of the location proof. It uses $O(D)$ multiplicity per location and has probability error at most
$$
 C\left((1+|x-p|/\sigma)^{-12}+\epsilon^{11}\right)          \tag{3}
$$
near each change, and $O(\epsilon^{11})$ away. Here and below a probability obtained by a symmetric block realization may instead use exponent six and additive $O(\epsilon^5)$, which also suffice. Indeed the [minimum-width convention](../2026-12-19-locations/allocation.md) applies with floor $D\sigma$ since
$$
 D\sigma=(L/D)^{k'-1}\le G ,
$$
including $k'=1$. Take $b_0<1/2$ in the radius updates. The ratios between successive widths in each chain are then at most $b_0$ up to a possible final floor, so the inverse widths sum to $O((D\sigma)^{-1})$. The determinant trace bound gives delay $O(1/\sigma)$. The kernel normalization and accumulated additive error bounds in Section 4 of the uniform proof still hold since $D\ge L$ and $k'\le\lceil L\rceil$.

For the direct engine use one symmetric edge gate as in Section 6 of the location proof. Hold the optimal bias fixed and vary the upper endpoint of the ideal interval by $O(\sigma)$. Its ideal heat derivative is $(v+p)H(v,p)>0$ at the upper endpoint $p$. The rational heat error relative to this perturbed ideal is uniformly $O(\sigma)$ by (3) and the Fermi tails. Continuity and the intermediate value theorem restore the target heat exactly. The ideal displacement costs $O(\sigma^2)$ in the linear objective by the tie at the endpoint. Near each moved change the linear score is bounded by a constant times $|x-p_{\rm moved}|+\sigma$. Thus the rational error costs $O(\sigma^2)$ as well, including the fixed complement where all Fermi differences have finite moments. Exact heat converts this to the same power loss.

## 3. Finite moments without adding any switch location

A switch approximation needs a finite second moment, so a tiny positive constant at infinity would not do. Let $F_0$ denote the scalar approximation of $[-1,1]$ obtained in Section 2 before matrix realization. In the base circle $z=(x-a-iG)/(x-a+iG)=e^{it}$ put
$$
 B(t)=\left|\frac{\sin(mt/2)}{m\sin(t/2)}\right|^{2h},
 \qquad W(x)=F_0(x)(1-B(t))^2,
 \quad m=\lceil C_1/G\rceil,\quad h=\lceil C_2 L\rceil .
$$
Choose the large constants once. On $|x|\le2$ one has $|\sin(t/2)|=G/\sqrt{(x-a)^2+G^2}\ge cG$, so $B\le\epsilon^{12}$. The extra rational degree at the base location is $O(mh)=O(L/G)=O(D)$. Near infinity,
$$
 0\le1-B(t)\le \min(1,C h m^2\operatorname{dist}(t,2\pi\mathbb Z)^2)
 \le \min(1,C' L/x^2),\qquad |x|>2 .
$$
The first inequality follows by writing the sine quotient squared as the squared modulus of the average of $1,e^{it},\ldots,e^{i(m-1)t}$ and using $1-\cos y\le y^2/2$. Hence outside $[-2,2]$ the weighted integral of $W$ against $1+x^2$ is $O(\epsilon^{11}L^{3/2})$ by (3). On the compact interval (3) and the new multiplier give
$$
 M=2+O(\sigma),\quad \int xW=O(\sigma),\qquad
 \int x^2W=M-\frac43+O(\epsilon).
$$
The last assertion follows by integrating $(x^2-1)(W-\mathbf1_{[-1,1]})$. Consequently $R(W)=M/(2\sqrt3\,\mathrm{sd})=1-O(\epsilon)$, where $\mathrm{sd}$ is the standard deviation under $W/M$. For instance $M^3-12M+16=(M-2)^2(M+4)$ shows the first-order cancellation after squaring. Normalizing the variance changes scale by $1+O(\sigma)$ and costs no locations.

Use the [spectral factorization](../2026-12-19-resonances/exact-switch.md) of the probability and complement with the given lower denominator. This realizes a symmetric switch of determinant degree twice the lower denominator degree, using no new pole locations. The same trace bound gives delay $O(1/\sqrt\epsilon)$.

The scalar statement applies also if one takes the near-Carnot power coefficient under simultaneous location and degree caps at each fixed $d,k$ as in that factorization. Indeed the compactness argument of [the switch proof](../2026-12-19-resonances/sharp-order.md) chooses a block of determinant degree at most $\lfloor d/2\rfloor$. All poles of its entries lie among the determinant poles, with orders bounded by the determinant orders. Thus the probability denominator before cancellations can be taken to be a product of conjugate pairs at at most $k$ distinct lower locations, including after the affine energy change. Normalize polynomial coefficient pairs as in that proof and take a subsequence. The limiting denominator is nonzero by the bound $0\le W\le1$ on the real axis. It has at most $k$ distinct lower roots by continuity of zeros on small disjoint disks, since every such disk contains a root on the subsequence. Cancel removable real zeros. The resulting scalar candidate therefore has the same location cap. Conversely the spectral factorization realizes every such scalar candidate. This concerns the coefficient limit at fixed budgets, with the delay statement in the normalized coordinate.

## 4. Maximum direct power requires a longer range of heights

Here the near-optimal transmission approximates the entire positive half-line. A rational probability has the same limit in both tails, so one must control its return transition. Let $\sigma=\sqrt\epsilon$, $T_0=\log(1/\sigma)=L/2$ and use $t=\log(r_0/\sigma)$ for height $r_0>0$ above the direct crossing. We claim that
$$
 -\log|\det S(i r_0)|\ge c t,
 \qquad a\le t\le T_0+\log L+\log c_0                         \tag{4}
$$
for fixed sufficiently large $a$ and small $c_0>0$, in the dimensionless energy coordinate $x$. For $r_0$ below a small fixed constant this is the finite-change estimate. For larger $r_0$ up to $c_0 L$, on either interval $r_0\le |x|\le2r_0$ the absolute score is at least $c_1 e^{-C_3 r_0}$ uniformly for bias near its optimizer. This follows directly from the hyperbolic formula for $H$ in the direct paper, since its numerator stays bounded away from zero and its denominator grows at most exponentially. The integrated wrong probability on each interval in Poisson measure is therefore $O(\epsilon e^{C_3r_0}/r_0)\le e^{-L/2}$ for small enough $c_0$. Both intervals have a fixed positive Poisson measure. Applying Jensen to each entry on the side where it should vanish, and expanding a row of the determinant, gives a lower bound of order $L$ there. This proves (4).

Use the multiplicity bins of Sections 2–3 of [the uniform argument](../2026-12-19-locations/uniform.md), now with **every** location counted at this one cut. There is no distinguished pole. The middle-third estimate still gives $B=2\log(d/(kL))\gtrsim L/k$ for all $k\le c_4 L$ with a fixed sufficiently small $c_4$. The partition argument on the entire interval of (4) gives
$$
 T_0+\log L+\log c_0\le k B+\log L+O(k).                     \tag{5}
$$
For precision, the covering intervals obey $t e^{|t-b|}\le C(M_b+L)$ since the terminal height here is still at most $L$. Choose consecutive covered segments and pad to $k$ at the beginning. The part through the last endpoint $t_j<a+jB$ has length at most $jB$. For every later segment apply (11) of the uniform argument. The positive excesses from $2\log(C k(M_b+L)/d)$ sum to $O(k)$ by the bin mass bound. After charging the one starting endpoint at most $\log L$, all remaining endpoint terms total $O(k)$ by $t_l\ge l B$ and $\sum_{l\le k}\log(k/l)\le k$. This works even at $k=1$ and proves (5). Canceling $\log L$ yields
$$
 d\gtrsim k L\exp(L/(4k)).
$$
The unrestricted lower bound $d\gtrsim L^2$ takes care of larger $k$. Stopping the height test at a fixed radius would lose a power of the logarithm for fixed $k$.

## 5. Placing the return transition in the Fermi tails

For the matching construction put
$$
 D=L\exp(L/(4k')),\qquad
 \gamma_1=L^2/D,\qquad u_1=\gamma_1/D=(L/D)^2.
$$
On the circle for the pole $-i\gamma_1$ convolve the indicator of $x>0$ with the positive kernel in (6) of [the location paper](../2026-12-19-locations/locations.md) at degree $O(D)$. This indicator has jumps at zero and at infinity. Work only on $|x|\le C_5L$, with $C_5$ so large that the two Fermi-weighted moments outside are $O(\epsilon^2)$ uniformly for bias near its optimizer. On this interval the angular distance from the unwanted jump at infinity is at least a fixed positive multiple of $\gamma_1/L=L/D$. At zero use the angular distance $2\arctan(|x|/\gamma_1)$. Thus the base step already has the scale-$u_1$ estimate of (3) on this interval, and the error is at most $\epsilon^{12}$ for $|x|\ge b_0 L u_1/2$ there, by choosing a small enough fixed kernel threshold. No uniform pointwise estimate is needed farther out.

Apply at most $k'-1$ local refinements about zero with parent radius $b_0Lu_{\rm old}$ and widths
$$
 \gamma=\max\{b_0 L^2 u_{\rm old}/D,D\sigma\},\qquad
 u=\gamma/D .
$$
Stop when $u\le\sigma$. Here $u_1\ge\sigma$, and without the floor the last possible scale is $b_0^{k'-1}(L/D)^{2k'}\le\sigma$. The parent radius is always within $C_5 L$. The buffer estimates from the minimum-width convention and the uniform construction apply. All widths are at least $D\sigma$, the sum of inverse widths is $O(1/(D\sigma))$, and the final indicator has error (3) with $p=0$ on the required interval. Use a single symmetric edge gate. The degree is $O(k'D)$ and the peak delay is $O(1/\sigma)$.

Both direct current integrands vanish at zero to first order since $H(v,0)=0$. The power and heat deviations from the ideal step are therefore $O(\sigma^2)$ by (3), including the negligible tails, uniformly over nearby biases with the same approximation in the coordinate $x$. The derivative of the ideal step heat at the maximizing bias $v_*$ is strictly negative by Section 4 of the direct paper. Vary $v$ by $O(\epsilon)$ on either side of $v_*$ and use continuity to restore exact heat $q_*$. This incurs at most $O(\epsilon)$ power loss without any change to the counts. A fixed reduction in the working $\epsilon$ suffices in all constructions. In (1)–(2) this changes the degree scale by at most a constant factor, including around $k=\lceil L\rceil$.

The distinction comes from one change whose other end can escape to the tails, versus two separate finite changes which must both be resolved. These comparisons do not give finite constants or hardware tolerances.
