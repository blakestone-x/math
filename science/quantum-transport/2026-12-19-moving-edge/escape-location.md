# The cost of a nearly invisible upper edge

The [direct-engine location laws](direct-location.md) differ between an interior heat cap and maximum power. Here we let the cap approach its endpoint while the absolute loss tolerance decreases. There is an additional cost even when excluding the upper tail improves ideal power by only a fixed multiple of the tolerance.

## 1. The regimes

Use the notation of the [direct frontier](../2026-12-19-direct/direct.md) at a fixed temperature ratio $r\in(0,1)$ and set $s=1-r$. Let $q\uparrow q_*$, $c=p'(q)$ and write
$$
 B=(s/c-1)v(c),\qquad \Delta=p(q)-p_0(q),
$$
where $p_0$ denotes the best step power at the same heat cap. Thus $B\to\infty$ is the optimal upper cutoff relative to the crossing. As in the direct paper,
$$
 \Delta\sim c\exp(-v(c)-B)\asymp e^{-B}/B .
$$
Let $\epsilon\downarrow0$, $L=\log(1/\epsilon)$, $k'=\min(k,\lceil L\rceil)$. Write $d_k$ for the least determinant degree achieving power loss at most $\epsilon$ with at most $k$ distinct lower pole locations. The scatterer is rational inner in the upper half-plane. Locations and bias can be optimized.

**Proposed uniform theorem.** If $\Delta\le\epsilon/2$, then
$$
 d_k\asymp k'L\exp(L/(4k')).                                      \tag{1}
$$
If $\Delta\ge2\epsilon$, put
$$
 W=(L-B-\log B)/2,\qquad S=e^W+\log B,\qquad \sigma=\sqrt\epsilon .
$$
Then
$$
 \boxed{d_k\asymp k'L\left(\frac{B^2 S}{L^2\sigma}\right)^{1/(2k')}.} \tag{2}
$$
Finally for $\epsilon/2\le\Delta\le2\epsilon$ put
$$
          \Omega=\max\{(\log L)^{-2},\, 1-\Delta/\epsilon\}.
$$
Then
$$
 \boxed{d_k\asymp k'L\exp(L/(4k'))\,\Omega^{-1/(4k')}.}            \tag{2a}
$$
All constants implicit in $\asymp$ are independent of $k,q,\epsilon$ for $q$ sufficiently close to $q_*$ and sufficiently small loss. These estimates allow a heat cap in the lower bounds and impose exact heat in the upper bounds. For (1) and (2) the optimal peak proper delay order $1/\sqrt\epsilon$ is achieved simultaneously in the original dimensionless energy coordinate. A refinement for (2a) is given in Section 7.

In particular when $\Delta/\epsilon$ stays between one and two, $B=L-\log L+O(1)$. Relative to (1), the additional degree factor is then of order $(\log L)^{1/(2k')}$. This factor comes from a whole range of distances **inside** the window, where reflection becomes progressively more expensive. Even from below, the full penalty sets in already when $1-\Delta/\epsilon=O((\log L)^{-2})$.

## 2. Tests on the two sides

Use $x=E/T-v$, occupation difference $H(v,x)=f(v+x)-f(v+x/r)$, transmission $P(x)$ and score
$$
 g(v,x)=c(B_v-x)H(v,x),\qquad B_v=(s/c-1)v.
$$
Take positive bias by reflection. The power loss dominates the sum of the bias loss in the optimized support and the integral of the pointwise score loss. Uniformly for small $c$, this implies
$$
 v=v(c)+O(\sigma),\qquad
 \int |g(v,x)|\,|P(x)-\mathbf1_{(0,B_v)}(x)|\,dx\le\epsilon .         \tag{3}
$$
Indeed the support is bounded above by step power $s^2v\log(1+e^{-v})$, with its unique strict interior maximum. Near that maximum its second derivative converges uniformly to that of step power by the flat tail formula in Section 5 of the direct paper. Thus the local quadratic loss controls the bias. In particular $B_v/B=1+O(\sigma)$, and $B_v=B+o(1)$ whenever $B=O(L)$.

Write $\mathcal A(x,h)=-\log|\det\mathcal S(x+ih)|$ for determinant attenuation at height $h$ of the rational inner matrix in this coordinate. Fix a sufficiently large constant $a>1$. There is a sufficiently small constant $\kappa>0$ such that
$$
 \mathcal A(0,h)\gtrsim t,\qquad
 t=\log(h/\sigma)\ge a,\quad h\le\kappa\min(B,L).                    \tag{4}
$$
This follows by the half-line test in [the direct location argument](direct-location.md). On $h\le |x|\le2h$ the score dominates a constant times $h$ for $h$ small and a constant times $\exp(-C h)$ for $h$ bounded below, since $c(B_v-x)$ is bounded away from zero on these intervals. The two Poisson masses are fixed, and Jensen gives the result by applying (3) on each side to entries of the changed row. The local transition also gives peak delay $\gtrsim1/\sigma$. Integrating (4) in logarithmic height gives $d\gtrsim L^2$ without any location constraint.

For the regime of (1), $B\ge(1-o(1))L$ by the formula for $\Delta$. Thus (4) gives the full lower bound of the half-line argument. For the upper bound approximate the optimal step at $v_0=Q_0^{-1}(q)$ to loss at most $\epsilon/2$, varying bias by $O(\epsilon)$ to restore heat. All constants of that argument are uniform as $v_0\to v_*$ since $Q_0'(v_*)<0$. This proves (1).

Until Section 7 assume the regime of (2). Then $W$ is bounded below and $B\le L+O(1)$. If $W$ is sufficiently large there is a second test
$$
 \mathcal A(B_v,h)\gtrsim t,\qquad
 t=\log(h e^W)\ge a,\quad h\le\kappa\min(B,W).                       \tag{5}
$$
On $h\le|x-B_v|\le2h$ the score magnitude is at least a constant times $e^{-B}h e^{-2h}/B$. Thus the integrated wrong probabilities there in the Poisson measure are $O(e^{-2t+2h})$, since $\epsilon=e^{-B-2W}/B$. For $h\le1$ this suffices, and for $h>1$ one has $t\ge W$ and $h\le\kappa W$. Apply Jensen as above.

## 3. A short interval of detectable reflection

An estimate replacing (5) when $e^W$ is small is crucial. We show that for some $x_0=B_v+O(1)$ and $h=C_*/\log B$,
$$
                         \mathcal A(x_0,h)\gtrsim1.           \tag{6}
$$
First the integral of $|g|$ over $x>B_v$ is $J(v,c)\sim\Delta$ by the direct paper and $B_v=B+o(1)$. Therefore by (3)
$$
 \int_{B_v}^\infty |g|(1-P)\,dx\gtrsim e^{-B}/B .
$$
Since $|g(v,B_v+y)|\lesssim (e^{-B}/B)y e^{-y}$ for $y>0$, some fixed interval of $y$ bounded away from both zero and infinity has $\int(1-P)\,dy\gtrsim1$. For any small positive height, averaging its Poisson integral in the horizontal center over a fixed enlargement of this interval gives a center $x_0=B_v+O(1)$ where the Poisson integral of $P$ is at most $1-c_0$. Consequently the squared modulus of the transmission entry at $x_0+ih$ is at most $1-c_0$ by subharmonicity.

For the reflection entry $R$ on the same row take the disjoint shells $x\in[B_v-2u,B_v-u]$, $u$ dyadic from a sufficiently large fixed constant to $B/4$. The score there is at least a constant times $u e^{-B+u}/B$, so (3) gives
$$
                 \int_{\rm shell}|R|^2\,dx\lesssim e^{-u}/u.
$$
The Poisson density at $x_0+ih$ on each shell is comparable to $h/u^2$. Jensen on that shell bounds its contribution to the Poisson integral of $\log|R|$ by $-c_1 h$, since the conditional mean of $|R|^2$ is at most $C e^{-u}/u^2$. Elsewhere the log is nonpositive. By subharmonicity $|R(x_0+ih)|\le\exp(-c' h\log B)$. Take $C_*$ sufficiently large and then $B$ sufficiently large so the squared norm of the row is at most $1-c_0/2$. All other rows have norm at most one, which proves (6).

## 4. Lower bound with moving scales

Normalize lengths by $B$, writing $y=x/B$. Define
$$
 T_1=\log(B/\sigma),\quad T_2=\log(BS),\quad X_i=T_i-\log L.
$$
Here $X_1\ge X_2>0$ and $X_1+X_2\asymp L$ for all large $B,L$. For $X_2>0$ one may separate $B\ge L/2$ from the complementary case where $e^W$ grows exponentially in $L$. We need
$$
                X_1+X_2\le 2k\log(d/(kL))+O(k)                     \tag{7}
$$
for $k\le c_0 L$ with sufficiently small fixed $c_0$, because larger $k$ are covered by $d\gtrsim L^2$. By the middle-third argument in [the uniform covering proof](../2026-12-19-locations/uniform.md) applied to (4),
$$
                 b=2\log(d/(kL))\ge b_0 L/k
$$
for a fixed $b_0>0$.

Here is a version of the partition estimate that works also for short ranges at the second edge. Suppose a test above gives attenuation at least a fixed multiple of $t$ for
$$
 t\ge a,\qquad u=e^{t-T}\le\kappa'\min(1,L/(kB)),
$$
where $u=h/B$ and $T\le C L$. Suppose the exterior contribution to the test is at most $C d A u$ up to the chosen cutoff, and $n$ other locations are available. Assume $dA\gtrsim L$. Then
$$
                  T\le\log(d A)+n b+O(k).                          \tag{8}
$$
To see this, put $U=T-\log(d A)$. If $U$ is bounded above the assertion is immediate. For larger $U$, testing at $a$ forces at least one local location since the exterior is $O(e^{a-U})$. If $U\le b_0 L/(2k)$ that one location already gives (8). Otherwise take
$$
                    t_{\rm end}=U+\log(L/k)-C_0 .
$$
Choose a fixed large $C_0$, and in the bounded-$U$ case above allow a threshold larger than $2C_0+2a$. Then $t_{\rm end}\ge U/2\gtrsim L/k$. The end radius is $e^{-C_0}L/(k d A)$, within the test range since $B=O(L)$. The exterior supplies at most half the requirement there, hence throughout $[a,t_{\rm end}]$ by monotonicity of $e^t/t$. The weighted bins (10)–(11) of the uniform covering proof and its partition yield $t_{\rm end}\le n b+\log L+O(k)$. That partition uses only $n\le k$, $\sum M_j\lesssim d$, $t_{\rm end}=O(L)$ and $b\ge b_0L/k$. This proves (8) since $\log k=O(k)$.

Assign as first locations those with real part within $1/4$ of zero in $y$, assigning all others to the second edge. Write $\gamma$ for the normalized pole widths and set $G=\max\min(\gamma,1/\gamma)$. One has $dG\gtrsim L$ by (4) at a small fixed normalized height, unless $G$ is bounded below, in which case the degree bound suffices. Distinguish one location attaining $G$ and let $n_i$ count other locations assigned to edge $i$. The exterior factor is $A_i=1/G$ at the distinguished edge and $G$ at the other, by fixed horizontal separation and the pole formula (4) of [the location theorem](../2026-12-19-locations/locations.md). At the distinguished edge the bound requires $u<G/2$. This holds for both the initial large-$U$ test and the end radius in (8), since $1/(dA)=G/d$ there.

Fix $0<\eta<\min(b_0/4,1/8)$. If $W\ge\eta L/k$ and $W$ is sufficiently large for (5), use (8) for edge one with $T=T_1$ and for edge two with $T=\log B+W$. The normalized ranges suffice, with $\kappa'$ allowed to depend on $\eta$. When $W\ge\log\log B$ the latter $T$ differs from $T_2$ by at most $\log2$. Otherwise $k\ge\eta L/\log\log B$, so the difference is $O(k)$ too. Adding cancels $G$ and proves (7) since $n_1+n_2\le k-1$.

In the remaining case, $W\le\eta L/k+O(1)$, so $B\asymp L$ and
$$
 X_2\le \eta L/k+O(1+\log\log B)\le b/2+O(k).
$$
The last bound uses $\log\log B=o(L/k+k)$ uniformly since $L/k+k\ge 2\sqrt L$. If at least one location is assigned to the second edge, apply (8) to the first with all its locations counted as local, hence $n\le k-1$, and exterior factor $A=1$. This gives $X_1\le(k-1/2)b+O(k)$, enough for (7).

If all locations are assigned to the first edge, every pole is horizontally separated from the tests (5) and (6). Equation (6) implies $dG\gtrsim B\log B$. For $W$ sufficiently large take also $t=a$ in (5), giving $dG\gtrsim B e^W$. Together $T_2\le\log(dG)+O(1)$, including bounded $W$. Add (8) at edge one with the distinguished pole excluded to get (7).

## 5. A construction with controlled leakage into the window

Use the optimal bias $v(c)$ and keep $y=x/B$. Move the ideal upper cut to $B'=B+O(1/S)$ in $x$, keeping zero fixed. In normalized lengths the cuts stay in fixed disjoint neighborhoods of zero and one. Write
$$
             D=L\exp\left(\frac{X_1+X_2}{2k'}\right).
$$
For construction one can cap $k'$ at $\lfloor c_0 L\rfloor$ for fixed sufficiently small $c_0>0$, recalculating $D$. This only changes the degree scale by bounded factors since $X_1+X_2=O(L)$. We build a continuous family with degree $O(k'D)$ and transition scales at most $\sigma,1/S$ in physical $x$. The desired scalar approximation will be turned into a symmetric rational inner matrix by the single-edge construction in [the location theorem](../2026-12-19-locations/locations.md).

First suppose $W\ge 3\log L$ or $k'\ge\log L$. In this case raise $S$ for construction purposes to $\widetilde S=\max(S,L^3)$, recalculating $X_2,D$ accordingly. This costs at most a constant factor in $D$ and preserves $X_1\ge X_2$. Use normalized target resolutions $\sigma/B$ and $1/(B\widetilde S)$. The two-edge allocation (1) of the location theorem is feasible at $D$. Indeed writing $z=\log(D/L)$ and $G=\exp(-g)$, attainable capacities for edge one have the form
$$
 (2n+1)z\pm g,\qquad 0\le n\le k'-1,\qquad 0\le g\le z.
$$
The sign chooses the distinguished edge. These intervals cover $[0,2k'z]$, and the other capacity is exactly the remainder to $2k'z=X_1+X_2$. The base width satisfies $G\ge D\sigma/B$. Equivalently $z+g\le X_1$, true by $2z\le X_1$ when $k'\ge2$, and by choosing the first edge distinguished when $k'=1$.

Apply the uniform construction with local linewidth floor $D\sigma/B$ in $y$ and fixed small radius multiplier as in [the delay argument](../2026-12-19-locations/allocation.md). It gives the power-law estimate (3) of the direct location argument at each edge with these resolutions, and scalar error $O(\epsilon^{11})$ outside physical radii $C L\sigma, C L/\widetilde S$, respectively, by the exponential tail in the kernel construction. Both physical radii are $o(1)$. As there, after passage to the symmetric gate we can use exponent six on the decaying term and additive error $O(\epsilon^5)$. Geometric summation of inverse widths and the single final floor on each chain give peak delay $O(B/\sigma)$ in $y$, hence $O(1/\sigma)$ in $x$.

For the remaining case $W<3\log L$ and $k'<\log L$ one has $B\asymp L$ and $0<X_2=O(\log L)$, while $z=\log(D/L)\gtrsim L/\log L$. Take **every** refinement at the first edge, with that edge distinguished and
$$
                    G=BS/D .
$$
This lies in $[L/D,1]$ and the two capacities hold with equality. The linewidth floor and delay estimates still apply.

For this case the second physical transition scale $1/S$ can be much larger than $1/L$. In particular polynomial decay at this scale alone does not control errors a long distance to the left of the upper edge. Improve the base kernel (6) of the location proof before normalizing. Multiply it in angular coordinate $\theta$ by the factors
$$
 \left|\frac{\sin(m_j\theta/2)}{m_j\sin(\theta/2)}\right|^{2h_j},
 \quad \ell_j=2^j,\quad
 m_j=\left\lceil C_1 B/(G\ell_j)\right\rceil,\qquad
 h_j=\lceil C_2\ell_j\rceil
$$
for $1\le\ell_j\le B$. Total extra degree is $O((B/G)\log B)=O(D)$ since $S\ge\log B$. The kernel still has unnormalized mass $\gtrsim1/D$. On an interval $|\theta|\le c/D$ the added product is bounded below by a positive constant for small fixed $c$, by the sine estimate and
$$
 \sum_j h_j m_j^2/D^2\lesssim S^{-2}\sum_j 1/\ell_j=O(1).
$$
All previous upper estimates thus remain valid with a fixed constant change.

Near the second edge, for physical distance $u=|x-B'|$ up to a fixed small multiple of $B$, the angular distance to the nearer jump is at least $c_1 G u/B$. For $u\ge1$ use the added factor with $\ell_j\le u<2\ell_j$. On the entire tail of angular distances at least $c_1 G u/B$, the absolute sine ratio for this factor is at most $1/2$ by taking $C_1$ large. Then $C_2$ sufficiently large supplies an additional factor $e^{-20u}$ in the kernel tail estimate, simultaneously with the original polynomial estimate. The refinements near the first edge affect the second neighborhood only by the accumulated additive error. Thus after the symmetric gate the wrong probability near the second edge is bounded by
$$
              C(1+S u)^{-6}e^{-10u}+O(\epsilon^5),                 \tag{9}
$$
increasing $C$ for $u<1$. Near the first edge and outside both neighborhoods the previous estimates are unchanged. In the earlier large-$W$ or large-$k'$ case (9) also holds because the error is already $O(\epsilon^5)$ beyond distance $o(1)$.

## 6. Restoring heat without spending extra locations

In both constructions the integrated error relative to the shifted ideal in heat is bounded by
$$
 O(\sigma^2)+O(B e^{-B}/S)
$$
and in the objective $P_{\rm power}-cQ$ relative to the unshifted optimum by
$$
 O(\sigma^2)+O(e^{-B}/(B S^2))=O(\epsilon).
$$
Indeed both weights vanish to first order at zero. Near $B'$ the absolute heat weight is $O(B e^{-B+u})$ and absolute score weight is $O(e^{-B+u}(u+|B'-B|)/B)$, so (9) suffices. The ideal displacement costs $O(e^{-B}|B'-B|^2/B)$ by the score tie. Additive errors cost $O(\epsilon^5)$ by the uniform integrability of the Fermi weights. For all $|B'-B|\le1$ the heat estimate has constants independent of the displacement.

The ideal derivative of heat in the upper endpoint is comparable to $B e^{-B}$ for $|B'-B|\le1$. Also
$$
 \epsilon/(B e^{-B})=e^{-2W}/B^2=O(1/S)
$$
since $W$ is bounded below. As $1/S\to0$, moving $B'$ by sufficiently large fixed multiples of $1/S$ on opposite sides therefore brackets the desired heat after approximation. The rational family is continuous in the moving cut by positive convolution and the common-denominator spectral completion. The intermediate value theorem restores heat exactly, which converts the objective loss to power loss. Finally reducing the working loss by a fixed factor preserves the second regime and changes the bound (2) only by a constant factor. This proves the upper bound.

## 7. The narrow layer around the step threshold

Now let $\epsilon/2\le\Delta\le2\epsilon$. Then $B=L-\log L+O(1)$ and $W$ is bounded. The upper bound (2a) is immediate from two constructions. If $1-\Delta/\epsilon\ge(\log L)^{-2}$, reach the best step power to accuracy $\epsilon\Omega$ as in (1). The logarithm of the new inverse loss is $L+O(\log\log L)$. This uses degree of order at most (2a) and delay $O(1/\sqrt{\epsilon\Omega})$. Otherwise use (2) at working loss $\epsilon/4$. This gives the degree in (2a) and delay $O(1/\sqrt\epsilon)$. In fact this latter construction works throughout the layer at degree
$$
                    d_{\rm full}=k'L\exp(L/(4k'))(\log L)^{1/(2k')}.
$$

For the lower bound we prove a stronger alternative. Either $d\gtrsim d_{\rm full}$, or both
$$
 d\gtrsim k'L\exp(L/(4k'))\,\Omega^{-1/(4k')},\qquad
             \text{peak delay}\gtrsim 1/\sqrt{\epsilon\Omega}.       \tag{10}
$$
Since $d_{\rm full}$ dominates the first bound of (10), this suffices. For $k\ge c_0 L$ the unrestricted $L^2$ bound already supplies the full degree. For smaller $k$, the first-edge use of (8) still applies. If any location is assigned to edge two, the argument following (8) gives (7) with $X_2=\log\log L+O(1)$, hence the full degree. Likewise if all locations are assigned to edge one and $dG\ge c_* B\log B$, for any fixed small $c_*>0$, adding $T_2\le\log(dG)+O(1)$ gives the full degree.

Consider the remaining case, where every pole has real part within $B/4$ of the first edge and $dG<c_* B\log B$. We claim that for some fixed $\alpha>0$,
$$
                1-P(x)\lesssim B^{-\alpha},
                    \qquad B_v\le x\le B_v+\log B .                \tag{11}
$$
To prove it, let $R$ be the reflection amplitude. For any real $x$ in this interval, the disk of radius one about $x$ is free of poles. Indeed in the lower half-plane rational inner scattering satisfies $\mathcal S(z)=(\mathcal S(\bar z)^\dagger)^{-1}$ as a meromorphic identity, so poles can only occur at determinant poles. At $z=u+ih$ on the upper semicircle use the shell proof of Section 3 for $\log|R|$, now starting the dyadic shells at $C\log B$ instead of a fixed constant. The Poisson density on the shell of scale $\ell$ is still comparable to $h/\ell^2$, and there are still at least a constant times $\log B$ shells. Since $\epsilon\asymp e^{-B}/B$, this gives
$$
                      \log|R(u+ih)|\le -c_1 h\log B.
$$
On the lower semicircle use the inverse identity. All singular values of $\mathcal S(u+ih)$ are at most one. Horizontal separation from every pole yields
$$
 \log|R(u-ih)|\le-\log|\det\mathcal S(u+ih)|
                    \le C h dG/B .
$$
Apply the subharmonic mean inequality for $\log|R|$ on the full circle and choose $c_*$ sufficiently small. The entire mean is then at most $-c'\log B$, proving (11).

Let $J(v,c)=\int_{B_v}^\infty|g|$. Uniformly for the biases in (3),
$$
                    J(v,c)=\Delta(1+O(B^{-2})).
$$
For detail, the sandwich in Section 5 of the direct paper uses two values of $J$ with biases and prices agreeing with $v(c),c$ to all orders in $c\asymp1/B$. The actual bias differs also by $O(\sqrt\epsilon)$, smaller than every power of $1/B$. The formula $J(v,c)=c\exp(-sv/c)(1+O(e^{-c'B}))$ holds uniformly here by $D(u)=e^{-u}+O(e^{-2u})$ in that paper. Perturbations vanishing to all orders remain negligible relative errors in this formula, giving the claim.

By (11) and the integrated upper tail of $y e^{-y}$ beyond $\log B$,
$$
 \int_{B_v}^\infty |g|P
      \ge \Delta-O(\epsilon(B^{-\alpha}+(\log B)/B)).
$$
Subtract this expenditure from (3). The remaining loss on $x<B_v$ is $O(\epsilon\Omega)$. Hence the first-edge test (4) works with resolution $\sqrt{\epsilon\Omega}$ over physical heights up to a small fixed multiple of $L$, which is comparable to $\log(1/(\epsilon\Omega))$. The half-line lower bound and the transition speed test give (10), completing the proof.

For example, if $\Omega(\log L)^2$ grows so rapidly that $[\Omega(\log L)^2]^{1/k'}\to\infty$, a degree within a bounded factor of its minimum forces peak delay of order at least $1/\sqrt{\epsilon\Omega}$. In that range the step construction realizes both orders. One may instead use the full degree to return to delay $O(1/\sqrt\epsilon)$.

These estimates concern one bias and one static two-terminal device. Sharp constants, sensitivity to splitting a location and explicit finite-degree tolerances remain open here.
