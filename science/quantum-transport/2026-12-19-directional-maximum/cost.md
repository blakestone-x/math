---
title: "Determinant degree, distinct resonances and delay at the directional maximum"
date: "19 December 2026"
geometry: margin=0.74in
fontsize: 11pt
---

Consider the [two-probe directional optimum](README.md) at $T_H=2,T_C=1$ with exact probe balances and heat $Q\le Q_*=1.520925068455\ldots$. Let $P_{\rm d}=0.37428424456118044\ldots$ be the power in the [root certificate](../2026-12-19-directional-heat/directional.md). We restrict the four-port scattering matrix $S$ to be rational, unitary on the real energy line and analytic and contractive above it. Allow arbitrary directional probabilities. Put
$$
       \varepsilon>0,\qquad L=\log(1/\varepsilon),
       \qquad \sigma=\sqrt\varepsilon .
$$
We seek $P\ge P_{\rm d}-\varepsilon$. The determinant degree $d$ counts **all** poles of $\det S$ in the lower half-plane with multiplicity. A bound of $k$ **locations** counts distinct poles of $\det S$, allowing any multiplicity. Locations can be optimized. These distinct locations coincide with the union of the lower poles of the matrix entries. Indeed $S(z)^{-1}=S(\bar z)^\dagger$ by reflection, so this inverse is analytic below the line. If it is nonsingular there, $S$ is regular too. If it is singular the determinant of $S$ has a pole. A single location can contribute many times to $d$.

Peak delay $D$ is the supremum over real energies of the largest eigenvalue of $-iS^\dagger S'$ with the original energy variable and fixed reference planes.

## Results

**Proposed sharp degree law.** With unrestricted locations the least determinant degree satisfies
$$
                    d_*(\varepsilon)\sim\frac{3}{\pi^2}L^2.
$$
The least possible peak delay is $\Theta(1/\sqrt\varepsilon)$. More precisely every approaching sequence satisfies
$$
         \liminf (P_{\rm d}-P)D^2\ \ge\
         \left(\frac{\pi^2}{8}-1\right)\sum_{i=1}^{12}a_i
         \ >\ 0.0262143474690038,                              \tag{1}
$$
where $a_i$ are the magnitudes of the twelve reward slopes defined below. A product of twelve two-port rotations achieves both the leading degree coefficient and the delay order simultaneously. We do not claim an optimal delay constant.

**Proposed uniform location law.** Let $d_k$ be the least determinant degree with at most $k\ge1$ locations. Write
$$
 k'=\min(k,\lceil L\rceil),\qquad
 s=2\left\lfloor\frac{k'-1}{12}\right\rfloor+1+\mathbf1_{\{12\mid k'\}} .
$$
Then uniformly in $k$ as $\varepsilon\downarrow0$,
$$
 \boxed{\displaystyle d_k(\varepsilon)\asymp
        k'L\left(\frac{\varepsilon^{-1/2}}{L}\right)^{1/s}.}       \tag{2}
$$
The upper construction again attains delay $O(1/\sqrt\varepsilon)$. Both upper results fix the ideal state, meet the heat cap exactly and balance both probe moments exactly.

For example a single location suffices with degree of order $\varepsilon^{-1/2}$. Even if this one location is prescribed in advance, the [directional realization theorem](../2026-12-19-prescribed/directional-prescribed.md) applied to the ideal routing supplies this order with exact balances and the heat cap. The scaled construction there reduces heat along with power. With one fixed pole of width $\gamma$ the delay is at most $2d/\gamma$ by the trace bound below. The first improvement in order occurs at twelve locations, which require degree of order $\varepsilon^{-1/4}\sqrt L$. Budgets from thirteen through twenty-three need degree of order $\varepsilon^{-1/6} L^{2/3}$. Having at least order $L$ locations is necessary and sufficient for degree of order $L^2$. To attain the **sharp coefficient** $3/\pi^2$, the number of locations divided by $L$ must tend to infinity. Our sharp construction uses simple poles at order $L^2$ different locations. We leave the precise minimum growth needed for this coefficient open.

## 1. Twelve simple changes

By the directional global result every approaching sequence after relabeling tends to the optimal state $y_*$. The rest of this proof also applies locally using only the [certified radius](../2026-12-19-directional-heat/directional.md) of $5\cdot10^{-6}$ in the five state coordinates. Write $x=E-2v$ and use the terminal order $H,A,B,C$. At state $y=(v,a,b,d_0,e)$ take the affine continuation in that paper of the five prices $(A,B,C_0,D_0,\lambda)$ from the root. The logits, occupations and prices as functions of energy are
$$
 z=(v+x/2,\ a+bx,\ d_0+ex,\ v+x),\qquad
 f_j=(1+\exp z_j)^{-1},\qquad
 p=(v-\lambda(2v+x),\ A+Bx,\ C_0+D_0x,\ 0).
$$
For a doubly stochastic probability matrix $T$, put
$$
 R(T)=\sum_j p_j(f_j-(Tf)_j),\qquad
 \mathcal L(x)=\max_\Pi R(\Pi)-R(T),
$$
where $\Pi$ ranges over permutation matrices. Probe balance, $\lambda>0$ and the local price upper bound imply
$$
 0\le \int\mathcal L(x)\,dx
 \le P_{\rm d}-P\le\varepsilon.                                \tag{3}
$$
At $y_*$ with heat equality the middle inequality is equality.

Write $P(x),Z(x)$ for the permutations whose columns list the basis vectors of terminal labels in order of increasing price and increasing logit, respectively. The maximizing routing is $P(x)Z(x)^\top$. The argument $x$ distinguishes this permutation notation from power. The initial rank lists are $ACHB$ and $CABH$. In each list, read separately as $x$ increases, the same six adjacent rank swaps occur in order
$$
                        34,\quad12,\quad23,\quad34,\quad12,\quad23 . \tag{4}
$$
All twelve crossing points are different. Exactly one of the two orderings changes at each. These claims are [checked with integer intervals](rank_cost.py) on the original root enclosure and persist by continuity. The shared order in (4) will be especially useful with few distinct poles.

At crossing $i$ let $a_i$ be the magnitude at the root of the derivative in $x$ of the difference of the two neighboring permutation rewards. It is the absolute derivative of the crossing price gap times the absolute assigned occupation gap, or the absolute derivative of the crossing occupation gap times the absolute assigned price gap. All are positive. See the [interval calculation](rank_cost.txt), which also verifies the numerical inequality in (1). Run the checker with Python 3.11 or later, assertions enabled and the two sibling data directories present.

Take small disjoint neighborhoods of the limiting cuts. At each moving cut $p_i$ the gap between the best and the second permutation is
$$
                  (a_i+o(1)+O(|x-p_i|))|x-p_i|.
$$
Indeed the two permutations at a simple crossing tie and every other permutation loses strictly there. This description is uniform near the limiting state. Decompose $T$ into permutations pointwise. In either of the two changing rows the probability of any wrong output column relative to the winner is bounded by the weight of nonwinning permutations. Consequently each changed entry $w=|S_{jl}|^2$ satisfies
$$
        \int |x-p_i|\,|w-\mathbf1_{\text{entry active}}|\,dx
                   =O(\varepsilon)                             \tag{5}
$$
within that neighborhood. The same bound holds for any entry that vanishes on both sides.

## 2. A speed obstruction

On the line the delay matrix $Q_D=-i S^\dagger S'$ obeys $0\le Q_D\le DI$. The first inequality follows by differentiating contractivity in the positive imaginary direction. Consider one changed entry, chosen to increase from ideal zero to ideal one. Write $w=\sin^2 u$, $0\le u\le\pi/2$. The row evolution is multiplication by $iQ_D$. After subtraction of $DI/2$ its generator has norm at most $D/2$, and the scalar phase subtraction preserves $w$. Projecting onto the chosen coordinate gives
$$
              |w'|\le D\sqrt{w(1-w)},\qquad |u'|\le D/2 .
$$
Indeed only the complementary row component contributes to the modulus derivative. The Lipschitz bound extends to the ends by continuity and piecewise analyticity. In particular $D\to\infty$ by (5).

At distance $r$ on the left of the crossing the error is at least $\sin^2((u_0-Dr/2)_+)$, where the positive part is taken on the **angle** and $u_0=u(p_i)$. On the right use $\pi/2-u_0$ instead. The sum of the two distance-weighted error integrals through $r=\pi/D$ is at least
$$
 \frac4{D^2}\big[J(u_0)+J(\pi/2-u_0)\big],\qquad
 J(t)=\int_0^t (t-v)\sin^2 v\,dv .
$$
Since $J''(t)=\sin^2 t$, the minimum occurs at $u_0=\pi/4$ and equals $(\pi^2/8-1)/D^2$. Multiply by $a_i-o(1)$ and sum over the disjoint shrinking intervals in (3). This proves (1).

## 3. The determinant lower coefficient and a strict location requirement

For the degree estimate every change is a single two-row change in the sense of [the harmonic midpoint bound](../2026-12-19-heat-cost/cost.md). To record the constants take $r=e^{-s}$ and $2\sqrt L\le s\le L/2-2\sqrt L$. On each side of $p_i$ the band $r e^{-\sqrt L}<|x-p_i|<r e^{\sqrt L}$ has harmonic measure $1/2-o(1)$ at $p_i+ir$. By (5) the squared modulus of an entry vanishing ideally on that side has harmonic integral there at most $O(\varepsilon e^{\sqrt L}/r^2)$. Jensen's inequality for the subharmonic logarithm therefore gives
$$
         -\log |S_{jl}(p_i+ir)|\ge (L-2s)/4-o(L).
$$
Every entry of both changing rows vanishes ideally on at least one side. All entries are bounded by one. Expansion of the determinant gives at least $(L-2s)/2-o(L)$ in negative log modulus, uniformly on the indicated range. The energy shift by $2v$ just translates real parts of poles.

Assign poles by real part to the disjoint enlarged neighborhoods of the limiting cuts. A pole of width $\gamma$ contributes per multiplicity at most
$$
                 f(|s+\log\gamma|),\qquad
                 f(t)=\log\frac{1+e^{-t}}{1-e^{-t}},
$$
by scalar inner factorization. For a pole lying outside the assigned neighborhood its contribution is $O(r)$ by horizontal separation. Assume $d=O(L^2)$, since otherwise the lower estimate follows along the higher-degree subsequences. Thus, writing $m_j$ for multiplicities,
$$
 H_i(s)=\sum_{j\text{ assigned to }i}m_j f(|s+\log\gamma_j|)
        \ge (L-2s)/2-o(L).
$$
The integral per pole over the whole line is $\pi^2/2$ by the odd exponential series. Each of the twelve changes requires at least $(1/8-o(1))L^2$ of this integral. Summation proves the lower coefficient.

For strictness suppose $k\le C L$ on a subsequence, $C$ fixed. In $[L/8,L/4]$ take disjoint consecutive intervals of length $2b$ with fixed $b>0$ sufficiently small in terms of $C$. Discard intervals containing any $-\log\gamma_j$ including at their ends. At least $c_C L$ intervals remain, since at most $2CL$ are discarded. On each remaining interval with midpoint $s_0$ the odd exponential series gives
$$
 H_i(s_0-u)+H_i(s_0+u)\ge2H_i(s_0)\cosh u,\qquad 0\le u\le b .
$$
The affine lower estimate at the midpoint therefore improves its integrated bound on that interval by at least $c'_C L$ for large $L$, since $\sinh b>b$ and the affine target is at least $L/4$. Even for just one cut this adds a strictly positive multiple of $L^2$ to the necessary attenuation. Hence a sequence with the sharp degree coefficient must have $k/L\to\infty$.

## 4. How to restore five exact moments

Both constructions below fix $y=y_*$. Let the five routing prices vary near $k_*$, the root price vector, and use the corresponding moving ideal permutation. The four probe moments in $1,x$ and the heat error $Q_*-Q$ give five local coordinates on these ideal routings. Indeed the derivative is the positive definite price Hessian of [the root proof](../2026-12-19-directional-heat/directional.md). The priced error used to assess power will always be taken at $k_*$.

Use a working loss $\xi$, scale $a=\sqrt\xi$ and $\ell=\log(1/\xi)$. We will construct a continuous family of rational scatterers with the following properties uniformly for the shifted routings.

* The differences in the five moments are $O(a)$.
* In disjoint fixed neighborhoods of the displaced changes the new probabilities, up to entrywise $O(\xi)$, are mixtures of the two neighboring permutations. If $h_i$ is the weight placed on the one other than the displaced winner, then
$$
                    \int h_i=O(a),\qquad
                    \int |x-p_i|h_i=O(\xi).                      \tag{6}
$$
* Outside those neighborhoods probabilities agree with the shifted ideal to $O(\xi)$, except possibly on tails whose entire integrated price and moment errors are $O(\xi)$.

In ideal moment coordinates the rational-device error vector is $z+e(z)$ with $e$ continuous and uniformly $O(a)$. Brouwer applied to $-e$ on a sufficiently large constant times the radius $a$ gives exact simultaneous balance and equality in heat. All cut shifts are $O(a)$ by smoothness. The shifted ideal itself then costs $O(\xi)$ at $k_*$, since the neighboring rewards tie at the original cut and have bounded derivatives. In (6) the original price gap is at most $C(|x-p_i|+a)$, so the additional cost is $O(\xi)$. Outside the collars, use integrability of affine-price-weighted occupation differences. Equation (3) at equality gives $P_{\rm d}-P=O(\xi)$. Choosing $\xi$ a sufficiently small constant multiple of $\varepsilon$ finishes the correction.

## 5. Twelve one-sided rotation gates

Here is an explicit construction attaining the sharp degree coefficient. At each displaced cut use a separate gate with real input $q=x-p_i$. It must do nothing to the probabilities for negative $q$ and transpose the two designated ports for positive $q$, up to a controlled error. Put
$$
          W=\ell^2,\qquad T=\log(W/a),\qquad
          \rho(u)=(2u+2\log(1+u))/\pi^2\quad(u\ge0).
$$
For each positive integer $j$ with $\int_0^{u_j}\rho=j$ and $u_j\le T$, take one factor with $\alpha=a e^{u_j}$. Add $\lceil\rho(T)+2\rceil$ copies of $\alpha=W$. With this multiset define
$$
 V(q)=\prod_\alpha(q-\alpha),\qquad
 U(q)=\prod_\alpha(q+\alpha),\qquad
 G(q)=\frac1{\Delta(q)}
      \begin{pmatrix}V(q)&U(q)\\-U(q)&V(q)\end{pmatrix},
$$
where $\Delta$ has positive leading coefficient, all roots in the lower half-plane and $|\Delta|^2=U^2+V^2$ on the real line. The polynomials have no common real root. The gate is unitary on the line, rational inner by the maximum principle, and its determinant degree is exactly the number of factors
$$
             n=T^2/\pi^2+O(T\log T).
$$
Indeed $\det G=\Delta^\#/\Delta$ with $\#$ denoting coefficient conjugation.

For $a\le|q|\le W$ let $u=\log(|q|/a)$. The error in the two-port probability is bounded by
$$
 h(q)\le\prod_\alpha
        \left|\frac{|q|-\alpha}{|q|+\alpha}\right|^2
        \le C e^{-2u}(1+u)^{-2}.                                 \tag{7}
$$
This is the [bounded-error quantile estimate](../2026-12-19-delay/joint.md), Section 2, with $\alpha$ divided by $W$. Its proof uses the nondecreasing 1-Lipschitz density with $\rho(0)=0$ and the displayed endpoint padding. Equivalently the negative logarithm of the product is $2\sum_\alpha f(|\log(|q|/\alpha)|)\ge\pi^2\rho(u)-O(1)$. On $|q|<a$ use the bound one. Thus $\int h=O(a)$ and $\int |q|h=O(\xi)$ on $[-W,W]$. At fixed positive distance from the cut the error is uniformly $O(\xi)$ through $W$. The uncontrolled tails $|x|>W/2$ have total moment and price cost $o(\xi)$ by exponential decay. All cuts are bounded, so on $|x|\le W/2$ every gate is within its controlled range.

All determinant poles of a gate are simple and lie vertically below its own cut. To see this, the modulus of $V/U$ is strictly less than one for $\Re q>0$ and strictly greater than one for $\Re q<0$ away from poles. On $q=i y$ for $y>0$, its argument turns monotonically by
$$
                    \Phi(y)=2\sum_\alpha\arctan(y/\alpha)
$$
in magnitude from the value at zero. Thus $\Phi(y_j)=(j-1/2)\pi$, $1\le j\le n$, gives the upper roots of $V^2+U^2$ and conjugation gives the lower ones. The quantiles, including padding, have $O(1+r)$ entries in each bin $r\le\log(\alpha/a)<r+1$ for integer $r\ge0$. Therefore
$$
                 \sum_\alpha\frac{1+\log(\alpha/a)}\alpha=O(1/a).
$$
Since $\Phi(y)\le C\sum_\alpha\min(1,y/\alpha)$, the first $y_j$ is at least $c a$ and the count up to $y$ is at most $2\Phi(y)/\pi$. Integrating the count against $dy/y^2$ from $c a$ to infinity and splitting at each $\alpha$ gives $\sum_j 1/y_j=O(1/a)$. Each pole contributes at most $2/y_j$ to the trace of the positive delay matrix. The delay of the product is therefore $O(1/a)$.

To route the four modes, start at the far-left permutation. At each successive change premultiply by a two-port gate on the two output rows that must exchange their assigned inputs. The ideal product gives the correct permutation up to phases at each energy. At a change keep that one actual gate and replace all others by ideal phased permutations. The resulting probabilities are an exact mixture of the two adjacent routings. The replacement alters amplitudes by $O(a)$, by telescoping (7) and choosing the phase of each ideal nonzero entry from its actual entry. Outside the changing two-by-two block all unwanted probabilities are therefore $O(\xi)$. The unchanged ideal ones have the same accuracy by row sums. Within the changing block the true row and column sums are $1+O(\xi)$, so up to $O(\xi)$ its entries are determined by one chosen probability. Choose one that should be zero for the displaced winner. Its value is at most $2h(q)+O(\xi)$ by the amplitude estimate. This proves (6) and the two other properties of Section 4. Outside all collars the same argument replaces all gates.

The total determinant degree is
$$
                  12 n=(3/\pi^2+o(1))L^2.
$$
The family is continuous under the required cut translations. Different gates have different real parts of poles. All poles in this construction are simple, so its location count equals its determinant degree.

## 6. The location lower bound

We use the [location estimate](../2026-12-19-locations/locations.md) and its [uniform version](../2026-12-19-locations/uniform.md). The only input about the transport problem needed for the lower bound there is the following attenuation at each disjoint change. For $C\sigma\le r\le r_0$ one has
$$
                  -\log|\det S(p_i+ir)|\ge c\log(r/\sigma).       \tag{8}
$$
Indeed in either interval at distances $r$ to $2r$ on the sides of the cut the integral in Poisson measure of a wrong entry squared is $O(\varepsilon/r^2)$ by (5). These intervals have fixed positive harmonic measure. Jensen on each entry of a changing row and determinant expansion give (8) after increasing $C$.

For clarity define $B_k$ as the least $B\ge1$ with a distinguished change $j$, integers $n_i\ge0$ totaling $k-1$ and $0<G\le1$ such that
$$
 BG\ge L,\qquad
   \frac{G}{B}(L/B)^{2n_j}\le \sigma,\qquad
   \frac1{GB}(L/B)^{2n_i}\le\sigma\quad(i\ne j).                  \tag{9}
$$
These are [the location inequalities](../2026-12-19-locations/locations.md) with twelve demands all equal to $\sigma$. They have an exact elementary solution. Write $R=B/L>1$, $G=R^{-\alpha}$ with $0\le\alpha\le1$, and $y=\log_R(\sigma^{-1}/L)$. The allowed bounds on $y$ are $1+2n_j+\alpha$ and $1+2n_i-\alpha$ elsewhere. For $k=12m+r$ with $1\le r\le11$ the maximum $y$ is $2m+1$. Use $\alpha=0$, $m$ counts per change and pad the rest. For a larger $y$ the eleven ordinary changes would each need at least $m+1$ and the distinguished one at least $m$, which is impossible. At $k=12m+12$ the maximum is $2m+2$. Take $\alpha=1$ and $m,m+1$ counts respectively. A larger value would need at least $m+1$ everywhere. Hence $B_{k'}=L(\sigma^{-1}/L)^{1/s}$.

We spell out how the uniform lower proof applies. For fixed $k$, equation (8) and the pole contribution (4) of [that proof for fixed counts](../2026-12-19-locations/locations.md) give $d\gtrsim_k B_k$ by its Section 3, with every $T_i=\log(1/\sigma)=L/2$. For $k\ge c_0 L$ with fixed small $c_0>0$, $k'B_{k'}=O(L^2)$ by the closed solution, so Section 3 above suffices.

For the remaining range of large $k$ with $k\le c_0 L$, Sections 2 and 3 of [the uniform proof](../2026-12-19-locations/uniform.md) use (8), fixed separation, $T_i\asymp L$, and the upper estimate $\log(B_k/L)=O(L/k)$ just established. Their covering estimate (12) gives $\log(d/(kL))\ge cL/k$ using just one cut. For $d\le kB_k$ take $G=\max_\nu\min(\gamma_\nu,1/\gamma_\nu)$ and distinguish a pole giving this value. Assign each pole to a neighborhood by real part, arbitrarily if outside all of them. Distinguish the corresponding change $j$ and let $n_i$ count the other locations assigned to each change. Pad unused counts. Then $dG\gtrsim L$ by the fixed-radius bound. At change $i$ put $A_i=1/G$ if distinguished and $A_i=G$ otherwise. The exterior pole contribution including the distinguished pole is $O(d A_i r)$, taking $r<G/2$ at the distinguished change. Thus the cited covering argument through (13) applies separately at each of these twelve cuts and gives
$$
 n_i\gtrsim k,\qquad
 L/2\le\log(d A_i)+2n_i\log(d/(kL))+O(k).
$$
In particular neither the count of changes of each type in the reciprocal application nor its inverse allocation table enters this inference. With $\widetilde G=\min(1,kG)$ and $B=C_1d/k$, the first inequality in (9) holds for large enough $C_1$, and the remaining ones follow by absorbing the $O(k)+2\log k$ error in $2n_i\log C_1$. This proves the uniform lower estimate.

## 7. Simultaneous location, degree and delay construction

There is a separate synthesis issue here. Approximating each permutation interval independently can cause several unrelated gates to move at one cut. That would lose the small factor $|x-p_i|$ in (6). Also a single half-line indicator jumps at infinity in a circle coordinate. We use the shared rank sequence to cancel an auxiliary transition exactly up to the chosen approximation error.

### Positive controls at assigned locations

In this section use the working loss $\xi$ for $\varepsilon$ in (9), with $\ell,a$ for $L,\sigma$. Limit the number of locations to $k_0=\min(k,\lfloor c_0\ell\rfloor)$ with $c_0$ a sufficiently small fixed constant. This affects the target order in (2) by at most a constant. Indeed the restricted right-hand side is $O_{c_0}(\ell^2)$ when restricted, and for $k\ge c_0\ell$ the displayed scale is comparable to $\ell^2$. Put $B=B_{k_0}$ so $B/\ell$ is at least a large constant.

Choose the minimizing counts from Section 6 and use a common pole at $p_j-iG$. Here and throughout, a translation by $2v$ converts $x$ to physical energies. The base width satisfies
$$
                   G\ge Ba,
$$
since $G=1$ for the first allocation and $G=\ell/B$ for the second, while $Ba=(B/\ell)^{1-s}$. Here $s$ uses $k_0$.

Take a finite list of compact interval indicators. Each desired endpoint is one of the twelve movable cuts or a fixed auxiliary point separated from all the cuts. Use [the positive kernel construction](../2026-12-19-locations/locations.md), Sections 4 and 5. To recall its estimates, on each pole circle the positive kernel has degree $O(B)$, tail mass $O((1+B u)^{-12})$ at angular distance $u$ and at most $\xi^{12}$ when $u\ge\eta\ell/B$, for arbitrarily small fixed $\eta>0$. On the common circle, the initial energy scales at the true cuts are $G/B$ at $j$ and $1/(GB)$ elsewhere. Away from fixed collars of all jumping endpoints, angular separation is at least $cG$, giving error at most $\xi^{12}$ there. This includes infinity and uses $BG\ge\ell$. The auxiliary endpoints need only this last estimate.

At a true endpoint with current scale $u>a$, refine on a parent interval of radius $R_0=b_0\ell u$ using the pole $p_i-i\gamma$ where
$$
      \gamma=\max(R_0\ell/B,Ba),\qquad
      u_{\rm new}=\gamma/B=\max\{b_0(\ell/B)^2u,a\}.
$$
Here $0<b_0<1$ is small enough to keep all initial parent intervals inside their separate collars. Stop when $u\le a$. By (9) this needs at most $n_i$ locations at that cut. The update is a convex combination of the previous control and the local half-line approximation, using a smoothed indicator of the central three quarters of the parent as the new weight. The buffer estimate of [the allocation proof](../2026-12-19-locations/allocation.md) holds since
$$
                 \ell/B\le\gamma/R_0\le B/(b_0\ell).
$$
The error near the unwanted infinity jump of the local half-line is suppressed by the weight. The updated error on the parent annulus is at most the previous additive error plus $O(\xi^{12})$, and in the inner half the old contribution has weight at most $\xi^{12}$. This is precisely the [uniform stopping argument](../2026-12-19-locations/uniform.md), Section 4. The total additive error is $O(k_0\xi^{12})=O(\xi^{11})$. Consequently at a true jumping endpoint the control error has bound
$$
             C(1+|x-p_i|/a)^{-12}+C\xi^{11}.                      \tag{10}
$$
Outside every jumping collar of that control its error is $O(\xi^{11})$. No accuracy is demanded inside its auxiliary jumping collars.

All controls lie strictly between zero and one, vary continuously with the cuts and have a common denominator $Q=D_-D_-^\#$ with all roots of $D_-$ at the selected lower poles. Each location uses multiplicity $O(B)$ uniformly in $k$. Indeed each update is linear in the previous control and uses only a bounded number of trigonometric polynomials on its own circle. All widths are at least $Ba$. Along each local chain they decrease geometrically, except possibly at the final floor. Hence the sum of reciprocal widths of the common pole and all twelve chains is $O(1/(Ba))$.

### Cancelling auxiliary transitions by matched rotations

Use a common control for the mask $[-9,23]$, with only auxiliary endpoints. For each actual cut $p_i$ use a separate control for $[p_i,26]$. These choices use the strict bounds $-6<p_i<20$ in the [rank check](rank_cost.py). Fix all auxiliary collars of radius less than one, disjoint from the true collars.

A control $F$ implements either a fixed two-port special unitary rotation $J=\cos\theta\, I+i\sin\theta\, X$ or identity, where $X$ can be any Pauli axis. Use
$$
 (1-F+F\cos\theta)I+i\left(F\sin\theta\,X+cY+dZ\right),\quad
 c^2+d^2=2(1-\cos\theta)F(1-F).
$$
Here $Y,Z$ complete an orthogonal set of Pauli axes. The real rational functions $c,d$ of denominator $Q$ are the real and imaginary parts on the line of the lower spectral factor of $2(1-\cos\theta)F(1-F)Q^2$ divided by $Q$. Strict positivity including at infinity before clearing the denominator gives continuous coefficients, even at multiple roots, as in Section 6 of [the location construction](../2026-12-19-locations/locations.md). The resulting matrix is unitary of determinant one on the real line. Its operator error compared with either target is at most a fixed constant times the square root of the corresponding control error. For now postpone clearing upper poles.

Let $Z_0=\operatorname{diag}(1,-1)$ and $X_0$ interchange the two coordinates. On each rank pair of (4) use the **same** two-port mask gate $U$ with active value $i Z_0$. For each actual cut take a gate $V_i$ from its own interval control with active value the real rotation by $\pi/4$, denoted $J$. It satisfies $JZ_0J^\dagger=X_0$. Embed the following gate at its pair of rank positions, acting as identity elsewhere,
$$
                           V_i U V_i^\dagger .
$$
Form two products $W_p,W_z$ in the order (4), one using price cuts and one using logit cuts. Products are written with the first change on the left, since each new rank interchange acts on the right of the rank list. With $P_-,Z_-$ the initial permutation matrices, take
$$
                     S_0=P_- W_p W_z^\dagger Z_-^\top .
$$
All adjoints in these boundary formulas are rational by coefficient conjugation and transpose.

In the central region away from the mask collars, $U$ is within $O(\xi^{11/2})$ of $iZ_0$. A factor thus gives a phased identity before its change and a phased transposition after it. This realizes exactly the desired permutation pattern in the ideal limit. At a true cut only one factor may have a larger error. With the other factors replaced by their ideal phased permutations, the two-port unitary mixes just the two changing assignments. Its probability of a wrong transition is bounded by a constant times (10), since the gate norm error is of the order of the square root of that expression. Restoring the other factors costs $O(\xi^{11/2})$ in amplitude by telescoping. This gives (6).

Throughout the left mask collar every $V_i$ is within $O(\xi^{11/2})$ of identity, and throughout the right collar every $V_i$ is within the same error of $J$. Thus the two rank products are close to **the same unitary product** at either collar, whatever the mask's actual matrix is. Their product with the adjoint cancels, leaving $P_- Z_-^\top$ to that accuracy. This is the correct permutation at both tails because (4) ends in the same reversal for the two lists. Everywhere outside the mask and its collars, $U$ is within $O(\xi^{11/2})$ of identity. Each conjugation then has this same error from identity even where the individual $V_i$ make their unwanted changes at 26. There is no tail approximation problem. These estimates give the two remaining conditions of Section 4.

Finally multiply $S_0$ by $(D_-^\#/D_-)^{36}$, since twelve conjugations use at most 36 rational factors of denominator $Q$. All upper poles cancel, and the matrix is contractive in the upper half-plane by the maximum principle. The common phase preserves every probability. Before multiplication the determinant is constant, so the final degree is $144\deg D_-=O(k_0B)$, at the chosen locations only. The trace of delay is bounded by $O(B)$ times the sum of reciprocal widths, giving $D=O(1/a)$. The control coefficients are continuous in the moving cuts and the moment map is continuous by dominated convergence. The exact correction of Section 4 now applies. Replacing the working loss by a fixed constant multiple changes (2) by at most a uniform constant, directly from its formula for $k\le c_0 L$ and the order $L^2$ above that range.

This is an AI-assisted research proposal for independent review.
