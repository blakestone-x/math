# Upward skip-free nonreversible kernel toolkit and quantitative upper flux

December 22, 2026 frontier. Let centered integer step δ be supported on \(\{-R,\ldots,-1,0,1\}\), \(P(\delta=1),P(\delta=0)>0\), variance σ²>0. Write \(p_t^{a,H}(x,y)\) for killed kernel in integer interval \(a<x<H\), \(D=H-a\sim L\). Let Q be forward +δ and P reverse −δ; both are aperiodic because of 0 and one unit direction. The upper wall is hit without overshoot by Q, lower without overshoot by P. No use of reversible spectral diagonalization. These lemmas supply the major discrete heat gate for wider branching-selection models, not yet an actual speed theorem.

## 1. Green and all-time heat bounds, including opposite-end estimate

For Q killed at H, expected visits from any start to y=H−d satisfy \(G_H(x,y)\le C d\). From y, next +1 (prob p+) then hit H before returning to ≤y: optional position at exit from (y,H), lower overshoot bounded and ≤y, exact upper H imply hit probability≥1/d. Thus chance killed before next return to y ≥p+/d, geometric visit bound d/p+, and hitting probability from any start≤1. Reflect for P at lower. Also general finite-range centered walk with arbitrary bounded overshoot has same O(d+1) bound by force one outward step and gambler-ruin, replacing d by d+R; no exact value needed for variance.

For tilted law \(Q_q(\delta)\propto e^{q\delta}Q(\delta)\), |q| small fixed, mean \(\mu=O(q)\), variance uniformly bounded below, bounded jumps. Uniform halfline survival from distance d≥1 over t:
 \[
 P_{q,d}(\tau>t)\le C\min(1,(d+1)((t+1)^{-1/2}+|\mu|)).
 \tag{1}
 \]
Proof stop at exiting (0,h), \(h\asymp\min(\sqrt{t+1},c/|\mu|)\) with c small, h≥const; if d≥h trivial. For f(x)=x(h−x), drift \(\mu(h-2x)-E\delta²\le-c_0\) throughout strip. Bounded overshoot gives f at exit ≥−C h, hence \(E\tau\le C(d+1)h\) by optional stopping (first truncate; standard bounded-interval exit integrable by uniform fixed positive-probability block). Optional position \(E X_\tau=d+\mu E\tau\le C(d+1)\) and lower overshoot ≥−R imply probability upper exit≤C(d+1)/h. Survival to t requires upper exit or τ>t, hence bound by \(C(d+1)(h^{-1}+h/t)\). This also applies to dual tilted walk with drift −μ. Constants uniform q in a fixed sufficiently small compact set.

Uniform unrestricted point LLT bound \(p_{t,q}(x,y)\le C(t+1)^{-1/2}\) follows Fourier absolute characteristic bound (p0 and unit step probabilities uniformly positive, |φ_q(u)|≤e^{-c u²} on [-π,π]). Split killed kernel into thirds: middle unrestricted sup, product of forward survival from x, dual survival from y. Choose exponential tilt \(q=c(y-x)/(t+1)\) small (otherwise displacement impossible by bounded jumps, select fixed c sufficiently small). Exact change of measure factor \(e^{-q(y-x)}(E e^{q\delta})^t\le e^{-c' (y-x)^2/(t+1)}\) by centered bounded moment Taylor. Thus for x,y distances a_x,d_y to either selected boundary,
 \[
 p_t^{a,H}(x,y)\le
 C(a_x+1)(d_y+1)(t+1)^{-3/2}
 (1+|x-y|/\sqrt{t+1})^2 e^{-c (x-y)^2/(t+1)} .
 \tag{2}
 \]
For t<3 absorb finitely many nonzero displacements into constants. If x,y near opposite walls, separation≥cL, optimize t to get \(C(a_x+1)(d_y+1)/L³\), with no log loss. Using only one wall survival factor yields \(C(a_x+1)(t+1)^{-1}(1+|x-y|/\sqrt{t+1}) e^{-c (x-y)^2/(t+1)}\). Thus near-wall to interior point at distance cL has all-time bound \(C(a_x+1)/L²\) and summed over central band gives \(C(a_x+1)/L\). At ordinary diffusive times t~L², one-wall survival alone and unrestricted supremum yield uniform \(C(a_x+1)/L²\) to any target. Upper return near wall at time t ≤\(C(d+1)(a+1)/(t+1)^{3/2}\) even no large separation. These are all-time variance/trim estimates; do not depend on exact spectral modes.

## 2. Quantitative upper exit density by Kemperman plus strong approximation

Let \(\tau_j\) be first hit at +j from0. Kemperman cyclic lemma for integer upward skip-free paths gives \(f_n(j)=P(\tau_j=n)=j/n P(S_n=j)\), j≥1. (Reverse signs to usual downward skip-free formula; finite cyclic shifts count multiplicities, exactly j successful if path sum j.) Reference: Kemperman 1961 first passage identity; cf. Pitman, *Combinatorial Stochastic Processes*, §5 on random walks/forests, hitting-time formula (https://www.stat.berkeley.edu/~pitman/621.pdf). For bounded aperiodic increments, Fourier Taylor of log-characteristic at zero gives uniform unrestricted local CLT
 \[
 P(S_n=j)=\frac1{\sigma\sqrt{2\pi n}}e^{-j²/(2\sigma² n)}+O(n^{-1}).
 \]
Indeed on |u|≤n^-2/5 compare e^{-nσ²u²/2}(1+O(n|u|³)e^{O(n|u|³)}), integrate O(n^-1); outside exponential by |φ|≤e^-c u². For j in [cL,CL], uniformly n≤CL² compare L²f_n(j) to Brownian first-passage density
 \(F(n/L²,j/L)=(j/L)(\sigma\sqrt{2\pi(n/L²)^3})^{-1}e^{-(j/L)^2/(2\sigma²(n/L²))}\)
with error \(O(L^{-1}(\ln L)^4)\): n≥L²/(ln L)^2 use LCLT and j/n; smaller n both exponentially small by Chernoff and Gaussian. Extend F(t,z)=0 for t≤0; F and first derivatives bounded uniformly t∈[-C,C], z∈[c,C] due exponential vanishing near0. For n~bL² fixed b>0 and 1≤j≤CL, same uniform O(L^-1) without lower j restriction.

Let \(\tau_a,\tau_H\) be first lower crossing and upper hit starting x. Exact strip upper exit time density \(h_n^{a,H}(x)=P_x(\tau_H=n,\tau_H<\tau_a)\) satisfies
 \[
 h_n^{a,H}(x)=f_n(H-x)-E_x[1_{\tau_a<\tau_H,\tau_a<n}\, f_{n-\tau_a}(H-X_{\tau_a})].
 \tag{3}
 \]
Because lower overshoot bounded, H−X_{\tau_a}=D+O(R) and post-lower f can be replaced by Brownian F with error O(L^-1 ln^4L) after L² normalization, independently of random residual time. It remains compare expectation of \(1_{\tau_a<\tau_H} F(n/L²-\tau_a/L²,D/L)\) to Brownian analogous.

Use strong approximation (Komlós–Major–Tusnády 1975, *An approximation of partial sums of independent RVs and the sample DF I*, Z. Wahrscheinlichkeitstheorie verw. Geb. 32, 111--131; classical exponential-tail KMT maximal inequality applies bounded iid): on horizon n≤C L², couple lattice walk and σ-Brownian at times integer with sup difference≤C_A ln L except L^-A. Brownian modulus over unit intervals adds ≤C_A ln L w.p.1−L^-A, use piecewise linear walk. Scale by L: error ε=C_A ln L/L. Brownian exit from inner interval (a/L+ε,H/L−ε) precedes walk exit (up to one lattice time unit), exit from outer (a/L−ε,H/L+ε) follows it, on coupling good up to horizon. Same for true interval Brownian exit. Starting x/L in bulk dist≫ε (or if outside inner interval use inner exit=0). At Brownian inside-boundary exit, probability of reaching opposite inner boundary before nearer outer one ≤Cε by gambler's ruin. Thus any disagreement of exit side between walk and Brownian before horizon costs O(ε) plus coupling failure. Expected outer-minus-inner Brownian exit time O(ε) from quadratic expected exit formula starting at distance2ε to nearer outer boundary. This holds for full times (cap to horizon if necessary); test F extended zero beyond n/L² is Lipschitz time, so late uncrossed paths cost only same expected time discrepancy. The correction expectation differs by O(ε+L^-A), including overshoot and rounding O(R/L). Brownian strong Markov gives exactly same subtraction (3) for two-sided exit density. Thus uniformly bulk x (distance≥l^-C L from strip endpoints), n=bL²+O(l^C) fixed b,
 \[
 L² h_n^{a,H}(x)=\frac{\sigma²}{2}[-\partial_y p_b^{\rm BM,(a/L,H/L)}(x/L,y)|_{H/L}]
       +O_b(L^{-1}(\ln L)^4).
 \tag{4}
 \]
The BM kernel here generator σ²/2. If endpoints shifted O(l), width D=L+O(l), scale depth \(j/L\) from upper; rescaling yields \(\sigma² \mathcal J_{\sigma² b}(j/L)+O_b(L^-1(ln L)^4+l/L+|n-bL²|/L²)\), \(\mathcal J_v(z)=\pi\sum_{k≥1}k e^{-\kappa_0v k²}\sin(k\pi z)\). The equivalent general time perturb error O(|n−bL²|/L²) by derivative. Thus arbitrary inverse-polylog seam rate at n=bL²−polylog l, **no non-reversible principal eigenmode required**. Integrating ordinary sine density gives exit rare coefficient \(\kappa_0\sigma² e^{-\kappa_0\sigma² b}/2\), exact span-one prefactor as earlier.

All-time upper exit bound for bulk j≥δL also follows Kemperman plus tilted unrestricted LLT: \(f_n(j)\le C j (n+1)^{-3/2}e^{-c j²/(n+1)}\), optimize ≤C/(δ²L²). This is sufficient long-delay truncation of rare kernels. Pair occupation and upper Green already §1.

## 3. Quantitative killed semigroup for ordinary profiles; local lower-boundary entrance

For fixed diffusion times b on positive compact interval, or b_N~C ln l, KMT implies for any bounded Lipschitz continuum f the killed normalized expectation differs from Brownian by O(polylog L/L): path endpoint error ε times Lip; survival event mismatch bounded by outer-minus-inner Brownian survival probabilities, O(ε) uniformly starting x by explicit sine series for Brownian survival on widths≈1 and b≥b0 (differentiate in x,width, convergent uniformly; if starting outside inner, survival of outer O(ε) by near-boundary bound). No eigen analysis of the discrete walk needed. Shift lower/upper walls by O(l) costs same type error.

Need actual **pointwise** local lower-wall entrance LLT for reversed walk P starting x=a+j, fixed integer j≥1, target y/L in compact interior, t~bL². Since P is downward skip-free, near lower boundary harmonic coordinate j exact. First show bulk-target LLT from arbitrary starting x (both forward/dual):
 \[
 p_t^{a,H}(x,y)=L^{-1}p_{t/L²}^{BM,(a/L,H/L)}(x/L,y/L)+O_b(L^{-8/5}\ln L).
 \tag{5}
 \]
Reserve final r=floor(L^{8/5}) steps for unconstrained local CLT. Any paths hitting either wall in final r then ending at interior y have probability ≤exp(−c L²/r) by strong Markov at hit (overshoot bounded, displacement cL) and Chernoff; same Brownian. For midpoint distribution at t−r couple via KMT and survival mismatch as above. Test unrestricted endpoint kernel p_r(y−z), approximated by raw Gaussian density uniformly O(1/r), Gaussian derivative in z ≤C/r. Coupling displacement O(ln L) costs O(ln L/r); survival mismatch O(ln L/L) times kernel bound C/√r gives O(ln L/L^{9/5}), smaller. Coupling failure can be arbitrary polynomial. Thus (5) uniform all x and compact interior y.

From near lower x=a+j under P, stop at first hit a or reach a+m, \(m=\lfloor L^{3/5}\rfloor\). Lower hit exact, upper overshoot O(R), so upper-exit probability \(j/(m+O(1))\) by optional centered position. Expected exit time ≤C j m via quadratic optional argument (bounded overshoot, j≥1). Late τ>L^{8/5} probability ≤Cj m/L^{8/5}; on eventual upper exit, continuation kernel to interior y ≤C(m+1)/L² uniformly any time by §1 one-sided tilted bound at distance cL. Thus late contribution o(j/L²). For early upper exit τ≤L^{8/5}, apply (5) at t−τ with x' =a+m+O(1). Divide BM kernel by m/L and take limit ∂_x at lower wall; uniform over this mesoscopic x' and time perturbation o(L²), since BM kernel smooth b≥b0. Error in (5) is o(m/L²). Multiply upper-hit probability, obtaining
 \[
 L² p_{t,P}^{a,H}(a+j,y)\to j\partial_x p_b^{BM,(a/L,H/L)}(a/L,y/L).
 \tag{6}
 \]
Analogous half-line statement without upper wall by same argument; all-time one-wall bound supplies uniform L² times kernel ≤Cj for arbitrary y at t~bL². This is the exact entrance coefficient j, not an unknown renewal constant, thanks to downward skip-free P. It suffices for actual local slope upper/lower matching (count-tail heat uses P). For upward skip-free Q near lower not exact j, but only need comparable survival/central mass bounds; generic harmonic renewal constant bounded and optional gambler-ruin below suffices.

## 4. Ordinary quantitative profile without discrete long-time eigenvalue

To carry full M/D constant transfer one needs ordinary normalized stationary profile at any prescribed inverse-polylog rate, not necessarily polynomial L. Once broad moving projection produces \(P(J_{\rm ordinary}\le s)\le C(s+a)\) (from fixed-diffusive survival envelope and actual log ratio), take J≥L^{-1/4} cutoff with polynomial-small bad probability. Choose t=b_N L², \(b_N=C_p\ln l\), narrow/wide walls displaced by O(l). Semigroup §3 approximates Brownian ordinary sine principal mass \(W e^{-K b_N}J\), relative higher-mode error e^{-3K b_N}=l^{-3K C_p}; absolute KMT/wall error O(l/L) divided by \(e^{-K b_N}J\) polynomial-small. Upper H=log_\beta W+.5l as before. Independent-family variance for bounded terminal test divided by W² is \(O((\beta^H/W)\ln t/t)\): early parent times ≤t/2 use future survival ≤C(d+1)/√t and upper Green; late times ≥t/2 expected visits at gap d≤\(C W\beta^{-x}(d+1)/t\) and sum remaining survival squares ≤C(d+1)^2 ln t. This is exactly the small-lookback variance derivation with general kernel §1. Relative variance after principal mass division ≤L^-1 polylog (since β^H/W=L^.5,J≥L^-.25, e^-K b_N inverse polynomial l). Rank strip error, upper-hit and leakage as usual; current frame shift O(l) on good denominator. For every p, choose C_p sufficiently large, conclude \(E|G(f)-g(f)|=O(l^{-p})\). Smoothing profile rate enough for all polylog-window tests and Fourier phase discrepancy: bound Fourier coeff with raw broad projection fluctuation and log G ordinary rate, choose Fejér order l^C and p≫C. Bulk bad complement O(l^-p) for arbitrary chosen p beats all polylog weights. This bypasses nonselfadjoint principal eigenvalue quantitative bounds at t~L² ln L.

## Status
Independent cold audit passed §§1–3. The profile argument is established in the [quantitative projection proof](quantitative-projector-phase.md), and the [short-block lower lemma](short-block-lower.md) resolves the endpoint gate. These are component lemmas for the assembled theorem, not a general two-sided overshoot result.

Primary KMT correction/verification: cite Komlós–Major–Tusnády 1976 Part II, Z. Wahrscheinlichkeitstheorie verw. Geb. 34, 33–58, Theorem 1 (and finite-interval Theorem 1B), formula (1.1), https://www.renyi.hu/~tusnady/gtpapers/gt44b.pdf. Direct PDF verification shows exponential maximal error for any finite exponential moment; Part I had extra regularity conditions. Bounded skew finite-support walk is covered. Choose bound C_A ln L for arbitrary failure L^-A.
