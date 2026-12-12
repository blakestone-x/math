# A local scaling law at every positive near-one crossover

Use the exact genus-one model of
[1252](../near-c1-prescribed-dimension-1252/README.md). As
$a=(c-1)/24\downarrow0$, the leading count in a prescribed
$\sqrt X$ window at $aX\to\xi>0$ is controlled by the vacuum and
the **scalar** mass at dimensions of order $a$ or smaller. The
formula below permits a zero limiting density. It is not a
fixed-spin or physical existence assertion.

## 1. Hypotheses and limit

Write $\tau=x+iy$, $y>0$. At each $a$ assume

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ)=exp(4πay) F(x,y),
    H(τ+1)=H(τ),     H(τ)=|τ|⁻¹ H(−1/τ).

Here $\mu_a$ is nonnegative on $\Delta>0$, spin $J$ is integral,
$\Delta\ge|J|$, the integral converges absolutely for every $y>0$,
and **$F(0,1)\le M$ uniformly**. No parity, integral weights or gap
are assumed. This is the ordinary vacuum plus a positive measure
with the stated kernels, not arbitrary signed null corrections.
See [Benjamin et al., arXiv:2611.07011v1, (5)–(12)](https://arxiv.org/html/2611.07011v1)
for the character conventions, and
[Mukhametzhanov–Pal](https://doi.org/10.21468/SciPostPhys.8.6.088)
for related high-energy bounds. We keep spin residues and vary $c$.

Take any sequence with $aX\to\xi\in(0,\infty)$. Push forward the
scalar part of $e^{-2\pi\Delta}\mu_a$ by $u=\Delta/a$ to the compact
interval $[0,\infty]$ (coordinate $u/(1+u)$), calling this measure
$\lambda_a$. It has mass at most $M$. Pass to any subsequence where
$\lambda_a$ converges weakly to $\lambda$; such subsequences always
exist by weak compactness of bounded positive measures on a compact
metric space. An atom at zero is allowed; one at infinity is ignored
in the formula.

For any fixed integer $Q\ge2$ and residue $r$ define

    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    𝒥(v) = Σ_{j≥0} (−v)^j/(j!)²,
    k_d(u) = 𝒥(4π²ξ(u−2)/d²),       k_d(∞)=0,
    D_r = Σ_{d|Q} (c_d(r)/d) [ k_d(0) + ∫ k_d(u) dλ(u) ].

The kernel is $J_0(2\sqrt v)$ at $v\ge0$ and
$I_0(2\sqrt{-v})$ at $v\le0$. In particular $k_d(0)$ is the
vacuum contribution independent of any mass of $\lambda$ at zero.

**Theorem.** For every fixed real $b<c'$ and
$I=[X+b\sqrt X,X+c'\sqrt X]$, on that subsequence

    μₐ(I, J≡r mod Q) / √X  →  (2π/Q)(c′−b) D_r.                 (1)

In particular $D_r\ge0$, but positive mass in a particular class is
not asserted when $D_r=0$. The coefficient can depend on the
subsequential scalar data; no unique limit of those data is assumed.
The same subsequence works for all fixed choices of $Q,r,b,c'$.

## 2. Exact cusp moments and their tails

Put $s_0=1/(16Q^2)$, $K=2\lceil\pi s_0 X\rceil$,
$s=K/(2\pi X)$ and let $\sigma>0$ be **any** sequence tending to
$s_0$. For $t=\Delta-2a$ define

    Φσ(t)=(2πσt)^K exp(−2πσt)/K!,
    P(σ)=Qσ ∫_{J≡r} Φσ(t) dμₐ.

We prove $P(\sigma)\to D_r$. The even $K$ ensures positivity on the
whole real axis. Sum $H(j/Q+iy)$ with weights $e^{-2\pi irj/Q}$,
$0\le j<Q$. At a reduced $j/Q=l/d$ the modular equation is

    H(l/d+iy)=(dy)⁻¹ H(α/d+i/(d²y)),        −αl−βd=1.

This follows from the determinant-one matrix with rows
$(\alpha,\beta),(d,-l)$ as in 1252. Apply
$\sigma(-\sigma)^K\partial_y^K/K!$ at $y=\sigma$. Termwise
differentiation for each finite $K$ follows by local thermal
domination. On the original side one gets $P(\sigma)+o(1)$:
the four vacuum terms have bounded shifted energies so their
kernels tend to zero by the factorial denominator.

On the dual side a term contributes its spin and projection phases
times $R_K(x)/d$, where

    x=2π(Δ−2a)/(d²σ),
    R_K(x)=[z^K] exp(−x/(1−z))/(1−z)
          = exp(−x) Σ_{j=0}^K binom(K,j)(−x)^j/j!
          = Σ_{j≥0} binom(K+j,j)(−x)^j/j!.

Indeed substitute $y=\sigma(1-z)$, then expand either after removing
$e^{-x}$ or directly. For $x\ge0$ we need both bounds

    |R_K(x)| ≤ exp(−x/2),
    |R_K(x)| ≤ 4/(K+1) + 3/(2Kx)^(1/4)   (x>0).                (2)

For the first, in complex Gaussian measure $e^{-|z|^2}d^2z/\pi$,
the vectors $z^K/\sqrt{K!}$ and
$e^{tz-t^2/2}(z-t)^K/\sqrt{K!}$, $t=\sqrt x$, are unit vectors
by completing the square. Their inner product is $e^{x/2}R_K(x)$
by monomial orthogonality and expansion under Gaussian domination.

For the second, let $T$ have density $t^K e^{-t}/K!$ on $t>0$.
The last series gives $R_K(x)=\mathbb E\mathcal J(Tx)$ by
integration, absolutely justified by the convergent series at
$-x$. The angular integral
$J_0(z)=\pi^{-1}\int_0^\pi e^{iz\cos\theta}d\theta$
follows by expanding and averaging. It has modulus at most one,
and at most $3/\sqrt z$ for $z>0$. Indeed for $z\ge4$ remove
end intervals of length $\delta=1/\sqrt z$; integration by parts
on the rest costs at most $4/(\pi z\sin\delta)$ including the two
boundary terms and total variation of $1/\sin\theta$. Now
$\sin\delta\ge 2\delta/\pi$. This also shows $k_d$ is continuous
at infinity. As $T$ has mean and variance $K+1$,
$\Pr(T<K/2)\le4/(K+1)$ by Chebyshev. On $T\ge K/2$, the argument
$2\sqrt{Tx}$ is at least $\sqrt{2Kx}$, proving (2).

For bounded real $Kx$, the finite series for $e^xR_K(x)$ gives
$R_K(x)=\mathcal J(Kx)+o(1)$ uniformly: each fixed coefficient
after scaling converges and the series is dominated by
$\sum C^j/(j!)^2$ for $|Kx|\le C$. On $\Delta=au$ with $u$
bounded we have $Kx=4\pi^2(aX)(u-2)s/(d^2\sigma)$, converging
uniformly there to $4\pi^2\xi(u-2)/d^2$. Thus
$e^{2\pi\Delta}R_K(x)\to k_d(u)$ uniformly on compact $u$ ranges.

In fact the convergence is uniform for $0\le u<\infty$. Given
$L>1$, on $\Delta\ge L$ the first bound in (2) and eventually
$d^2\sigma\le1/8$ give
$e^{2\pi\Delta}|R_K(x)|\le2e^{-6\pi L}$. On
$au=\Delta\le L$, $u\ge U>2$, we have $Kx\ge c_Q(u-2)$
for some constant $c_Q>0$ depending also on $\xi$; hence (2)
bounds the weighted kernel by
$e^{2\pi L}(4/(K+1)+3/(2c_Q(U-2))^{1/4})$.
Choose $L$ large, then $U$ large, then $K$ large, and use
$k_d(u)\to0$. This proves the uniform assertion.

Nonzero spins have $u\ge 1/a$, so their total dual contribution
vanishes by this bound and the uniform thermal mass, regardless
of phase. The nonconstant dual vacuum terms also vanish.
Scalars have trivial spin phase: weak convergence now gives the
integral in $D_r$ after summing the projection phases, and the
constant dual vacuum gives $k_d(0)$. This proves $P(\sigma)\to D_r$.

## 3. Recovering a sharp interval

Push $Q s\Phi_s(t)\,d\mu_a$ in the chosen residue forward by
$v=(t-X)/\sqrt X$ to a positive finite measure $\Pi_a$. For any
fixed real $\theta$, put $s_\theta=s-\theta/(2\pi\sqrt X)>0$
eventually. Its exponential moment is

    ∫ exp(θv) dΠₐ = (s/sθ)^(K+1) exp(−θ√X) P(sθ)
                  → exp(θ²/(4πs₀)) D_r.

Indeed $s_\theta\to s_0$, and expanding $-\log(1-\theta/(2\pi s\sqrt X))$
through degree two cancels $\theta\sqrt X$ because $K=2\pi s X$;
the remaining error is $O_\theta(X^{-1/2})$ after keeping $s$
in the quadratic term.

This implies weak convergence to $D_r\sqrt{s_0}e^{-\pi s_0 v^2}dv$.
Explicitly, the two moments at $\theta=\pm1$ give tightness and
bounded mass. In any weak sublimit one can pass each exponential
moment using the two bounded moments at $\theta\pm1$ to control
the tails. Exponential moments on the entire real line determine
a finite measure: the transform extends to an entire function by
the same domination, then restrict to the imaginary axis and use
Fourier uniqueness. The indicated Gaussian has precisely these
moments, including the zero-measure case.

By Stirling's formula and Taylor expansion, uniformly on bounded
$v$ intervals,

    √X Qs Φs(X+v√X) → Q√s₀/(2π) exp(−πs₀v²).

Here $2\pi s(X+v\sqrt X)=K(1+v/\sqrt X)$.
The limiting weight is strictly positive locally. Dividing by
it on compact intervals gives (1), since the Gaussian has no
boundary atoms and the endpoints in $v$ are shifted by
$-2a/\sqrt X=o(1)$. This proves the sharp-interval limit rather
than only a smoothed count.

## 4. Raw circle references and the light-mass subcase

Let $\nu_r$ count any finite convex mixture, even varying along the
sequence, of circles with $1\le R\le3$ at
$\Delta=(m^2/R^2+n^2R^2)/2$, $J=mn$ for integer $m,n$.
Then $\nu_r(I)/\sqrt X\to(2\pi/Q)(c'-b)A_r$ uniformly, where
$A_r=\sum_{d\mid Q}c_d(r)/d$. Indeed use the same cusp calculation
for the raw theta sum (zero shift, origin term instead of $V$).
The modular equations follow by two-dimensional Poisson summation,
since the quadratic matrix with diagonal $y/R^2,yR^2$ and
off-diagonal $-ix$ has determinant $|\tau|^2$ and inverse equal
to the matrix for $-1/\tau$ after swapping coordinates.
The thermal sum at one is uniformly bounded by
$(\sum_m e^{-\pi m^2/9})^2$, and every nonorigin dimension is
at least $1/18$. Thus (2), first for large dimensions then on
compact ranges away from zero, kills all nonorigin dual terms.
Only $R_K(0)=1$ survives. Section 3 applies verbatim with zero
shift. All bounds are uniform in the mixture.

If $\mu_a(0<\Delta\le Ca,J=0)\to0$ for every fixed $C>0$, every
weak limit has no mass on finite $u$, so no subsequence choice
is necessary. In this case

    D_r = Σ_{j≥0} (4π²ξ·2)^j M_j/(j!)² > A_r = M₀,
    M_j = Σ_{d|Q} c_d(r)/d^(2j+1)
        = Σ_{h|gcd(Q,r)} h^(−2j) ∏_{p prime, p|Q/h}(1−p^(−2j−1)) > 0.

The equality follows by substituting
$c_d(r)=\sum_{h\mid\gcd(d,r)}h\,\mu_{\rm ar}(d/h)$ from Möbius
inversion. Taking $\epsilon=(c'-b)(D_r/A_r-1)/4$, even the
reference interval extended by $\epsilon\sqrt X$ at each end is
eventually beaten by a positive constant times $\sqrt X$. This
last strict comparison uses the light-mass hypothesis, unlike (1).

Run `python3 verify.py` for exact finite algebraic checks. The
measure convergence and analytic bounds are proved above.
