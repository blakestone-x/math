# One five-point pole reconstructs the cyclic form factor

We use the [literal cyclic model and gauge of batch 1277](../gross-smooth-maximal-partial-1277/theorem.md),
not an all-diagonals product. Thus
$P_N=\exp(\sum_{k=1}^N g(u_{k,k+2}))$ with cyclic indices.
Here $g$ is real on $[0,1]$, with $g(0)=g(1)=0$. We treat the
planar exponents as independent. These are results for that
integral, not assertions of physical realizability or unitarity.

**Theorem.** For $g\in C^2$, the positive-integer samples of the
level-one five-point partial pole below determine $g$ uniquely,
without flatness or maximal-cut assumptions. Finite prefixes give
reconstructions converging in $C^1$ for exact data. But no fixed
prefix suffices, even for smooth flat odd deformations.
Separately, the six-to-five boundary identity in
[1277](../gross-smooth-maximal-partial-1277/boundary.md)
forces $g=0$ for continuous $g$ even with just one fixed $q>0$.

## 1. A nonlinear inverse by reflection

Set $d(y)=y(1-y)$. With planar exponents
$X_{13}=-s$, $X_{14}=p$, $X_{24}=X_{35}=1$, $X_{25}=2$,
the integrand after measure cancellation is
$x^{-s-1}y^{p-1}P_5(x,y)$ on the unit square, with

    log P₅ = g(x)+g(y)+g((1−x)/(1−xy))+g((1−y)/(1−xy))+g(1−xy).

For positive integer $p$, write $R(p)=\lim_{s\to1}(1-s)A_5(s,p)$
by continuation from $\Re s<0$ (minus the usual complex residue).
The part $x\ge1/2$ is entire in $s$ by boundedness. For
$x\le1/2$ the denominators stay away from zero, giving a uniform
Taylor remainder $O(x^2)$, hence a remainder integral holomorphic
for $\Re s<2$. Thus $R(p)$ extracts the linear coefficient.
The last three arguments have $x$ derivatives $y-1,d(y),-y$ at
zero. Consequently, with $c=g'(0)-g'(1)$,

    E(y) = exp(g(y)+g(1−y)),
    R(p) = ∫₀¹ y^(p−1) h(y) dy,
    h(y) = E(y) [c + d(y)g′(1−y)].                              (1)

Here $h\in C^1$, $h(0)=h(1)=c$. The moments determine $h$ by
polynomial density: the difference between any two candidate
densities integrates to zero against itself. Reflection cancels
the unknown constant since $E$ and $d$ are symmetric. In fact

    E′(y) = [h(1−y)−h(y)]/d(y),      E(0)=1,
    g′(y) = [h(1−y)/E(y)−c]/d(y),    g(0)=0.                    (2)

Two integrations therefore recover $g$. Each divided numerator
vanishes at both ends, and $E$ is strictly positive.

For example, let $g(y)=\log(1+B d(y))+A d(y)(1-2y)$ with real
$B>-4$ and $A$ arbitrary. Then $E=(1+B d)^2$ and $c=2B$.
The density $h$ is a polynomial of degree at most eight, so
here nine samples suffice by inversion of the Gram matrix of
$1,y,\ldots,y^8$ in $L^2[0,1]$.

## 2. Explicit recovery from growing prefixes

Use the classical Bernstein–Durrmeyer operator (for background,
[Abel et al., 2026](https://doi.org/10.1007/s11785-026-01929-1)).
We give the needed convergence argument. Write
$b_{n,k}(y)=\binom nk y^k(1-y)^{n-k}$. The first $n+1$ samples give

    H(n,k) = (n+1)∫₀¹ b_{n,k}(t) h(t) dt
           = (n+1) binom(n,k) Σ_{j=0}^{n−k} (−1)^j binom(n−k,j) R(k+j+1),
    Dₙ(y)  = Σ_{k=0}^n b_{n,k}(y) H(n,k).

Then $D_n\to h$ in $C^1$. Indeed $D_n(y)$ averages $h(T)$ for
$K\sim\mathrm{Bin}(n,y)$ and $T\mid K\sim\mathrm{Beta}(K+1,n-K+1)$.
Differentiating and using
$b'_{n+1,k+1}=(n+1)(b_{n,k}-b_{n,k+1})$ in integration by parts gives

    Dₙ′(y) = n Σ_{k=0}^{n−1} b_{n−1,k}(y) ∫₀¹ b_{n+1,k+1}(t) h′(t) dt.

This is $n/(n+2)$ times the average of $h'(T)$, now with
$K\sim\mathrm{Bin}(n-1,y)$ and $T\mid K\sim\mathrm{Beta}(K+2,n-K+1)$.
In both cases $\mathbb E[(T-y)^2]=O(1/n)$ uniformly in $y$:
the conditional variance is at most $1/(4(n+3))$, the
conditional means are $(K+1)/(n+2)$ and $(K+2)/(n+3)$ respectively,
and $\mathrm{Var}(K)\le n/4$. Uniform continuity gives the claim.

Set $h_n(y)=D_n(y)-y(D_n(1)-D_n(0))$, so its two endpoint values
agree and $h_n\to h$ in $C^1$. Use (2) with $h_n,c_n=h_n(0)$
in place of $h,c$ to construct $E_n$ then $g_n$. Indeed
$\|F/d\|_\infty\le 2\|F'\|_\infty$ for $C^1$ functions vanishing
at both endpoints, by the nearer endpoint. Thus $E_n\to E$ in
$C^1$, $E_n(1)=1$ by antisymmetry of its derivative, and eventually
$\min E_n>0$. The second numerator in (2) then vanishes at both
ends as well and converges in $C^1$, giving $g_n\to g$ in $C^1$
by the same estimate. One can return zero for prefixes where
$E_n$ is not positive. This asserts neither that every approximant
fits the model exactly nor stability for noisy samples.

## 3. Arbitrarily late first detection

Choose any positive odd integer $m$. Let $\phi$ be a nonnegative,
nonzero, smooth symmetric bump supported inside $(0,1)$ and take
$g=\phi^{(m)}$. It is flat and antisymmetric about $1/2$, so
$E=1$, $c=0$, $g'(1-y)=g'(y)$. Then

    R(p) = ∫₀¹ y^p(1−y) φ^(m+1)(y) dy.

Integrating by parts $m+1$ times gives zero for $1\le p<m$
and $R(m)=-(m+1)!\int_0^1\phi(y)\,dy<0$. In particular the
zero deformation cannot be recognized from any fixed finite
set of positive-integer samples. The same calculation works
for the polynomial surrogate $\phi=d^{m+1}$, whose endpoint
derivatives vanish through order $m$ (not to all orders).

## 4. One fixed exponent suffices for the boundary test

Here assume only continuity. Use $A_6$ of the linked boundary
note: integrate $x^{-s-1} y^{p-1} z^{q-1} P_6(x,y,z)$ on the unit
cube. Fix **one** real $q>0$ and assume for all positive integers $p$

    lim_{s↑0} (−s) A₆(s,p,q) = ∫₀¹∫₀¹ y^(p−1) z^(q−1) P₅(y,z) dy dz.

This is an extra normalized identity, not inferred from general
factorization. As in 1277, $(-s)x^{-s-1}dx$ concentrates at zero,
the form factors are bounded, and the short-chord face obeys
$P_5(y,z)=P_6(0,y,z)\exp(g(y)+g(1-yz))$. Hence all polynomial
moments in $y$ of the following function vanish:

    ∫₀¹ z^(q−1) P₆(0,y,z) [exp(g(y)+g(1−yz))−1] dz.

It is bounded and continuous on the open interval by dominated
convergence; polynomial density makes it zero there. If
$M=\max|g|>0$, choose an interior $y$ attaining this maximum in
absolute value. The bracket has the weak sign of $g(y)$ throughout
and strictly that sign near $z=0$ since $g(1)=0$. The weight is
positive, a contradiction.

Run `python3 verify.py` (SymPy) for exact tests of (1)–(2), the
finite moment transform, differentiation and delayed examples.
The convergence and boundary arguments are analytic.

## 5. Uniform measurement errors can hide a unit derivative

Take the same symmetric bump supported in [1/4,3/4] and divide
each odd-order derivative deformation in §3 by its nonzero derivative
supremum, so the resulting g_m satisfies ||g_m'||_∞=1.
The first m−1 samples vanish. For every integer p≥m, E=1 and
the support and derivative bound give
|R(p)| ≤ ∫₀^(3/4) y^p dy = (3/4)^(p+1)/(p+1).
Thus the inverse into C¹ is discontinuous at zero even when noise
is measured uniformly over *all* positive-integer samples. The
exact-data convergence in §2 does not imply noisy stability.
