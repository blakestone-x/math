# Exact 49π/80 aperture certificate for thin-helmet counterexamples

Companion to the main rigorous thin-helmet asymptotic in Bucur–Laugesen–Martinet–Nahon §5 (arXiv:2503.15385v1). Not a separate solved problem; this strengthens the explicit aperture bound without changing the main frozen proof.

Let θ=49π/80 and ℓ=31π/80. Then ν=π²/(4ℓ²)=1600/961. Write c=cosθ=−sin(9π/80). The standard rational bounds 333/106<π<355/113 and the alternating sine Taylor bounds give

    −347/1000 < c < −346/1000.

For explicit rational verification, put x_l=9·333/(80·106) and x_u=9·355/(80·113). The inequalities
    x_l−x_l³/6 > 346/1000,
    x_u−x_u³/6+x_u⁵/120 < 347/1000
follow by clearing positive denominators (or the exact arithmetic code below). Both polynomials used have positive derivative on [0,1], so they bound the actual sin(9π/80) from below and above respectively. Thus the bounds on c hold.

Use the smooth trial function

    u(t,φ)=sin t(1−cos t/5) cos φ

on the cap Cθ. Its mean vanishes by azimuthal symmetry. It need not satisfy Neumann boundary conditions to be admissible in the H¹ Rayleigh variational principle. Set z=cos t. Its t derivative is [z−(2z²−1)/5]cos φ and its azimuthal gradient component is −(1−z/5)sinφ. Since the azimuthal integrals of cos² and sin² coincide, λ=μ₁(Cθ) is bounded above by

    R(c) = ∫_c^1 N(z) dz / ∫_c^1 D(z) dz,

where

    N(z) = (z−(2z²−1)/5)²+(1−z/5)²
         = 26/25+(22/25)z²−(4/5)z³+(4/25)z⁴,
    D(z) = (1−z²)(1−z/5)²
         = 1−(2/5)z−(24/25)z²+(2/5)z³−z⁴/25.

Both integrands are nonnegative on [−1,1]. Using the interval for c,

    ∫_c^1 N ≤ U = ∫_{−347/1000}^1 N
                  = 48172813092572757/31250000000000000,
    ∫_c^1 D ≥ L = ∫_{−346/1000}^1 D
                  = 3621935084601657/3906250000000000 > 0,

and the exact strict difference is

    1600L−961U = 66695700938790123/31250000000000000 > 0.

Therefore λ≤R(c)≤U/L<1600/961=ν. The main rigorous nonresonant thin-helmet theorem then gives strict counterexamples at *exactly* the cap's area, for all sufficiently small positive strip widths, not merely nearby area. The area fraction is (1−c)/2, lying in (673/1000, 6735/10000); the illustrative decimal is approximately 0.67306. Consequently the unique thin-helmet transition aperture θ₁ satisfies θ₁<49π/80≈0.6125π. The old source's numerical estimate around 0.61π is credited; no claim exact numerical θ₁ is established.

Exact arithmetic minimal certificate:

```python
from fractions import Fraction as F
xl, xu = F(9*333,80*106), F(9*355,80*113)
assert xl-xl**3/6 > F(346,1000)
assert xu-xu**3/6+xu**5/120 < F(347,1000)
N = [F(26,25),0,F(22,25),F(-4,5),F(4,25)]
D = [1,F(-2,5),F(-24,25),F(2,5),F(-1,25)]
def integral(p,c):
    return sum(F(a,k+1)*(1-c**(k+1)) for k,a in enumerate(p))
U, L = integral(N,F(-347,1000)), integral(D,F(-346,1000))
assert U == F(48172813092572757,31250000000000000)
assert L == F(3621935084601657,3906250000000000)
assert 1600*L-961*U == F(66695700938790123,31250000000000000)
assert U/L < F(1600,961)
```

The certificate was independently evaluated with exact JS BigInt fraction arithmetic. Priority belongs to the same research program; no new separate count.
