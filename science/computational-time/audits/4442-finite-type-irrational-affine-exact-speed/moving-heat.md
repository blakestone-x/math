# Affine-lattice heat, moving compatibility, and real overshoot flux

Dec22. Centered bounded tilted Q support finite in a+ℤ, difference gcd1, a irrational (heat itself does not require finite type), reverse P in −a+ℤ. Physical base β. At time n from x, position x+n a+ℤ. Incoming exact nonstrict lower/upper harmonic V from microscopic note (real d>0, V(0+)>0). This is explicit heat gate for actual affine-lattice stationarity/local/adaptive transfer, not final speed.

## 1. Uniform free point LLT and heat bounds on moving grid

Write j=δ−a integer law with support-difference gcd1 and mean −a. For q-small exponential tilt same support, mean μ(q) for δ bounded O(q), variance positive uniform. Characteristic on [-π,π] modulus1 only at0, off-near-zero compact gap<1; centering quotient phase e^{iat} irrelevant modulus. Fourier local CLT for integer sum of j after centering gives
 P(S_n=z)= Gaussian_{σ² n}(z)+O(n^-1)
uniform compatible z∈n a+ℤ, zero otherwise (for tilted version sup≤C/√(n+1)). Standard Taylor characteristic near0 (variance, bounded cubic) integrated O(n|u|³)e^-cn u²; tails exponential. Exact small tilt q=c z/(n+1) yields compatible point upper C(n+1)^-1/2 exp(−c z²/(n+1)); unit bins contain at most two points, same bound with fixed constant.

Uniform one-wall survival under tilt ≤C min(1,(d+1)[(n+1)^-1/2+|μ(q)|]), proof gambler strip h=min(√(n+1),c/|μ|) and centered quadratic drift minus variance, bounded overshoot, optional position and time. Three-block split killed path point uses reverse terminal sum on correctly moving grid (reverse increments −a, from y at n to class x+(n-k)a), middle free point sup, two survival factors. Tilt back gives compatible point upper
 C(d_x+1)(d_y+1)(n+1)^-3/2(1+|y-x|/√(n+1))² exp(−c|y-x|²/(n+1)).
Same for unit bins. One-ended version drops factor. Opposite-wall separation ≍L ⇒ C(d_x+1)(d_y+1)/L³, one-ended C(d_x+1)/L², diffusive uniform all-target bin upper C(d_x+1)/L². Integrated parent visits unit bins via killed Green from microscopic proof. No density assertion.

## 2. KMT killed continuous tests and compatible interior point LLT

KMT bounded iid invariance: discrete walk vs σ-BM on n≤C L² ln l sup O_A(ln L) except L^-A, Brownian mesh correction. Inner/outer strip survival difference O(ln L/L) for b≥b0 by Brownian smooth sine-series (halfline reflection), endpoint bounded Lipschitz tests same error. No phase.

At n~bL² compatible target y distance≥δL from walls (δ inverse polylog), reserve last m=L^1.6 steps free. Original walk path hitting wall in reserve but ending y costs exp(−cδ²L^.4) by first exit and compatible free point upper (incompatible suffix zero; m=0 target interior cannot be wall). Brownian same. Conditional midpoint z always class x+(n−m)a so target y−z automatically compatible m a+ℤ. Free last point LLT Gaussian plus O(1/m) uniformly; KMT midpoint error O(ln L) ×Gaussian derivative O(1/m), survival mismatch O(ln L/L) ×sup 1/√m. Therefore
 p_n^{strip}(x,y)=L^-1 p_b^BM(x/L,y/L)+O(L^-1.6 ln L)
for compatible starts, targets and times, uniform all starts and bulk y, reverse also. No factor D because spacing one at each time; absolute grid shifts n a do not affect spacing. Incompatible points zero. Local scale ℓ replace L.

Near-wall fixed bounded positive gap d (real, can approach0), stop killed depth process on ≤0 or ≥m=L^.6, inward hit probability V_wall(d)/(m+O(1)) by exact harmonic, lower V(0+)>0, upper d+R. Exit mean≤C(d+1)m; late cutoff τ>L^1.6. Early stopped z has correct time-specific grid (z−x≡aτ or reverse), hence remaining kernel compatible automatically. Apply bulk LLT and BM Taylor, late-enter continuation one-ended separated upper C(m+1)/(δL)^2. Gives
 L² p_n(lower+d,y)=V_wall(d) ∂in p_b^BM(lower/L,y/L)+O(L^-η poly(l)),
uniform d∈(0,R'] and compatible bulk targets, n=bL²+polylog. Halfline, reflection and point transpose hold because sum over moving grids reverses path exactly. No need V continuity (may jump); coefficients exact harmonic. 

Central band lower from arbitrary d>0: if d≥m, compatible point BM lower c d/L², relative error little, sum ≍L compatible targets; if d<m, force one inward step for d<1 then gambler inward≥c(d+1)/m, quadratic late cutoff relative O(m²/L^1.6), remaining diffusive good. Thus probability≥c(d+1)/L (≤constant). One-wall upper same.

Short block t~L²/ln L: chain O(ln L) compact interior bands of length ≍ℓ=L/ln L; at each intermediate time restrict to grid x+s a+ℤ, cardinality ≍ℓ. First inward gambler (force from d<1) cost c/ℓ, subsequent compact point lower c/ℓ and band mass constant, last reverse near-wall exact compatible point c/ℓ² or fixed-width band (choose width≥2 to ensure a point). Product L^-C. Near-wall residual return split thirds ℓ~√t: first and reverse endpoint band mass c/√t, middle compatible density c/√t, point lower c t^-3/2. Target fixed gap in [1,3] chosen compatible by rounding down within1; suffix endpoint first moment bounded e^const. All prior strong mass/reciprocal lower arguments use this adjustment only.

## 3. Actual upper seam crossing point coefficient (real overshoot)

For root x and seam H real, overshoot o∈[0,R] at time s possible only when H+o∈x+s a+ℤ. For such o, last step
 H_s,o(x)=Σ_{δ>o} pδ p_{s-1}^{kill}(x,H−(δ−o)),
with δ=o boundary parent excluded (d=0 killed). For every δ nonzero summand, parent point compatibility automatic because δ∈a+ℤ. Transpose near-wall reverse entrance gives L² H_{T-n,o}(x)=λ(o)∂in p_b(x/L,upper)+O(L^-η poly(l)+(n+1)/L²) for bulk root, n≤polylog, uniformly eligible o. λ(o)=Σ_{δ>o} pδ Vdual(δ−o), right convention at δ=o set V0=0. λ bounded nonincreasing in o (V increasing), so BV despite jumps. Aggregate ∫_0^R λ(o)do=σ²/2 by compact centered ramp convolution against dual depth harmonic (slope1 at positive infinity, 0 below); integral of killed loss on negative halfline. All-time crossing mass per eligible overshoot ≤C δ_bulk^-2/L² from one-ended separated point upper, at most fixed #o each time. Parent near-seam unit-bin visits same bounds. This supplies weighting of continuum all-time marked exact-tip measure in actual fixed-time rare kernel; no compatible-time subset sum (unique irrational time for exact height). Fresh adaptive proof separate.