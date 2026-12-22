# Exact third-order speed for bounded strongly nonlattice branching-selection

Dec22. Internally independently cold-audited theorem assembly. This strictly extends bounded-density and spread-out versions by direct interval-measure methods, allowing singular strongly nonlattice laws whose every convolution is singular. No external peer review or priority claim.

## Theorem

Let iid offspring families be nonempty, size bounded by M, displacements δ bounded in fixed [−R,R], arbitrary sibling dependence. Work in physical critical-tilt coordinate: expected tilted child measure
 p(dδ)=E Σ_child e^δ 1_{δ∈dδ}
 is a probability measure, centered, variance σ²>0, third moment μ3. Suppose **strong nonlattice Cramér condition**
 limsup_{|t|→∞}|∫e^{itδ}p(dδ)|<1.
No density or spread-out hypothesis. At each integer generation retain N rightmost offspring, all-tied initial state. Let v_N asymptotic speed. Set L=ln N,l=ln L,K=π²σ²/2, κ0=π²/2.

Let J=S_τ, τ first strict positive crossing of centered tilted walk. Equilibrium ascending overshoot O has density P(J>y)/EJ, even if J singular; set c=EO=EJ²/(2EJ), C=Ee^-O=(1−Ee^-J)/EJ. For unrestricted branching random walk, 𝒟=lim_n Σ(−X_u)e^{X_u} exists finite positive a.s., and finite derivative reward constant
 γ=lim_{s↓0}[s^-1 E ln(1+s𝒟)−ln(1/s)].
Then
 $
 v_N=-K/L²+6K l/L³+2K[γ-ln(4κ0/C)+c-mu_3/(3σ²)]/L³+o(L^{-3}).
$
All constants one-step physical, fixed family law. Every bounded spread-out p satisfies Cramér (if p^{*k} has nonzero AC mass α, limsup|p̂|^k≤1−α). Strongly nonlattice non-spread-out singular p also allowed; no hidden AC assumption. Weakly nonlattice laws without uniform modulus gap, arbitrary finite incommensurate atomic laws, unbounded families/jumps and uniform-in-law remainders outside this theorem. Specific quantitative affine irrational lattice extension separate.

## Proof outline with exact changed gates

Base continuum speed proof assembly [bounded-density theorem](../4430-bounded-density-exact-speed/theorem.md), spread-out scope assembly [spread-out theorem](../4435-all-bounded-spreadout-exact-speed/theorem.md). Here new arguments replace **all density or TV-dependent gates**.

### 1. Microscopic constant fast convergence via smoothing, ladder W1 not TV

Compact ramp R0(z)=E(z−δ)_+−z_+, R0''=p−δ0. Fourier  R̂=(1−p̂(ξ))/ξ², removable at0, uniform gap off0 and bounded jumps give zero-free horizontal strip, inverse ≤C(1+|ξ|²). No finite-measure inverse asserted for singular p. For compact smooth even mollifier φ_ε, multiplier φ̂(εξ)/R̂ gives inverse smoothing kernel Ψ_ε bounded by C ε^-3 e^-η|x| through contour shift, exact R0*Ψ_ε=φ_ε. If (P−I)f=e exponentially decaying and f sublinear, F=R0*f has F''=e and F→constant exponentially, so φ_ε*f→constant with error ε^-3 exp-small. Choose ε exp-small in x. Pointwise recovery for derivative Laplace r via uniform Lipschitz from tail 𝒟≤C/y, and for U_h via e^-h U_h monotonic squeeze and boundedness from positive ramp average. Affine asymptote for polynomial local u harmonic on right by same mollified inversion and monotone squeeze. Thus derivative γ constant and terminal U_h=e^hΣ_n P(M_n≥h)→D_*>0 exp, high atoms exp-small. Killed derivative L²/positivity and terminal Poisson forcing exactly bounded-step proofs (unit-bin Green), no density requirement.

Classical spatial Wiener–Hopf factorization (strict ascending J, weak descending) transfers uniform gap in 1−p̂ to ladder 1−f̂_J off0. Bounded ladder J gives zero-free vertical strip except simple origin, renewal transform 1/(1−f̂_J). Convolve renewal with compact φ_ε, inverse Laplace contour residue 1/EJ, error ε^-1 exp-small. Positivity squeeze actual renewal mass of every bounded interval by expanded/shrunk smoothed intervals, choose ε exp-small. Thus overshoot CDF and W1 converge exponentially to equilibrium O, **not TV** (finite overshoot law may be singular). Exact contact atoms exp-small far right. V(d)=d+c+exp-small, b(d)=C+exp-small, killed harmonic exact.

Strong packet: all-time first-seam marks and omitted siblings controlled by integrated unit-bin Green and U convergence. Compare overshoot mixtures via W1 quantile coupling; nearby thresholds coupled by nested success event and shared particles shifted by threshold difference, norm cutoff/direct moment tail. Exponential overshoot W1 and U rate imply exponential strong matching packet law convergence. Recentered tip μ independent limiting threshold overshoot Exp(1) by exact threshold-shift conditioning. Weighted marked real interval intensity D_* dm μ with exp accuracy, uniform power/log norm tails. Entropy D_* EH=1, c_*=D_*K/2. This replaces any TV overshoot approximation.

### 2. Actual interval heat and local continuity/fixedness without TV

Compact exponential noise ε_n=e^-c n smooths free n-step law; Fourier gap makes off-near-zero integral exp-small even after ε_n^-1, near0 density Gaussian error O(n^-1). Squeeze true interval probabilities: error O(|I|/n+exp-small), no actual density. Small tilt retains uniform gap. Killed thirds split conditioned on last path increments: allowed middle-start set surviving and ending I is an interval, expected length equals ∫_I reverse survival by translation. Free interval upper multiplies first survival and reverse survival integral plus exp error; usual two-end/one-end and unit-bin heat. KMT final reserve gives bulk killed interval discrepancy O(|I| L^-1.6 lnL+exp-small). Reverse near-wall buffer exact V yields per-unit-bin interval discrepancy O(L^-2−η polylog) against BM inward derivative. For actual u0=e^x H0 monotone tail, sup+variation on unit bin ≤C preceding-bin integral; Stieltjes integration controls entrance against sampled empirical u0. Forward deterministic bulk root to near-upper interval: split time, condition second path allowed-start interval lengths, average length≤|Y|×reverse survival O(|Y|/L), gaining needed 1/L in first-half approximation error. Main BM density by exact Lebesgue duality to reverse entrance; nonbulk intermediate bins bounded by unit-bin/near-upper interval upper. Push last arbitrary step, overshoot interval λ(o) coefficient, ∫λ=σ²/2, error O(|I| L^-2 l^-p)+exp. No point density or TV assumed. Short-block/reciprocal near-wall bands and central lower follow.

Stationarity Feller compact reset and raw count integral generic bounded-step. Quantile ≥/> concentration handles atoms. Cramér implies p_at mass<1 (pure atomic phase simultaneous recurrence contradicts modulus gap). Invariant local jump measure contracts by p_at convolution, compact expected jump ≤mass^n O(n), so continuous local H. **Adjacent-time TV can fail**: instead compact-smoothed free density difference via p̂^n(1−p̂) near0 O(t²)e^-cnt² gives Kolmogorov discrepancy O(ln n/n), integrate Stieltjes against u=e^xH over central width √n ln n, expected variation O(x√n ln n), n≈x, product o(x), Chernoff tails. Thus local nonexpansive comparison/subharmonic optional stop yields fixedness. Affine asymptote by smoothing inverse, killed harmonic b+CV continuous via expected renewal jump cancellation E(e^-J−1+CJ)=0; strict clipping. Actual ∫u=L² and BV interval entrance prove unique slope κ0, C_*=κ0/C. Continuous signed point trim centroid g_*=−c+μ3/(3σ²), actual UI via unit-bin HeatTail, positive projector and inverse-log/central bounds, gives L³EQ→2K g_*.

### 3. Actual rare interval marks and absolute M/D

Old tip threshold k, scale S=W e^-k/L². Seam first crossing overshoot measure approximate λ interval law as above; stopped tilted factors e^{-j-u-o} times terminal success e^{-(r-o)} cancel exactly e^{-j-k}. **No TV at seam**: partition o into tiny polylog intervals, compare mark threshold h=r-o to lower endpoint. Summed over terminal n, boundary occupation cost O(mesh+exp−cr) by uniform U, coordinate shift cost ≤mesh norm cutoff plus power-tail event, scaling cost mesh U. Thus aggregate mark test variation arbitrarily inverse-polylog. Integrate constant-in-bin mark tests via interval discrepancy, exponential additive error times polylog number bins and Σ sup g=O(1+r), long delays all-time seam total upper and Mallein sup tail. Large seam actual hit union pair excess and label cap, small seam strong full winning-root packet via MRCA omitted unit-bin charge; actual limiting threshold Exp(1) overshoot independent μ. Adaptive bin B_old∈[d,ed) threshold ln(W/(ed)), exp Jacobian gives current background continuum intensity c_*L^-2 dB μ. No phase or exact atom subtraction. Real matching fresh singular marks and actual winner affine angle at a=l/L, other-root profile/covariance unchanged.

Late J-sensitive seam upper: near-upper interval measure bound H(I)≤C(d_source+1)|I|/L³+exp. Integrate g_{r-o,n} via terminal conditioning, upper-level sets of e^{r-o}1_{o≥r−M_n} are intervals. Main integrates U_{r-o} bounded, residual exp×Σ sup g O(l exp), so no extraneous l factor. Actual central/weighted complements as previous, normalized signed M Hessian and centered D tests preserve absolute error. Continuum harmonic finite part (all-time weighted marked measure, not actual density) same exact renewal c cancellation and no sawtooth, entropy unchanged. Hence actual
 L³ EM=2K[l−ln l−ln(4(α−2))]−2c_*ℋ+o(1),
 L³ ED=2K[(α−2)l−ln l−ln(α−2)−γ+ln C_*]−2c_*ℋ+o(1).
Modified exponential-sine q=μ3θ²/(6σ²)+Oθ⁴ has real ρ, lnρ=−K/L²+2Kαl/L³+o. Exact stationary v_N=lnρ−ED+EM−EQ (bounded ln(wG) for each fixed N), gives stated theorem after cancellation.

## Dependency and independent audit record

New full Cramér package:
- [microscopic.md](microscopic.md) — independent internal cold PASS (smoothing inverse, WH ladder gap, W1 packet);
- [interval-heat.md](interval-heat.md) — independent internal cold PASS (interval LLT/adjacent chronology, path translation killed and forward seam);
- [stationary-trim.md](stationary-trim.md) — independent internal cold PASS (atomic jump continuity, Stieltjes fixedness and local entrance);
- [actual-rare-M-D.md](actual-rare-M-D.md) — independent internal cold PASS (interval mark sums, late layer-cake, exact actual M/D).
Base bounded-density/mixture components independently audited previously; all changes isolated. Primary additional source Döring–Savov–Trottner–Watson, spatial Wiener–Hopf factorization identity, arXiv:2312.13106 introduction pp.1–2 (directly checked); inherited Mallein arXiv:1503.03762 and1605.08292; KMT Part II 1976 Theorem1/1B; coarse bounded-family theorem 4285. No external review or claimed full prior-art survey here. Scope specifically uniform modulus gap, not weak nonlattice; broader polynomial-gap extension separate research.