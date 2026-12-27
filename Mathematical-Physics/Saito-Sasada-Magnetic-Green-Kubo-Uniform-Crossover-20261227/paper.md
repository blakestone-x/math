# Exact magnetic-field/long-time Green–Kubo crossover for noisy harmonic lattices
AI-assisted manuscript dated 27 December 2026. Two independent internal mathematical/source audits passed; priority provisional. No experimental or hardware claim.

## Source and prior
K. Saito and M. Sasada, *Thermal conductivity for coupled charged harmonic oscillators with noise in a magnetic field*, Comm. Math. Phys.361 (2018)951–995 DOI10.1007/s00220-018-3198-5, arXiv:1706.09668v3 https://arxiv.org/pdf/1706.09668. Theorem1.3 p8 proves fixed nonzero field t^{1/4} Green–Kubo divergence for d=1,d*=2, log t for d=2, bounded limsup for d≥3; Remark1.4 credits B=0 t^{1/2}, log t, bounded. Their Proposition2.7 Eq2.2 p17 and inversion §2.6 Eq2.5 p21 are exact prior, as is the nonoscillatory slow mode at fixed field. We evaluate those exact expressions uniformly over every bounded field B=B_t during the observation-time limit, deriving crossover function, exact constants, monotonicity and cusp; d=2 all-field log asymptote and d≥3 exact uniform limiting value. This is a genuine mathematical extension of the fixed-field result, not a claim of newly discovering either anomalous exponent or the underlying solvable kernel. Source uses fixed field and noise preserving energy, special harmonic model. The field here is constant in time for each trajectory, its value allowed to depend on the observation horizon; not time-dependent driving. Fix γ>0 and energy density E>0. Thermodynamic limit N→∞ is always taken first at each t,B, matching source, no simultaneous finite-volume crossover claim.
Related prior Saito–Sasada–Suda, *5/6-superdiffusion of energy for coupled charged harmonic oscillators in a magnetic field*, CMP372 (2019), arXiv1808.01040, weak stochastic perturbation and kinetic limit, different from this fixed γ joint weak-field observation-time limit. Also source earlier theoretical/simulation fixed-field work credited. Direct conventional exact source and weak-magnetic crossover searches found source and kinetic sequel, no matching uniform crossover theorem. Author Sasada research list https://sites.google.com/view/makikosasada/research surveyed. Current live repo exact ID query zero at start; specialty archive direct screening incomplete and priority provisional. No claim of first thermodynamic mechanism or applied material prediction.

## 1. Main results and exact normalization
Use the source microcanonical Green–Kubo quantity κ_B(t)=lim_{N→∞} E_{N,E}[(Σ_x J_{x,x+e1}([0,t]))²]/(2E² t N^d). Model uniform charges, d spatial lattice dimensions, d*=2 internal oscillator coordinates. Let b=|B|√t and
H(x)=∫_0^1 (1-v)e^{-xv}dv (x≥0, H(0)=1/2).
Define continuous positive function on b≥0
F_γ(b)=(1/(4π))∫_R [2u²/(b²+4u²)] {H(γu²(1+b/√(b²+4u²)))+H(γu²(1−b/√(b²+4u²)))} du,
where values at u=b=0 immaterial. Then for d=1,
κ_{B_t}(t) ∼ √t F_γ(|B_t|√t)
for EVERY bounded sequence of field magnitudes B_t, t→∞. Exact limits:
F_γ(0)=1/(3√(πγ)),
F_γ(b)=F_γ(0)−b/16+o(b) as b↓0,
F_γ is strictly decreasing on [0,∞),
F_γ(b)∼ [4Γ(3/4)/(5π(2γ)^{3/4})] b^{-1/2} as b→∞.
Thus B_t√t→∞ yields κ∼[4Γ(3/4)/(5π(2γ)^{3/4})] t^{1/4}|B_t|^{-1/2}, including fixed B≠0 and genuine vanishing-field crossover. B_t√t→0 yields prior zero-field exponent with exact coefficient.
For d=2, put h_t=max(t^{-1/2},(|B_t|²/t)^{1/4}). For every bounded B_t,
κ_{B_t}(t) ∼ (1/(8πγ)) log(1/h_t).
At B=0 coefficient of log t is 1/(16πγ), for any fixed nonzero B it is 1/(32πγ); for B_t=t^{-a+o(1)}, a≥0, coefficient is (1/(8πγ)) min(1/2,(1+2a)/4). 
For d≥3, every bounded B_t has exact finite limit independent of sequence and field:
κ_{B_t}(t) → γ/4+(1/(2γ))∫_{[-1/2,1/2]^d} sin²(2πθ_1)/ω_θ^4 dθ,
where ω_θ²=4Σ sin²(πθ_i). This strengthens the fixed-field bounded limsup statement but the zero-frequency resolvent identity is immediate from prior Eq2.2.
For d*>2 source has exactly d*−2 unaffected coordinate directions; all magnetic-plane asymptotics above apply after factor replacement 1/2→2/d*², independent zero-field term coefficient (d*−2)/d*², and noise γ/(2d*). This is an exact decomposition, not claiming magnetic exponent for total d1 quantity when unmagnetized coordinates dominate.

## 2. Exact prior kernel and uniform elementary bounds
Work on centered torus θ∈[-1/2,1/2]^d. Set w(θ)=sin²(2πθ_1)/ω², p=γω², B≥0 (kernel depends only B²). Source Eq2.2 gives C∞(s)/E²=(1/2)∫ w K_B(s,ω)dθ in d*=2. Source p14 derives exact κ_B(t)=γ/4+(1/E²)∫_0^t(1−s/t) C∞(s)ds, noise term γ/(2d*)=γ/4. Therefore
κ_B(t)=γ/4+(1/2)∫w J_t(B,ω)dθ,
J_t=∫_0^t(1−s/t)K_B(s,ω)ds.
At B=0 Eq2.2/Remark2.8 gives K_0=e^{-ps}. For B>0 and ω>0, let α,ζ≥0 solve
α²−ζ²=B²−p²+4ω², α²ζ²=p²B².
Then source Eq2.5 says
K_B(s,ω)=A e^{-ps}cos(αs)+D e^{-(p+ζ)s}+D e^{-(p−ζ)s},
A=(ζ²+B²)/(α²+ζ²), D=(α²−B²)/[2(α²+ζ²)], A+2D=1.
All are real. For ω>0,B>0, α²>B² by evaluating quadratic x²−(B²−p²+4ω²)x−p²B² at x=B² (negative −4B²ω²), so ζ=pB/α<p and A,D≥0. For small ω uniformly in bounded B, α²≍B²+ω² (as p²=O(ω⁴), root formula), and
0≤D≤C min(ω²/B²,1),
p−ζ≍γ ω⁴/(B²+ω²).
In fact α²−B²=4ω²−(p²−ζ²)≤4ω² and denominator≥B². Source Eq2.6 yields exact
p²−ζ²=8p²ω²/[Z(1+√(1−16p²ω²/Z²))], Z=B²+p²+4ω²,
and dividing by p+ζ∈[p,2p] proves two-sided estimate for all ω in lattice range and bounded B, with constants possibly depending γ,d. Since p²≤Cω² in this compact ω range, Z≍B²+ω². The same estimate p−ζ≍ω⁴/(B²+ω²) remains meaningful when B=0 via separate kernel e^-p, where p=γω². For ω away0 all real decay rates bounded uniformly below for bounded B. 
Define I_t(r)=∫_0^t(1−s/t)e^{-rs}ds=t H(tr)=1/r−(1−e^{-tr})/(t r²) for r>0. Complex version r=p−iα applies; real part gives oscillatory kernel. Thus
|I_t(p−iα) real|≤ p/(p²+α²)+2/[t(p²+α²)].
Trivially also ≤I_t(p)≤min(t/2,1/p). The full stationary time integral at any fixed nonzero ω is
A p/(p²+α²)+D/(p+ζ)+D/(p−ζ)=1/p
by evaluating source rational transform P/Q at Laplace variable0 (numerator p*4ω², denominator p²*4ω²). All three terms nonnegative, hence every real stationary component bounded by 1/p and oscillatory envelope ∫|...|≤1/p. Therefore |J_t|≤2/p uniformly, and each finite-versus-infinite error is bounded relatively by 1/(t r_min) for real terms, 2/(t p) for oscillatory term:
|J_t−1/p|≤(C/p) [1/(t(p−ζ))+1/(tp)]
(with B=0 use exact I_t(p)). This inequality is crucial for d≥2; no Tauberian inversion of signed correlations or exchange of nonuniform limits.

## 3. One-dimensional finite-b crossover
Write θ=k/(2π) with k∈[-π,π] and ω=2|sin(k/2)|, w=cos²(k/2)→1 at low k. Let k=u/√t. If B√t→b finite, for fixed u≠0, ω√t→|u|, p t→γu², α√t→√(b²+4u²), ζ t→γu² b/√(b²+4u²), D→2u²/(b²+4u²). These follow the explicit root formula and ζ=pB/α. For b=0 inclusive B_t=0 subsequences give exact same limits for summed real kernel. A bounded. Oscillatory time integral divided by t equals ∫_0^1(1-v)e^{-ptv}cos(tα v)dv→0 for B_t>0 because tα→∞ at u≠0. This follows by dominated convergence of smooth amplitude to fixed amplitude in L¹ and Riemann–Lebesgue (or integration by parts). The two real integrals/t converge to D_*(u) times H at stated two rates.
For uniform dominated convergence over u, use |J_t|/t≤min(1/2,2/(pt)) since |K_B|≤1 (A+2D=1, rates nonnegative), and full integrability bound 2/p above. Since ω≥c|k| on centered torus, bound C/(1+u²); extend by zero outside [-π√t,π√t]. Thus limit κ/√t equals F_γ(b), prefactor 1/(4π) from half microscopic coefficient and lattice measure. Function F continuous and finite via same bound or direct real kernel. At b=0 D=1/2, rates identical, ∫ H(γu²)du=√(π/γ)∫_0^1(1-v)v^{-1/2}dv=4√(π/γ)/3, giving exact F0.

Monotonicity/cusp: for fixed u≠0 set x=γu², z=b/√(b²+4u²)∈[0,1), and note integrand
f_x(z)=(1−z²)/4 [H(x(1+z))+H(x(1−z))].
Since D=2u²/(b²+4u²)=(1−z²)/2, the actual integrand of F equals 2 f_x(z); equivalently define G_x(z)=2 f_x(z)=(1−z²)/2[H(x(1+z))+H(x(1−z))].
Using H(y)=1/y−(1−e^{-y})/y², straightforward rearrangement gives
G_x(z)=1/x−x^{-2}∫_0^x e^{-v}[cosh(vz)+z sinh(vz)]dv.
Every integrand in the correction strictly increases in z≥0 for v>0, so G strictly decreases, and F strictly decreasing. It is positive from original expression. Furthermore
0≤G_x(0)−G_x(z)≤z² x^{-2}∫_0^x (1−e^{-v})dv≤z²/2,
because cosh(vz)−1+z sinh(vz)≤z²[(cosh v−1)+sinh v]=z²(e^v−1) by nonnegative power series and 0≤z≤1. For b→0 substitute u=b y. For fixed y, x→0, z=1/√(1+4y²), H→1/2, so G_x(0)−G_x(z)→z²/2. Dominated by 1/[2(1+4y²)], integrable. Thus [F(0)−F(b)]/b→(1/(4π))∫_R 1/[2(1+4y²)]dy=1/16. This rigorous cusp is independent of γ under source normalization.

## 4. One-dimensional large-b and matching
Assume bounded B>0, b=B√t→∞, h=(B²/t)^{1/4}→0, h/B=b^{-1/2}→0. Rescale k=h u. For each fixed u≠0, ω/h→|u|, p²/B²→0 and ω²/B²→0, so α/B→1 and from exact identity above
t(p−ζ)→2γu⁴,   (B²/h²) D→2u².
The second follows α²−B²=4ω²−(p²−ζ²)=4ω²+o(ω²) and α²+ζ²∼B². Thus integrated slow branch D I_t(p−ζ), normalized by t h³/B² after spatial substitution, converges to integrand 2u² H(2γu⁴).
For domination in the rescaled range |u|≤π/h, use ω≍h |u| and bounds D≤C min(ω²/B²,1), t(p−ζ)≥c tω⁴/(B²+ω²). Then integrand (B²/h²) D H(t(p−ζ)) ≤C min(u²,b) min(1,(1+u²/b)/u⁴). If u²≤b this is bounded C min(u²,u^-2) for u≠0; if u²>b≥1, ≤C/u². Thus common integrable envelope. The other real branch D I_t(p+ζ) has integrated absolute bound ≤C∫ min(ω²/B²,1)/ω² dk≤C/B (bounded B including >1), negligible relative t h³/B²=t^{1/4} B^{-1/2}=√b/B. Oscillatory branch integrated bound O(1+1/(tB)): on fixed small |k|, α²≥c(B²+ω²), first term p/(p²+α²)≤C, second ≤C/[t(B²+k²)] integrates O(1/(tB)); outside that neighborhood p bounded below gives constant. Also negligible at large b. Hence
κ_B(t)/(t^{1/4}B^{-1/2})→(1/(2π))∫_R u² H(2γu⁴)du.
Using ∫_R u² e^{-a u⁴}du=(1/2)Γ(3/4)a^{-3/4} and ∫_0^1(1-v)v^{-3/4}dv=16/5 gives exact displayed constant.
Similarly F(b) for b→∞: rescale u=√b y. D~2y²/b, slow rate γb y²(1−b/√(b²+4b y²))→2γy⁴, fast term integral O(1/b) after original variables (bound D≤C min(u²/b²,1), H(γu²(1+z))≤C min(1,u^-2)). The same domination C min(y²,y^-2) for b times D H(slow) gives √b F(b)→same constant. For exact uniform equivalent on arbitrary bounded B_t, every sequence t→∞ has subsequences b_t→b∈[0,∞] and each satisfies equivalent via finite-b continuity or large-b matched asymptotic. Hence whole relative error→0, F positive. Neither zero-field plus perturbative expansion nor fixed-field asymptotic used outside its valid regime.

## 5. Two-dimensional logarithmic crossover and higher
Use k=2πθ on centered cube, |k|=r, near zero ω∼r, w∼(k_1/r)² uniformly in direction. Put h=max(t^-1/2,(B²/t)^1/4). For any fixed L≥1 and r≥Lh, the rate bound implies t(p−ζ)≥c min(t r²,t r⁴/B²)≥c L² (B=0 exact separately). Also tp≥c L². Thus J_t=(1/p)[1+O(L^-2)] uniformly on this outer region by §2 error. Integrate w/p: for d2, polar factor ∫cos²(angle)dangle=π, normalized k measure (2π)^-2 and 1/2 prefactor; lattice relative correction O(r²) near0 produces O(1). Consequently outer contribution=(1+O(L^-2))/(8πγ) log(1/h)+O_L(1), where signed relative error is bounded. 
Inner r≤Lh: if B√t≤1 then h=t^-1/2 and |J_t|≤t/2 gives O(L²). If B√t≥1 then h=(B²/t)^1/4 and real branches bounded by tD ≤C t r²/B²; disk integration gives O(t(Lh)^4/B²)=O(L⁴). Oscillatory contribution absolute over full torus bounded O(1) in this regime: near zero p/(p²+α²) bounded, second bound [t(B²+r²)]^-1 integrates O(t^-1 log(1+1/B²)), bounded since B≥t^-1/2. Away p≥c. Thus inner part O_L(1) for either branch. Since B bounded, h→0, divide by log and let L→∞ after t, exact d2 result.
For d≥3, |w J_t|≤2w/p integrable near zero (radial r^{d−1}/r²), and at every k≠0 the error J_t−1/p→0 uniformly for bounded field since p−ζ≥c(k)>0. Dominated convergence gives limiting κ independent of B and the stated integral. The d*>2 source Eq2.2 adds (d*−2) ordinary diffusion channels; dividing E² gives exact decomposition in §1. No exchange of N limit with t or changing B along a given dynamics.

This theorem gives a controlled mathematical interpolation between prior anomalous transport exponents and distinguishes three-dimensional behavior. It does not imply a real material conductivity prediction, measured field effect, or physically validated device. Source stochastic model only.
