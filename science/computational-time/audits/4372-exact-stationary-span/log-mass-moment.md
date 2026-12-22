# Exact logarithmic moment of stationary normalized raw mass

Dec22. Uses the unconditional macro sine rate O(L^-1/2) established in [the quantitative stationary smoothing theorem](../4367-unconditional-stationary-shape-rate/theorem.md), plus strong stationary Y tail from the short-block contraction, and earlier 4321 mass-and-phase.md / 4324 exact stationary mass law. This resolves a genuine moment question that weak convergence alone did not settle.

## Theorem

For either critical bounded-family parity-lattice twin, let L=log₂ N, l=log₂ L, F current maximum in integer coordinates, Wabs=sum 2^X, Wrel=2^{-F}Wabs, Q_N=Wrel/L². In stationarity the family log Q_N is uniformly integrable. Therefore the weak limit Q_i=E_i 2^U (E_i independent Exp(rate κD_i), U uniform [0,2]) from 4324 yields
 E ln Q_N → ln2 − γ − ln(κD_i),
 E log₂ Q_N → 1 − (γ+ln(κD_i))/ln2.
Here γ Euler's constant. In particular the geometric mean stationary mass ratio A/B tends to D_B/D_A<1 and the expected base-two logarithmic mass difference tends to −log₂(D_A/D_B). This is not a speed difference or a width mean (left edge moments still need control).

## 1. Typical bulk at a polynomial rate

Set h0=log₂(Wabs(0)/(NL²)). By the unconditional stationary bounded-Lipschitz profile rate, choose a nonnegative Lipschitz test f supported in [1/4,3/4], f≤1, positive inside, with sine law integral g(f)>0. Then P(initial normalized weighted mass in this interval <g(f)/2)≤C L^-1/2 by Markov applied to |G(f)-g(f)|. Denote by B the good bulk event, W_bulk≥c Wabs, where Wabs now abbreviated W. No reciprocal compact Q assumption needed.

## 2. Uniform conditional terminal front lower tail

Take fixed large b (e.g. 100), even T nearest bL². Fix a large constant C_0, and allow any real u∈[0,C_0 ln L]. Let z be the largest integer of the required terminal particle parity not exceeding log₂ W−2l−u; its rounding discrepancy is <2. Since within each stationary cloud all particle positions have one parity, this gives a common parity target. Choose lower wall a=ceil(log₂(W/N)+A l) for A≥10 and upper wall z+1. Width M=z+1−a=L−u−(A+2)l+O(1)=L+O(ln L), uniformly in u in this range and cloud. Every bulk seed x has a<x≤z and distance from both walls at least cL for sufficiently large L. Kill particles at or outside walls.

For each initial bulk seed x, expected terminal count Z_x at z is 2^{x−z}p_T(x,z), where p killed tilted SSRW. By exact parity-resolved sine diagonalization, p_T≥c_b/L² uniformly. Indeed leading eigenpair has factor (4/M)cos(π/M)^T sin(π(x−a)/M)sin(π/M), bounded below c_b/L²; other pairs relative sum bounded by C ∑_{k≥2} k² exp(−(k²−1)κT/M²), and choosing b large makes it <1/2. Midpoint mode with zero cos contributes zero. Hence E Z_x≥c_b 2^{x−z}/L².

The uniform second moment estimate E Z_x²≤C E Z_x already in 4321 mass-and-phase.md has no compact start or target restriction. For clarity, a retained child at y≤z with r remaining generations has expected terminal count at z ≤2^{y−z}p_r^{upper only}(y,z)≤C2^{y−z}(z+1−y)/(r+1)^{3/2}≤C/(r+1)^{3/2}, by halfline reflection at z+1 (at r=0 use trivial bound). Each MRCA split contributes ordered sibling products bounded by ≤7C/(r+1)^1.5 times the conditional expected count of all children; after summing over parents and taking expectation this is ≤7C E Z_x/(r+1)^1.5. Sum over all r gives E[Z_x(Z_x−1)]≤C' E Z_x. Cauchy-Schwarz gives P(Z_x>0)≥c E Z_x. Initial bulk trees independent; conditional probability none has terminal z is at most
 exp(−c W_bulk2^-z/L²) ≤ exp(−c'2^u)
on B, since z≤log₂ W−2l−u. Every such killed bulk path is genuinely retained in the actual selected system except on event full unselected raw mass ever reaches N2^a (if below, candidates above a number strictly <N and retention follows inductively). Conditional probability of cap failure ≤W/(N2^a)≤L^-A by Ville on full critical additive martingale. Thus
 P(F_T<z | initial cloud)≤exp(−c'2^u)+L^-A on B.
Accounting for rounding gives the same bound (with a smaller c') for P(F_T<log₂W−2l−u) by using target z' = ceil_parity(log₂W−2l−u) instead; this changes rounding to [0,2) and spectral/mean lower bounds only by constants. Use this upward-rounded target in the final tail. No asymptotic Palm ratio invoked.

## 3. Positive logarithmic tail UI

Let R=Wabs(T)/Wabs(0). Exact identity log₂ Q(T)=log₂ R + log₂ W−2l−F_T. For any v∈[0,C_1 ln L], choose C_0≥C_1/2 in previous result. If log₂Q(T)>v, either log₂R>v/2 or F_T<log₂W−2l−v/2. Conditional raw supermartingale gives P(log₂R>v/2 | initial cloud)≤2^{-v/2}. On B apply previous terminal lower bound. Thus unconditional by P(B^c)=O(L^-1/2) and stationarity,
 P(log₂Q_N>v) ≤ 2^{-v/2}+exp(−c 2^{v/2})+L^-A+CL^-1/2.
The strong Y tail gives P(log₂ Wrel>C_5 ln L)≤C ln L L^-10, choose C_1≥C_5. Since log₂Q≤Y≤L, contribution above cutoff C_1 ln L to E[(log₂Q)_+ 1_{log₂Q>K}] is negligible bounded by L P(Y>C_5 ln L). For K fixed and sufficiently large N so K<C_1 ln L, integrate last probability bound on v∈[K,C_1 ln L], including K P(log₂Q>K). Atypical and cap error cost ≤C ln L L^-1/2+O(ln L L^-A) (plus vanishing K multiple). The remaining integrable bound K times tails at K plus tail integrals from K to infinity tends to zero. Finitely many smaller N are bounded (each log₂Q bounded), giving uniform integrability of positive part.

## 4. Negative logarithmic tail UI

By 4321 mass-and-phase.md lower mass bound, for all u≥0 and T∼bL²,
 P(F_T≥log₂ W−2l+u | initial cloud)≤C_b(1+u)2^-u.
That proof uses Mallein arXiv:1605.08292 Lemma 4.2 valid all positive deviations, applied to each seed with y_i=(ln2)(z−x_i)+1.5 ln(T+1), where z is ceil target. y_i≥0 since log₂ W≥max x_i, z≥log₂ W−2l+u, and 1.5 ln(T+1)−2l ln2=ln L+O(1). Weighted entropy ∑ p_i(log₂W−x_i)≤L bounds weighted average 1+y_i≤C(L+u+lnL). Summing single-root probabilities gives C W2^-z (T+1)^-3/2 (L+u+lnL)≤C_b(1+u)2^-u. This applies uniformly for all u, not only bounded u. Thus positive part of F_T−log₂ W+2l is uniformly integrable by exponential tail. 

Also (−log₂ R)_+ is uniformly integrable on fixed diffusive time T: prior 4350 integrated log proof. Explicitly log R→−κb in probability (4320), E log R=v_N T→−κb, positive parts UI by Ville P(logR>x)≤e^-x. This gives convergence of expected negative parts to limit negative part, so their UI. From −log₂Q(T)=F_T−log₂W+2l−log₂R, its positive part bounded by sum of the two UI families; sums preserve UI by tail splitting. Stationarity then proves negative-part UI of log₂Q_N.

Combining positive and negative parts and weak convergence from 4324, continuous mapping and expectation under UI give the claimed exact logarithmic mean. For Exp(rate a), E ln E=−γ−ln a by substitution x=aE and ∫_0^∞ e^-x ln x dx=−γ. Independent uniform U mean 1 gives +ln2. No claim about actual difference of selected speeds.


Independent reconstruction verified the uniform spectral and ordered-pair bound, Mallein entropy upper tail, and both logarithmic uniform integrability arguments. The strong log-mass tail is proved in the companion file.
