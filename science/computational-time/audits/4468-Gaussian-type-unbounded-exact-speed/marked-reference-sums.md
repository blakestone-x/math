# Exact unbounded-mark joint reference sums for one global seam

Dec22. Physical tilt1, bounded families, Gaussian-type tilted density and overshoot assumptions of [microscopic-and-heat.md](microscopic-and-heat.md). Incoming derivative/terminal/strong packet exponential microscopic convergence and uniform raw/weighted norm power tails, positive centered safe affine harmonic kernel from [safe-harmonic.md](safe-harmonic.md), signed denominator replacement from [conditional-M-D.md](conditional-M-D.md). This supplies true all-time marked reference sums for global seam/time-average actual transfer. No selected theorem alone.

Let weighted tip occupation \mathsf A(dm,dP)=Σ_n E[e^{M_n}1_{(M_n,P_tip)∈(dm,dP)}], tip raw A≥1, first gap A1, fresh raw t, first gap t1, signed Z. Uniform weighted mass per positive-height unit bin from U_h bounded; uniform power tails of weighted norm A+A1 via threshold occupation. Translated local marked measure→D_* dm μ exponentially on bounded Lipschitz tests (quantitative recentering/intervals), but proof below needs only qualitative local convergence except signed-area entropy (available by exp or marked forcing).

## 1. Entropy signed area for unbounded marks

H(P)=E[t ln(t/A)−t+A], bounded by Var(t)/A≤C. It is uniformly Lipschitz in bounded weighted matching metric: pair matched particles with identical fresh families, unmatched independent. Weighted raw difference δA≤C d1, fresh raw difference conditional L²≤C d1 because matching shift cost transported under e^δ with finite moments (for |gapdiff|≤1 compare logarithmic weight derivative; far pairs cost full weights). Interpolate (A,t) to (A',t'), normalized t_u/A_u weighted average of iid family Y with deterministic nonnegative parent weights after coupling (shared mark correlations for matched parents can combine weights, still each distinct family independent). Even without independence Jensen gives uniform ±moments. Derivatives of t ln(t/A)−t+A are ln(t/A),1−t/A, both L² bounded, so Cauchy gives |δH|≤C d1, bounded H truncates metric. Thus real threshold law recenter exponential implies
 U_H(z)=∫_{m≥z} e^{z−m} H(P) mathsf A(dm,dP)
 =D_*EH+O(poly(z)e^-ηz)=1+O(poly(z)e^-ηz),
uniform large z. Here quantitative recenter of threshold law and H Lipschitz; overshoot shift norm cutoff as prior. Alternatively marked Poisson forcing extends: one success preserves tip/overshoot, omitted siblings fractional cost e^-q h times exp-weighted pair moments, multiple success e^-h pair, no bounded displacement needed. Hence convolution signed-area also valid.

Distributional dU_H=U_H dz−H·mathsf A(dz) (tail ≥ endpoint convention atoms exp-small). Integrate [a,b]:
 ∫_[a,b] H dmathsf A=(b−a)+o(1) uniformly b≥a→∞,
because ∫_a∞|U_H−1|=o and endpoint deviations o. This is the exact raw motion baseline over long log-height windows.

## 2. True motion reference (joint B→∞, δ→0)

For scalar B→∞ with ln B≫|lnδ| (δ→0), x=B e^-m, define
 Fδ(P,x)=x E[t ln((x+t)/(x+A))/(x+δt)].
The all-time marked sum times B equals ∫ Fδ(P,x) mathsf A(dm,dP). Conditional centered Hessian bounds from safe-harmonic note §4 (unbounded ratio z=t/A, all ±moments) give
 |Fδ|≤C min(1,y/δ)/(1+y), y=x/A,
 |Fδ−H(P)|≤C(y+δ/y) for δ≤y≤1.
Subtract H(P)1_{δ<x<1}; by §1 its integral is ln(1/δ)+o(1). Remainder localized at x~1 and x~δ: for x≥1 split A≤sqrt x (gain x^-1/2) else power tail; for sqrtδ≤x≤1 split A≤sqrt(x/δ) (gain y≤x and δ/y ≤sqrt(δ/x)≤sqrt x) else power tail in x/δ; for x≤sqrtδ put v=x/δ, v≤1 gives ≤C v, v≥1 split A≤sqrt v (gain v^-1/2 and y≤x≤1/v), else power tail. If central δ≤y≤1 fails, use constant bound and same tail. Uniform weighted unit-height-bin power tails imply geometric-bin integrated tails vanish uniformly outside fixed-radius log neighborhoods of endpoints. Negative heights m≤0: x≥B huge, direct threshold norm tail at negative height bounded via early-time Markov and late terminal upper; with weighted negative occupation ≤C(1+|m|)e^{m/3}, split far negative (tiny weight) and m≥−C ln lnB (x exponential), same as harmonic. In fixed endpoint windows translate heights lnB and ln(B/δ)→∞, marked weak convergence and norm/fresh moment cutoffs give continuum endpoint integrals. Conditional orientation calculation yields constant −D_*ℋ/2 (see safe note §4 for unbounded z justification). Thus
 B Σ_n E E_fresh[t ln((B e^-M+t)/(B e^-M+A))/(B e^-M+δt)] 
 = ln(1/δ)−D_*ℋ/2+o(1),
uniform all joint sequences lnB≫|lnδ|. Here ℋ=Eμ E[t ln²(t/A)] finite. No finite-time density, no compact raw ratio.

## 3. Joint true safe harmonic reference

Take s→∞, r=s−ln s, lnB≫s, H_b=lnB+r. True killed harmonic log telescope exactly
 B Σ_n E J^V_{H_b−M_n^H}(P_n^H,B e^-M_n^H)
 = B ln(1+V(H_b)/B)−B E ln(1+D^{H_b}/B)
(with empty killed packet contribution0). Initial H_b+c+o by H_b²/B→0, full derivative reward lnB+γ+o, killed/full contact difference ≤C(1+r)e^-r by tail/upper contact, left r+c−γ+o jointly. True Jensen tails from safe note §3: main bound Ck²A/(x+kA)^2 plus rare (e^{-ck²}[1+ln(1+B_k/x)]) (here B_k harmonic packet total, not scalar B); multiply x=e^{k-r} and sum rare geometric height bins yields O(e^-r poly r), uniform across positive heights by log norm. Fixed small k crude x log bound; far central k=r±C ln r tails as earlier via raw powers; negative heights controlled as prior. Prior-high occupancy charge exponential removes killing in central range. Safe affine replacement from §3 has error exp-small in k and log norm, central x polynomial r, uniform o(1) after summing O(ln r) bins. Thus actual true marked sum with 	ilde j_{r+ln x+c} over k≥k_safe equals r+c−γ+o jointly.

Compare to 	ilde j_{s+ln(C_* A)} against same true mathsf A. Put x=sv, parameter difference ln(C_*A/v)−c. Conditional derivative bound CkA/(x+kA)^2 and s∂_k→−v j'(P,v) proved safe note §2, via mean-centered floor and inverse moments. Central on A≤e^{s/8}, v∈[e^-s/4,e^s/4], both k≈s, weighted x-times difference dominated by C vA(1+|ln A|+|ln v|)/(v+A)^2. For v≤1 gain v(1+|ln v|), for v≥1 split A≤sqrt v and else power/log tails; sum geometric bins uniformly. Extreme A/v tails use 	ilde j itself ≤Ck²A/(x+kA)^2 and j≤C (via inverse moments), giving negligible tails as previous rate-free reference. Thus only fixed compact v windows remain, translates ln(B/s)→∞; conditional function continuous with fresh expectation and cutoff (safe max/mean normalization continuous), pointwise derivative limit. For rigorous weak convergence of sequence-varying tests on compact norm cutoff, derivative limit uniform there: k/s→1, coefficients t1,Z bounded in conditional moments by packet norm, safe clip superGaussian, ratios inverse uniform, so convergence uniform Lipschitz cutoffs and can replace test by limiting one. Integrate logarithmic derivative limit: (ln C_*−c)D_*EH−D_*ℋ/2, using D_*EH=1 and unbounded z moment justification. Thus
 B Σ_n E 	ilde j_{s+ln(C_*A)}(P_n,B e^{-M_n})
 =s−ln s−γ+ln C_*−D_*ℋ/2+o(1),
uniform joint lnB≫s. If actual k adds ln(1+ε x/A) with εs→0, derivative bound/domination same with parameter diff≤ln(1+v) for εs≤1, pointwise0, hence o. Safe exact centering ensures large-x tail integrable; no floor-induced bias.

## 4. Actual ideal motion denominator in true reference sum

At θ=π/(L+α lnL), ε=θ/c0, c0=π/4, s=(α−2)lnL, δ=εs, actual safe ideal denominator x+ε Y_k^# with k=s+ln(C_*(A+x)). Signed conditional Hessian bound from Gaussian conditional M/D note §3, multiply by x:
 C y/[(1+y)(y+a)](1+j+ln(1+y))^C
 ×min(1,[Cθ(e^{j+1}+ln(1+y)+1)/(y+a)]^{1/2}),
plus superGaussian in s, where y=x/A and shell norm A+A1∈[e^j,e^{j+1}], a=lnL/L. Conditional first-order cancellation and bad safe clip errors proved there; arbitrary A power decay absorbs clip event. For each shell, geometric log-bin sum bound polynomial (1+j)^C uniformly L: x≤a gains x/a (A≥1), middle x up to a exp(Cj) contributes O(1+j) bins times polynomial, thereafter bracket θe^{Cj}/x decay, x≫e^{Cj} prefactor e^j/x times log polynomial. For fixed j, all sums vanish as θ/a∼1/ln L and a ln1/a→0; use dominated geometric tails. Uniform power shell tails of mathsf A make polynomial j summable. Negative m as before. Thus after multiplying B scalar, replacing safe affine motion denominator by x+δ t costs o(1) in true marked sum, not o(1) times ln L. Reference M constant from §2.

These joint marked reference sums align exactly with universal global seam/time-average cancellation B_y=e^{-Kb}e^{r-o}: M inner sum=(θ/c0)/B_y [ln1/(εs)−D_*ℋ/2+o], D likewise at scalar B'=(c0/θ)B_y with bracket s−ln s−γ+ln C_*−D_*ℋ/2+o. Uniform over bounded/polylog o≪r. No selected speed assertion; actual local/trim/rare gates separate. Pending cold audit.

**Package status:** This component passed independent internal cold audit and is incorporated into the fixed-law theorem in [theorem.md](theorem.md). A component alone is not the full theorem. External review remains outstanding.
