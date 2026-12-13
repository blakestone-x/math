# How densely must offline packing be sampled? Two sharp gap thresholds

The convergence of an expected offline deficit and its boundedness require different sampling conditions. A mesh of bounded width on the natural fluctuation scale detects unbounded deficits. It detects all failures of convergence only if its width tends to zero.

## 1. The two tests

Take $n$ iid positive sizes $W_i$ with unit reward and capacity one, and write $P_n$ for the offline maximum count. A size $+\infty$ denotes absence and contributes zero. The expected-budget bound $H_n$ maximizes $n\mathbb E b(W)$ over measurable selection probabilities $0\le b\le1$ subject to $n\mathbb E[Wb(W)]\le1$, with any boundary atom split as needed. Let $\Delta_n=H_n-\mathbb E P_n$. Fix any $d,\lambda>0$ and consider the class of **fixed** laws
$$
                         F(t)\sim\lambda t^d\qquad(t\downarrow0).
$$
Put
$$
 \gamma=\frac1{d+1},\quad a=\frac{\gamma}{2},\quad
 b=\frac{\lambda d}{d+1},\quad c=\frac{d+1}{d+2},\quad
 C_d=\frac12+\frac{c\gamma}2,\quad \tau_n=\frac{(bn)^a}{a}.
$$
Let $E=\{n_1<n_2<\cdots\}$ be any infinite set of positive integer horizons. The following equivalences concern implications valid **for every law in this class**, not the sampling needs of any one law.

**Theorem.**

* **Boundedness.** Boundedness of $(\Delta_{n_j})$ implies boundedness of $(\Delta_n)$ for every such law if and only if
  $$
                   n_{j+1}-n_j=O(n_j^{1-a}).                           \tag{1}
  $$
* **Convergence.** Finite convergence of $(\Delta_{n_j})$ implies finite convergence of $(\Delta_n)$ for every such law if and only if
  $$
                   n_{j+1}-n_j=o(n_j^{1-a}).                           \tag{2}
  $$
  In this case the limit must be $C_d$.

When (2) fails there is a strictly positive smooth density on $(0,\infty)$ with $F(t)=\lambda t^d(1+O(\sqrt t))$ for which $\Delta_{n_j}\to C_d$ while the full sequence is bounded but does not converge. When (1) fails a possibly different such density with $F(t)=\lambda t^d(1+O(\sqrt t\log(1/t)))$ gives $\Delta_{n_j}\to C_d$ but $\limsup_n\Delta_n=\infty$. Both can have density extending continuously by zero at zero if $d>1$.

The same equivalences hold for the deficit from fractional offline packing, with all stated limits reduced by $1/2$.

The grid $\tau_n$ increases to infinity with mesh tending to zero. The gaps of $(\tau_{n_j})$ are bounded exactly under (1), and vanish exactly under (2). Indeed bounded transformed gaps imply $n_{j+1}/n_j\to1$, as does (1); with that ratio the mean value theorem gives
$$
            \tau_{n_{j+1}}-\tau_{n_j}\sim
                          b^a n_j^{a-1}(n_{j+1}-n_j).
$$

## 2. Why the sampling conditions suffice

Use [the Gaussian price formula, Theorem A](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/theorem.md). Write
$$
 m(t)=\mathbb E[W1_{\{W\le t\}}],\quad
 y(v)=\inf\{t:m(t)\ge v\},\quad g(v)=1/y(v),\quad Q(v)=\int_0^v y(w)\,dw.
$$
Then $s_n=y(1/n)\sim(bn)^{-\gamma}$ and $A_n=\sqrt{nQ(1/n)-1/n}\sim\sqrt{c s_n}$. For $z\ge1$ put
$$
 x_n(z)=\frac{n m(1/z)-1}{\sqrt{s_n}},\qquad
 \mathcal C_n=\{z\ge1:1/2\le n m(1/z)\le2\}.
$$
For standard normal $Z$, let $\Psi_h(x)=\mathbb E(h Z-|x|)_+$ and $K=\Psi_{\sqrt c}$. Define the positive measure $\nu_n$ by
$$
 \int f(x)\,d\nu_n(x)=\sqrt{s_n}\int_{\mathcal C_n} f(x_n(z))\,dz.
$$
Then Theorem A gives
$$
                    \Delta_n=\frac12+
                       \int\Psi_{A_n/\sqrt{s_n}}\,d\nu_n+o(1).         \tag{3}
$$
The kernels are eventually uniformly positive on each compact interval and bounded by a common Gaussian majorant. The $1/2$ is omitted for the fractional deficit.

Assume (1) and bounded sampled deficits. For any unit interval meeting the allowed range of $x_n$, take $x_*$ in the intersection and set $k_0=n/(1+x_*\sqrt{s_n})$. Since $k_0\asymp n$, (1) gives $k\in E$ within $O(n^{1-a})=O(n\sqrt{s_n})$ of $k_0$. In particular $s_k\asymp s_n$. For prices with $x_n$ in the interval,
$$
       x_k=\frac{(k/n)(1+x_n\sqrt{s_n})-1}{\sqrt{s_k}}                  \tag{4}
$$
lies in a fixed bounded interval, independently of the original unit interval and of $n$. Thus those prices are in $\mathcal C_k$ for large $n$. Their total length times $\sqrt{s_k}$ is bounded by (3) at the sampled horizon and positivity on that fixed interval. This proves a uniform bound on the masses of **all** unit intervals under **all** sufficiently late $\nu_n$. Consequently (3) is bounded, with uniformly negligible tails beyond $|x|>R$ as $R\to\infty$.

Assume now (2) and finite convergence on $E$. For each $n$ choose $k\in E$ with $|k-n|=o(n\sqrt{s_n})$. Then $s_k/s_n\to1$, and on each fixed compact $x_n$-range (4) gives $x_k=x_n+o(1)$ uniformly. Conversely bounded $x_k$ requires bounded $x_n$, and in either case both central restrictions eventually hold. Apply continuous cutoffs on compact intervals in (3); the above mass bounds, weight ratio and uniform convergence of the kernels give $\Delta_k-\Delta_n\to0$ after removing the cutoffs. Thus the full sequence converges. Its limit follows from [the horizon average, Theorem B](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/averages.md).

## 3. Missing a bounded oscillation: exact deconvolution

Here we use the smooth realization in the [critical representation theorem](../knapsack-critical-gaussian-representation-1864/theorem.md). We record the normalization for arbitrary $\lambda$: if $\mu\ge0$ is a locally finite measure on the real line with
$$
                 \sup_{u<v}|\mu((u,v])-\gamma(v-u)|<\infty ,
$$
there exists a smooth positive density with $F(t)=\lambda t^d(1+O(\sqrt t))$ and
$$
                     \Delta_n=\frac12+(K*\mu)(\tau_n)+o(1).            \tag{5}
$$
Indeed in §§2–4 of that proof use $r(v)=(b/v)^a/a$, $v=b(ar)^{-1/a}$. The inverse remains $g(v)=(ar)^2+O(r)$. Its associated first moment is now $m(t)=b t^{d+1}(1+O(\sqrt t))$, giving leading CDF coefficient $b(1+1/d)=\lambda$. The derivative test and smoothing are unchanged; $A_n(bn)^a\to\sqrt c$ as before. The tail has arbitrarily small mass on restricting to sufficiently small sizes, and the same smooth extension completes the law.

We show that for **every** bounded smooth real function $U$ on $\mathbb R$ with all derivatives bounded, the profile
$$
                         C_d+\epsilon U'(\tau_n)+o(1)                   \tag{6}
$$
is attainable for all sufficiently small fixed $\epsilon>0$. All convolutions in this argument are over $\mathbb R$. Write $\phi$ for the centered Gaussian density of variance $c$. Then $K''=\phi-\delta_0$ by its derivative jump at zero. In the Fourier convention $\widehat f(\xi)=\int e^{-ix\xi}f(x)\,dx$,
$$
 \widehat K(\xi)=\frac{1-e^{-c\xi^2/2}}{\xi^2},\qquad
 \widehat R(\xi)=\frac{\xi^2}{e^{c\xi^2/2}-1},
$$
with respective values $c/2$ and $2/c$ at zero. The second function is real, even and Schwartz, by its removable singularity and exponential decay with all derivatives. Hence its inverse transform $R$ is real and Schwartz. The product of transforms yields $K*R=\phi$ by Fourier uniqueness for integrable functions.

Set $f=U'$ and $B=-U''+R*U$. Both $B$ and $B'=-f''+R*f$ are bounded. By integration by parts and Fubini,
$$
           K*B'=-K''*f+(K*R)*f=f-\phi*f+\phi*f=f .                    \tag{7}
$$
This requires no Fourier transform of $U$ or $f$: the kernels are integrable, $f$ and its derivatives are bounded, and the integration by parts uses the one-sided slopes of $K$ with vanishing boundary terms at infinity. Thus $d\mu=(\gamma+\epsilon B')\,dr$ is positive for sufficiently small $\epsilon$, and its discrepancy is bounded by $2\epsilon\|B\|_\infty$. Since $\int K=c/2$, (5) gives (6).

If (2) fails, infinitely many gaps of the sample in the $\tau$ coordinate have length at least some $4\delta>0$. At their midpoints $r_i$ place translates of the same smooth function supported in $(-\delta,\delta)$ with derivative at zero equal to one, and let $U$ be their sum. The supports are separated, so $U$ and all derivatives are bounded. Now $U'(\tau_{n_j})=0$ for every sample. Yet there are integer horizons $k_i$ with $\tau_{k_i}-r_i\to0$ because the full grid mesh vanishes. Thus (6) approaches $C_d+\epsilon$ along these horizons but $C_d$ on $E$. This proves necessity for the convergence assertion even within the critical class.

## 4. Missing unbounded deficits: increasing ramps

If (1) fails, the transformed gaps are unbounded. For this direction we need a larger class than (5), and give the construction directly using only Theorem A. Take a smooth nonnegative $B$ on $\mathbb R$, zero on a left half-line, with
$$
       B(r)+|B'(r)|=O(\log r),\qquad B'(r)\ge-\gamma/2
                             \quad\text{for all large }r.              \tag{8}
$$
Prescribe, on a tail of $r=r(v)=(b/v)^a/a$,
$$
                g(v)=G(r)=(ar)^2+ar B(r).
$$
Since $G'(r)=ar(\gamma+B'(r)+B(r)/r)\ge ar\gamma/2$, this determines a smooth strictly increasing $m$ near zero by $m(1/G(r))=b(ar)^{-1/a}$. Thus
$$
 m(t)=b t^{d+1}(1+O(\sqrt t\log(1/t))),\qquad
 F(t)=\frac{m(t)}t+\int_0^t\frac{m(w)}{w^2}\,dw
      =\lambda t^d(1+O(\sqrt t\log(1/t))).
$$
The first expansion follows by $G(r)=(ar)^2(1+O((\log r)/r))$; the second by integration. At $t=1/G(r)$ the density
$$
                   F'(t)=m'(t)/t=\frac{m(t)}{ar\,t^3G'(r)}
                                      =O(t^{d-1})
$$
is smooth and positive. It can be cut off smoothly above a sufficiently small interval and completed by a smooth integrable positive tail overlapping the cutoff, without changing the asymptotics.

**Operator with logarithmic growth.** For this law we claim
$$
                         \Delta_n=C_d+(K*B')(\tau_n)+o(1).             \tag{9}
$$
To verify the absolute error, put $\tau=\tau_n$, $q=(a\tau)^2$, $A=A_n$ and $e_\tau=(\log\tau)/\tau+\tau^{-2d}$. From $y(v)=(v/b)^\gamma(1+O(v^a\log(1/v)))$ and integration,
$$
         A^2 q=n q Q(1/n)-q/n=c+O(e_\tau).
$$
Here $q/n=O(\tau^{-2d})$ and $e_\tau\log\tau\to0$ for every fixed $d>0$. Theorem A gives
$$
 \Delta_n=\frac12+A\int_0^{1/(2A)}\bar\Phi(w)
           [g((1-Aw)/n)-g((1+Aw)/n)]\,dw+o(1),
$$
where $\bar\Phi$ is the standard normal upper tail. The quadratic part of $G$ contributes $c\gamma/2+o(1)$ by expanding $(1\pm Aw)^{-\gamma}$ to first order with error $O(A^2w^2)$, using $A^3q\to0$ and $\int_0^\infty w\bar\Phi(w)\,dw=1/4$.

For the other terms set $r_\pm=\tau(1\pm Aw)^{-a}$ and separately use $x=|r_\pm-\tau|$, so
$$
 \frac{dx}{dw}=A\sqrt q(1\pm Aw)^{-a-1},\qquad
                     A a r_\pm\,dw=(1\pm Aw)\,dx .
$$
The derivative is bounded above and below by fixed positive constants. The new ranges are from zero to positive constant multiples of $\tau$. On them $|dx/dw-\sqrt c|\lesssim e_\tau+w/\tau$, so
$$
 \left|w-\frac{x}{\sqrt c}\right|\lesssim x e_\tau+x^2/\tau .
$$
Consequently, there
$$
 |(1\pm Aw)\bar\Phi(w)-\bar\Phi(x/\sqrt c)|
       \lesssim (x e_\tau+x^2/\tau+x/\tau)e^{-\kappa x^2}
$$
for some $\kappa>0$, by the normal density and $w\asymp x$. Multiplication by $B(\tau\mp x)=O(\log(2+\tau+x))$ costs $o(1)$ in the integrated error, including the omitted Gaussian tails beyond the new ranges. Hence the remaining contribution is
$$
        \int_0^\infty \bar\Phi(x/\sqrt c)
                         [B(\tau+x)-B(\tau-x)]\,dx+o(1)
          =(K*B')(\tau)+o(1)
$$
by integration by parts. This proves (9).

**Placement of the ramps.** Extract distinct successive chosen gaps $(u_i,u_i+L_i)$ of the sample in $\tau$, not necessarily consecutive, with $L_i\ge i^2$ and $u_i\ge e^i$. Put $r_i=u_i+L_i/2$. Fix a nonnegative smooth function $\eta$ supported inside $(0,1)$ with integral one, and a constant $M>2\|\eta\|_\infty/\gamma$. Starting at all sufficiently large $i$, prescribe
$$
 B'(r)=\sum_i\left[
        i\eta(r-r_i)-\frac1M\eta\left(\frac{r-r_i-1}{Mi}\right)
              \right],\qquad B(r)=\int_{-\infty}^r B'(w)\,dw .          \tag{10}
$$
Each rise of height $i$ is followed by a fall of height $i$ over length $Mi$. The supports lie in $[r_i,r_i+1+Mi]$, eventually at least $i^2/4$ from either end of their own gap. Therefore $B$ is smooth, nonnegative, satisfies (8) since $i\le\log u_i$, and the supports for different $i$ are disjoint.

At every sampled $\tau$ the absolute contribution of pair $i$ to $K*B'$ is at most $C i e^{-\kappa' i^4}$ by Gaussian decay and total absolute integral $2i$. Each fixed pair contributes a vanishing amount as the sample goes to infinity. Summability and (9) give $\Delta_{n_j}\to C_d$. But near each $r_i$ the rise alone contributes at least $i\min_{[-2,2]}K$ when $|\tau-r_i|\le1$, while the entire negative part costs at most $(\gamma/2)\int K$ since the negative density never exceeds $\gamma/2$. Such $\tau_n$ exist for all large $i$. This proves the unbounded limsup and completes the proof.

## 5. Dependencies and limitations

The positive implications use Theorems A and B linked in §2. The bounded oscillation construction uses the smooth realization of the critical representation theorem, with its scaling specified in §3. The unbounded construction uses only Theorem A. No separate convergence criterion is required. All three parts are about the offline deficit of a fixed law; the exponents in the equivalences use $F(t)\sim\lambda t^d$, not an unspecified slowly varying factor.

For context see [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272) on smallest-fit selection, [Arlotto–Xie §9](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) for the offline comparison and [Bingham–Ostaszewski](https://arxiv.org/abs/1901.05996) for quantifier questions in regular variation. Searches through 2026-12-13 included smallest-fit asymptotics, stochastic knapsack, additive errors, regular variation and Tauberian methods; access to some older sources was partial. No priority claim. The Python replay checks finite identities only; the two negative implications require the analytic constructions above.
