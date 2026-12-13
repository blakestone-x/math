# Rounding and the Gaussian price width for smallest-first packing

**Abstract.** For iid positive sizes with any CDF regularly varying at zero with positive index, we compute the expected deficit of offline smallest-first packing from its deterministic upper bound with additive $o(1)$ error. A Gaussian average measures widths of the inverse truncated first moment. Rounding contributes $1/2$ even for atomic laws. The width can be unbounded, but its average over horizons always converges to an explicit constant. Separate companions prove the averaging assertion and give smooth and atomic examples with critical oscillations and sharp power-law spikes.

## 1. The additive formula

Take capacity one and $n$ iid positive sizes $W_i$, with unit reward per packed offer. Absence may be represented by $+\infty$; it always contributes zero. Let $P_n$ be the offline maximum count and $P_{f,n}$ the optimal fractional count, where dividing an offer divides its cost and reward in the same proportion. Let $H_n$ be the maximum expected count subject only to an expected size constraint of one, i.e. the supremum of $n\mathbb E b(W)$ with selection probability $0\le b(w)\le1$ and $n\mathbb E[W b(W)]\le1$; absent offers are never selected. Write
$$
                          \Delta_n=H_n-\mathbb E P_n .
$$
The law is fixed as $n$ varies. Suppose $F(t)=\Pr(W\le t)$ is positive for every $t>0$ and
$$
              \frac{F(tx)}{F(t)}\longrightarrow x^d
              \qquad(t\downarrow0,\ x>0),\qquad d>0.                   \tag{1}
$$
No density, smoothness, atomlessness, or upper-tail moment is assumed.

Define
$$
 m(t)=\mathbb E[W1_{\{W\le t\}}],\quad q(t)=\mathbb E[W^2 1_{\{W\le t\}}],
 \quad y(v)=\inf\{t:m(t)\ge v\},\quad g(v)=1/y(v),\quad
 Q(v)=\int_0^v y(w)\,dw
$$
for $0<v\le m(1)$. The inverse convention includes the whole price interval of a flat part of $m$ at its attained rank. For large $n$ put
$$
 s_n=y(1/n),\quad A_n=\sqrt{nQ(1/n)-1/n},\quad
 \gamma=\frac1{d+1},\qquad c=\frac{d+1}{d+2}.                           \tag{2}
$$
The expected-budget optimum takes all sizes below $s_n$ and a fraction of those equal to $s_n$ to use the full expected capacity. The fraction at an atom is
$(1/n-m(s_n-))/(m(s_n)-m(s_n-))$. Thus $Q(1/n)$ is the second moment of a size selected by independent randomized threshold splitting (zero upon rejection); it is **not** the second moment obtained by multiplying the tied size by the split fraction. We have
$$
            H_n=n\int_0^{1/n} g(v)\,dv ,
$$
which reduces to $nF(s_n)$ when there is no atom at the boundary. Indeed $y$ pushes forward Lebesgue measure on $(0,m(1)]$ to $t\,dF(t)$ restricted to $(0,1]$, since $y(v)\le t$ iff $v\le m(t)$. This also gives $Q(m(t))=q(t)$ for $t\le1$.

Write $\bar\Phi$ for the standard normal upper tail, $Z$ for a standard normal, and
$$
                  \Psi_a(x)=\mathbb E(aZ-|x|)_+ \qquad(a>0).
$$

**Theorem A.** Under (1), the fractional part of $P_{f,n}$ converges in distribution to the uniform law on $[0,1]$, and
$$
 \boxed{\displaystyle
 \Delta_n=\frac12+A_n\int_0^{1/(2 A_n)}
       \bar\Phi(r)
       \left[g\left(\frac{1-A_n r}{n}\right)
              -g\left(\frac{1+A_n r}{n}\right)\right]dr+o(1).}         \tag{3}
$$
Equivalently, with $\mu_n(z)=n m(1/z)$,
$$
 \Delta_n=\frac12+\int_{\mathcal C_n}\Psi_{A_n}(\mu_n(z)-1)\,dz+o(1),
 \qquad
 \mathcal C_n=\{z\ge1:\tfrac12\le\mu_n(z)\le2\}.                         \tag{4}
$$
For $H_n-\mathbb E P_{f,n}$ omit $1/2$ in both formulas. The restriction on the price integral matters: extending a positive fixed-variance Gaussian kernel all the way to infinite price would not be legitimate. The errors in (3)–(4) are **absolute**, with no convergence rate required in (1). In particular (2) uses the exact $A_n$, not merely its first-order equivalent.

## 2. Basic scales and exact identities

For $j=1,2$, integration of the CDF gives
$$
 \mathbb E[W^j1_{\{W\le t\}}]
  = t^j\left(F(t)-j\int_0^1 r^{j-1}F(rt)\,dr\right)
  \sim \frac d{d+j}t^j F(t).                                          \tag{5}
$$
Apply dominated convergence by (1). Both moments and $F$ have the same equivalent at left limits as at the point: squeeze from below by the value at $(1-\epsilon)t$ and then take $\epsilon\downarrow0$. It follows that
$$
 n m(s_n)\to1,\quad
 n F(s_n)\sim\frac{d+1}{d s_n},\quad
 nQ(1/n)\sim c s_n,\quad 1/n=o(s_n),\qquad A_n^2\sim c s_n .             \tag{6}
$$
In particular $s_n\to0$ and $A_n>0$ eventually. For $Q$ use the two one-sided values of $q$ at $s_n$. The inverse has
$$
             y(vx)/y(v)\longrightarrow x^\gamma\quad(v\downarrow0).
$$
Indeed $m(y(v))/v\to1$ by the same squeeze, so compare $m((x^\gamma\pm\epsilon)y(v))$ with $vx$ for small fixed $\epsilon$. All of these ratio limits for $F,m,q,y$ are uniform on compact subintervals of $0<x<\infty$, by monotonicity in $x$, continuity of the limits and a finite grid.

For price $z>0$ let
$$
                 S_n(z)=\sum_i W_i1_{\{W_i\le1/z\}} .
$$
Fractional packing in increasing size order gives
$$
 \begin{split}
 P_{f,n}&=\int_0^\infty\min(1,S_n(z))\,dz
          =\min_{z\ge0}\left\{z+\sum_i(1-zW_i)_+\right\},\\
 H_n&=\int_0^\infty\min(1,\mu_n(z))\,dz .
 \end{split}                                                          \tag{7}
$$
In the minimum count only present offers. For each item the integral of its size up to price $1/W_i$ is one. At any price the mass from a feasible packing is at most both one and the available mass; sorting and taking the last item fractionally achieves equality simultaneously. The minimum is the corresponding dual: the displayed objective bounds any fractional packing, with equality at the reciprocal marginal size, or at zero when everything fits. The same price integral argument on the expected size measure proves the fluid identity and optimality of the split threshold. The integrals are finite, bounded by $n$ before taking expectations. Sorting also gives $P_n=\lfloor P_{f,n}\rfloor$.

## 3. Rounding without a density

We prove the fractional-part assertion in Theorem A. Write $s=s_n$. Fix a positive number $L$, and remove a deterministic block of $b_n=\lfloor L/F(s)\rfloor=o(n)$ observations. Write $P_{f,n}^{-}$ for the fractional optimum on the remaining observations with the original capacity one. In both problems a minimizing price in (7), multiplied by $s$, tends to one in probability. Indeed for fixed $0<\epsilon<1/2$ the expected total size through $(1\pm\epsilon)s$ tends to $(1\pm\epsilon)^{d+1}$, even after removing the block. The variances are $O(s)$ by (5)–(6), so these thresholds bracket the marginal size with probability tending to one. This argument allows ties.

The change in the minimum in (7) is squeezed between the removed block's dual surplus evaluated at the two optimizing prices. In either evaluation that surplus differs by $o_{\Pr}(1)$ from
$$
                  U_n=\sum_{i\text{ in block}}(1-W_i/s)_+ .
$$
In fact with probability tending to one only sizes at most $2s$ matter, their number in the block is tight by (1), and each surplus changes by at most twice the change in scaled price. Consequently
$$
                   P_{f,n}=P_{f,n}^{-}+U_n+o_{\Pr}(1).                  \tag{8}
$$

For every nonzero integer $h$, independence and (1) yield
$$
 \mathbb E e^{2\pi i h U_n}\ \longrightarrow\
 \exp\left\{L\int_0^1(e^{2\pi i h(1-x)}-1)\,d(x^d)\right\}.
$$
Indeed the conditional CDF of $W/s$ given $W\le s$ tends to $x^d$ on $[0,1]$ and $b_nF(s)\to L$. The real part of the integral is strictly negative. The two main terms in (8) are independent; the error changes the expectation of the bounded complex exponential by $o(1)$. Hence the limsup of $|\mathbb E e^{2\pi i h P_{f,n}}|$ is at most $e^{-c_h L}$ with $c_h>0$ independent of $L$. Letting $L\to\infty$ proves convergence to uniform on the circle by approximation with trigonometric polynomials. Since uniform measure has no mass at the cut point, the fractional parts converge also on $[0,1]$, and
$$
                          \mathbb E(P_{f,n}-P_n)\to\tfrac12.            \tag{9}
$$

## 4. The Gaussian deficit, with integrated absolute error

Set $\mu=\mu_n(z)$ and $S=S_n(z)$. By (7) the fractional deficit is the integral of
$$
 D(z)=\min(1,\mu)-\mathbb E\min(1,S)
   =\begin{cases}
        \mathbb E(S-1)_+,&\mu\le1,\\
        \mathbb E(1-S)_+,&\mu\ge1 .
     \end{cases}                                                       \tag{10}
$$

**Tails.** For $0<z<1$ the integral is $o(1)$ by bounded convergence: the sum through size one alone tends to infinity in probability. Elsewhere each summand is in $[0,1/z]$ with sum of raw second moments at most $\mu/z$. For $\mu\ge2$, the lower-tail exponential estimate gives
$$
                  D(z)\le\Pr(S\le1)\le e^{-z\mu/8}.
$$
Indeed $e^{-x}\le1-x+x^2/2$ for $x\ge0$ gives the exponent $-z(\mu-1)^2/(2\mu)$ by exponential Markov. This is integrably dominated on $z\ge1$ and tends to zero for every fixed price. For $\mu\le1/2$, use $e^x\le1+x+x^2$ for $|x|\le1/2$ on the centered summands at parameter $z/2$. The probability of $S\ge1$ is at most $e^{-z/8}$, and Cauchy–Schwarz gives $D(z)\le\sqrt{\mu/z}\,e^{-z/16}$. Again the integral over this region tends to zero since each fixed price eventually leaves it.

**Central approximation.** On $\mathcal C_n$, $1/z\asymp s$ by (5)–(6) and monotonicity. In particular $\sigma_z^2=\operatorname{Var} S=nq(1/z)-\mu^2/n\asymp s$. We use the elementary bound for independent centered $X_i$ of total variance $\sigma^2>0$ and any 1-Lipschitz function $G$:
$$
 \left|\mathbb E G\Big(\sum_i X_i\Big)-\mathbb E G(\sigma Z)\right|
                          \lesssim \sigma^{-2}\sum_i\mathbb E|X_i|^3.   \tag{11}
$$
For completeness normalize $\sigma=1$, set $h=G-\mathbb E G(Z)$ and solve $f'-xf=h$ by the Gaussian integrating factor. For $x\ge0$ the solution is
$f(x)=-\int_0^\infty h(x+t)e^{-xt-t^2/2}\,dt$, with the reflected formula at negative $x$; these agree at zero by centering. For $x\ge1$ separate $h(x)$ and use $|h(x)|\le1+x$ and
$1-x\int_0^\infty e^{-xt-t^2/2}dt=\int_0^\infty te^{-xt-t^2/2}dt\le x^{-2}$.
This bounds $f$ and $xf'$ absolutely by constants; the negative half follows by reflection and the compact interval directly. Thus $f'$ is Lipschitz by the equation. With $S_*=\sum_i X_i$, Taylor expansion at $S_*-X_i$ and independence give
$\mathbb E X_i f(S_*)=\mathbb E X_i^2\,\mathbb E f'(S_*-X_i)+O(\mathbb E|X_i|^3)$. Replacing $S_*-X_i$ by $S_*$ costs the same order by Hölder. Sum, use the equation and rescale to obtain (11).

Here each centered summand has absolute value at most $1/z$, so the bound in (11) is $O(s)$. By symmetry of the normal, (10) becomes
$$
                  D(z)=\Psi_{\sigma_z}(\mu-1)+O(s).
$$
Since $Q$ has slope $y$ almost everywhere, between $1/n$ and $m(1/z)$ that slope is at most $\max(s,1/z)$. Therefore
$$
             |\sigma_z^2-A_n^2|\lesssim s|\mu-1| .
$$
The derivative of $\Psi_a(x)$ in $a$ is the standard normal density at $|x|/a$. Thus the cost of replacing $\sigma_z$ by $A_n$ is bounded by
$$
                 C\sqrt s\,|\mu-1|\,e^{-c'(\mu-1)^2/s}\lesssim s .
$$

**Why the integrated error vanishes.** A pointwise $O(s)$ bound on a region of length $O(1/s)$ alone would not suffice. On $|\mu-1|\le\epsilon$ for fixed $0<\epsilon<1/4$, the price length is bounded above by
$$
             g((1-\epsilon)/n)-g((1+2\epsilon)/n)
$$
by the inverse convention. Its product with $s$ has limsup at most $(1-\epsilon)^{-\gamma}-(1+2\epsilon)^{-\gamma}=O(\epsilon)$. Outside that band but inside $\mathcal C_n$, both $D(z)$ and the Gaussian term are $O_\epsilon(e^{-c_\epsilon/s})$, by the same bounded-summand exponential inequalities (use a parameter of order $\epsilon z$ with a small constant), Cauchy–Schwarz and the Gaussian tail. Sending $\epsilon\downarrow0$ proves (4) by (9)–(10).

Finally,
$$
              \Psi_{A_n}(x)=\int_{|x|}^\infty \bar\Phi(t/A_n)\,dt .
$$
The contribution of $t\ge1/2$ after integration over $\mathcal C_n$ is $o(1)$ since its length is $O(1/s)$ and $A_n^2\asymp s$. At $0<t<1/2$, the price set $1-t\le\mu<1+t$ has length $g((1-t)/n)-g((1+t)/n)$. Using a strict or non-strict upper test inside the integral in $t$ makes no difference by Tonelli, including when $m$ has flat parts. Substitute $t=A_n r$ to get (3).

## 5. Context, dependencies and diagnostics

* [Bruss–Robertson (1991)](https://doi.org/10.2307/1427625), [Steele](https://arxiv.org/abs/1510.00843), [Bruss's survey](https://arxiv.org/abs/2007.05358) and [Rogers](https://doi.org/10.1017/jpr.2022.122) give context for the smallest-first upper bound and its linear-program interpretation. For earlier weak convergence and moment comparisons see [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272). [Gnedin, §9 (25)](https://arxiv.org/pdf/2007.07850#page=11) already gives the fixed-sample uniform-size constant $2/3$.
* The [earlier smooth-law expansion, Theorem B](https://github.com/blakestone-x/math/blob/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774/theorem.md) uses a local density hypothesis for variable load. Here the capacity and law are fixed, there is no density hypothesis, and even pointwise convergence of the deficit can fail. The benchmark is the **offline** question in [Arlotto–Xie, §9 following (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21), not online regret. We do not assign a meaning to “most” laws.
* The arguments above are self-contained. Neither [the averaging result](averages.md) nor [the remainder threshold and phase examples](examples.md) is an input to Theorem A; each uses that theorem independently. A search through 2026-12-13 covered smallest-fit asymptotics, order-statistic sums, regular variation, fractional residuals and stochastic knapsack; access to some older work was limited. No claim of priority.
* Run `python3 -IB verify.py` and compare to `replay.txt` for finite diagnostics. No numerical agreement is used to infer an asymptotic assertion.

