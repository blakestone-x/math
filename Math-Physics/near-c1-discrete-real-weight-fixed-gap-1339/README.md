# A locally finite discrete spectrum with fixed gap and positive real weights

## 1. Statement

Let $a=(c-1)/24\in(0,1/8000]$. For $\tau=x+iy$ in the upper half-plane set

    V=|1−exp(2πiτ)|²,
    F=V+∫ exp(−2πyΔ+2πixJ) dμₐ(Δ,J),     H=exp(4πay)F.

**Theorem.** There exist parity-symmetric, purely atomic nonnegative
measures of integral spin $J$, absolutely thermally convergent for
every $y>0$, with

    H(τ+1)=H(τ),    H(τ)=|τ|⁻¹H(−1/τ),
    min supp_Δ μₐ = 1/2 + 2a,     Δ−|J| ≥ a²/[50 cosh(100)],
    F(i) → U₁(i) as a → 0.

The number of distinct spectral points up to any fixed dimension is
bounded **uniformly in $a$**. There is no continuous remainder. But
the weights are real: the total scalar mass in $1\le\Delta\le5/4$
is $\Theta(a)$ as $a\downarrow0$, strictly between zero and one for
all sufficiently small $a$. This is not an integral spectrum or a
claim about physical CFTs.

We discretize [1335](../near-c1-selfdual-fixed-gap-1335/README.md).
The method is to move mass to a fixed mesh in a radial coordinate
and solve for the required pre-transport density by a contraction.
The signed modular repair uses the Fourier calculation of
[1326](../near-c1-scaled-scalar-converse-1326/README.md) and
[1328](../near-c1-scaled-scalar-strict-1328/README.md) and the
radius subtraction of [1330](../near-c1-strict-fixed-gap-1330/README.md).
For earlier Poincaré completions see [Keller and Maloney](https://arxiv.org/pdf/1407.6008).
Modular repair for discretization is not new:
[Chang, Liu and Ma](https://arxiv.org/abs/2609.39930v2) construct
**integer** spectra by recursive repair and moment matching for
sufficiently large central charge. We do not use their result or
assert priority. For the distinction from window integrality near one
see [Benjamin et al., (1)–(12)](https://arxiv.org/html/2611.07011v1).

## 2. Starting margins and the norm

Use shifted energy $E=\Delta-2a$ throughout. The continuous part
$g_J(E)dE$ of the spectrum in 1335 lives on the rows

    J=0: E>1/2,              J≠0: E>|J|.

Endpoints have zero continuous mass. Define a positive comparison
function on these rows, zero elsewhere:

    w_J(E)=E/√(E²−J²)            for J≠0,
    w₀(E)=(1/E) Σ_{n≥1: n²<2E} [x_n − 1/(4x_n)],   x_n=E/n².

For parity-symmetric real densities on these rows take the Banach
space with norm $\|f\|=\sum_J\int e^{-2\pi E}|f_J(E)|\,dE$,
and the cone $f\ge0$ almost everywhere. In particular $w_0<2$
and $\|w\|<2$: on a spinning row use $p=\sqrt{E^2-J^2}$, so
$w_J\,dE=dp$ and $2E\ge p+|J|$. The same argument gives finite
thermal norm at every positive temperature.

Write $C=8\pi^2 a$. There is a finite constant $K\ge1$ independent
of $a$ such that

    g ≥ (C/3) w  almost everywhere,       ‖g‖ ≤ K a.           (1)

Here are the precise margins used from 1335. For spins, in units
$2CE/\sqrt{E^2-J^2}$, the starting density minus the moving-circle
loss is at least

    S_J/ζ(3) − 2/100 − [1/ζ(3)+2/100](S_J−1/2) > 1/6,

where $S_J=\sum_{m\mid J}m^{-2}<2$ and $\zeta(3)<2$.
For scalars, the function $t h_*(t)$ in 1335 §2 has derivative at
least $C(48/100+z/25-\sqrt z/40)> 2C/5$ with $z=Ct$.
Apply this to the paired difference in 1335 §3 to obtain (1).
For the upper bound, the combined nonidentity densities **before**
radius subtraction have thermal mass at $i$ of order at most $a$.
Indeed the scalar and spin-one primitive sums and their identity rows
are $O(a)$ there by 1326 §2 and 1328 §1 at $\lambda=0$; the scalar
second difference in 1335 is $O(a^2)$. The nonidentity density is
nonnegative in every spin, and its thermal mass is the value of the
nonidentity part there by absolute Fourier convergence. Subtracting
the positive moving-circle density can only decrease that mass.
This proves the uniform upper bound in (1).

## 3. The transport mesh

Choose a constant $\epsilon>0$ independent of $a$ so small that

    ε ≤ 1/100,    400π²ε ≤ 1/2,     400π²ε K ≤ 8π²/6.          (2)

At source energy $e$ and spin $s$ on the rows of §2, put
$p=\sqrt{e^2-s^2}$. The radial variable starts at 0 for $s\ne0$
and at $1/2$ for $s=0$. Divide each consecutive unit interval in
$p$ starting there into finitely many equal cells of length at most
$\epsilon e^{-2\pi e_{\max}}$, where $e_{\max}$ is the energy at its
right endpoint before subdivision. Map each cell to its midpoint
in $p$, with corresponding energy $e'$; use identical grids for
opposite spins. This map, denoted by $T$, satisfies

    |e′−e| ≤ |p′−p| ≤ ε exp(−2πe).

It has finitely many nodes below every energy bound, including near
$p=0$, and no nodes on the row boundaries. Use arbitrary consistent
endpoint conventions. For a real density $f$ set

    D_f=Σ_s ∫ |p′−p| |f_s(e)| de ≤ ε ‖f‖.

## 4. A modular transport difference

For a source point $(e,s)$ add the primitive-row completion of
moving one unit to $(e',s)$:

    Σ_{(d,l)} |dτ+l|⁻¹ exp(2πis x′)
                       [exp(−2πe′y′)−exp(−2πey′)],            (3)

with primitive rows modulo sign and $x'+iy'=\gamma\tau$ as in 1328.
The bracket costs at most $2\pi |p'-p|\,y'$. Thus integrating the
difference in (3) against $f_s(e)de$ and summing over $s$ converges
absolutely locally uniformly: the majorant is
$2\pi D_f y\sum|d\tau+l|^{-3}$. The result has the modular law
by reindexing. Keep the identity row as a **difference** until
separate thermal convergence is available.

For a single source the nonidentity rows have density at target
$(E,J)$, $E>|J|$, equal to

    2/√(E²−J²) Σ_{d≥1} K_d(J,s)/d × [B_d(e′)−B_d(e)],
    B_d(e)=cos(2π√((e+s)(E+J))/d) cos(2π√((e−s)(E−J))/d),
    K_d(J,s)=Σ_{l mod d, (l,d)=1} exp(2πi(Jl+s l⁻¹)/d).

This is exactly the gamma inversion of 1328 §1: its proof for
$s=\pm1$ uses only integrality of $s$ for the phases and, here,
$e\ge|s|$ makes both factors cosines. For each **fixed** source
the two constant power terms cancel, the remaining line integrals
converge absolutely as there, and inversion leaves no threshold atom.

The sums $K_d$ are real, $|K_d|\le d$. Since
$|\partial_e B_d|\le4\pi^2 E/d^2$ by $|\sin v|\le|v|$, the
integrated nonidentity density $P_J(E)$ satisfies

    |P_J(E)| ≤ 16π² D_f E/√(E²−J²),       E>|J|.               (4)

This bound also holds for the integral of absolute contributions
after taking the difference for each source. The right side is
thermally summable at every temperature by §2 (on the entire
scalar half-line use $E/\sqrt{E^2}=1$). Thus summation over target
spins, thermal integration and source integration are justified.
In particular the fixed-source Fourier coefficients reconstruct
the continuous periodic nonidentity function by absolute convergence
and uniqueness. Parity follows by simultaneous reversal of both spins.

### A derivative bound on the scalar row

Let $G(t)=tP_0(t)/2$ for $t>0$. At a scalar target $E=t$, the
cosine product is the average of $\cos\sqrt{b_\pm t}$ with

    b_±=8π²(e±p)/d².

Since $|\Delta b_\pm|\le16\pi^2 |p'-p|/d^2$ and
$|\partial_b\partial_t\cos\sqrt{bt}|\le1/2$ for $b,t\ge0$
(the derivative is $-(\cos v+\sin(v)/v)/4$ at $v=\sqrt{bt}$),
we get

    G(0)=0,            |G′(t)| ≤ 16π² D_f.

The bound is uniform down to $t=0$ and justifies differentiation
of the differences by domination. This is the reason for the
radial mesh instead of a uniform energy mesh at spinning thresholds.

## 5. Repairing the scalar support

Take the signed Möbius inverse
$q(t)=\frac12\sum_{l\ge1}\mu_{\rm ar}(l)P_0(t/l^2)/l^2$.
Since $tq(t)=\sum_l \mu_{\rm ar}(l)G(t/l^2)$, the last estimate
and $\zeta(2)<2$ give

    |(tq(t))′| ≤ 32π² D_f,       |q(t)| ≤ 32π² D_f.

These series and the inversion $P_0(E)=2\sum_m q(E/m^2)/m^2$
are absolute. Add to the modular transport (3), now integrated,

    ∫₀^{1/2} q(t) [U₁−U_{1/√(2t)}] dt.                        (5)

Here $U_R$ is the raw circle from 1330, with
$E=(m^2/R^2+n^2R^2)/2$, $J=mn$. Absolute convergence of (5) at
all temperatures and local uniformity follow from the
$O(1+t^{-1/2})$ Gaussian bound there. The two origins cancel.
The only remaining atomic contribution from (5) is
$(\int_0^{1/2} q)\,(U_1-1)$. Call the *continuous* part of
the integrated nonidentity rows plus (5) $\mathcal L f$.
This is a real linear operator.

By 1330 §3, the scalar density of $\mathcal L f$ vanishes for
$0<E<1/2$, and above that cutoff it is almost everywhere

    (2/E) Σ_{n²<2E} [x_n q(x_n) − (1/(4x_n)) q(1/(4x_n))].

Its absolute value is at most $64\pi^2 D_f w_0(E)$. For spins,
1330 §4 gives an absolute loss bound of
$2\sup|q| S_J w_J(E)$ even counting both roots at every divisor.
Indeed the two roots have sum $E/m^2$ and each carries the
Jacobian $t/\sqrt{E^2-J^2}$ with two sign choices. No endpoints
carry atoms, including at the twist edge. Together with (4),

    |ℒ f| ≤ 200π² ε ‖f‖ w,        ‖ℒ‖ ≤ 400π² ε.               (6)

## 6. Fixed point and exact cancellation

The inverse of $I-\mathcal L$ exists by (2),(6) and the geometric
series. Put $f=(I-\mathcal L)^{-1}g$. Then $\|f\|\le2Ka$ and

    |f−g| ≤ 400π² ε K a w ≤ (C/6) w,     f ≥ (C/6) w.

Thus the fixed point is in the positive cone, even though the
operator itself need not preserve it. Also $f$ has absolute thermal
convergence at every temperature by the pointwise estimate and the
corresponding property for $g,w$. The two terms of the integrated
identity row are now separately convergent, since $|e'-e|\le1$;
that row contributes exactly $T_* f-f$, with the first term the
positive atomic pushforward on the mesh.

Add (3) integrated against this $f$ and the correction (5) to the
modular function of 1335. This is an exact sum of modular functions,
not a limiting approximate crossing equation. The total continuous
part is

    g − f + ℒ f = 0

on all rows, and there is no singular continuous part. The scalar
point masses of (5) and its spinning point masses cannot spoil
positivity: $|\int_0^{1/2}q|\le16\pi^2D_f\le32\pi^2\epsilon Ka<1/2$.
In 1335 the fixed circle had coefficient at least one; its only
negative atomic adjustment after removing the vacuum was minus
two units at $E=2$, where four vectors supply mass. Even there,
a circle coefficient above $1/2$ suffices. The remaining atoms
are nonnegative, including the two displaced spin-one terms and
the entire grid. The reduced population at $i$ changes by $O(a)$
by the primitive-row and radius bounds. All grid and nonorigin
circle terms have twist at least $2a$, and the displaced spin-one
terms still have twist $a^2/(50\cosh100)$. The lowest four circle
vectors at $E=1/2$ retain positive mass. This proves the asserted
gap and strictness.

The grid, the fixed circle and the finitely many separate atom
locations give a uniform bound on the number of distinct points
in every bounded dimension interval. Finally, in $1\le\Delta\le5/4$
the only scalar terms come from the mesh. Their mass is $O(a)$ by
the thermal norm of $f$ (all source energies for this window are
bounded). Every scalar with source energy in $[1.05,1.15]$ maps
into that window by (2), and $w_0$ there is bounded below by
$1-1/(4E^2)>1/2$. The lower bound on $f$ proves the matching
$\Omega(a)$. Thus this discrete solution fails even one fixed
scalar window integrality test for all sufficiently small $a$.

Run `python3 verify.py` for finite algebra and norm checks.
