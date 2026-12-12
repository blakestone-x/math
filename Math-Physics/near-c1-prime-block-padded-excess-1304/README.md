# Large-prime refinement forces a padded excess at every crossover

This strengthens the final comparison of the
[crossover local law, batch 1302](../near-c1-crossover-local-law-1302/README.md).
Keep its bounded thermal population but **remove the assumption on
ultralight scalar mass**. A single prime gives positivity. Here a finite
block of primes, all arbitrarily large, removes the constant term of
the limiting profile while preserving the rest. This gives an explicit
strict margin over a moving circle reference.

## 1. Statement

Take $a=(c-1)/24\downarrow0$, $\tau=x+iy$, and assume exactly as in 1302

    F(x,y) = |1−exp(2πiτ)|² + ∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),
    H(τ) = exp(4πay) F(x,y),
    H(τ+1) = H(τ),     H(τ) = |τ|⁻¹ H(−1/τ),    supₐ F(0,1)<∞.

Here $\mu_a$ is nonnegative with $\Delta>0$, integer $J$,
$\Delta\ge |J|$ and absolute convergence at every $y>0$.
These explicit assumptions require neither coefficient integrality
nor spin reversal symmetry.

Fix $Q\ge2$, a residue $r$ modulo $Q$, and real $b<c'$. Let
$aX\to\xi\in(0,\infty)$ and put $w=c'-b$. Let $\mu_{a,r}$ restrict
the dimension measure to $J\equiv r\pmod Q$. Let $\nu_r$ be any
possibly moving finite convex mixture of raw circle counts at
$\Delta=(m^2/R^2+n^2R^2)/2$, $J=mn\equiv r\pmod Q$, with
$m,n\in\mathbb Z$ and $1\le R\le3$. Define

    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    A = Σ_{d|Q} c_d(r)/d,        C = Σ_{d|Q} φ(d)/d,
    δ = Σ_{d|Q} (c_d(r)/d) [I₀(4π√(2ξ)/d) − 1],
    ε = w δ / (4(A+C)),

where $\varphi$ is Euler's totient and
$I_0(z)=\sum_{j\ge0}(z^2/4)^j/(j!)^2$. Both $A$ and $\delta$ are
strictly positive by the divisor identity below.

**Theorem.** With $I=[X+b\sqrt X,X+c'\sqrt X]$ and $I^+$
its extension by $\epsilon\sqrt X$ at both ends,

    liminf [ μₐ,ᵣ(I) − νᵣ(I⁺) ] / √X  ≥  (π/Q) w A δ/(A+C)  > 0.   (1)

This is for every prescribed positive crossover and every fixed
nonzero window width in units of $\sqrt X$. All fixed classes modulo
$Q$ can be tested simultaneously. The estimate is asymptotic, not
an effective onset bound, and does not give a fixed-spin or gap result.

## 2. One subsequence supplies all finite refinements

Pass to any subsequence where the pushforward of
$e^{-2\pi\Delta}d\mu_a$ restricted to $J=0$ by $u=\Delta/a$
converges weakly on $[0,\infty]$. Such a further subsequence exists
from any subsequence by the population bound. Write $\lambda$ for
the limiting measure **restricted to finite** $u\ge0$ and set
$L=\lambda([0,\infty))$. Put $\omega=\delta_0+\lambda$,
including the vacuum separately. The point at infinity contributes
zero to every positive-parameter kernel and is removed **before**
any constant is subtracted. In the notation of 1302, for $t>0$

    𝒥(v) = Σ_{j≥0} (−v)^j/(j!)²,
    D(t) = D_{Q,r}(t)
         = Σ_{d|Q} (c_d(r)/d) ∫ 𝒥(4π²t(u−2)/d²) dω(u).          (2)

Set $D(0)=A(1+L)$ by the same formula. By 1302 the limit of
$\mu_{a,r}(I)/\sqrt X$ is $(2\pi/Q)w D(\xi)$ on this subsequence.
For **any fixed** modulus and residue, the corresponding $D(t)$
is nonnegative since the law holds for centers $X=t/a$ as well.
The scalar measure and its limiting subsequence are the same across
all these applications.

Take a squarefree $P$ coprime to $Q$, and choose $r'$ congruent to
$r$ modulo $Q$ and to $1$ modulo $P$. For $d\mid Q$ and $n\mid P$,
unit residues modulo $dn$ are precisely $nj+dk$ for unit residues
$j,k$ modulo $d,n$, with no repetitions. Hence
$c_{dn}(r')=c_d(r)c_n(1)=c_d(r)\mu_{\rm ar}(n)$ by multiplicativity
and the prime sum $-1$, where $\mu_{\rm ar}$ is the Möbius function.
Separating the divisors in (2) gives

    0 ≤ D_{QP,r′}(t) = Σ_{n|P} μ_ar(n) D(t/n²)/n.                (3)

This is an inequality of limiting profiles. There is no application
of an asymptotic theorem with a modulus varying along the spectra.

## 3. Removing the constant by finite prime blocks

For every integer $B>Q$ choose $P_B$ a product of distinct primes
larger than $B$ with $\prod_{p\mid P_B}(1-1/p)<1/B$.
Such finite blocks exist: the reciprocal Euler product over primes
through $Y$ dominates $\sum_{n\le Y}1/n$ by unique factorization,
and omitting finitely many primes only changes it by a fixed factor.

For $f(v)=\mathcal J(v)-1$, write

    G_P(v)=Σ_{n|P} μ_ar(n) f(v/n²)/n.

For every fixed finite $v$, $G_{P_B}(v)\to f(v)$: the $n=1$ term
is unchanged and the others have $n>B$, bounded in absolute sum
by $O_v(\sum_{n>B}n^{-3})$ from the power series. To integrate
against arbitrary finite $\omega$, a **uniform** bound is essential.

For $-T\le v\le0$, the series bounds $|f(v/n^2)|$ by
$(I_0(2\sqrt T)-1)/n^2$, giving a sum bounded by $2(I_0(2\sqrt T)-1)$.
At $v=0$, $G_P(0)=0$. For $v>0$ let $Y=\sqrt v$.
By the angular integral in §2 of 1302,

    |𝒥(v/n²)| = |J₀(2Y/n)| ≤ 3√(n/(2Y)),
    |f(v/n²)| ≤ Y²/n².

The second bound follows from $1-\cos z\le z^2/2$ and the angular
average of $\cos^2$ being $1/2$. For $n>Y$ it gives total at most
two: for $Y\ge1$ use $\sum_{n>Y} n^{-3}\le1/(2\lfloor Y\rfloor^2)$,
and for $0<Y<1$ sum from one, using $Y^2\sum n^{-3}<2$. For $n\le Y$ the Bessel part
costs at most $6/\sqrt2$ by $\sum_{n\le Y}n^{-1/2}\le2\sqrt Y$.
The constant part on this range is bounded by two, since

    Σ_{n|P, n≤Y} μ_ar(n) floor(Y/n) = #{1≤k≤Y : gcd(k,P)=1}.

Replacing the floors by $Y/n$ costs at most $Y$ in total; dividing
by $Y$ gives the bound for every squarefree $P$. Thus
$|G_P(v)|\le10$ on $v\ge0$ uniformly in $P$. In particular no
logarithmic moment of the scalar measure is needed.

For fixed $t$, the arguments $v=4\pi^2t(u-2)/d^2$ are bounded below
by $-8\pi^2t$. In (3) the constant part is
$D(0)\prod_{p\mid P_B}(1-1/p)\to0$. For the rest, (2) and dominated
convergence for $G_{P_B}$ give precisely $D(t)-D(0)$. Therefore

    D(t) ≥ D(0) = A(1+L)      for every t>0.                    (4)

This uses only finite sums before the dominated limit, no inverse
Dirichlet-series interchange.

## 4. From the floor to a strict margin

As in §4 of 1302, Möbius inversion gives, for integers $j\ge0$,

    M_j = Σ_{d|Q} c_d(r)/d^(2j+1)
        = Σ_{h|gcd(Q,r)} h^(−2j) ∏_{p prime, p|Q/h}(1−p^(−2j−1)) > 0.

Thus $A=M_0>0$ and
$\delta=\sum_{j\ge1}(8\pi^2\xi)^j M_j/(j!)^2>0$.
The vacuum alone contributes $A+\delta$ to $D(\xi)$.
For $0\le u\le2$, expansion in powers of $2-u$ gives a nonnegative
contribution by the same positive $M_j$. For $u>2$ the angular
integral gives $|J_0|\le1$, so the summed contribution per unit mass
is at least $-C$. Consequently (4) and this second estimate give

    D(ξ)−A ≥ max(A L, δ−C L) ≥ A δ/(A+C).

The last bound is independent of the choice of limit measure.
By §4 of 1302, $\nu_r(I^+)/\sqrt X\to(2\pi/Q)(w+2\epsilon)A$
uniformly over the reference mixtures. Subtracting gives (1) on
every convergent scalar subsequence. Since every subsequence admits
such a further subsequence, (1) holds as stated.

Run `python3 verify.py` for exact finite checks of the refinement,
floor identity and margin. The infinite step is the analytic argument
in §3, not a finite search.
