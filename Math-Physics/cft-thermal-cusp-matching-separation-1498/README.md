# A finite thermal separation from the self-dual circle near c = 1

**Result.** Exact thermal S forces a displacement cost of at least
$a/100$ from the radius-one reference below, for $0<a=(c-1)/24\le 10^{-4}$.
The cost charges *squared*, capped dimension shifts and also counts
unmatched terms. A full matching has weighted root mean square
displacement greater than $\sqrt a/91$, however the copies are paired.
There is no differentiability, spectral-gap, spin or asymptotic growth
hypothesis beyond thermal convergence. This is a necessary condition
on thermal spectra, not a gap theorem or an existence claim about CFTs.

The ingredient is a finite contour identity: a first-order shell series
with one forbidden residue cannot carry a nonzero constant term without
a quantitative S defect. The contours stay between heights $1/4$ and
$2$. In particular there is no exchange of a deformation limit with a
high-temperature limit.

## 1. Thermal model, reference and cost

Write $E_d(z)=\exp(2\pi i d z)$ in the upper half-plane and set

    V(z) = (1 − E_1(z))²,     P(z) = ∫ E_D(z) dμ(D),
    H(z) = E_{−2a}(z) [V(z) + P(z)].

Here μ is a nonnegative measure on positive dimensions, with $P(iy)$
finite for each $y>0$. Assume exactly

    H(iy) = y⁻¹ H(i/y)      for every y>0.                     (1)

In the ordinary single-vacuum, long nonvacuum character model at $c>1$,
$H(iy)=|\eta(iy)|^2 Z(iy,-iy)=\widehat Z(iy,-iy)/\sqrt y$. Thus the
common descendant factor is stripped off, the two vacuum null factors
remain in V, and the central shift is $\exp(4\pi a y)$. Count both
members of every nonzero-spin parity pair, each with its multiplicity.
See [Benjamin, Langhoff, Li and Thaler, (4)–(12)](https://arxiv.org/html/2611.07011v1).
Extra chiral null subtractions are **not** assumed to fit this positive
measure model; the theorem applies if the displayed form actually holds.
It uses only (1), not the full torus crossing equations. The complex z
below continues the *one-dimensional thermal series*, not a physical
spin tilt or a holomorphic continuation of the two-variable trace.

Use the local circle convention

    C_R(z) = Σ_{m,n∈ℤ} E_{(m²/R² + n² R²)/2}(z),
    U(z) = C_1(z),           P₀(z) = U(z) − V(z) = ∫ E_d(z) dμ₀(d).

Gaussian Poisson summation in both indices gives
$C_R(iy)=y^{-1}C_R(i/y)$. The reference μ₀ counts integer copies:
remove the origin from the lattice, add two units at dimension 1 and
remove one at 2 (four lattice vectors have dimension 2). These are
reference Fock terms after vacuum removal, **not** irreducible $c=1$
Virasoro multiplicities. Both U and $P_0$ have only shells $d=N/2$
with $N\ge0$ a sum of two squares, so $N\not\equiv3\pmod4$; the changes
at $N=2,4$ preserve this. The assertion is about the stripped expansion,
not all oscillator-shifted energies in the trace.

A partial matching is any nonnegative measure λ on pairs $(d,D)$ with
marginals $\lambda_0\le\mu_0$ and $\lambda_1\le\mu$. Thus arbitrary
pairings, split masses and missing or extra terms are allowed. The
ordinary vacuum V is fixed separately and is never matched. Put
$w(x)=e^{-\pi x/2}$ and

    Q = ∫ min{1,(D−d)²} w(min{d,D}) dλ
        + ∫ w(d) d(μ₀−λ₀) + ∫ w(D) d(μ−λ₁).                   (2)

All integrals are finite by thermal convergence and
$w(\min\{d,D\})\le w(d)+w(D)$. The use of the **smaller** dimension
is important for downward shifts.

**Theorem.** For every such λ and $0<a\le10^{-4}$,

    Q ≥ a/64 − 36 a² > a/100.                                  (3)

When both marginals are full, write $W=\int w(\min\{d,D\})\,d\lambda$.
Then the weighted RMS of the capped absolute shift, $\sqrt{Q/W}$,
exceeds $\sqrt a/91$. In particular a bijection of integer copies
cannot place every shift within $\sqrt a/91$. No spin-preserving
matching is required.

## 2. A finite defect identity

Let $f(z)=\sum_{N\ge0} b_N e^{\pi i N z}$ be absolutely convergent at
every positive height, with $b_{4k+3}=0$ for all $k\ge0$. Let g be any
holomorphic function on the upper half-plane satisfying

    g(−1/z) = i z³ g(z).

Suppose that for $1/4\le\operatorname{Im}z\le2$ we have
$|f(z)-g(z)|\le K|z|$. We show

    5 |b₀| ≤ 80 K.                                               (4)

Write $R(z)=f(-1/z)-i z^3 f(z)$. Whenever both z and $-1/z$
are in the height strip,

    |R(z)| ≤ K (|1/z| + |z|⁴).                                  (5)

Take $z=x+2i$, $1\le x\le2$, and $w_j=-1/(z-j)$ for $j=0,1,2,3$.
For a fixed j abbreviate $w=w_j$ and for $s=\pm1$ put

    u_s = w + s/2,        v_s = 2s − 1/u_s = 2s w/u_s,
    v_s = −4/(z−j−2s),   −1/v_s = (z−j)/4 − s/2.

The vanishing projection onto $N\equiv3\pmod4$ gives

    0 = f(w) + i f(w+1/2) − f(1+w) − i f(w−1/2).               (6)

By period two of f and two substitutions using R,

    f(−1/v_s) = i v_s³ f(v_s) + R(v_s)
              = −8s w³ f(u_s) + i v_s³ R(u_s) + R(v_s).

Multiply (6) by $i w^3$, and write $B_j=i w_j^3 f(1+w_j)$. Thus

    f(z−j) + (1/8) Σ_{s=±1} f((z−j)/4 − s/2)
      = B_j + R(w_j) + (1/8) Σ_{s=±1} [i v_s³ R(u_s) + R(v_s)].  (7)

The possibly uncontrolled value at the cusp 1 cancels. In fact
$1+w_{j+1}=2-1/(1+w_j)$ and $w_{j+1}=w_j/(1+w_j)$, so for $j=0,1,2$,

    B_{j+1} = i B_j + i w_{j+1}³ R(1+w_j).                       (8)

Consequently the coefficient of $B_0$ in the sum of the four B's is
$1+i+i^2+i^3=0$. The three error multipliers, before the factors
$i w_{j+1}^3$, are $1+i+i^2,\ 1+i,\ 1$, of total modulus less than 4.

Here are height and magnitude checks. Since $|x-j|\le2$, the heights
of $w_j$ and $u_s$ lie in $[1/4,1/2]$, and $|w_j|\le1/2$.
The height of $v_s$ is $8/((x-j-2s)^2+4)\in[2/5,2]$ and
$|v_s|\le2$. The images under $-1/(\cdot)$ of $w_j,u_s,v_s,1+w_j$
have heights $2,\operatorname{Im}v_s,1/2,\operatorname{Im}w_{j+1}$
respectively (the last only for $j\le2$). Thus (5) applies throughout.
Using $|1/w_j|<3$, $|u_s|\le1$, $|1/v_s|<2$, $|1+w_j|\le3/2$
and the general bound $|1/\zeta|\le4$ in the strip gives

    |R(w_j)| ≤ 4K,      |R(u_s)| ≤ 5K,
    |R(v_s)| ≤ 18K,     |R(1+w_j)| ≤ 10K.

By (8), $|\sum_j B_j|\le 4\cdot(1/8)\cdot10K=5K$. Summing (7)
bounds the modulus of the summed left side by

    [5 + 4 (4 + 2 (8·5 + 18)/8)] K = 79 K.

Integrate in x from 1 to 2. The four unscaled translates tile a
real interval of length 4 at height 2. The eight terms on the
quarter scale have shifts $j+2s=-2,-1,\ldots,5$ each once; after
the change of variable $(x-j-2s)/4$ they tile a real interval of
length 2 at height $1/2$, with Jacobian 4. Absolute convergence
gives uniform convergence on both lines, so only constant terms
survive: $4 b_0+(4/8)\cdot 2 b_0=5 b_0$. This proves (4).

## 3. Applying the identity without taking a derivative

All thermal series and integrals are holomorphic on the upper
half-plane by local uniform domination at smaller positive height.
Equation (1) and its counterpart for U imply by the identity theorem
$H(-1/z)=-izH(z)$ and $U(-1/z)=-izU(z)$. Hence

    g(z) = [U(z) − H(z)] / (2π i z)

satisfies the weight-three equation in §2. Restrict λ to
$|D-d|<1$ to obtain $\lambda_*$. Define

    δ = D−d,       X(z) = ∫ δ E_d(z) dλ_*,
    Q_* = ∫ δ² w(min{d,D}) dλ_*,       Q_b = Q−Q_*,
    f(z) = 2a U(z) − X(z).

Since $|\delta|<1$ in X and the first marginal is dominated by μ₀,
f has the absolutely convergent forbidden-class expansion in §2,
with **$b_0=2a$**. In particular the explicit central shift acts
on all of U, including the vacuum. This f is a linear approximation,
not an assumed derivative.

On the height strip, $|U(z)|\le U(i/4)\le9$: the one-dimensional
Gaussian sum is bounded by $1+\int_{\mathbb R}e^{-\pi x^2/4}\,dx=3$
by monotonicity. Thus $P_0(i/4)\le9$ and Cauchy–Schwarz gives
$|X(z)|\le3\sqrt{Q_*}$. With $A=E_{-2a}(z)$, set

    T(z) = [P₀(z) − P(z)]/(2π i z).
    g(z) = [(1−A)/(2π i z)] U(z) + A T(z).

For a matched pair in $\lambda_*$, Taylor's integral remainder gives

    |(E_d(z)−E_D(z))/(2π i z) + δ E_d(z)|
       ≤ 2π |z| δ² ∫₀¹ (1−t) |E_{d+tδ}(z)| dt
       ≤ π |z| δ² w(min{d,D}).

This works in either direction. A pair with $|\delta|\ge1$ costs
at most $w(\min\{d,D\})/(\pi |z|)$ in T; an unmatched unit costs
at most $w(d)/(2\pi |z|)$ or $w(D)/(2\pi |z|)$. Since $|z|\ge1/4$
and $16<2\pi^2$, these are bounded by $2\pi|z|$ times their respective
costs in (2). Consequently

    |T(z) + X(z)| ≤ π |z| (Q_* + 2 Q_b).

Finally $|A|\le e^{8\pi a}$, $|1-A|\le 4\pi a|z|e^{8\pi a}$ and
$|(1-A)/(2\pi i z)-2a|\le4\pi a^2 |z| e^{8\pi a}$, by the same
integral bounds. Combining all three estimates,

    |g−f| ≤ π |z| exp(8πa) [Q_* + 2Q_b + 12a √Q_* + 36a²]
          ≤ 4 |z| [2Q + 72a²].

Here $12a\sqrt{Q_*}\le Q_*+36a^2$, and $\pi e^{8\pi a}<4$ by
$\pi<22/7$ and $e^u\le1/(1-u)$ for $0\le u<1$. Substituting
$K=4(2Q+72a^2)$ into (4) gives $10a\le320(2Q+72a^2)$, which is (3).

For a full matching, the part of W with $|\delta|\ge1$ is at most Q.
On the remaining part $w(\min\{d,D\})\le e^{\pi/2}w(d)<9w(d)$.
Hence $W\le81+Q$ and $Q/W\ge Q/(81+Q)>a/(8100+a)>a/91^2$.

## 4. Scope and comparison

A thermal path with this reference and fixed-copy displacements
whose weighted squared cost is $o(a)$ is impossible, even if copies
split independently. More generally (3) charges both shifts and
unmatched mass. It does **not** rule out arbitrary splittings, large
motions, rearrangements of multiplicities or nonregular paths; it puts
a price on them. No low-energy or fixed-spin witness is asserted.

For clarity, if a parameter t has $a(0)=0$ and $a'(0)$ exists, the
linearized vacuum coefficient in our divided difference **per unit t**
is $2a'(0)=c'(0)/12$, nonzero only for $c'(0)\ne0$. The finite estimate
uses $a>0$ itself, not such a derivative. At $c=1$ there is no positive
lower bound here. In fact $C_{e^t}=C_{e^{-t}}$ by exchanging the two
lattice indices, so the first thermal derivative of this radius motion
vanishes at zero (Gaussian domination justifies differentiation).

[1238, linear response](../near-c1-thermal-rigidity-1238/linear-response.md)
derived a necessary signed growth law for a regular first-order response
at a *mixture* of radii 1 and 2. That mixture has fractional shells to
which §2 does not apply. The [all-scale comparison in 1238](../near-c1-thermal-rigidity-1238/README.md)
instead tests a cumulative excess. The Newton tests of
[1392](../near-c1-sixth-order-cooling-1392/README.md) and
[1394](../near-c1-intermediate-cooling-1394/README.md) concern a specific
family of real-weight examples. The present estimate does not certify
integer multiplicities: it also holds for fractional partial matchings
of positive measures, and it is not a classification of compact CFTs.

Run `python3 verify.py` (SymPy 1.14.0) to check the algebraic transformations, signs,
tiling and numerical guards. The analytic proof is above.
