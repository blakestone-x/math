# The scaled scalar classification survives strict nonvacuum weights

Use [the scalar converse](../near-c1-scaled-scalar-converse-1326/README.md), abbreviated SC, including
its definitions of $H,F,V,\mu_a,W_a,U_R$ and its normalization
$a=(c-1)/24$. The following strengthens SC by moving the two
spin-one terms off the unitarity boundary while preserving positivity of
the continuum. This uses a difference of spinning Poincaré sums; for
the underlying Kloosterman expansion see [Keller and Maloney,
(42)–(45), §4.3](https://arxiv.org/pdf/1407.6008#page=16).

**Theorem.** Under a uniform (not prescribed) bound on $W_a$, the
possible finite parts $\lambda$ of the scalar thermal limits on the
$\Delta/a$ scale are unchanged if one requires both nonvacuum chiral
weights to be strictly positive. Exactly the finite positive measures
on $[0,\infty)$ with $L=\lambda([0,\infty))$ and
$\int u\,d\lambda\le2(1+L)$ occur. In fact the realizing examples
are parity symmetric, $W_a\to(1+L)U_1(i)$ and

    Δ−|J| ≥ a² / [50 cosh(100(1+L))]                            (1)

throughout the nonvacuum spectrum for $0<a<1/4$.
For finite counting $\lambda$ the atomic part has integer multiplicities,
but a continuous component is essential to this proof. We make no
claim of an integral full spectrum, physical theory, or fixed gap.

Necessity follows already from SC. For sufficiency take
$M=1+L$ and exactly the clipped seed of SC §5, including for point
masses: $\sigma$ is the pushforward of $\lambda$ under
$u\mapsto (1-a)\min(u,a^{-1/2})+a$, and $\omega=\delta_0+\sigma$.
Its first-moment slack satisfies

    η = ∫(2−u) dω(u) ≥ a(2+L) ≥ aM.                          (2)

## 1. A spinning difference

Put $D=100M$, $\delta=a/(100\cosh D)$, so $0<\delta<1/100$.
Add to SC (3) the following series over its primitive rows $(d,l)$:

    Σ |dτ+l|⁻¹ Σ_{s=±1} exp(2πis x′)
             × [exp(−2π(1−2a+2aδ)y′)−exp(−2π(1−2a)y′)].

Here $x'+iy'=\gamma\tau$ for a determinant-one integer matrix
$\gamma$ with that bottom row. The top row is immaterial since
$s$ is integral. As in SC the modular law follows by permutation of
rows and the series converges absolutely locally uniformly, since
the bracket has modulus at most $4\pi a\delta\,y'$. Its value at $i$
is $O(a\delta)$, as is the identity row alone. After removing the
central shift and $V$, the identity row moves the two unit terms
at $\Delta=1,J=\pm1$ to $\Delta=1+2a\delta$.

We show that the combined nonidentity density remains positive.
By parity it suffices to consider spin $J\ge0$. At $E=\Delta-2a>J$
put

    A=2π√(2a(E+J)),     B=2π√(2a(E−J)),     A≥B>0,
    k=√(1/a−1),        k′=√(k²+δ),          r=√(1−δ),
    Q(v,w)=cosh(rv)cos(k′w)−cosh(v)cos(kw).

Throughout the proof densities omit SC's common positive prefactor
$2/\sqrt{E^2-J^2}$. The change to SC (4) in these units is

    Σ_{d≥1} [K_d(J,−1) Q(A/d,B/d)+K_d(J,1) Q(B/d,A/d)] / d,    (3)
    K_d(J,s)=Σ_{l mod d, (l,d)=1} exp(2πi(Jl+s l⁻¹)/d).

These sums are real by negation, have modulus at most $d$ and
$K_1=1$. Under $J\mapsto-J$ the arguments swap and the signs of
$s$ interchange, giving parity.

To check (3), unfold with $z=x+l/d$ as in SC §3. For $d>0$ one
has $\gamma\tau=p/d-1/[d^2(z+iy)]$, $p\equiv l^{-1}\pmod d$.
For a seed of shifted energy $e$ and spin $s$, apart from the
constant phase, the exponent becomes

    −2π(ey+isz)/(d²(z²+y²))
      = −π(e+s)/(d²(y−iz)) − π(e−s)/(d²(y+iz)).

Expand the two exponentials; the joint constant cancels in the
difference. By the gamma integrals of SC §3 the resulting factors
are even cosines with arguments
$2\pi\sqrt{(e+s)(E+J)}/d$ and $2\pi\sqrt{(e-s)(E-J)}/d$,
with imaginary arguments interpreted by cosh. Substituting
$e=1-2a$ and $1-2a+2a\delta$ gives (3). This manipulation is
absolute for each mode and temperature. After deleting the joint
constant and taking absolute values of coefficients, the summed
line integrands, including the factor $(z^2+y^2)^{-1/2}$, are
$O_{a,y}(d^{-2}(z^2+y^2)^{-1})$ since $|y\pm iz|\ge y$.
After transformation the power kernels are nonnegative and their
thermal integrals are bounded by the corresponding absolute line
integrals, as in SC. Thus no analytic continuation is involved.

## 2. Bounded arguments

For $v,w\ge0$,

    |Q(v,w)| ≤ (δ/2)(v²+w²) cosh(v).                           (4)

Indeed the derivative of $\cos(\sqrt t\,w)$ in $t\ge0$ has
modulus at most $w^2/2$ by $|\sin z|\le |z|$ for real $z$.
For $\cosh(\sqrt t\,v)$ on $0\le t\le1$ the analogous bound is
$v^2\cosh(v)/2$.

Set $N=A^2+B^2$. SC (5) gives a lower bound
$N\eta A_J/4$ for the old density, where
$1/2<A_J=(\sum_{h\mid J}h^{-2})/\zeta(3)<2$ (all positive
$h$ if $J=0$). For $A\le D$ the change (3) has modulus at most
$\delta N\cosh D\sum_{d\ge1}d^{-2}<aN/50$.
This is strictly smaller than $N\eta/8$ by (2).

## 3. Large arguments, including the twist edge

Let $A\ge D$. By SC (5) the contribution from $\sigma$ alone
is bounded below by $-MN$, since $\int u\,d\sigma\le2M$
and $A_J<2$. The scalar vacuum term at $d=1$ is
$\cosh(A)\cosh(B)-1$. Its leading growth can nearly cancel
against one of the spinning terms. Keep them together:

    cosh(A)cosh(B)+Q(A,B)
        = [cosh(A)−cosh(rA)] [cosh(B)−cos(kB)]
          + cosh(rA)[cosh(B)+cos(k′B)−cos(kB)]
        ≥ (1−δ) cosh(rA) cosh(B),                              (5)

since $\delta B^2/2\le\delta\cosh(B)$. The other term
$Q(B,A)$ is at worst $-2\cosh(B)$.

For $d\ge2$ the vacuum error has absolute sum at most
$(N/2)\cosh(A/2)\cosh(B/2)$, by
$\cosh z-1\le z^2\cosh z/2$ and
$\sum_{d\ge2}d^{-2}<1$. The two spinning errors together are
bounded by $\delta N\cosh(A/2)$ by (4). Thus after dividing the
total density by $\cosh B$ we have a lower bound

    (1−δ)cosh(rA) − 3 − MN − N cosh(A/2).

It is positive: $r\ge9/10$ and
$(1-\delta)\cosh(rA)/\cosh(A/2)\ge(49/100)e^{2A/5}$,
whereas $3+MN+N\le A^3$ since $M\le A/100$, $A\ge100$.
Already $(49/100)(2A/5)^8/8!>A^3$ on this range.
This estimate does not deteriorate as $B\downarrow0$.

## 4. Conclusion

SC's Fejér argument applies to the combined nonidentity density.
Its thermal mass at $i$ is still $O(aM)$ by the bounds on the full
series and identity rows, so SC's scalar weak-limit and $W_a$
calculations are unchanged. The new spin-one terms have
$\Delta-|J|=2a\delta$, the assigned scalars have
$\Delta\ge a^2$, and the circle and continuous terms have
$\Delta-|J|\ge2a$. This proves (1). If $\lambda$ is a finite
counting measure, then $M$ is an integer and all atomic masses
are integral by the explicit construction and vacuum subtraction.
The continuum, positive for $E>|J|$, is the obstruction to using
this as an integer-spectrum example.

Run `python3 verify.py` for exact checks of the mode factors and constants.
