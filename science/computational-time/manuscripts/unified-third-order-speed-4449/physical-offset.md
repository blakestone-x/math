# Unified physical third-order constant: two arithmetic spans and entropy offsets

Dec22. Algebraic synthesis of the audited lattice, periodic, finite-type irrational affine and continuum/spread-out/strongly nonlattice (and polynomial nonaffine independently internally audited) formula regimes. This is a consequence, not new proof beyond scope. Express all in physical tilt exponent1 coordinate, eliminating arbitrary lattice unit β.

Let L=ln N, K=π²σ²/2, κ0=π²/2, c=EO,C=Ee^-O for one-step tilted ascending overshoot in physical coordinate. Let γ_phys be the unrestricted derivative log reward constant when nonarithmetic, or average periodic reward over one physical logarithmic period when arithmetic. Define h as maximal positive span of support **differences** (support contained in a+hℤ; h=0 when nonaffine), and d as maximal positive origin-lattice span (support contained in dℤ; d=0 nonarithmetic). If d>0, h=Dd for integer D≥1; if h=0 necessarily d=0. Define continuous extensions at0:
 A(h)=ln[(1−e^-h)/h]+1−h/(e^h−1), A(0)=0,
 B(d)=ln[2sinh(d/2)/d], B(0)=0.
Then in every established regime the same physical formula holds:
 [
 v_N=-K/L²+6Kln L/L³+2K[γ̄_{phys}-ln(4κ0/C)+c-mu_3/(3σ²)+A(h)+B(d)]/L³+o(L^{-3}).
 ]
Scope of proof remains union of those regimes, not arbitrary nonarithmetic p. 

## Exact rescaling algebra

Let dimensionless coordinate X with physical X_phys=u X, β=e^u, so L_dim=lnN/u, l_dim=ln L_dim/u, K_dim=K_phys/u², c_dim=c_phys/u, μ3_dim/(3σ²_dim)=μ3_phys/(3uσ²_phys), C invariant. Derivative 𝒟_phys=u 𝒟_dim. If E ln(1+s𝒟_dim)=s logβ(1/s)+s γ_dim(logβ 1/s)+o(s), then substituting s u:
 E ln(1+s𝒟_phys)=s ln(1/s)+s[u γ_dim(logβ(1/(s u)))−ln u]+o(s).
Thus averaged/constant γ_phys=u γ_dim−ln u. Physical fine coefficient from dimensionless formula
 −K_dim/L_dim²+6K_dim l_dim/L_dim³+2K_dim[γ_dim−logβ(4 C_*dim)−g_dim]/L_dim³
equals physical leading and loglog terms plus offset
 u γ_dim−ln(4 C_*dim)−u g_dim−3ln u
 =γ_phys−ln(4 C_*dim)−u g_dim−2ln u.
The −3ln u arises from rescaling 6K_dim l_dim, not missing phase.

Origin-lattice case choose unit u=d, D=h/d. Dimensionless C_*dim=D κ0/[(1−e^-h)(1−e^-d)C],
 u g_dim=h/(e^h−1)−d/2−1−c_phys+μ3_phys/(3σ²_phys).
Insert:
 offset=γ_phys−ln(4κ0/C)+c−skew
 +ln[(1−e^-h)/h]+ln[(1−e^-d)/d]+d/2+1−h/(e^h−1)
 =baseline+A(h)+B(d).
Valid D=1 and all periodic D≥2.

Irrational affine case choose unit u=h, d=0. Dimensionless C_*dim=κ0/[(1−e^-h) h C],
 u g_dim=h/(e^h−1)−1−c+skew.
Insert yields baseline+A(h), no B. Nonaffine continuum h=d=0 already physical baseline, no offsets. 

## Entropy and holding interpretation

Let π_h density e^-x/(1−e^-h) on [0,h], U_h uniform. Eπ_h x=1−h/(e^h−1), so
 D_KL(π_h||U_h)=ln[h/(1−e^-h)]−Eπ_h x=−A(h)≥0,
strict h>0. B(d)>0 for d>0 by sinh x>x. Thus fixed-time grid spacing contributes negative entropy penalty A(h), while true arithmetic ladder origin contributes positive B(d); these distinct effects explain different periodic vs affine limits.

Independent singleton holding of original active family (one zero child with prob 1−λ, otherwise original). Embedded nonzero tilted walks preserve ascending ladder J,O,c,C, skew ratio μ3/σ², and derivative distribution 𝒟 by active-tree stopped killed-harmonic conditional projection, so γ_phys preserved; K scales λ. For origin-lattice period h=Dd, holding makes difference span d, origin span unchanged, normalized fine offset gain A(d)−A(Dd) equal d times discrete geometric KL in earlier dimensionless formulas (direct algebra). For finite-type irrational affine original with h>0,d=0, adding zero hold makes differences dense (h'=0), and modulus polynomial gap follows finite-type irrational ratio of original offset and grid difference; then gain −A(h)=KL(truncated exponential||uniform)>0. No uniform λ→1 statement. For already nonaffine h=d=0, holding preserves offset (if both laws in proved scope). 

This synthesis makes the lattice/affine/nonaffine distinction transparent and is directly checkable by algebra. Polynomial theorem audit has passed and is published in [4446](../../audits/4446-bounded-polynomial-gap-exact-speed/theorem.md); no new priority assertion.
## Important overshoot convention and explicit checks
For d>0 origin lattice, O is **arithmetic** equilibrium residual: P(O=j d)=P(J>j d)/E(J/d), j≥0; for d=0 nonarithmetic, O has continuous density P(J>y)/EJ. In both cases c=EO,C=Ee^-O in physical units. In particular pure ±d walk has J=d and O=0 (not continuous uniform [0,d]). This distinction is already encoded in each lattice/continuum theorem's C,c and must not be erased in the unified notation.

Pure symmetric ±d tilted step: h=2d, origin d, C=1,c=0, μ3=0. Dimensionless β=e^d, periodic constant C_*dim=2κ0/(b2 b0)=β C_β with C_β=π²β²/[(β−1)^2(β+1)], g_*dim=2/(β²−1)−1/2−1/lnβ=g_β−1. Inserting into physical conversion gives exactly baseline γ_phys−ln(4κ0)+A(2d)+B(d), confirming +B(d) sign. Independent singleton holding leaves d and derivative/ladder/skew constants, h becomes d. Gain A(d)−A(2d)=ln[2/(1+e^-d)]−d/(e^d+1), exactly KL of geometric π=(β/(β+1),1/(β+1)) versus uniform. Dividing by d gives β/(β+1)−logβ((β+1)/2), the original dimensionless held-vs-period contrast. This checks all signs including γ_phys=dγ_dim−ln d.

Affine irrational example normalized physical support {a−1,a}, a∈(0,1) finite-type irrational, tilted probabilities a and1−a centered; h=1,d=0, no B. Fine offset baseline+A(1), A(1)=ln(1−e^-1)+1−1/(e−1)≈−0.04065; independent holding adds atom0, differences include a and1, polynomial modulus-gap by finite-type ratio, h'=d'=0, gain ≈0.04065. Nonaffine algebraic example support {−√2,0,1} with centered positive probabilities: both h=d=0, ratio of differences finite-type algebraic→polynomial modulus gap, physical offset exactly continuum baseline. No arithmetic correction from the discrete atom nature itself; only exact difference/origin spans.
