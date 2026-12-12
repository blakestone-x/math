# Nonreal zero arrays for the repeated-factor Eulerian transform

Use the [repeated-factor family](theorem.md) with $n\to\infty$:

    E_k(x) = Σ_j A(k,j) x^j,    A(k,j) counts j−1 descents,
    a_k = binom(n−1,k−1) t^(n−k) / k!,    1 ≤ k ≤ n,
    P(x) = Σ a_k E_k(x),        Σ k! a_k z^k = z(z+t)^(n−1).

This note concerns an obstruction to extending the
[factorial-input disk argument](../eulerian-expansion/README.md)
to the exterior. The coefficients $a_k$ here are **not** those of
the ordinary or weighted Eulerian matrix square. No counterexample
to [Mao–Wang](https://arxiv.org/html/2607.01572v1) is asserted.

Write $t=t_n=n\tau$, $L=\log\tau\to\infty$ and use the coordinate

    x = 1 + τ L² u²,      Re u > 0.                              (1)

This coordinate is one-to-one on the indicated half-plane and its
derivative never vanishes there.

**Theorem.**

* If $L=o(n)$, the zeros in (1) accumulate locally on the lines
  $\Re u=b_r=(\sqrt{r+1}+\sqrt r)/2$, $r=1,2,\ldots$. Every compact
  set disjoint from those lines is eventually zero-free. For fixed
  $s_1<s_2$ and any sufficiently small fixed $\delta>0$, the number
  in $|\Re u-b_r|\le\delta$, $s_1\le\Im u\le s_2$ is

      (s₂−s₁) L / (2π b_r) + o(L).

  These zeros are simple and nonreal for sufficiently large n.
  The number of nonreal conjugate pairs divided by L tends to
  infinity. In particular this holds for $t=n^2$.
* If $L/n\to\rho$ with $0<\rho<\log 2$, then P has at least
  $c_\rho n$ simple nonreal conjugate pairs for all sufficiently
  large n, for some $c_\rho>0$. For example, take $t=n\,2^{n/2}$.

In both cases some of the zeros approach the **positive ray in
angle**, although all coefficients of $P(x)/x$ are positive. In the
first case at every fixed r and each fixed integer $k\ge0$ there is
a zero with

    |x| ∼ τ L² b_r²,       arg x ∼ 2(2k+1)π / L.                (2)

The statements allow any sequence in the specified regimes.
They do not describe all zeros on all scales.

## 1. Exterior inversion and the input asymptotic

Define

    F_n(v) = Σ_{j=0}^{n−1} [∏_{h=1}^j (1−h/n)] v^j / [j!(j+1)!].

Then $\sum a_k z^k=t^{n-1} z F_n(z/\tau)$. For $|x|>1$ the
Eulerian symmetry $E_k(x)=x^{k+1}E_k(1/x)$ and the series
$E_k(y)=(1-y)^{k+1}\sum_{r\ge1}r^k y^r$ give

    P(x) / [t^(n−1) (x−1)²] = Σ_{r≥1} T_r(u),
    T_r(u) = r x^(−r) F_n(r L² u²).                              (3)

At fixed n this is absolutely locally convergent for $|x|>1$.
Every compact subset of the right half-plane in u maps there
eventually.

For clarity, $F_n(v)=L_{n-1}^{(1)}(-v/n)/n$ has only negative
zeros. One can verify this directly: the polynomial

    e^z z^(−1) (d/dz)^(n−1) [z^n exp(−z)] / (n−1)!

equals $nF_n(-nz)$ by expansion. For $n\ge2$ integration by parts
makes it orthogonal to every polynomial of degree less than $n-1$
for the weight $z e^{-z}$ on the positive line; all boundary terms
vanish. Fewer than $n-1$ positive sign changes would contradict this
by testing the product of the corresponding linear factors.

Suppose $L/n\to\rho\ge0$, finite. There is a holomorphic function
$G_\rho$ on $\Re u>0$ such that

    L^(−1) log F_n(L²u²) → G_ρ(u)                               (4)

locally uniformly, with logs real for positive u. On the positive
axis let p be the unique positive solution

    p = u √(1−ρp),       ρp < 1.

There,

    G_ρ(u) = 2p(1+log(u/p)) + ∫₀ᵖ log(1−ρv) dv,
    G_ρ'(u) = 2p/u.                                              (5)

To see the real limit, consecutive summands have decreasing ratio

    (1−(j+1)/n) L²u² / [(j+1)(j+2)].

Thus a largest summand has $j/L\to p$, by testing ratios at
$p\pm\epsilon$ inside the admissible range. Beyond $j\ge2Lu$ the
ratio is at most $1/4$ whenever another term exists. Consequently
the sum is at most $O_u(1+L)$ times a largest term, even if n grows
much faster than L. Stirling's formula and a Riemann sum for the
logarithm of the product give (5); the point $\rho p<1$ avoids the
endpoint singularity. Differentiation gives the derivative shown
because the derivative in p of the expression is zero at this
choice of p. At $\rho=0$ this yields $G_0(u)=2u$.

For complex convergence, factor $F_n(v)=\prod_j(1+v/\beta_j)$ with
$\beta_j>0$. A holomorphic log in (4) exists on the right half-plane.
There we have

    |F_n(L²u²)| ≤ F_n(L²|u|²) ≤ exp(2L|u|),

by comparing the series with the square of the exponential series.
Also $|\beta_j+L^2u^2|\ge(\Re u/|u|)(\beta_j+L^2|u|^2)$ by rotating
by $-\arg u$ and taking the real part. The derivative of the scaled log on the left side of (4)
therefore has modulus at most

    [2/(L Re u)] Σ_j L²|u|²/(β_j + L²|u|²)
      ≤ [2/(L Re u)] log F_n(L²|u|²) ≤ 4 |u|/Re u.

Together with the limit at 1 this gives local boundedness.
The normal family theorem and the identity theorem now give (4),
including local convergence of derivatives.

## 2. Dominant terms and the two-term counting rule

For each fixed r, on compact subsets of the half-plane,

    L^(−1) log T_r(u) → Φ_r(u) = G_ρ(√r u) − r.                  (6)

Indeed $\log x=L+2\log L+2\log u+o(1)$ with a consistent branch
on each fixed compact rectangle for large n; the expression can
be defined by expanding $\log(1+1/(\tau L^2u^2))$. The real parts
in (6) give the logarithmic magnitudes. Contributions at unbounded
r do not interfere with this comparison. On each such rectangle,
$|x|\ge e^L$ eventually, so

    |T_r| ≤ r exp[L(2√r |u|−r)].

For sufficiently large fixed R the sum over $r\ge R$ is
$O_R(e^{-LR/2})$ uniformly there, by taking $2\sqrt r |u|\le r/2$.
We can take R as large as needed since any one fixed term has
magnitude at least $\exp(-C L)$ on the rectangle by (6).

Where a single real part $\Re\Phi_r$ dominates strictly, (3) is
therefore nonzero locally for all sufficiently large n. Near a
point where just r and $r+1$ tie for the largest real part, shrink
the neighborhood so every other term has exponent bounded strictly
below **both** of these. Then (3) divided by $T_r$ becomes

    1 + exp(L h_n(u)) + O(exp(−κL)),    κ>0,
    h_n = L^(−1) log(T_{r+1}/T_r) → h = Φ_{r+1}−Φ_r.             (7)

The error is holomorphic and uniform, with logs as in (6).
The same argument applies on a closed rectangle if the strict gap
to all other terms holds throughout.

Here is the precise counting rule used below. Work on a convex
region with compact closure where (7) holds and $h_n'$ differs
from some positive real number d by less than $d/2$, uniformly
for large n. Then $h_n$ is injective by integrating along segments.
In the coordinate $v=Lh_n(u)$ all zeros of (7) lie in the disjoint
disks of radius $1/4$ about $v_k=(2k+1)\pi i$, $k\in\mathbb Z$.
Indeed $|1+e^v|$ is bounded away from zero outside them, by
periodicity and the limits at either horizontal end. Each disk
whose closure is inside the image contains exactly one zero,
counted with multiplicity, by Rouché's theorem. Its displacement
from $v_k$ is $O(e^{-\kappa L})$ by the simple zero of $1+e^v$.
To use this rule up to the edges of a smaller region, enlarge the
region slightly within the hypotheses: the segment estimate
$|h_n(u)-h_n(u')|\ge (d/2)|u-u'|$ ensures that every disk meeting
the image of the smaller compact region is entirely inside the
larger image for large n. All these zeros are simple.

## 3. Subexponential weights

When $\rho=0$, the adjacent exponent differences are

    Φ_{r+1} − Φ_r = u/b_r − 1.

As the $b_r$ increase strictly to infinity, the unique dominant
term changes from r to $r+1$ at the vertical line $\Re u=b_r$;
exactly those two tie there. Compactness gives the claimed zero-free
result away from the lines. Fix a bounded interval of imaginary
coordinates on one line. Take a narrow rectangle around it,
enlarged slightly in both directions, such that (7) holds; the
derivative condition holds with $d=1/b_r$. In the scaled image
$h_n$ the rectangle converges to its affine image under $u/b_r-1$.
More precisely, every compact subset of the interior of the affine
image lies in the $h_n$ image for all large n by Rouché on the
boundary, and uniform convergence bounds the image from outside.

Thus for arbitrary fixed $\epsilon>0$ small enough, all disks with
$\Im(v_k)/L$ between $s_1/b_r+\epsilon$ and $s_2/b_r-\epsilon$
give zeros in the stated rectangle for large n. Conversely only
those between $s_1/b_r-\epsilon$ and $s_2/b_r+\epsilon$ can meet
its image after scaling by L. The spacing is $2\pi/L$. Letting
$\epsilon\downarrow0$ proves the count. The zeros are nonreal
since $u$ real gives $x>1$ with positive polynomial value and
(1) maps nonreal u in this half-plane to nonreal x.

Already for $r=1$, taking $s_1=0$ and $s_2$ arbitrarily large but
fixed gives the claimed divergence of the number of conjugate pairs
divided by L. For fixed $k\ge0$, the corresponding point $u_{n,k}$
converges to $b_r$. Since $h_n$ is real on the positive axis,
integration of its derivative vertically and (7) give

    Im u_{n,k} ∼ b_r (2k+1)π/L.

Taking the argument in (1) proves (2).

## 4. Exponential weights

Let $0<\rho<\log2$. For positive u and real $s\ge1$, (5) gives

    d/ds G_ρ(√s u) = p(√s u)/s = u² (1/p(√s u)−ρ),

where the last equality uses the saddle equation. Since p increases
strictly from zero to $1/\rho$,
the derivative in s decreases strictly. Thus the adjacent increments
of $G_\rho(\sqrt r u)$ decrease strictly in r. Moreover

    G_ρ(√2 u) − G_ρ(u) = ∫₁² p(√s u) ds/s

increases from zero to $(\log2)/\rho>1$ as u goes from zero to
infinity. Its derivative in u is $2[p(\sqrt2 u)-p(u)]/u>0$.
At the unique positive b where this increment equals one, the first
two terms of (6) tie, strictly above every other term.

Take a sufficiently small disk centered at b for (7) with $r=1$
and the derivative condition $d=h'(b)>0$. Its $h_n$ image contains
a disk of fixed positive radius about zero by Rouché, since h has
a simple zero at b. The counting rule gives at least a constant
times L simple nonreal pairs there, which is at least a constant
times n in this regime. As before, fixed k gives
$\Im u_{n,k}\sim(2k+1)\pi/(Ld)$ and $u_{n,k}\to b$, hence
$\arg x\sim 2(2k+1)\pi/(Ldb)$. This completes the proof.

Run `python3 asymptotic-check.py` (SymPy 1.14.0) for exact checks of
the transform normalization, reciprocal series, Laguerre formula,
saddle identity and subexponential crossing constants. These are
finite checks, not a substitute for the limiting argument.
