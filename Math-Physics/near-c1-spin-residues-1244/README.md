# Count excess in spin residue classes, or a light scalar

We extend the [even-spin comparison](../near-c1-even-spin-1240/README.md)
to a full set of rational cusps. This is a necessary condition on the
genus-one model, not an existence statement or a fixed-spin bound.

## 1. Statement

Let a=(c−1)/24, 0<a≤10⁻¹⁰⁰, N=log₁₀(1/a). For τ=x+iy, y>0, set

    V(x,y)=|1−exp(2πiτ)|²,
    F(x,y)=V(x,y)+∫ exp(−2πyΔ+2πixJ) dμ(Δ,J),
    H(τ)=exp(4πay) F(x,y).

Assume μ≥0 on Δ>0 with integer J and Δ≥|J|, absolute convergence
at all positive y, and exact modular equations

    H(τ+1)=H(τ),          H(τ)=|τ|⁻¹ H(−1/τ).

These are the same eta-stripped conventions as in 1240. No assumption
on integrality of coefficients, spin reversal symmetry or uniform bounds
on the number of light states is needed.

Choose an integer Q≥2 and real s with

    100a ≤ s ≤ 1/(10 Q² N).

Such s exist precisely when Q²≤1/(1000aN). For a residue r modulo Q
write A_r(X) for the μ-mass at 0<Δ≤X, J≡r. The reference is any
finite convex combination U of circles of radii R in [1,3], with one
term for each (m,n) in ℤ² at

    Δ=(m²/R²+n²R²)/2,     J=mn.

Thus U(x,y) uses the same exponential as the integral in F.
Use Fock counts after removing V. Specifically B_r(X) counts the
reference terms at 0<Δ≤X, mn≡r, with mixture weights, then adds

    (δ_{r,1}+δ_{r,−1}) 1_{X≥1} − δ_{r,0} 1_{X≥2},

with all congruences modulo Q. For Q=2 both spin-one corrections
go to the odd class. Require the resulting reference measure in the
tested class to be nonnegative. Only r=0 can need a check: its raw
atomic mass at Δ=2 must be at least one. A mixture with weight 1/2 on radius
one qualifies simultaneously for all classes, since that circle has
four scalar terms there. A signed version is given in §5.

Define the Ramanujan sums and two real constants

    c_d(r) = Σ_{0≤l<d, gcd(l,d)=1} exp(−2πirl/d),
    A = Σ_{d|Q} c_d(r)/d,      B = Σ_{d|Q} c_d(r)/d³,
    λ = min(1, 3B/(2A)).

Here c₁(r)=1. The unindexed A,B are constants, not the cumulative
counts. We show below that λ≥1/Q; it equals one for either parity at
Q=2 and for every residue coprime to Q.

**Claim.** For residue zero, unconditionally within the model, there
exists 0<X≤N/s with

    A_r(X) > B_r((1+λa/s)X + λa/s²).                          (1)

If μ has no scalar mass at 0<Δ<Q²sN, (1) holds for **every** residue.
The witnesses X need not agree. The reference may be chosen
independently for each residue and scale. In particular a simultaneous
matching to these enlarged reference ranges is impossible for any
class for which (1) holds.

For example set s=1/(Q²N²), feasible for Q²≤1/(100aN²). Either there
is scalar mass below 1/N or each residue exhibits a count excess by
some X≤Q²N³. The zero class alone always has such an excess.
This class includes every multiple of Q, not just scalars. An excess
somewhere in each class does not put four states into a prescribed
shrinking window, nor does this prove a scalar-gap bound.

## 2. Arithmetic of the cusp coefficients

For k≥0 put M_k=Σ_{d|Q} c_d(r)/d^(2k+1), so M₀=A and M₁=B.
Expanding the coprimality indicator by the arithmetic Möbius function
μ_ar and summing the geometric series gives
c_d(r)=Σ_{h|gcd(d,r)} h μ_ar(d/h). Therefore

    M_k = Σ_{h|gcd(Q,r)} h^(−2k) ∏_{p prime, p|Q/h}(1−p^(−2k−1)).

In particular 0<A≤Q. If gcd(Q,r)=1 then A≤1. For k≥1, the h=1
term alone gives M_k≥1−Σ_{n≥2} n⁻³≥3/4 by the integral test,
and M_k≤Σ_{n≥1} n⁻²≤2. This proves the assertions about λ, noting
that for Q=2,r=0 we have A=3/2 and B=9/8. All higher moments are
positive even though individual cusp contributions can have signs.

## 3. A truncated lower bound

Write u=a/s, E=N/s, ρ=exp(−πN), C=4πu. Then

    0<u≤1/100,   Q²s≤1/1000,   ρ≤a=us,   C<.13.

Write W(y)=F(0,y) and P(y)=W(y)−V(0,y). We use

    s W(s) ≥ exp(C(1−s²))(1−2ρ) ≥ 1,       W(s/2)≤4 W(s).

Indeed thermal S gives the first inequality by the vacuum alone,
and exp(C(1−s²))≥1+12u. The ratio W(s/2)/W(s) equals
2 exp(C(1+s²/2)) W(2/s)/W(1/s); the exponential and the last
ratio are each at most 4/3 by C(1+s²/2)<1/4, monotonicity of P
and 1≥V(0,1/s)≥1−2ρ.

For any function G(x,y) of period one in x use the normalized
projection

    G_r(y)=Q⁻¹ Σ_{j=0}^{Q−1} exp(−2πirj/Q) G(j/Q,y).

In particular V_r(y)=δ_{r,0}(1+exp(−4πy))−(δ_{r,1}+δ_{r,−1})exp(−2πy).
Orthogonality keeps precisely J≡r. Define

    T = V_r(s) + ∫_{0<Δ≤E, J≡r} exp(−2πsΔ) dμ.

The tail F_r(s)−T is at most ρ P(s/2)≤4ρ W(s).

Reduce j/Q=l/d in lowest terms. An integral matrix of determinant
one with bottom row (d,−l) and top row (α,β) sends l/d+is to
α/d+iY, Y=1/(d²s). Since S,T generate the modular group and
the absolute linear denominator multiplies under composition,

    s F(l/d,s) = d⁻¹ exp(C(d⁻²−s²)) F(α/d,Y).                 (2)

The generation fact also follows by applying the Euclidean algorithm
to the first column, using row additions and signed swaps.

Keep the j=0 contribution s W(s) intact. At each other cusp take
the real part after multiplying by the projecting phase. The vacuum
differs from 1 by at most 3ρ there, since Y≥10N. For r=0, every
scalar contributes nonnegatively at every such cusp. All other terms
have Δ≥1. For r nonzero assume the stated scalar condition, so
every term of μ has Δ≥Q²sN, since Q²sN≤1/10. In either case the
terms that can hurt are bounded in absolute total contribution by

    ρ P(Y/2) ≤ 3ρ d²s W(s).

Indeed for these terms YΔ≥N. Also Y/2>1 so thermal S gives

    P(Y/2) ≤ W(Y/2) ≤ 2d²s W(2d²s)
            ≤ 2d²s (1+W(s)) ≤ 3d²s W(s).

Only P is taken to be decreasing. This estimate absorbs an unknown
population into the full j=0 contribution, rather than assuming a
bound on it.

Multiply the projection by Qs. The exponential in (2) is ≤2.
Summing over nonzero cusps costs at most 6Qρ from the vacuum and
6Q²ρ s W(s) from the other terms. The tail costs 4Qρ s W(s).
Consequently the remaining coefficient of s W(s) is at least
1−8Q²ρ>0. Insert its thermal lower bound. The loss on replacing
that term by exp(C(1−s²)) is at most 2(8Q²ρ+2ρ).
Collecting the constant term of each dual vacuum by denominator d,

    Qs T ≥ Σ_{d|Q} c_d(r) exp(C(d⁻²−s²))/d − 20 Q²ρ
         = exp(−Cs²) Σ_{k≥0} C^k M_k/k! − 20 Q²ρ
         ≥ exp(−Cs²)(A+C B) − 20 Q²ρ
         ≥ A+12.4u B.                                         (3)

For the last step use C≥12.56u, A+C B≤Q+1 and
Cs²(Q+1)≤.001u. The combined losses are at most .021u,
whereas B≥3/4.

## 4. Cumulative comparison

Suppose (1) fails for the tested class. Put w=λu, v=w/s,
z=s/(1+w), h=2πw/(1+w). For the distribution restricted to
dimensions ≤E, the bound A_r(min(X,E))≤B_r((1+w)X+v) holds
for all X≥0 by monotonicity beyond E and a right limit at zero.
Integrate against 2πs exp(−2πs X) dX. Writing ν_r for the reference
measure, this gives

    T−V_r(s) ≤ ∫ exp(−2πz max(Δ−v,0)) dν_r(Δ)
              ≤ exp(h) [U_r(z)−V_r(z)].

Poisson summation gives (2) for U with a=0, as in 1240. At each
dual cusp its value differs from 1 by at most 8ρ: indeed
b=exp(−π/(9Q²z))≤ρ, and the absolute sum away from the origin
is at most ((1+b)/(1−b))²−1≤8b. This uses R∈[1,3] and is
independent of mixing. Thus Qz U_r(z)≤A+8Qρ.

Now exp(h)≤1/(1−2πw)≤1+7w. For r=0, V_r(s)−exp(h)V_r(z)≤0.
For the negative spin-one vacuum terms the cost per term is at most

    exp(h−2πz)−exp(−2πs) ≤ 7w + 2π(s−z) ≤ 8u.

So even allowing a further 7u for the signed variant below,

    Qs T ≤ (1+7w)(1+w)(A+8Qρ) + 23Qs u
         ≤ A + 8.07w A + 9Qρ + 23Qs u
         ≤ A + 12.2u B.

Indeed λA≤1.5B and Qs≤1/2000. This contradicts (3).

## 5. Signed-reference variant

Without the nonnegativity requirement, (1) still holds as a signed
comparison only. The only possible negative mass is at Δ=2 in
class zero, of magnitude at most one. The extension beyond E is
unchanged because E>2. Apply the integral identity to positive
and negative parts separately. Replacing the clipped exponential by
exp(h−2πzΔ) loses at most exp(h)−1≤7u on the negative part.
This is already allowed in §4. No transport interpretation is made
for a signed reference.

Run `python3 verify.py` for the rational estimates and independent
finite arithmetic checks. The infinite argument is analytic.
