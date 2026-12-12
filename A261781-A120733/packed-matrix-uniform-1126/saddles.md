# Explicit saddle factors at both ends of the dimension range

For $d\ge1$ define
$$
H(d)=\sqrt{2\pi d}\,d^d e^{-d}/d!.
$$
This tends to one by Stirling's formula. The two laws used below are the positive Poisson and the positive negative-binomial, meaning conditioning the underlying distribution to be nonzero.

## Formulas

For $1\le m<n$, use $x=n/m$. Let $G(z)$ be either $e^z-1$ (Poisson), or $(1-z)^{-k}-1$ for $1\le k\le m$ (negative binomial). At the unique saddle $z>0$ inside the radius of convergence, the mean $zG'(z)/G(z)$ is $x$. More explicitly, writing $y$ for the mean before conditioning and $a$ for the original probability of zero,
$$
\begin{array}{c|ccc}
& z & a & V\ \text{(conditional variance)}\\ \hline
\text{Poisson}&y&e^{-y}&x-x^2 a\\
\text{negative binomial}& y/(k+y)&(1+y/k)^{-k}&x(1+y/k)-x^2a
\end{array}
\qquad x=\frac{y}{1-a}.
$$
The displayed formulas follow from the first two moments of the original distribution. The derivative of the mean with respect to $\log z$ is the positive variance; the endpoint means are $1$ and $\infty$. In the Poisson case $y=\rho_m$ of the [main theorem](theorem.md).

Uniformly over the indicated parameters as $n\to\infty$,
$$
[z^n]G(z)^m \sim
\frac{G(z_*)^m z_*^{-n}}{\sqrt{2\pi m V}}\ H(n-m)
\begin{cases}
1&\text{Poisson},\\
H(km)&\text{negative binomial},
\end{cases} \tag{S}
$$
where $z_*$ denotes the saddle just specified. With $m=n$ take the coefficient exactly, $1$ or $k^n$, respectively. Multiply the Poisson coefficient by $n!/m^n$ for $p_m(n)$; the negative-binomial coefficient is already $B(n;k,m)$.

## Proof

Let $X$ have probability generating function $G(z_*w)/G(z_*)$, and let $S$ be the sum of $m$ independent copies. The coefficient equals $G(z_*)^m z_*^{-n}\Pr(S=n)$. It suffices to establish the claimed mean-point mass on every subsequence, passing to further subsequences where the endpoint parameters have limits. Write $\sigma=\sqrt V$ and $\phi(\theta)=\mathbb E e^{i\theta X}$.

### Both $m$ and $n-m$ diverge

In this range both correction factors tend to one. Fourier inversion at the mean is Gaussian:
$$
\sqrt{mV}\Pr(S=n)=\frac1{2\pi}\int_{-\pi\sqrt{mV}}^{\pi\sqrt{mV}}
\left(\phi(u/\sqrt{mV})e^{-ixu/\sqrt{mV}}\right)^m\,du
\longrightarrow \frac1{\sqrt{2\pi}}.
$$
Here are the required bounds, including when $x$ or $k$ varies.

1. As $x\downarrow1$, $y\to0$ uniformly since $a\ge e^{-y}$ and $x\ge y/(1-e^{-y})$. The consecutive probability ratios at $j\ge1$ are $y/(j+1)$ or $(k+j)y/((k+y)(j+1))$, each at most $y$. Thus $\Pr(X=2)\asymp y$, the mass at 1 tends to one, and each fixed positive moment of $X-1$ is $\Pr(X=2)+O(y^2)$. Consequently $V\sim x-1$ and the third absolute centered moment is $O(V)$. In particular $mV\sim n-m\to\infty$. The two atoms $1,2$ imply $|\phi(\theta)|\le\exp(-c V\theta^2)$ for $|\theta|\le\pi$ via $1-|\phi|^2=\mathbb E(1-\cos(\theta(X-X')))$ with $X'$ an independent copy. The third-moment Taylor remainder at each fixed $u$ is negligible after multiplication by $m$, and the Gaussian bound dominates.
2. For $x$ in compact subintervals of $(1,\infty)$ the same proof applies with bounded moments, $V$ bounded above and away from zero and both atoms bounded below. Indeed $x-1\le y\le x$ by $a\le1/(1+y)$; along any subsequence one may take $k$ fixed or tending to infinity, the latter tending to the Poisson family. The moment bounds also follow from the factorial moments $y^j\prod_{\ell=0}^{j-1}(1+\ell/k)$ before conditioning (omit the product for Poisson).
3. If $x\to\infty$, then $y\to\infty$. Put $w=1+y/k$ in the negative-binomial case and $w=1$ in the Poisson case. The original variance is $yw$ and $a=O(y^{-2})$ except at $k=1$, where $a=1/(1+y)$ and $w=1+y$. Thus $V\sim yw$. For the original variable the fourth centered moment is $3(yw)^2+yw(1+6(w-1)+6(w-1)^2)$, by differentiating its log moment generating function. This is $O((yw)^2)$, and conditioning then recentering preserves this bound (use Jensen for the change of center). Thus the standardized third absolute moment is bounded. Taylor expansion yields pointwise Gaussian convergence and $|\phi(\theta)|\le\exp(-c V\theta^2)$ on $|\theta|\le\eta/\sigma$ for a fixed small $\eta>0$.

   On the remaining arc the unconditioned characteristic function has modulus
   $$
   (1+2(y/k)w(1-\cos\theta))^{-k/2}
   \le (1+c\,yw\theta^2)^{-1/2}
   $$
   or the Poisson limit $\exp(-y(1-\cos\theta))$ satisfying the same bound. Removing the atom at zero changes the characteristic function by at most $2a$. Consequently the outer-arc modulus stays below a fixed $\beta<1$ for large $y$, and $\int_{-\pi}^{\pi}|\phi|^2=O(1/\sigma)$ by integrating the squared bound and using $a^2=O(1/\sigma)$. The scaled tail is $O(\sqrt m\,\beta^{m-2})$. This is necessary when $n/m$ grows arbitrarily fast.

### Bounded positive deficit $d=n-m$

Take $d$ fixed. By case 1, $mV\to d$, $m\Pr(X=2)\to d$, and $m\Pr(X\ge3)\to0$. Thus $S-m$ converges to a Poisson variable of mean $d$ by the binomial limit, with point mass at $d$ tending to $e^{-d}d^d/d!=H(d)/\sqrt{2\pi d}$. This explains the first correction.

### Fixed $m$

For Poisson, $y\sim x$ and $x-y=xe^{-y}$ is exponentially small. Without conditioning, the sum is Poisson of mean $my=n+o(1)$, whose mass at $n$ is asymptotic to $1/\sqrt{2\pi n}$. Conditioning all variables positive changes this by at most $m e^{-y}=o(n^{-1/2})$ and $mV\sim n$.

For negative binomial, take $1\le k\le m$ fixed and put $K=km$. By binomial expansion of $G^m$ the coefficient is asymptotic to $n^{K-1}/(K-1)!$ (all lower pole orders contribute less). Meanwhile $1-z_*\sim K/n$, $z_*^{-n}\to e^K$, $G(z_*)^m\sim(n/K)^K$, and $mV\sim n^2/K$. Substitution into (S) gives the same equivalent, precisely because of $H(K)$. The subsequence cases exhaust every possibility.

