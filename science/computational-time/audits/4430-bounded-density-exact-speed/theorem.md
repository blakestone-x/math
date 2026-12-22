# Exact third-order Brunet–Derrida speed for bounded-density centered real branching-selection

Dec22. Internally cold-audited theorem assembly, mathematical proof package for repository review; no external peer review or priority assertion. All constants and component paths below exact. Independent agents reconstructed microscopic, strong packet, harmonic, heat, actual adaptive, actual M/D and stationary/local/trim arguments. The theorem extends the completed bounded-integer result in a genuinely nonarithmetic spatial setting by a direct continuum proof, not a mesh limit.

## Theorem

Fix an iid offspring-family law with 1≤number of children≤M<∞, all displacements δ in a fixed bounded real interval [−R,R], arbitrary dependence within each family. The tilted expected child measure
 p(dδ)=E Σ_child e^δ 1_{δ∈dδ}
 is a probability measure with mean zero and variance σ²>0, and has a bounded Lebesgue density. Let μ3=∫δ³ p(dδ). At each integer time each of N particles independently produces a family; keep N rightmost children. Starting from N ties, let v_N be the almost sure rightmost speed (position per generation, physical tilted coordinate). Put L=ln N,l=ln L,K=π²σ²/2 and κ0=π²/2.

For the centered tilted Q random walk S_n, strict ascending ladder height J=S_{τ}, τ=inf{n≥1:S_n>0}. Its equilibrium overshoot O on [0,R] has density P(J>y)/EJ. Define
 c=EO=EJ²/(2EJ), C=Ee^{-O}=(1−Ee^{-J})/EJ,
 C_*=κ0/C, g_*=−c+μ3/(3σ²).
For the unrestricted branching random walk from one root, derivative martingale limit
 𝒟=lim_{n→∞} Σ_{|u|=n} (−X_u)e^{X_u}
exists almost surely, finite and strictly positive. Define finite constant
 γ=lim_{s↓0}[s^{-1}E ln(1+s𝒟)−ln(1/s)].
Then as N→∞ (fixed family law),
 [
 v_N=-K/L²+6K l/L³+2K[γ-ln(4C_*)-g_*]/L³+o(L^{-3}).
 ]
Equivalently fine width offset is γ−ln(4κ0/C)+c−μ3/(3σ²). All constants dimensionless physical tilt exponent one. If an original bounded model has positive critical tilt θ0 and unselected critical velocity v∞, set δ=θ0(Δ−v∞); whenever normalized tilted measure satisfies the above hypotheses, theorem describes θ0(v_N^{original}−v∞). No uniformity in law, density bound, σ², or lattice-to-continuum limit claimed. Singular nonarithmetic jump laws and mixtures with atoms outside this exact density theorem.

## 1. Unselected renewal and microscopic constants (no selected assumptions)

Killed tilted unit-bin Green ≤C(distance to wall+1), uniformly start: force a fixed number positive steps to clear bin, then centered gambler exit before return probability≥c/(distance+1); group visits geometrically. Bounded density gives ascending ladder J bounded density via last-step integral against finite pre-crossing near-wall visits. Its renewal density u(t)=1/EJ+O(e^-ηt) for t≫1 follows self-contained Laplace contour inversion: split transform f̂/(1−f̂)=f̂+f̂²/(1−f̂), second integrable on shifted vertical lines by L², denominator zero-free near imaginary axis except simple pole0 by nonarithmetic and uniform Riemann-Lebesgue. Residue1/EJ. Thus overshoot TV→equilibrium exponentially, V(d)=d+EO_d exact killed harmonic, V(d)=d+c+O(e^-ηd), V(0+)=EJ, b(d)=Ee^{-O_d}→C exponentially, b(0+)=Ee^{-J}.

Continuous Poisson resolvent: reverse P f(x)=∫p(dδ)f(x−δ), compact ramp R0(z)=E(z−δ)_+−z_+, R0''=p−δ0, A=(1−∂²)R0=δ0+g, g=R0−p compact bounded L². Fourier A nonzero on real line (centered double root canceled at0, |p̂|<1 off0) and zero-free strip by uniform RL. Inverse multiplier 1−ĝ+ĝ²/(1+ĝ): compact first correction, last inverse exponentially decays by L² contour shift. Thus inverse convolution δ0+a, exponential a. If f=o(x) and (P−I)f=e(x)=O(poly(x)e^-ηx), extend f zero far left; F=R0*f has F''=e and converges exponentially to constant by sublinearity; recover f=A^-1*(F−F'') exponentially to constant. Same argument for polynomial growth with forcing zero far right gives affine asymptote.

Killed derivative martingale D_n^H=Σ_{path<H} e^X V(H−X) mean V(H), second moment≤V(H)^2+C e^H by integrated Green/variance. W_n=Σe^X→0 a.s. via killed tilted survival and union over no-high-contact events. D_n^H→D^H in L²; monotone in H, agrees with full derivative on no-contact H, globally finite max gives full 𝒟 finite. Positive by branching equation and nonempty supercritical families. Tail P(𝒟>y)≤C/y. Small-s Laplace p_D(s)=1−E e^-s𝒟=s ln(1/s)+O(s) by killed Taylor at H=ln(1/s), contact≤s. Branching product error O(s²(ln 1/s)^2), divided recurrence gives Poisson forcing for r(x)=e^x p_D(e^-x)−x exponentially small. Resolve r→constant exponentially; log integral yields γ constant as above, with exponential remainder in ln(1/s). No periodic reward.

All-time terminal threshold U_h=e^hΣ_n P(M_n≥h) is sublinear via Mallein terminal upper and early tilted Hoeffding, bounded below positive via Mallein lower n~A h². Conditional union deficit ≤Ce^-h P U_h; summing yields exponentially decaying forcing, continuum resolvent gives U_h=D_*+O(poly(h)e^-ηh), D_*>0. Delay tail ≤C(1+h+ln M)/√M. Negative height occupation ≤C(1+|h|)e^{-2h/3}. Real weighted exact-tip interval intensity D_* dm. These statements rigorously established in microscopic note, independent cold audit PASS.

## 2. Strong packet and exact entropy

Use real counting multiset packets with weights w(g)=e^-g(1+|g|), null-padded minimum-cost matching distance c(g,h)=|w(g)−w(h)|+min(w(g),w(h))min(1,|g−h|), truncate at1. Complete separable; matching fresh families identical across paired parents preserves Lipschitz weighted sums up to bounded factors. At threshold h, all-time success packet law: expose first crossing h−r, tilted overshoot π has TV exponential limit; summing mark success gives e^-h ∫π(do)U_{r-o}, excess over actual success exponential by U convergence. Omitted sibling strong norm charge exponential in r via unit-bin parent Green, independent successful branch and uniform fractional raw/gap moments. Compare h,h' at common r≈min/2, couple overshoot equal by TV, identical residual packet law, obtain exponential W1 convergence of threshold packet. Limiting threshold overshoot O_tip~Exp(1) from exact U tail ratio; threshold shift conditioning proves recentered tip packet μ independent of O_tip. Quantitative recenter and interval smoothing yields weighted marked occupation
 Σ_n E[e^{M_n}1_{M_n∈[h,h+Δ)} f(tip packet)]→D_* Δ Eμ f
 exponentially for bounded Δ and strong-Lipschitz f; valid shrinking polylog bins. Raw/weighted norms have power tails, deep gaps controlled via short-time tilted Hoeffding plus occupation delay. No expected first-gap norm assumed.

For A tip raw, t fresh raw, Et=A, t/A compact positive, Var(t)≤CA; define H(P)=E[t ln t]−A ln A and j(P,x)=ln(x+A)−E ln(x+t), ∫j dx=H. Exact unrestricted additive log telescope grouped by continuous weighted occupation, dominated tails, gives D_* Eμ H=1. Thus c_*:=D_*K/2 has c_* EH=K/2.

## 3. Quantitative heat and actual selected stationary/local wave

Actual continuous heat point density: bounded p→uniform tilted density LLT and e^{-c displacement²/t} estimates; halfline survival and reverse split yield both-end/opposite-wall density bounds. KMT with final L^{8/5} unrestricted density reserve gives killed bulk target absolute error O(L^-8/5 ln L), including overshoot escape density bound. Mesoscopic inward buffer with exact V_wall(d), uniform d↓0, yields near-wall L² density V_wall(d) times Brownian inward derivative. Compatible fixed-width target bands and short-block (~L²/ln L) polynomial lower via chained interior blocks. Upper seam overshoot density coefficient λ(o)=∫_{d>0}p(d+o)V_dual(d)dd; ∫λ=σ²/2 by integrating compact ramp convolution against harmonic slope1. Thus usual sine-profile flux K e^-Kb/2. No reversible spectrum or integer-site assumptions.

At fixed N relative shape kernel Feller via continuous sorted offspring map for fixed iid rank-attached draws. Uniform compact reset probability by tagged positive-growth ancestry outranking forced negative families, yields tight Cesàro laws; invariant relative shape exists and speed matches all-tied by rank coupling. Use established coarse bounded-family width theorem v_N=−K/L²+O(l/L³) (dependency 4285) to get EP2,Er=O(L^-2), raw Jensen/trim. Continuous count-tail concentration by quantile grid of conditional mean and Hoeffding; continuous integral exact trim. Strong logmass poly-tail via short-block endpoint bands, top amplification and actual cap; front confinement. Actual labelled stopped variance and Brownian survival yield R ν'≤ν killed semigroup; logarithmic eigenfunction saturation and stationary taboo contraction force ordinary weighted sine profile (π/2)sinπx dx, R_T=e^-Kb. Reciprocal w/L² tight by actual upper-band second moment and terminal upper.

Continuous local count frame c0=ln(W/(NL²)), u(x)=e^x fraction≥c0+x. ∫u=L². Local invariant clipped map T(u)=min(e^x,Pu), continuous image, fixedness via adjacent-time density TV, subharmonic optional exit, finite loss. Nonzero fixed wave saturated below m, harmonic above, affine asymptote via inverse convolution. Shift m=0, u=b+B V above0, continuity forces B=C. Existence/strict clipping: renewal representation u=E[e^{x−T_K}+C T_K], expected renewal jumps cancel, u'=b, hence H'=−C e^-xV<0 right; ℓ−ℓ'=C(PV−V), ℓ(0)=0, strict loss below. Actual continuum entrance matching upper and clipping-safe band lower forces nonzero slope κ0, hence m=ln(κ0/C), C_* as stated. Actual min→m. Raw trimmed moment: ℓ=Pu_C−u_C, ∫ℓ=Cσ²/2, ∫xℓ=−C(1+c)σ²/2+C μ3/6 from ramp mass and first moment. Point moment equals integral (x+1)ℓ; centroid g_*=−c+μ3/(3σ²). Actual weak scaled raw trim K/2 and signed moment (K/2)g_*. Leading raw UI by integrated log range and stopped count heat.

Modified positive projection S=Σe^X e^{q(X−h)}sinθ(X−h), h=ln(C_*W/(NL²)), θ=π/(L+αl), α>2, choose q=μ3θ²/(6σ²)+Oθ⁴ real eigenvalue ρ. Original W remains critical, no retilted martingale. Broad/narrow floor, compact ratios, conditional variance/Stieltjes absorption, inverse-log UI, weighted anchor tails transferred with density heat/unit-bin Green; ordinary profile at arbitrary inverse-polylog precision by log-log-time KMT smoothing. Joint inverse-projection discard-distance UI via all-start central lower (tiny cap exponential and recovery) and variable-wall count heat. Actual moving trim derivative integrates e^{q(x−h)}sinθ(x−h)−qG−θCnorm; q contribution expected O(L^-4), deep negative exponent controlled by count and inverse UI. Therefore L³EQ→2K g_*.

## 4. Actual adaptive rare kernel and absolute M,D

Old top0, threshold k real, S_rare=W e^-k/L². All-start Mallein necessary root hit upper; bulk roots via stationary profile. Lower narrow retention cap / wide low ancestry charge actual labels. First seam u=k−r overshoot o continuous, expected crossing density e^{-j-u-o}H_{s,o}; residual mark probability e^{-(r-o)}g, product exact e^{-j-k}. L²H→λ(o) BM inward derivative; integrate o, aggregate flux, U_{r-o}→D_*. Large seam controls hit union pair surplus; small seam gives full strong winning-root packet via independent omitted sibling charge. Actual threshold marked intensity D_* K e^-Kb/2 times independent Exp(1) overshoot and μ. For bin B_old=W e^-F_T∈[d,e d), choose k=ln(W/(ed)); B_old=ed e^-O, Jacobian cancels exp overshoot. Current other-background tip mass B=e^-Kb B_old has intensity c_* L^-2 dB μ, no phase Haar. Root-deleted independent ordinary background heat/variance and exact modified angle expansion give old/fresh winner θ[k(w)A+A1], θ[k(w)t+t1−Z] at precision after division by a=l/L. Strong real matching supports fresh marks.

Static weighted complement J-sensitive terminal upper, real central lower and recovery, inverse tails and stopping anchors remove B_old too small/large, w too large and bad profile. Per-bin normalize linear M by (a+d)/θ and conditional D by (a+d)^2/a²; latter centered winner deviation with other-background variance negligible, polynomial Lipschitz normalized test, no d/a loss. Signed M Hessian conditional domination, affine D Jensen and derivative dominance permit cutoff removal and reference transfer. Let s=(α−2)l, ℋ=E[t(ln(t/A))²]. Exact limits (remainder o(1)):
 L³ EM =2K[l−ln l−ln(4(α−2))]−2c_*ℋ+o(1),
 L³ ED =2K[s−ln s−γ+ln C_*]−2c_*ℋ+o(1).
For D reference, true killed harmonic log telescope gives D_*∫ E j_{r+ln x+c} dx=r+c−γ+o(1), central affine replacement, r=s−ln s. Compare to s+ln(C_* A), derivative integral shift ln(C_*A/v)−c, giving cancellation c exactly and log-square term −ℋ/2. No phase correction. M analogous orientation reciprocal integral. This is why renewal c enters only from actual local trim and C_*, not derivative/Jensen twice.

## 5. Exact stationary speed identity and algebra

Positive modified projection ratio telescopes over actual reproduction fixed frame, center motion, actual trim. Write fresh ratio S_cand^old/(ρS); conditional mean1, D=E[ratio−1−ln ratio|cloud], M=log ratio after recentering candidate from old frame to own raw center, Q=log ratio candidate-own to selected-own projection. Thus exact stationary
 v_N=lnρ−ED+EM−EQ.
Indeed S=e^F w G; ln(wG) bounded for each fixed N (1≤w≤N, G≥ca and bounded above), so stationary telescope leaves front speed. q extra expected terms O(L^-4) already included in actual M/Q transfer. Real eigenvalue expansion lnρ=−K/L²+2Kαl/L³+o(L^-3). Insert §4 and L³EQ=2Kg_*:
 log-square cancels, −ln l +ln s=ln(α−2), which cancels −ln(4(α−2)) to −ln4. Log coefficient 2K[α−(α−2)+1]l=6K l. Constant 2K[γ−ln(4C_*)−g_*]. This is the theorem.

## Proof dependency package and limits

All detailed proof components follow:
- [microscopic-renewal.md](microscopic-renewal.md) (renewal, resolvent, derivative and terminal, independent cold audit passed).
- [strong-terminal-packet.md](strong-terminal-packet.md) (independent cold audit passed).
- [harmonic-finitepart.md](harmonic-finitepart.md) (root cold audit PASS).
- [density-heat.md](density-heat.md) (two independent cold audits passed).
- [stationary-wave-trim.md](stationary-wave-trim.md) (two independent internal cold audits passed).
- [actual-adaptive-kernel.md](actual-adaptive-kernel.md) (root cold audit PASS).
- [actual-M-D.md](actual-M-D.md) (root cold audit PASS).
Base general lattice audited proof components for deterministic modified projector, weighted inverse and signed Taylor integral explicitly reused; no unproved actual speed premise. Coarse bounded-family 4285 dependency and primary papers:
B. Mallein, N-branching random walk with α-stable spine, arXiv:1503.03762 (leading selected speed); B. Mallein, Asymptotic of the maximal displacement in a branching random walk, arXiv:1605.08292 (Theorem4.1/Lemma4.2 terminal estimates); Komlós–Major–Tusnády, strong approximation of partial sums II (1976), Theorem1/1B, https://www.renyi.hu/~tusnady/gtpapers/gt44b.pdf; related quantitative renewal prior Bardet–Christen–Fontbona arXiv:1504.06184 (our bounded-density renewal derivation self-contained).
These are internally independently reconstructed proofs, not external peer-reviewed publication. Targeted primary search December 22 found leading selected speed results and derivative-martingale results, but no matching full fine-constant theorem; absolute priority remains provisional. Nonlattice without bounded density remains open in this package, especially arbitrary incommensurate discrete support with no quantitative Fourier gap. Unbounded jumps/families, varying laws and higher-order corrections not asserted.