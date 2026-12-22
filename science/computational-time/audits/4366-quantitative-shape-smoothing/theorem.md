# Polynomial-rate shape smoothing from a positive initial sine projection

Dec 22. Prior-art gate: Mallein's habilitation, ch.5 (https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=104), cites leading v-v_N ~ const/(log N)^2 for general reproduction law; Cortines–Mallein https://arxiv.org/abs/1605.03401 uses a distinct random selection model. No equivalent result of the following exact conditional rate located by targeted search. This is quantitative mixing in the fixed-N lattice model, not a velocity expansion or unconditional stationary rate.

## Theorem

Use the critical bounded-family lattice twin models A and B, with integer x, tilt 2^x, tilted SSRW, and all initial particles one parity. Let L=log_2 N, l=log_2 L, κ=π²/2. For deterministic initial cloud, W=sum 2^x, h0=log_2(W/(NL²)) (constant O(1) shifts are immaterial). Assume only
 sum (2^x/W) sin[π(x-h0)/L] ≥ j*>0.
No compact assumption on W/L² or rate of initial convergence is needed. Define h_t=log_2(W_t/(NL²)) for actual selected raw mass. For bounded Lipschitz f:R→R, |f|≤1 and Lip≤1, let
 G_t(f)=sum (2^x/W_t) f((x-h_t)/L);
 g(f)=(π/2)∫_0^1 sin(πu) f(u)du.
At T=⌊cL² ln L⌋ with c=1/(5κ) (natural log), uniformly over initial clouds satisfying the initial projection assumption,
 E|G_T(f)-g(f)| ≤ C(j*) L^{-3/5} sqrt(ln L).
At T=⌊cL² ln L⌋ with c=2/(7κ),
 |E G_T(f)-g(f)| ≤ C(j*) L^{-6/7} ln L.
Results hold for any fixed bounded Lipschitz norm with constants adjusted. The latter is signed expectation, not mean absolute error. In particular stationary starting clouds typical in the existing qualitative sine theorem satisfy projection assumption with probability 1-o(1), but that exceptional-start probability has no rate established here.

## 1. Fixed strip geometry and coupled labels

Fix parameters δ,c>0 and choose constant A≥10+κc. Set H=ceil(log_2 W+δ l), b_-=ceil(log_2(W/N)+A l), b_+=floor(log_2(W/N)-A l); for clarity minus denotes narrower strip, not lower numerical wall. Killed forests on (b_-,H) and (b_+,H) are coupled by the same ordinary full BRW, killing labels outside the open interval at initial time and each step. Widths D_±=H-b_±=L+O(l). The full unselected forest raw sum is a nonnegative martingale of initial mass W (critical tilted law); Ville bounds probability of any full label reaching H up to T by W2^{-H}≤L^{-δ}. Independently, probability that full raw sum ever reaches N2^{b_-} by time T is ≤W/(N2^{b_-})≤L^{-A}. On complement, all narrow killed labels are genuinely retained in the selected cloud throughout: at each generation all labels above b_- number strictly less than N because their weights exceed 2^{b_-}; on surviving narrow paths, induction makes their ancestors genuine selected. No rank-vs-label issue.

Wide killed terminal cloud contains all selected terminal labels whose ancestors remain above b_+ on no upper-hit event. For any other actual terminal label charge to a selected ancestor at a time it is at or below b_+, including generation zero (use e.g. last such ancestor for no omission, overcount allowed). At each time at most N such selected ancestors with weights ≤2^{b_+}; conditional on their history expected unrestricted future total additive mass of their descendants is their current weight. Therefore a random overcount total E_T satisfies E E_T≤(T+1)N2^{b_+}≤C W L^{2-A} ln L. This expectation bound holds without conditioning on safety. The narrow and wide killed terminal measures are nested, and on good event actual measure lies between narrow and wide plus remainder E_T in mass order.

## 2. Expected killed terminal measures

For either strip width D, λ=cos(π/D), tilted killed SSRW kernel p_t(i,j), i,j∈{1,...,D-1}. Its exact orthogonal sine eigenexpansion is (2/D)∑_{k=1}^{D-1} cos^t(kπ/D) sin(kπi/D) sin(kπj/D). For compatible parity, modes k=1,D-1 add to (4/D) λ^t sin(πi/D)sin(πj/D). Their partners similarly pair and all remaining relative absolute contributions are O(L^{-3κc}) at t=T. Indeed |sin(kθ)|≤k sin θ for θ∈[0,π], and after pairing k≤D/2 use cos(kπ/D)/λ ≤ exp[-(k²-1)π²/(2D²)], by integrating tan u≥u. The sum ∑_{k≥2} k² e^{-(k²-1)κT/D²}=O(e^{-3κT/D²})=O(L^{-3κc}), since D=L+O(l) and T/D²=c ln L+O(l ln L/L). Incompatible parity kernels vanish. At all t≥L², same estimate with O(1) relative contributions gives p_t(i,j)≤ C λ^t D^{-1} sin(πi/D)sin(πj/D).

Let J_D=∑_{initial x in strip}(2^x/W)sin[π(x-b)/D]. We have J_D≥j*/2 for large L: any x≤H has initial weighted mass below min(b_-,h0−L) etc; more simply for x below b (near lower wall) but x≥h0−l, the original sine is O(l/L) (as b-h0=O(l)); for x<h0−l total weight ≤N2^{h0-l}/W=L^{-3}. Above b (and below H, since always x≤log₂ W<H), difference of sine arguments is O(l/L). Thus J_D differs from initial projection by O(l/L). By Lipschitz matching same reasoning J_{D+}-J_{D-}=O(l/L) (zero extension of sines). 

Let M_D expected total terminal raw mass of killed cloud. Then
 M_D = W λ^T J_D A_D (1+O(L^{-3κc})), A_D=(4/D)∑_{j in terminal parity} sin(πj/D)=4/π+O(1/L).
Hence M_D ≍_{j*} W L^{-κc}; λ^T/L^{-κc}=1+O(l ln L/L) from Taylor cos and D. The difference (M_+-M_-)/M_- is O_{j*}(l ln L/L + L^{-3κc}); nonnegative by nesting. If M_D(f)=expected terminal test raw mass with deterministic f((x-h0)/L), then M_D(f)/M_D=g(f)+O(l/L+L^{-3κc}), using parity Riemann sum for the normalized sine shape and |(j+b-h0)/L-j/D|≤O(l/L). All uniform over initial clouds and bounded Lipschitz f.

## 3. Uniform variance estimate at terminal time

For either strip, arbitrary deterministic terminal test f_D(x) in [-1,1] (or constant one), let Y be terminal killed weighted sum. Reveal offspring families sequentially, using Doob martingale of Y (finite generations, bounded offspring). The conditional expected remaining contribution of any alive descendant at x with r generations left equals 2^x P^r f_D(x) by tilted many-to-one. Thus parent at x=H-d in generation t has squared centered increment bounded by C 2^{2x} a_{T-t-1}(d)^2, where
 a_r(d)≤ C min(1,(d+1)/sqrt(r+1)) if r≤L²,
 a_r(d)≤ C λ^r (d+1)/L if r≥L².
This follows from upper halfline reflected SSRW survival (for children one step from x, absorbing excluded) and two-wall spectral kernel upper bound summed over destination. Constants uniform across either D=L+O(l), either parity. Parent increment includes at most eight children, so bounded offspring only changes C. Orthogonality of parent-level martingale increments therefore bounds Var Y by sum over t<T and all x of C 2^{2x} a_r(d)^2 E[#_t(x)]. The many-to-one identity E[#_t(x)] = 2^{-x}∑_{initial z in strip}2^z p_t(z-b,x-b).

For early times t≤L², r≥T-L²-1≥L² eventually, λ^r≤Cλ^T. Integrated point visit probabilities over all these early times, for each initial z, ≤2d from the upper-halfline Green function (even without lower wall). Hence
 Var_early ≤ C W 2^H λ^{2T} L^{-2} ∑_{d≥1}2^{-d}d(d+1)^2.
For late t>L², kernel bound gives E[#_t(x)]≤C 2^{-x}W λ^t d/L². Then
 Var_late ≤ C W 2^H L^{-2} ∑_{d≥1}2^{-d}d ∑_{t>L²}^{T-1} λ^t a_{T-t-1}(d)^2.
For r=T-t-1≤L², λ^{-r-1}=O(1), sum over r≤L² ≤C λ^T(d+1)^2 ln L by harmonic series. For r>L², λ^{-r-1}a_r²≤C λ^r (d+1)^2/L², summed geometrically ≤C(d+1)^2. Thus
 Var Y ≤ C W 2^H λ^T L^{-2} ln L.
Since M_D≍W λ^T and 2^H≤2 W L^δ,
 Var(Y)/M_D² = O_{j*}(L^{-2+δ+κc} ln L) =: V_L.
This estimate holds for both terminal test and mass, no independence between them needed.

## 4. Ratio and actual cloud estimates

Write Y test sum, Z terminal raw mass from narrow killed strip, y=EY, M=EZ. Define Y/Z as 0 if Z=0, so always |Y/Z|≤1 and |y/M|≤1. By Chebyshev P(Z<M/2)≤4V_L. On Z≥M/2,
 |Y/Z-y/M| ≤ 2|Y-y|/M+2|Z-M|/M.
Taking expectation gives E|Y/Z-y/M|=O(sqrt V_L+V_L). For signed bias use exact expansion on Z≥M/2:
 Y/Z-y/M = (Y-y)/M - y(Z-M)/M² + E,
 |E| ≤ C[(Y-y)^2+(Z-M)^2]/M².
The linear terms have unconditional mean zero; their expected absolute contribution on bad Z<M/2 is O(V_L) by Cauchy-Schwarz and Chebyshev. Ratio itself bounded there, so |E(Y/Z)-y/M|≤C V_L.

On safety and Z≥M/2, nested measure comparison bounds difference between actual normalized test (old frame) and narrow ratio by C[(wide mass)-(narrow mass)+E_T]/M. Its expectation is O(l ln L/L + L^{-3κc}+L^{2-A+κc}ln L); on complement error bounded 2 and probability ≤L^{-δ}+L^{-A}+4V_L. Thus actual ratio inherits signed and absolute bounds above, with error
 O_{j*}(L^{-δ}+L^{-3κc}+ l ln L/L+L^{2-A+κc}ln L+V_L)
plus sqrt(V_L) for absolute mode. 

Recenter from h0 to h_T=h0+log₂(W_T/W). On safety and Z≥M/2, W_T≥Z≥M/2≍W L^{-κc}; additionally Ville on selected raw supermartingale gives W_T≤W L^δ with failure at most L^{-δ}. Hence |h_T-h0|≤C l on good event, and bounded Lipschitz test change ≤C l/L (bad events contribute bounded loss as above). This gives claimed rates. Choose δ=3/5 and κc=1/5, so √V_L=O(L^{-3/5}√ln L), and δ=6/7 and κc=2/7 for signed mode, so V_L=O(L^{-6/7}ln L). The term l ln L/L is smaller than either bound. All exponents and parity normalization checked algebraically.

## Limitation and next action

This is a universal conditional smoothing rate for any initial cloud with positive macroscopic sine projection, not an unconditional stationary bound. The stationary qualitative sine theorem ensures this hypothesis with probability tending to one, but exceptional initial starts have no matching polynomial rate established yet. Conditioning additionally on a particular rare winning-root terminal event is not automatically covered: one would need root-deleted labels and actual narrow safety failure relative to the smaller rare probability, or independence charging at root level. The same upper-wall variance and spectral estimates do provide a candidate ingredient for such a transfer; do not state a fine-width/velocity theorem. Also rate L^{-6/7} ln L is below leading scale but not o(1/L). There is a natural signed-rate bottleneck: with deterministic upper H, loss probability ≤L^{-δ} and terminal ratio bias O(L^{-2+δ+κc}ln L), while spectral residual L^{-3κc}; balancing forces exponent ≤6/7 with this argument. Need better control of high excursions and actual root-deleted backgrounds rather than optimizing δ further.

Independent cold audits reconstructed the uniform strip geometry, parity eigenmode remainder, bounded-family martingale variance, actual label bracket, signed ratio Taylor bound, and current-frame recentering. Both stated deterministic-start rates passed.
