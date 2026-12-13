# Independent reconstruction of the correction rate

**Independent proof reconstruction, cycle 20.** I used the clamped scalar definitions, the half-line Hardy gap and the original limit proof. I developed the argument below before opening the cycle 19 hostile review. The quantitative step uses a slowly varying exponential weight, one first variation and the analyticity of the projected density. The Fourier transform of the kernel need never be divided out.

## Claim

Fix a positive horizontal lattice dimension. For finite real clamped scalar lists with lattice radii $k_i\ge1$, let
\[
 E_i=\int_0^1(k_i^{-2}w_i''{}^2+2w_i'{}^2+k_i^2w_i^2),\quad
 q=\sum w_i^2,\qquad
 P(T)=\inf\left\{\sum E_i/8+\int_0^1(q+e^{-T})^{-1}\right\}.
\]
Then there exist $C\in\mathbb R$ and $c>0$ such that for all sufficiently large $T$
\[
 P(T)=4T+C+O(\exp(-cT/\log T)).                                    \tag{1}
\]
All constants in the proof are independent of large $T$. The letter $c$ can decrease between estimates. The exact physical conversion appears at the end.

## Preliminaries and attainment

The fixed-budget resistance $F(b)=\inf_{\sum E_i\le b}\int(1+q)^{-1}$ has an attained finite representation for $b>0$. Here is the argument for completeness. The unit-energy generators $w^2$ with $E_k(w)\le1$ form a compact set in $C[0,1]$ by compact embedding for each bounded family of radii and $\|w\|_\infty^2\lesssim1/k$ for unbounded radii. Their closed convex hull is compact by finite nets, and every member is a probability barycenter by passage from finite sums. Minimize $\int(1+bQ)^{-1}$ on that hull. The first variation forces its representing measure to live on maximizers of $\int H w^2$, $H=(1+bQ)^{-2}$. Their common maximum is positive, so only finitely many radii qualify by $\int w^2\le k^{-2}$. Each maximizing profile solves $(\partial_z^2-k^2)^2w=k^2 H w/\Lambda$ for that maximum $\Lambda$, so all squares lie in a finite-dimensional space. Finite-dimensional convexity gives a finite list. In turn $P(T)$ is attained by minimizing $s/8+e^TF(e^Ts)$ over $s\ge0$. Continuity follows from compactness and this scalar objective is coercive. All comparisons below work in $H^2_0$ by density at fixed parameters.

Write $l=\log 2$, $x=-\log r\ge l$ at either wall, $v_i=w_i^2/r$, $v=\sum v_i$, $a=v+e^{x-T}$, $p=(1-2e^{-x})^2$ and $I=[l,T]$. Sums over the two walls are understood for spatial integrals. Define
\[
 d_i=E_i/8-\sum_{\rm walls}\int_l^\infty p^2v_i\,dx.
\]
For $t=k_i r$, put $f_i(t)=\sqrt{k_i}\,p w_i$ on the corresponding half and extend by zero. Let $\gamma_i$ be its energy projection on $u=t^2e^{-t}/\sqrt2$ with $E_1(u)=1$. Localization and the half-line gap give
\[
 d_i\ge0,\qquad E_i-\sum_{\rm walls}\gamma_i^2\lesssim d_i,\qquad
 \sum_{\rm walls} E_1(f_i-\gamma_i u)\lesssim d_i.                  \tag{2}
\]
Indeed the localized energy of $(1-\alpha r)^2w$ on $[0,1/\alpha]$ equals the integral of $(1-\alpha r)^4 e_k(w)-4\alpha^2(1-\alpha r)^2 w^2$ there, by two integrations by parts. Use $\alpha=2$. On the half-line $E_1/8-\int f^2/t^2$ is nonnegative by the square identity with $f''-4f'/t+(6/t^2-1)f$, and its kernel is the line spanned by $u$. Compactness of $f\mapsto f/t$ into $L^2$ gives the gap on its orthogonal complement. Near zero use $|f|^2\le t^3\|f''\|_2^2/3$, at infinity use $t^{-2}$, and on intervening compact intervals use Rellich compactness.

The exact decomposition of the objective is
\[
 b_0(T)+\sum_i d_i+
 \sum_{\rm walls}\left[\int_I (pa-1)^2/a+\int_T^\infty(p^2v+1/a)\right],
 \qquad b_0(T)=2\int_I(2p-p^2e^{x-T})=4T+b_1+O((1+T)e^{-T}).        \tag{3}
\]
All defects sum to $O(1)$ for minimizers. For the upper bound, at each wall take profiles
$\sqrt8 e^{-y/2}u(e^y r)\chi(r)$ per $dy$ on $[0,T]$, $\chi=1$ up to $r=1/4$, $0\le\chi\le1$, supported strictly before $r=1/2$, and radius a nearest positive integer to $e^y$. Their log densities are $\chi^2K(x-y)$ with $K(s)=4e^{-3s-2e^{-s}}$, $\int K=1$, and their energies are $8+O(e^{-y})$. This follows by exponential decay on the cutoff strip and relative rounding error $O(e^{-y})$. Add one fixed clamped profile positive on the open slab to cover the middle. On $[\log4,T]$ the continuum density is bounded below and differs from 1 by an integrable error of bounded norm, by the kernel tails. Thus $P\le4T+O(1)$. At any fixed finite limits Riemann sums with square-root weights give finite approximants, splitting at the finitely many rounding jumps.

Write $y_i=\log k_i$, $\mu=\sum\gamma_i^2\delta_{y_i}/8$ per wall. Then
\[
 p^2 v_i=\frac{f_i(t)^2}{t},\qquad
 K*\mu=\sum \gamma_i^2 u(t)^2/t,\qquad t=e^{y_i-x}.
\]
On each unit interval $\int p^2v$ and $\int 1/a$ are bounded by (3), expanding the square. On the whole line, with zero extension to the left, $\int |p\sqrt v-\sqrt{K*\mu}|^2\lesssim\sum d_i$ by (2) and the Hilbert norm inequality. Positivity of $K$ now bounds the mass of $\mu$ in each unit interval, and (2) also bounds unit masses of $\sum E_i\delta_{y_i}$.

For $g_i=w_i/\sqrt r$ one has
\[
 |g_i|^2\lesssim E_i\min(t^2,t^{-1}),\qquad
 |\partial_x g_i|^2\lesssim E_i\min(t^2,1+t).
\]
These follow by integrating from the clamped endpoint for $t\le1$ and the one-dimensional supremum bounds on $w_i,w_i'$ for $t\ge1$. Thus $v$ is bounded, and $\sqrt v$ is uniformly Hölder-$1/2$. For an increment $\delta\in(0,1]$, sum squared derivative bounds times $\delta^2$ for $t\le1/\delta$ and squared value bounds above, using the unit masses. The same applies to $\sqrt a$ on $I$. A value $a_0$ at a point of $I$ forces a reciprocal integral at least $\int_0^{1/2}(2a_0+C s)^{-1}ds$ on an adjacent half-unit interval. Hence $a\ge c>0$ on $I$ and the molecular term suffices beyond. Also $\int_I(v-1)^2\lesssim1$ by (3).

For any $0\le n_i\le1$, put $v_n=\sum n_i v_i$, $\mu_n=\sum n_i\gamma_i^2\delta_{y_i}/8$ and $H_n=p^2v_n-K*\mu_n$. At $x\ge l$,
\[
 |H_n(x)|^2\lesssim\sum n_i^2 e^{-|x-y_i|} d_i.                     \tag{4}
\]
Indeed factor each difference of squares, apply Cauchy–Schwarz, and use the preceding value bound on the rescaled half-line residual $f_i-\gamma_i u$ with energy controlled by (2). The sum of squares of the other factors is uniformly bounded by $v+K*\mu$. The same proof works for signed coefficients depending on $x$ in place of the $n_i$.

## Weighted commutator

Put $m(x)=\exp(-\beta |x-T/2|)$ on the whole line, $0<\beta\le1/4$, $\rho=e^{-\beta T/2}$ and
\[
 \phi_s(y)=e^{-2e^{y-s}},\qquad
 M(y)=\int_{\mathbb R}m(s)\partial_s\phi_s(y)\,ds
     =-\int_{\mathbb R}m'(s)\phi_s(y)\,ds .
\]
The positive averaging kernel has integral 1 and exponentially bounded tails, so $0<M\le1$, $|M(y)-m(y)|\lesssim\beta m(y)$ and $M\asymp m$. Use $\|h\|_m^2=\int_{\mathbb R}m|h|^2$. For $\lambda=\mu-dy$, $U=K*\lambda$, I claim
\[
 \|K*(M\lambda)-mU\|_{1/m}
 \lesssim \beta(1+\log T)\|U\|_m+e^{-cT}/\sqrt\beta.              \tag{5}
\]
The proof is explicit. By the formula for $K$,
\[
 K*(\phi_s\lambda)(x)=(1+e^{x-s})^{-3}U(x-\log(1+e^{x-s})).
\]
Thus the left-hand difference in (5) equals
\[
 -\int_{\mathbb R}m'(x+r)
 \left[(1+e^{-r})^{-3}U(x-\log(1+e^{-r}))-\mathbf1_{r>0}U(x)\right]dr .
\]
Fubini holds by finite unit masses and integrability of $m'$. The prefactor is bounded by $\beta m(x)e^{\beta |r|}$. With $D=\log(1+e^{-r})$, translation in $L^2(m)$ costs at most $e^{\beta D/2}$. For $r<0$ the integral therefore costs $O(\beta)\|U\|_m$ by $(1+e^{-r})^{-3}\le e^{3r}$. For $0\le r\le L=5\log T$ it costs $O(\beta L e^{\beta L})\|U\|_m$. In (5) assume $\beta L\le1$.

For the remaining range use
\[
 \|U'\|_m\lesssim T^3\|U\|_m+e^{-cT}/\sqrt\beta.                  \tag{6}
\]
Indeed $K$ is holomorphic and on $|\Im z|\le1$ its modulus has an integrable exponential envelope in $\Re z$. Hence $U$ is holomorphic and uniformly bounded there. On every real unit interval its Taylor polynomial $Q$ of degree $\lceil T\rceil$ about the midpoint has value and derivative errors $O(e^{-cT})$ by Cauchy's bound on the radius-one circle. Markov's polynomial inequality gives $\|Q'\|_2\le C T^2\|Q\|_\infty\le C T^3\|Q\|_2$ on that interval. The second inequality follows by integrating over a subinterval of length $\gtrsim T^{-2}$ at the maximum using the first supremum derivative bound. The weight varies by a bounded factor on each interval. Squaring and summing gives (6) since $\int m=2/\beta$. For $r>L$ the bracket has norm $\lesssim e^{-r}(\|U\|_m+\|U'\|_m)$ by the fundamental theorem of calculus. Integrate against $\beta e^{\beta r}$ and use $T^3e^{-(1-\beta)L}\lesssim1$ to prove (5).

## One first variation

Set
\[
 D_*=\sum m(y_i)d_i+\sum_{\rm walls}\int_I m(v-1)^2 .
\]
From (4) with $n_i=1$ and $1-p^2\lesssim e^{-x}$,
\[
 \|U\|_m^2\lesssim D_*+\rho/\beta.
\]
Here $U$ is uniformly bounded off $I$, where the weight has integral $O(\rho/\beta)$. By the same factorization as (4),
\[
 \|H_M-m H_1\|_{1/m,I}^2\lesssim\beta^2\sum_i m(y_i)d_i .
\]
Indeed $|M(y)-m(x)|\lesssim\beta(1+|x-y|)e^{\beta |x-y|}m(x)$, and the remaining kernel is integrable since $3\beta<1$.

Remove an infinitesimal fraction $M(y_i)$ of each profile's square and add at both walls the ideal cutoff continuum with weight $M(y)\,dy$ for $y\ge0$. Its total added $d$ per wall is $O(\rho)$, since the energy divided by eight differs from 1 by $O(e^{-y})$ and $\int p^2\chi^2K(x-y)\,dx=1+O(e^{-y})$ on the wall. The last estimate uses $\int e^{-s}K(s)\,ds<\infty$. The fraction removed from the density, net of the addition, is
\[
 G=v_M-\chi^2 K*(M\mathbf1_{[0,\infty)}dy).
\]
For $x\ge l$, $|G|\lesssim m(x)$ by unit masses and exponential component tails. On $I$ we have
\[
 \|G-m(v-1)\|_{1/m,I}
 \lesssim \beta(1+\log T)\sqrt{D_*+\rho/\beta}
       +\sqrt{\rho/\beta}+e^{-cT}/\sqrt\beta .                     \tag{7}
\]
In fact replacing $v_M$ by $p^2v_M$ and $mv$ by $mp^2v$ costs $O(m(x)e^{-x})$ pointwise. Removing $\chi^2$ costs the same, since $\chi=1$ for $x\ge\log4$. Adding the omitted $y<0$ costs $O(m(x)e^{-2x})$ by the right tail of $K$. The remaining difference is exactly $H_M-mH_1+K*(M\lambda)-mU$, giving (7).

Optimality, with $\psi=p^2-a^{-2}$, gives
\[
 \sum_i M(y_i)d_i+\sum_{\rm walls}\int_l^\infty\psi G\le C\rho.   \tag{8}
\]
To see this, apply the indicated variation with parameter $\tau\in[0,1/2]$, multiplying retained profiles by $\sqrt{1-\tau M(y_i)}$. The continuum has finite energy, may first be truncated and then approximated by finite Riemann sums at fixed $T,\tau$, and gives an admissible upper comparison by the molecular floor. Differentiation at zero is justified by $a_\tau\ge a/2$ and integrability of $G$. Writing energy as the sum of $d$ and the linear $p^2$ term gives (8), including the sign.

The tail $x>T$ costs $O(\rho/\beta)$ in (8). On $I$, use the exact decomposition
\[
 \psi=\frac{a+1}{a^2}(v-1)+\frac{a+1}{a^2}e^{x-T}+p^2-1 .
\]
The first multiplier is bounded above and below by positive constants on $I$. The other terms have $L^2(m,I)$ norm $O(\sqrt\rho)$. Consequently $\int_I\psi m(v-1)\ge c\int_I m(v-1)^2-C\rho$ and $\|\psi\|_{m,I}\lesssim\sqrt{D_*+\rho}$. Apply Cauchy–Schwarz with (7) in (8), followed by Young's inequality. Choosing $\beta=\varepsilon/(1+\log T)$ for a sufficiently small fixed $\varepsilon>0$ absorbs the multiple of $D_*$ and yields
\[
 D_*\lesssim \rho/\beta .
\]
Since $m\ge e^{-\beta T/4}$ on $[T/4,3T/4]$, this proves
\[
 \sum_{y_i\in[T/4,3T/4]}d_i+\sum_{\rm walls}\int_{T/4}^{3T/4}(v-1)^2
 \lesssim e^{-cT/\log T}.                                         \tag{9}
\]

## A two-sided comparison for nearby lengths

For $|h|\le T/24$ put $A=5T/12$, $B_0=7T/12$, $C_0=B_0+h$. Starting from the attained minimizer at $T$, form a competitor at $T+h$ as follows.

* Keep the fractions $\phi_A(y_i)$ of the original squares.
* Retain fractions $(1-\phi_{B_0}(y_i))\mathbf1_{y_i\ge T/3}$ for translation by $h$. The two retained fractions sum to at most 1. Before translation, split each retained profile at the two walls using $(1-2e^{h_-}r)_+^2$, where $h_-=\max(0,-h)$. Extend these products by zero. Then send each wall profile $w(r)$ to $e^{-h/2} w(e^h r)$, keeping the wall fixed. Its support lies in its new half. Use a nearest positive integer to $e^{y_i+h}$ as radius.
* Add the ideal cutoff continuum at both walls for $y\ge T/3$ with weights $\phi_{C_0}(y)-\phi_A(y)\ge0$.

All multipliers of squares correspond to square-root multipliers on profiles. The added continuum is integrable in energy, so truncation followed by finite approximation is valid as above. The new sum of $d_i$ is at most the old sum plus $O(e^{-cT})$. Indeed localization with $\alpha=2e^{h_-}$ costs no energy as proved above. Exact translation preserves energy for unrounded radii, and rounding costs $O(e^{-T/4}\sum E_i)=O(e^{-cT})$. In the subtracted $\int p^2v$ of each translated portion, written in old coordinates $u=x-h$, the new weight is
\[
 (1-2e^{-u-h})_+^4(1-2e^{h_--u})_+^4
\]
on $u\ge l$, using zero for pieces outside the new half. Its difference from the old $p(u)^2$ has magnitude $\lesssim e^{h_--u}$. The integral of $e^{-u}v_i(u)$ per wall equals $\int w_i^2/r\,dr$ and is at most $\sqrt2 E_i/k_i=C E_i e^{-y_i}$ by the one-sided Hardy inequality and Cauchy--Schwarz. Summing over translated radii yields $O(e^{-cT})$. The ideal continuum costs $O(\int_{T/3}^\infty e^{-y}dy)$ in $d$. Discarded $d_i$ are nonnegative.

On the new middle interval $J=[T/3,2T/3+h]$ the new density satisfies
\[
 v_{\rm new}=1+O(e^{-cT/\log T})                                      \tag{10}
\]
uniformly. Here are details of the estimate. On $[7T/24,17T/24]$ we have $v=1+O(e^{-cT/\log T})$ by (9) and the Hölder bound. A deviation $\delta$ persists to half its size over an interval of length $\gtrsim\delta^2$, after reducing the constant if needed. On the same interval every masked $H_n$ in (4) is $O(e^{-cT/\log T})$ by splitting $y_i$ inside and outside $[T/4,3T/4]$. Both conclusions hold also if the observation interval is enlarged by 1 on either end. Thus $U=K*\mu-1$ is uniformly that small there.

For $x\in J$ both $x$ and $x-h$ belong to $[7T/24,17T/24]$. The translated cutoff factors and $p^2$ differ from 1 by $O(e^{-cT})$ on these points. In the high fraction and continuum we may undo the $y\ge T/3$ restriction with exponentially small pointwise error, since $1-\phi_{B_0}(y)\le 2e^{y-B_0}$ and $0\le\phi_{C_0}(y)-\phi_A(y)\le2e^{y-A}$. Formula (4) and the unmasked estimate now permit use of the projected densities. The difference of their sum from 1 is
\[
 K*(\phi_A\lambda)(x)+U(x-h)-K*(\phi_{B_0}\lambda)(x-h).
\]
Indeed Lebesgue contributions sum to 1 because $\phi_{B_0}(y-h)=\phi_{C_0}(y)$. The exact translation identity in (5)'s proof evaluates the masked terms at points between $\min(x,A)-\log2$ and $\min(x,A)$ or between $\min(x-h,B_0)-\log2$ and $\min(x-h,B_0)$. Both are in the enlarged interval. This proves (10). The new square defect over $J$ is therefore $O(e^{-cT/\log T})$ as well, since $p$ is close to 1 and $e^{x-T-h}$ is exponentially small there. Polynomial factors may be absorbed by decreasing $c$.

For clarity, on the left piece $l\le x<T/3$ we have
\[
 |v_{\rm new}(x)-v(x)|\lesssim e^{-(A-x)/2}+e^{-(C_0-x)/2}.
\]
This follows by summing the component bound against $1-\phi_A$ and $1-\phi_{B_0}$ in old coordinates $x$ and $x-h$ respectively. For $x-h<l$ the translated term is zero. For the continuum use $1-\phi_A$. In these bounds $1-\phi_s(y)\lesssim e^{(y-s)/2}$ and the component tail is integrable against $e^{y/2}$ after centering at the observation point. On the right piece $x\ge2T/3+h$,
\[
 |v_{\rm new}(x)-v(x-h)|\lesssim
 e^{-(x-A)/2}+e^{-(x-C_0)/2}+e^{h_--(x-h)} .
\]
Indeed $\phi_s(y)\lesssim e^{-(y-s)/2}$ bounds the retained low, missing high and continuum terms, with the same bound up to an absolute factor for the missing $y<T/3$ high portion. The final term is the translated cutoff error times the bounded old density.

Both tail estimates are exponentially small in $L^1$ and $L^\infty$. The molecular term on the left changes by $O(e^{x-T+|h|})$, small in both norms there, and agrees exactly on the right after translation. Hence the lower bound on old $a$ transfers globally, including (10). On the left the square defect integrand is Lipschitz in $a$ on the resulting compact range. On the right $p$ changes by $O(e^{-x}+e^{-(x-h)})$ after translation, small in both norms. Up to $T+h$ use Lipschitz continuity of $(pa-1)^2/a$ on the compact range, and above $T+h$ use $p^2v+1/a$ with bounded $v$ and $a$ bounded below. Thus the outer pieces of the new defect sum are bounded above by the old outer pieces plus $O(e^{-cT})$. Discarding the nonnegative old middle and using (3) proves
\[
 P(T+h)-4(T+h)\le P(T)-4T+O(e^{-cT/\log T}).
\]
For $|h|\le T/30$ the reverse comparison holds by swapping the two parameters, with adjusted constants. Chaining intervals with endpoints $(1+1/30)^jT$ and a final partial interval gives a total error $O(e^{-cT/\log T})$ uniformly up to every larger length. In fact $s/\log s$ grows by a factor at least $(1+1/30)^{1/2}$ per step at large $s$, by its logarithmic derivative. This proves (1).

## Exact fixed-budget conversion

The Fourier reduction gives $1/S(B)=F(b)$ for $b=B^2/2$. Concatenating lists after multiplying their profiles by $\sqrt\theta,\sqrt{1-\theta}$ and using convexity of $q\mapsto (1+q)^{-1}$ shows that $F$ is convex. It is strictly decreasing by scaling a nonzero minimizer, and its limit is zero by a single profile positive in the open slab. The identity
\[
 e^{-T}P(T)=\inf_{b\ge0}\{F(b)+b e^{-2T}/8\}
\]
holds for all real $T$ by scaling. At any $b>0$ a supporting slope is finite and strictly negative by convexity and strict decrease. All such slopes have the form $-e^{-2T}/8$. Consequently, with $u=b e^{-T}$,
\[
 bF(b)=\sup_{u>0}u\,[P(\log(b/u))-u/8].                            \tag{11}
\]
For $b$ large put $L_b=\log b$. The value at $u=16L_b$ is $(32+o(1))L_b^2$. Since $P(T)\le4\max(T,0)+O(1)$ for all real $T$ (use the zero list for bounded-above $T$), $u\le L_b$ gives at most $4L_b^2+O(L_b)$ by $-u\log u\le1/e$, and $u\ge 64L_b$ gives a negative value. Hence the supremum may be restricted to $L_b\le u\le64L_b$. On this range (1) applies uniformly and gives a total error $O(L_b e^{-cL_b/\log L_b})$ in (11).

The approximating objective $u(4\log(b/u)+C-u/8)$ is strictly concave. Its unique maximizer is $16w$, where $w$ is the positive Lambert value
\[
 w e^w=\frac b{16}\exp(C/4-1).
\]
Since $w\sim L_b$ the maximizer lies in the restricted range, and substitution gives
\[
 bF(b)=32(w^2+2w)+O(L_b e^{-cL_b/\log L_b}),\qquad
 \frac{B}{16\sqrt{S(B)}}=\frac12\sqrt{w^2+2w}+O(e^{-cL_b/\log L_b}). \tag{12}
\]
No differentiability of the asymptotic remainder is needed.

In particular, put $L=\log B$, $c_*=C/8-\tfrac12\log64$ and $d=2c_*-1-\log L$. Then $w+\log(w/(2L))=2L+d$, whence $w=2L+d-d/(2L)+O((\log L)^2/L^2)$ by expansion and the mean value theorem. Therefore
\[
 \frac B{16\sqrt{S(B)}}=
 L-\tfrac12\log L+c_*+
 \frac{2\log L+1-4c_*}{8L}
 +O((\log L)^2/L^2).
\]
The error in this truncated elementary expansion differs from the much smaller error in (12). The latter compares to the full Lambert expression.
