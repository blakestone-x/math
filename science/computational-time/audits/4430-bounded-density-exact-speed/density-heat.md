# Quantitative killed density and seam overshoot flux for bounded-density centered real walks

Dec22. Centered real increments δ supported [−R,R], nondegenerate variance σ², bounded density p. Let Q forward, P reversed. Killed transition densities in strip (a,H), width ≍L, are defined for n≥1 (a.e. endpoint versions sufficient); n=0 point mass treated separately. Physical tilt exponent1. KMT primary Part II, 1976, Theorem1/1B, https://www.renyi.hu/~tusnady/gtpapers/gt44b.pdf previously directly checked, covers bounded iid increments. This is continuous counterpart of audited general integer kernel ledger.

## 1. Free density and tilted uniform heat bounds

Small exponential tilt p_q(x)=e^{qx}p(x)/m(q), |q|≤q0, has uniformly bounded compact density, variance bounded positive, mean μ(q)=O(q). Characteristic |φ_q(u)|≤e^{-cu²} near0 uniformly; away from0 compact gap <1 since density, infinity uniformly decays by uniform RL over compact weighted L¹ family. Plancherel uniform ||φ_q||₂. Thus for n≥2, ∫|φ_q|^n≤C/√n by near0 Gaussian and off-near0 factor ρ^{n-2}||φ_q||₂². Free density sup≤C/√(n+1), n=1 bounded p. Centered uniform free density LLT
 p^{*n}(z)=Gaussian_{σ² n}(z)+O(n^-1)
using characteristic Taylor near0, integrate O(n|u|³)e^-cn u², tails above. Exact tilt with q=c z/(n+1) sufficiently small (else displacement impossible) gives Gaussian-exponential upper density (C(n+1)^{-1/2}e^{-c z²/(n+1)}), including n=1 bounded support.

Uniform halfline survival under small tilt, positive initial gap d:
 P_q(τ>n)≤C min(1,(d+1)[(n+1)^-1/2+|μ(q)|]).
Proof stop strip (0,h), h~min(√(n+1),c/|μ|) with fixed small c; if d≥h trivial. Quadratic x(h−x) mean drift μ(h−2x)−Eδ²≤−c0, bounded overshoot implies Eτ≤C(d+1)h. Optional centered/drift position gives upper exit probability≤C(d+1)/h, survival requires upper exit or τ>n. Exactly prior argument, no lattice. This applies reverse as well. Split killed density into thirds, middle free sup, integrate initial and reversed terminal survival; change measure via q=c(y−x)/(n+1). For chosen adjacent-wall distances d_x,d_y,
 [
 p_n^{a,H}(x,y)le C(d_x+1)(d_y+1)(n+1)^{-3/2}(1+|y-x|/sqrt{n+1})² e^{-c|y-x|²/(n+1)}.
 ]
All n≥1 (small n bounded density, gaps d+1≥1, displacement bounded). One wall version drops one survival factor. Optimize for opposite-wall separation ≳L: upper C(d_x+1)(d_y+1)/L³; one-ended separated density C(d_x+1)/L². At n~L² one survival also gives uniform density C(d_x+1)/L² all endpoints. Integrating central bands length O(L) yields C(d_x+1)/L. Near-wall return fixed gap strip bound C(d_x+1)(d_y+1)/(n+1)^1.5. Killed Green unit-bin bound C(d+1) established independently in microscopic note; sufficient integrated parent visits for all variance sums.

## 2. Quantitative continuous killed semigroup and interior density

KMT on n≤C L² ln ln L gives sup discrete walk vs σ-Brownian at integer times O_A(ln L) except L^-A, Brownian unit-time modulus same. On scaling by L, ε=C_A ln L/L. Inner/outer Brownian strip shift ±ε sandwiches walk survival (allow path interpolation). Brownian survival probability difference ≤C ε uniformly starting x at diffusive times bounded below by b0L² (or b~C ln l): explicit uniformly differentiable sine series on widths≈1, starting outside inner gives outer survival O(ε). Thus for bounded Lipschitz continuous endpoint test, difference walk killed expectation vs BM O(ε)(||f||∞+Lip f), uniform all starts. Parameter strip shifts O(l) similarly O(a), no lattice phase. For halfline use reflection Gaussian formula.

For killed **density** at bulk target y whose distance to both walls ≥δL, δ inverse polylog or fixed, time n~bL² (b positive compact), reserve final r=floor L^{8/5} free steps. Difference density from permitting boundary exit in final r is exponentially small: condition first wall crossing in final segment (overshoot≤R), then target displacement≥δL−R. Remaining integer times m≥1 free density ≤C(m+1)^-1/2 exp(−cδ²L²/(m+1)) by §1, supremum m≤r exponentially small. Remaining m=0 cannot end at interior y, hence no atom. This holds as a.e. density via strong Markov integral; Brownian same with overshoot0 and Gaussian. At time n−r apply KMT coupling to free endpoint smoothing density p^{*r}(y−z), replace by Gaussian with uniform O(1/r); Gaussian derivative O(1/r), position error O(ln L) costs O(ln L/r), survival mismatch O(ln L/L) times sup C/√r smaller. Coupling failure arbitrarily polynomial. We get
 [
 p_n^{a,H}(x,y)=L^{-1}p_{n/L²}^{BM,(a/L,H/L)}(x/L,y/L)+O(L^{-8/5}ln L)
 ]
uniform all starts and bulk y (a.e. y suffices), both Q and P. For arbitrary widths W rather than L identical with W in place of L; target bulk compact. Brownian smooth semigroup estimates as standard. For t possibly very near fixed b choose compact interval in b.

## 3. Exact near-wall entrance and general central-band lower

Use lower killed harmonic V_wall(d)=d+EO_d (appropriate ladder for given walk, microscopic proof applies both signs), with V_wall(0+)=mean strict ladder height>0. For d in bounded positive range, stop at ≤0 or inward depth m=L^.6. Optional V gives inward probability V_wall(d)/(m+O(1)), uniformly including arbitrarily small d>0. Quadratic exit mean≤C(d+1)m; late τ>L^1.6 prob≤C(d+1)m/L^1.6. Late-enter continuation density to bulk y separated δL bounded uniformly all residual times by C(m+1)/(δL)^2 using one-wall estimate; normalized L² error O((d+1)m²/L^1.6 δ²)=O(L^-.4 polylog). Early entrance at depth m+O(1), apply §2 and BM Taylor at boundary: normalized L²/m times density equals inward spatial derivative of BM kernel plus O(L^-η poly(l)), as m/L=L^-.4, relative density error O(L^-.2 ln L), time perturb O(L^-.4). Multiply probability gives
 [
 L² p_n^{a,H}(a+d,y)=V_wall(d)partial_in p_b^{BM}(a/L,y/L)+O(L^-η poly(l))
 ]
uniform 0<d≤fixed R', bulk target, n=bL²+polylog, same halfline. Uniform all-target upper L²p≤C(d+1). Reflection and transpose valid because densities reverse exactly by product path integrals.

For any start distance d>0 to nearest wall, central band of fixed macroscopic fraction, n~bL², probability≥c_b(d+1)/L (interpret ≤constant). If d≥m=L^.6, BM point lower c_b d/L² to compact central targets plus §2 relative o(1), integrate length cL. If d<m, optional centered position gives ≥d/(m+R) inward-hit probability; for d<1 force single inward jump≥a0>0, giving ≥c(d+1)/m (if starting near m already trivial as d≥1). Exit time ≤C(d+1)m; late cutoff L^1.6 relative error O(m²/L^1.6), apply previous estimate after early inward hit. All constants uniform. This replaces point-site lower by band lower; no minimal positive lattice gap assumption.

## 4. Short-block polynomial lower and fixed-width near-wall return

For n~L²/(B ln L), start interior strip width ~L, target fixed-width band at gap in [1,2] below upper, prove probability≥L^-C uniformly even starting arbitrarily close wall. Partition horizon into m≍ln L blocks of length ≍ℓ², ℓ=L/ln L, with interior bands of length cℓ spaced along path from initial inward location to target inward location, centers move ≤Cℓ per block. Each intermediate block stays in a substrip of width Cℓ inside original strip, both start/target bands at fixed fractional margins, so §2 scaled to ℓ gives density ≥c/ℓ on next band uniformly (BM heat positive compact), integrate constant probability. First if initial near wall (<cℓ), use inward gambler to depth εℓ (force inward from d<1); chance≥c/ℓ, expected exit time≤C(d+1)εℓ, relative late-exit at block time ℓ² ≤C ε²; choose ε small to preserve c/ℓ (for d>εℓ start already interior). Remaining portion of block length comparable ℓ² moves to first band with constant chance by §2. Last density from final band to fixed near-wall target via reversed first-block argument: for each target y in fixed-width near-wall band, reverse start gap bounded below1 has inward-hit probability≥c/ℓ, remaining point density ≥c/ℓ by bulk §2; forward density≥c/ℓ², integrate fixed width. Thus overall ≥c^m ℓ^-3≥L^-C. No quantitative tiny BM probability relative error needed. If strip lower and upper shift arbitrary constants, same.

Near-wall return within times n∈[C ln L,2L²/(B ln L)], starting fixed gap range [1,2], target same fixed near-wall band, lower other wall distance ≳L: split thirds with ℓ~√n small fraction of L, gambler inward to εℓ and early survive band as above gives each forward/reverse band mass ≥c/√n, middle density between two band sites ≥c/√n by §2 on substrip width ≍√n. Integrate convolution first & last ⇒ near-wall density≥c n^-3/2 at fixed target endpoints, hence fixed-width band probability ≥c n^-3/2. As n→∞ all errors relative small. If upper gap1 desired from arbitrary old root, target [H−2,H−1] avoids gap0; suffix expected unweighted count≤C constant by raw many-to-one, near-wall suffix upper density integral gives summable n^-3/2 for second-moment bounds.

## 5. Exact upper overshoot seam density and aggregate flux

Forward walk Q, upper seam H, exit overshoot o∈[0,R] at time t density
 h_{t,o}(x)=∫_{d>0}p(d+o)p_{t-1}^{strip}(x,H−d)dd,
d+o≤R. For t=1 formula point mass parent x handled separately. At t=bL²+polylog, x bulk, transpose and §3 from near-upper reversed walk give
 L² h_{t,o}(x)=λ(o)∂_in p_b^{BM}(x/L,upper)+O(L^-η poly(l)),
λ(o)=∫_{d>0}p(d+o)V_dual(d)dd.
Here V_dual is killed depth harmonic of reverse upper endpoint, equivalently forward Q killed below0. Uniform o a.e. because p bounded and finite integration. All-time h_{t,o} from bulk x with margin δL bounded C/(δ²L²) via one-ended separated density integrated d; t=1 direct zero for bulk separated. Near-seam parent bin point density sup≤C(z+1)/(δ L)² by one-ended bound. 

Exact aggregate ∫_0^R λ(o)do=σ²/2: V_dual(x)=0 for x≤0, slope1 at +∞ (with exponential renewal residual). Write Q−I=∂² R_rev, compact nonnegative centered ramp of mass σ²/2 (sign reversal changes first moment not mass). Let F=R_rev*V_dual; F''=(Q−I)V_dual is nonnegative on x≤0, zero on x>0 by killed harmonic, vanishes far left, bounded locally. F affine slope σ²/2 at +∞, slope0 at −∞. Integrate F'' to get σ²/2. Direct integral x≤0 of QV_dual: ∫_{o≥0}∫_{d>0}p(d+o)V_dual(d)dd do exactly aggregate λ. This avoids any differentiability of V at0; distribution convolution handles jump. Brownian ordinary sine profile integration therefore yields aggregate rare flux K e^-Kb/2, K=σ²π²/2, same as lattice physical model.

Status: complete continuous heat density, short-block band lower, exact overshoot flux under bounded density, independently internally cold audited. This supplies actual stationary profile/local and rare transfer inputs. This note is a component of [theorem.md](theorem.md).