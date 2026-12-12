# The circle growth rate is a limit

This independent Laplace-transform lemma strengthens the limsup in
[batch 1287](../gross-smooth-regge-circle-1287/growth.md). It does
not require a positive density, an amplitude classification, or
any assumptions on the reference term away from the test circles.

Let $L:[0,\infty)\to\mathbb C$ be continuous and nonzero, with
$\int_0^\infty e^{Au}|L(u)|\,du<\infty$ for every $A>0$. Set

    H(w) = ∫₀^∞ e^(−wu) L(u) du,     S = sup{u≥0 : L(u)≠0} ∈ (0,∞],
    rₙ = n+1/2,     Mₙ(F) = (1/(2π)) ∫₀^{2π} |F(rₙ e^(iθ))| dθ.

Allow any reference $F_0$ integrable on each circle such that for
every $\epsilon>0$, eventually $M_n(F_0)\le e^{\epsilon r_n}$.

**Theorem.** With $\log 0=-\infty$,

$$
\lim_{n\to\infty}\frac{\log M_n(F_0+H)}{r_n}=S.
$$

Thus there is no exceptional slower subsequence. The
[cyclic application](support.md) also describes a spectator
exception in the value of $S$ itself.

## A support test

The integral defines an entire function by local domination.
For $B=\max(1,\int_0^\infty |L|)$, suppose for a real $\sigma<S$
we had

    |H(−X+it)| ≤ B exp(σX)   for every X≥0 and real t.           (1)

Choose $\max(0,\sigma)<\alpha<S$. By continuity, on some compact
interval in $(\alpha,\infty)$ a fixed phase rotation of $L$ has
real part at least $c>0$. Choose a nonnegative, nonzero smooth
test $\psi$ supported inside that interval. With Fourier kernel
$e^{-itu}$, inversion of $\psi$ gives

    c e^(αX) ∫ψ ≤ |∫₀^∞ e^(Xu) L(u)ψ(u) du|
                ≤ B e^(σX) ∫ℝ |ψ̂(−t)| dt/(2π).

Indeed $e^{Xu}L(u)$ extended by zero to negative $u$ is integrable
for each fixed $X$, with transform $H(-X+it)$, and the transform
of the test is integrable by repeated integration by parts. This
contradicts $\alpha>\sigma$.

## A hypothetical slow subsequence

For finite $S$, $|H(w)|\le B e^{S|w|}$ gives the upper bound.
If the lower limit were less than $S$ (including $S=\infty$),
choose a **finite positive** $\tau<S$ strictly above that lower
limit. Along an unbounded subsequence $r=r_n$ we then have
$M_n(F_0+H)\le e^{\tau r}$, hence eventually
$M_n(H)\le2e^{\tau r}$. For every fixed $0<\rho<1$, the
Cauchy formula on this circle gives

    |H(w)| ≤ Cρ exp(τr)  for |w|≤ρr,       Cρ=2/(1−ρ).          (2)

Write $w=-X+it$. The following barriers use the subharmonic
maximum principle for log moduli; zeros cause no difficulty.

## Unbounded support

Take $R=r/2$ and the left half-disk of radius $R$. The harmonic
function

    v(X,t)=2X/R+(t²−X²)/R²

is nonnegative on the diameter $X=0$ and is at least one on
the semicircle, where it equals $1+2(X/R)(1-X/R)$. On the
diameter $|H|\le B$. By (2) on the semicircle, and hence by
comparison throughout,

    log |H(w)/B| ≤ (τr+log 4) v(X,t).

At each fixed $X\ge0,t\in\mathbb R$, let $r$ tend to infinity
along the subsequence. This gives (1) with $\sigma=4\tau$,
impossible when $S=\infty$.

## Bounded support

Choose $\tau/S<\lambda<\rho<1$ and $c>0$ with
$\lambda^2+c^2<\rho^2$. Put $G(w)=e^{Sw}H(w)$, so $|G|\le B$
for $X\ge0$ by support. In the rectangle
$0\le X\le\lambda r$, $|t|\le cr$, (2) on the edge $X=\lambda r$
gives $|G|\le B e^{-\delta r}$ for all sufficiently large $r$ in the
subsequence, with $\delta=(S\lambda-\tau)/2>0$. The harmonic function

    v(X,t)=sinh(πX/(2cr)) cos(πt/(2cr)) / sinh(πλ/(2c))

vanishes on the other three edges and lies between zero and one
on this edge. Thus throughout the rectangle

    log |G(w)/B| ≤ −δr v(X,t).

For each fixed $X\ge0,t\in\mathbb R$, passing to the limit gives
$|G(w)|\le B e^{-\eta X}$ with
$\eta=\delta\pi/(2c\sinh(\pi\lambda/(2c)))>0$. This is (1)
with $\sigma=S-\eta$, again impossible. This proves the theorem.

Run `python3 verify.py` (SymPy) to check the barrier identities,
limits, and the algebra in the application.
