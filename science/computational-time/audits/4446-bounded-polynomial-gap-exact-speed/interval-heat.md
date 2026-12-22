# Polynomial modulus-gap nonlattice interval heat, adaptive seam and no-extra-log bound

Dec22 exploratory. Bounded centered nondegenerate real p, strong quantitative modulus gap 1−|p̂(t)|≥c(1+|t|)^-A for |t|≥1, no AC assumption. Physical tilt exponent1. This generalizes Cramér interval heat; microscopic polynomial notes supply V. All-time interval heat and quantitative seam discrepancy below have polynomial L-power residual sufficient for polylog mark partitions.

## 1. Polynomial smoothing and tilted interval upper

For small q, tilted law p_q has Radon-Nikodym density w.r.t. p bounded above/below uniformly. Therefore
 1−|p̂_q(t)|²=E_{p_q×p_q}[1−cos(t(X−Y))]≥c(1−|p̂(t)|²),
so same polynomial modulus gap uniformly q, unlike a mere additive perturbation. Compact nonzero frequencies below1 also gap because modulus1 at one nonzero freq repeats at multiples. Near zero Gaussian modulus uniformly.

Choose 0<b<a<1/(A+1) (e.g. b=1/[8(A+1)], a=2b). Smooth n-step free law by compact C∞ probability mollifier at width ε_n=n^-b. Fourier near0 Gaussian Taylor gives density sup C/√n and centered error O(n^-1). Away from near0 up to cutoff T=n^a, characteristic power bounded exp(−c n T^-A), beats polynomial (aA<1); integrate length T and bounded mollifier. Beyond T, mollifier Fourier tail has integral ≤C_m ε_n^-1 (ε_n T)^-m, arbitrary polynomial n^-P by large fixed m. Thus exact free interval probability, squeezed by smoothed expanded/shrunk I,
 P_q(S_n∈I)≤C(|I|+n^-b)/√n,
 |P(S_n∈I)−∫_I Gaussian_{σ²n}|≤C |I|/n+C n^-b-.5.
All endpoint conventions, n≥1 with n+1 constants. Tilt q=c displacement/(n+1) gives Gaussian tail factor for intervals length≤1. 

Killed interval upper with full length factor: split first/middle/last thirds, ignore middle killing. Condition first surviving path, last increments. Allowed middle endpoint J consistent with last survival and terminal interval I⊂[y,y+1] is interval length≤|I|, possibly empty. Middle interval upper (C(|J|+m^{-b}1_{J≠∅})/sqrt m). Average |J|=∫_I reverse last survival dy by path translation. For additive term, if J≠∅ then some endpoint in I reverses last path inside strip; choose fixed y0∈I (or fixed bin representative) and shift that reverse path by ≤1, hence reverse survival inside enlarged strip ±1 from y0. Its probability≤C(d_y+1)(n^-1/2+|μ(q)|). First survival gives analogous source factor. Tilt back path, get for interval I length≤1 and chosen source/target wall gaps d_x,d_y:
 [
 K_n(x,I)le C(d_x+1)(d_y+1)(|I|+(n+1)^{-b})(n+1)^{-3/2}(1+|x-y|/sqrt{n+1})² e^{-c|x-y|²/(n+1)}.
 ]
One-ended drop one survival factor. Thus unit-bin upper, opposite-end C(d_x+1)(d_y+1)/L³, separated one-end C(d+1)/L², near-wall band return n^-1.5, as earlier. Crucial late seam bound n~L² on near-wall I:
 K_n(x,I)≤C(d_x+1)(|I|+L^-2b)/L³.
Additive smoothing residual retains BOTH survival factors via nonempty event, not merely free residual. n=0 atom separate. Integrated unit-bin Green generic gambler.

## 2. KMT bulk endpoint interval approximation with adjusted reserve

Choose small e>0 such that e<1 and ζ=(2−e)(b+1/2)−1>0, e.g. e=b/4. Reserve m=L^{2−e}. n~btime L² (btime fixed diffusive positive compact). Target interval I in bulk margin δL (δ inverse polylog). Any boundary escape in reserve ending inside bulk has exp(−cδ² L^e) probability via Hoeffding, BM same. Free last interval law from midpoint z approximates Gaussian integral with error C|I|/m+C m^-b-.5; Gaussian test sup C|I|/√m, derivative C|I|/m. KMT midpoint displacement O(ln L), survival mismatch O(ln L/L), exceptional probability times Gaussian sup, yield
 |K_n(x,I)−∫_I L^-1 p_btime^BM(x/L,y/L)dy|
 ≤C |I| L^{-2+e} ln L+C L^{-1−ζ}
uniform all deterministic x and any bulk subinterval I (exp wall tail absorbed). No claim density/TV. This residual polynomial exponent positive even if b very small. Continuous KMT bounded Lipschitz tests independent of smoothing, same O(lnL/L).

## 3. Near-wall entrance with deeper buffer chosen from b

Choose κ>0 with κ<min(ζ,1−e) (e.g. κ=min(ζ,1−e)/4). Inward mesoscopic buffer m0=L^{1−κ}, still o(δL). For fixed bounded depth d>0, exact V gives inward probability V(d)/(m0+O(1)) uniformly incl d↓0. Quadratic exit mean≤C(d+1)m0; late cutoff τ>L^{2−κ/2}, relative late probability to inward O(m0²/L^{2−κ/2})=L^-1.5κ. Late continuation to bulk unit bin ≤C (m0+1)/(δL)^2 by one-ended bound. Early depth m0+O(1), time remaining diffusive. BM Taylor at boundary error relative O(L^-κ + L^-κ/2), apply §2 per unit subinterval:
 - density-type error L^{-2+e} ln L × inward prob O(L^{-1+κ}) gives O(L^{-3+e+κ} ln L)=O(L^-2−positive),
 - additive error L^{-1−ζ} × inward prob gives O(L^{-2−ζ+κ}).
Late contribution O(L^-2−1.5κ polylog), missing probability BM term same. Thus for every bulk unit bin and each subinterval I,
 |K_n(lower+d,I)−∫_I L^-2 V_wall(d)∂in p_btime^BM(0,y/L)dy|
 ≤ C L^-2−η poly(l)
for η>0 fixed depending b,e,κ. Reverse/halfline likewise. Uniform one-wall upper C(d+1)/L² per target bin. BV tests: Stieltjes interval error times Σ(sup+Var) per unit bin. For actual u0=e^xH0 monotone tail, sup+Var per bin≤C integral preceding/enlarged bin, total≤C L², weighted error o(1). Continuous cutoff bands add finite endpoints, same. Central lower any d>0: if d≥m0, §2 integrated over macroscopic band gives BM lower c d/L, relative error O(L^{e−1+κ}lnL + L^{-1−ζ+κ}); if d<m0 inward forced step d<1 and gambler ≥c(d+1)/m0, late cutoff relative small, remaining time diffusive. Thus integrated band lower unchanged.

## 4. Deterministic bulk root → near-upper interval and overshoot flux

Split n halves, restrict intermediate z bulk δ' margin. Condition last-half increments, allowed initial z set J for survival and endpoint I near-upper fixed band is interval length≤|I|. First-half §2 error ≤C|J| L^{-2+e} ln L + C L^{-1−ζ}1_{J≠∅} (empty exact zero). Average |J|≤∫_I reverse survival≤C |I|/L, average nonempty≤C/L via enlarged-strip reverse from fixed y0 in I, §1. Hence first-half error ≤C |I| L^{-3+e} ln L+C L^{-2−ζ}. This **extra 1/L on additive interval error** essential when b small. Main BM first-half integral exact Lebesgue duality to reverse near-wall §3 tested against smooth BM density (sum BV O(L), first L^-1 factor), error O(|I| L^-2−η polylog). Extend BM intermediate bulk integral to full semigroup, omitted strips O(δ'^2|I|/L²). Actual nonbulk intermediate bins first mass≤C/L, second near-upper I upper≤C(d_z+1)(|I|+L^-2b)/L³ by §1, sum O(δ'L) bins yields C[(δ')²+L^-2](|I|+L^-2b)/L². Thus choose δ'=l^-B arbitrary, obtain uniformly deterministic bulk x and any near-upper interval I:
 |K_n(x,I)−∫_I L^-2 V_dual(H−y) ∂in p_btime^BM(x/L,upper)dy|
 ≤ C_p |I| L^-2 l^-p + C_p L^-2−η'
for η'>0 (polylogs absorbed). Parameter time perturb n−btime L² adds O(|I||n−btime L²|/L⁴), wall shifts polylog similarly. Push last arbitrary step p, preimage interval within fixed near-upper band length≤|I_o|; hence overshoot measure approximation
 |H_t(x,I_o)−L^-2 ∂in p_btime^BM(x/L,upper)∫_{I_o}λ(o)do|
 ≤ C_p |I_o|L^-2 l^-p+C_p L^-2−η',
λ(o)=∫_{δ≥o}V_dual(δ−o)p(dδ), bounded, aggregate σ²/2 via harmonic ramp. All-time overshoot total bound from unit-bin heat as earlier. Late arbitrary-source overshoot interval upper §1 pushes p:
 H_t(x,I_o)≤C(d_source+1)(|I_o|+L^-2b)/L³.
Thus exact J-sensitive terminal upper remains: nonnegative g(o)=e^{r-o}P(M_n≥r-o) integrate by layer cake for each terminal m, nested interval upper; main ∫ U_{r-o} bounded, additive residual L^-2b Σ_n sup g=O(L^-2b l) negligible. 

## 5. Short-block bands and actual mark integration consequences

Short-block near-wall polynomial lower and return fixed band lower as earlier Cramér proof: scale ℓ=L/ln L, first inward gambler c/ℓ, chained O(ln L) compact interior band lower constant by §2, last near-wall band c/ℓ² via §4, total L^-C. Near-wall t^−3/2 return use thirds first inward mass c/√t, middle constant, last fixed near-wall c/t. Strong mass and reciprocal actual same.

Adaptive rare mark partition works with polynomial residual L^-2−η' instead of exp: choose mesh η=l^-B, number bins polynomial l, residual normalized L^-η' l^B negligible. Polynomial microscopic occupation accuracy at r=l^C amplified arbitrarily by C large; both seams r≫l but r≪δ L, all bulk roots below, strip width L+O(poly l). Short mark delay M polynomial l≫r²; large seam M=√L still≫r². All-time terminal sup delay sum O(1+r) polynomial l, long residual tails choose M strong. Angular support polylog depth even huge exponent, q/cubic corrections polynomial L-small. For J-sensitive upper separately use r=10l and U bounded, no accurate occupation needed, preserving O(a=l/L) strip shifts. Full actual rare/M-D transfer uses Cramér interval-mark partition proof with these substitutions, no extra density or atom assumption.

Status: explicit polynomial-gap interval heat and forward deterministic-root seam proof complete independent internal cold audit passed. No selected theorem. This avoids assuming any rate for p^{*n} TV or density and is compatible with purely atomic nonaffine finite-support laws satisfying modulus gap.