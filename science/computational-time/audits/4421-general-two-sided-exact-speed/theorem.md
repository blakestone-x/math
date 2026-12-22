# Exact stationary fine speed for bounded two-sided aperiodic integer branching-selection

December 22, 2026. Concise theorem assembly of the general two-sided overshoot proof stack. Every actual component received independent internal cold proof review, including the deterministic and renewal foundations, microscopic derivative/terminal recurrence, harmonic finite part, actual stationary macro/local and trim, adaptive strong packet, M/D transfer, and quantitative projector/phase. This is not external peer review or machine verification. The complete component proofs are linked below.

## Model, normalization, statement

Fix \(\beta>1\) and a bounded nonempty integer offspring family, sampled iid independently for every parent and generation, with all displacements \(\delta\in[-R_-,R_+]\) and at most M children. Arbitrary dependence among siblings. Define the tilted probabilities
 \[
 p_j=\mathbb E\sum_{\rm child:c,\,\delta_c=j}\beta^{\delta_c},\qquad
 \sum_j p_j=1,\quad \sum_j j p_j=0,\quad p_0>0,\quad
 \gcd\{j:p_j>0\}=1 .
 \tag{A}
 \]
Both signs necessarily occur in this nondegenerate model; write \(\sigma²=\sum_j j²p_j>0,\ \mu_3=\sum_jj³p_j\). Nontrivial family mean \(E_p\beta^{-\delta}>1\). Retain N rightmost at each generation, counting multiplicities. Physical positions are integer positions multiplied by \(\ln\beta\); the physical front speed is \(v_N=(\ln\beta)v_N^{\rm int}\). Put \(L=\log_\beta N,\ l=\log_\beta L,\ \kappa_0=\pi²/2,\ K=\kappa_0\sigma²\).

For the centered **tilted** walk Q with increments δ∼p, let J be its first strict ascending ladder height (positive finite integer ≤R_+). Define equilibrium ladder overshoot O by
 \[
 \mathbb P(O=j)=\frac{\mathbb P(J>j)}{\mathbb E J},\quad j=0,\dots,R_+-1,\qquad c=\mathbb E O,\quad C=\mathbb E\beta^{-O}\in(0,1].
 \]
These are not overshoots of the selected maximum. The equilibrium distribution arises from exponential convergence of the tilted first passage overshoot at level d as d→∞. Let \(b_0=1-\beta^{-1}\), \(C_*=\kappa_0/(b_0² C)\), \(g_*=\frac1{\beta-1}-\frac12-\frac1{\ln\beta}-c+\frac{\mu_3}{3\sigma²}\).

Let \(\mathscr D=\lim_{n\to∞}\sum_{|u|=n}(-X_u)\beta^{X_u}\) be the unrestricted **integer-normalized** derivative martingale for this actual family law. It is finite positive almost surely. Its arithmetic logarithmic reward is
 \[
 \mathbb E\ln(1+s\mathscr D)=s\log_\beta(1/s)+s\gamma(\log_\beta(1/s))+o(s),
 \quad s\downarrow0,
 \]
with continuous one-periodic γ and uniform power-rate remainder for fixed finite law. Define \(\bar\gamma=\int_0^1\gamma(u)\,du\).

**Theorem.**
 \[
 \boxed{\displaystyle
 v_N=-K/L²+6K l/L³+
 2K[\bar\gamma-\log_\beta(4C_*)-g_*]/L³+o(L^{-3}).}
 \tag{1}
 \]
Equivalently, the speed-defined effective width \(\sqrt{K/(-v_N)}\) equals
 \[
 L+3l+\bar\gamma-\log_\beta(4\kappa_0/b_0²)
 -\left(\frac1{\beta-1}-\frac12-\frac1{\ln\beta}\right)
 +\underbrace{c+\log_\beta C}_{\text{ascending overshoot Jensen gap}}
 -\frac{\mu_3}{3\sigma²}+o(1).
 \tag{2}
 \]
The overshoot term is nonnegative by Jensen, strictly positive for nonconstant O. The skew term is explicit, from the clipped local count wave. The coefficient γ is of the actual family, not assumed to be determined by its tilted step law. This is effective slowdown width, not expected particle span.

For upward skip-free families J=1 and O=0, so (1) recovers batch 4413 (immutable prior proof link below). For the symmetric three-level law also μ3=0. Independent singleton holding vs period-two comparison is a separate theorem and does not follow for arbitrary law change. This main theorem assumes p0>0 and gcd support1. Strongly aperiodic laws without hold are not included here; periodic span or support-difference gcd>1, unbounded jumps/family, nonlattice and nonzero ballistic drift not claimed. Constants fixed-law, not uniform approaching model degeneracies.

## Proof chain

### 1. Stationarity, coarse speed, microscopic reward, terminal occupation

A fixed support family entirely negative exists by \(\sum_{j≥0}p_j\beta^{-j}<1\). Force this family on all untagged lineages, a positive-bearing family on one chosen top-root's descendants to create a high buffer, then a growth family on those descendants. After O(log N) steps at fixed N all retained descend the chosen root and have a deterministic span bound O(log N) independent initial shape. Uniform positive finite-set return yields recurrent stationary law. Rank sandwich by translated all-tied configurations identifies common speed; logs of relative weighted mass are bounded at fixed N, so stationary mean speed valid without all-ties reachability or uniqueness. Coarse bounded-width input (4285) applies bounded family/jumps and weighted cubic criterion, \(v_N=-K/L²+O(l/L³)\). Raw candidate U has mean1 and conditional variance Var(Y)P2, Y=Σβ^δ nonconstant and compact positive; retained T≤U same compact, r=U−T. Exact stationary raw log telescope gives EP2,Er=O(L^-2).

The exact upper killed harmonic renewal is \(V(d)=d+\mathbb E O_d\) for d>0, zero d≤0, and \(V(d)=d+c+O(e^{-\eta d})\), increasing (Wald renewal index). Killed harmonic martingale \(\sum\beta^X V(H-X)\) mean V(H), L² bounded V(H)²+Cβ^H via upper killed Green O(d+1), bounded family variance. Global upper contact ≤β^-H, full additive mass vanishes, full derivative limit agrees with killed harmonic beyond global max, positive by branching identity, tail C/x. For small s, \(p(s)=1-Ee^{-s\mathscr D}\) has p(s)/s=logβ1/s+O(1) by killed comparison. Bounded family union product gives \((P-I)r_n=e_n=O(n²β^{-n})\) for log-subtracted remainder along s=β^-n-u, P reverse tilted walk. Centered compact ramp kernel \(J_0(z)=E(z-\delta)_+-z_+\) gives \(P-I=\Delta \mathcal R\), \(\mathcal R\) convolution J_0. Its Laurent symbol nonzero on unit circle (gcd support1, centered double root at1 canceled by Δ), inverse coefficients exponential. Thus \(\mathcal R r_n\) converges geometrically by summing second differences (boundedness removes linear slope); invert to get uniform arithmetic phase limit and log-reward (integral kernel). For terminal occupation \(U_h=\sum_n\beta^h P(M_n≥h)\), Mallein late+tilted early gives o(h), positive liminf, same recurrence with summable exp error, inverse resolvent gives \(U_h=D_*+O(e^{-\eta' h})\), D_*>0. Exact-tip all-time coefficient \(A_D=(1-\beta^{-1})D_*\).

### 2. General kernel, actual macro profile and local wave

Finite-range centered heat toolkit: exponential tilt plus survival near endpoints and unrestricted middle LLT gives uniform opposite-wall \(C(d_1+1)(d_2+1)/L³\), one-ended separated bound \(C(d+1)/L²\), via bounded overshoot stopping and quadratic exit-time estimates. General short-block polynomial endpoint lower by chaining O(ln L) interior diffusive bands; near-wall return ct^-3/2 by three-block split. Upper Green O(d+1). KMT killed semigroup and bulk-target LLT via final L^1.6 free sprint. Near either fixed boundary entrance coefficient is corresponding renewal \(V_{\rm side}(j)\) via optional harmonic buffer m=L^.6 hit probability V(j)/(m+O1), late negligible, mesoscopic LLT. In particular reverse lower harmonic uses ascending overshoot of original Q. Upper actual first-exit overshoot o at height H+o has coefficient \(\lambda_o=\sum_{d≥1} p_{d+o} V_{\mathrm{dual}}(d)\) times BM inward derivative (transpose killed LLT, V_dual for descending ladder); sum \(\sum_o\lambda_o=\sigma²/2\) exactly by summing harmonic loss over nonpositive sites and ramp curvature. No exact upward skip-free identity needed.

Strong mass tail from polynomial short-block endpoint lower and top-root amplification, rank cap, block contraction y_next≤.75y+Cl uniform. Front confinement. Actual selected-label macro inequality for stationary subsequential limit Rν'≤ν heat by stopped backward martingale (high-parent survival kills variance, low-parent squared mass small), upper/lower label leakage, KMT. Stationary log mean and positive-log UI force equality in sine test, taboo uniqueness yields sine profile π/2 sinπy and diffusive raw R_t→e^-Kb. Reciprocal w/L² tight from independent bulk-root exact endpoint count and Mallein tail; phase mod1 Haar from integer front and diffusive raw rotation.

General clipped count tail \(u\mapsto\min(\beta^x,Pu)\). Invariance and finite mean loss derived from stationary count concentration and exact raw trim tail formula. Fixedness: \(\Delta \mathcal R Eu=E\ell\ge0\) summable, positive \(\mathcal R\) convolution gives linear mean; temporal difference d≤Pd, d=o(x) via adjacent-time TV bound and free-convolution loss tail; d→0 left, optional bounded interval exit gives d≡0. Proper nonzero fixed wave min0 has harmonic extension
 \(u_B(x)=b(x)+B V(x)\) above0, β^x below, \(b(x)=Eβ^{-O_x}\to C\), intercept \(C+B c\). Exact slope tile \(B\in[b_0 C,\beta b_0 C)\): d_B(x)=βu_B(x)−u_B(x+1) above0 harmonic, killed representation with slope (β−1)B and boundary d_B(0), so monotone iff d_B(0)≥0. At Bmax with u(1)=β, d_Bmax=(β−1)Bmax V; apply P−I and backward recursion to get clipping below0. Translate left by1, scale β^-1 to min0 wave at Bmin=Bmax/β, clipping equality at0; compare intercepts yields Bmin=b0 C. Smaller B violates, intermediates harmonic and clipping monotone. This is exact deterministic classification independent of actual Haar.

Actual no escape and slope matching: count-tail geometric factor 1/b0 times ordinary sine density; upper heat comparison from fixed lower site, lower safe clipped subsolution with initial band depth ∼√b L, quantitative/local Brownian entrance V(j) and small b, divide x→∞ using V(x)/x→1, matching slope \(b_0\beta^m B=\kappa_0\xi\). Thus actual minimum frame m=floor(logβ(C_*ξ)), phase f fractional Haar; B=b0 C β^f. Strict clipping off zero phase ensures actual cutoff.

For fixed wave signed curvature ν=Δu_B, Σν=B, Σxν=−(C+B c), ramp loss convolution has kernel J0 total σ^2/2 and first moment μ3/6. Raw discarded tail-to-point telescope gives total b0 B σ^2/2 and centroid −C/B−c+1/(β−1)+μ3/(3σ^2); scaled actual relative raw trim K/2, centroid relative h=m+f plus frame = \(1/(\beta-1)-c-\beta^{-f}/b_0-f+\mu_3/(3σ^2)\), Haar mean g_*. Integrated-window raw trim UI via predictable log-range UI, stopped opposite-end count heat + Freedman, stationarity. This yields leading exact Jensen/trim split independently of fine constants.

### 3. Exact modified exponential-sine and actual quantitative rates

Real analytic q(θ) solves Im E_p exp[(q+iθ)δ]=0, \(q=\mu_3\theta²/(6σ^2)+O(\theta⁴)\), \(\rho\) exactly real and lnρ=−σ^2θ²/2+O(θ⁴). Keep original critical W and \(h(W)=\log_\beta(C_*W/(NL²))\). θ=π/(L+αl), α>2 fixed. Modified S=W G with G=Σp_i e^{q(X_i−h)}sinθ(X_i−h), deterministic G≥c l/L, old/candidate/selected/intermediate own ratios compact positive. Exact fresh marks \(Y_c+iY_s=\sum\beta^\delta e^{(q+iθ)\delta}\), means ρ,0, Y_c=Y+Oθ²,Y_s=θZ+Oθ³. High sine variance lower from VarY>0, bounded marks, deep q-negative tail geometric or count N. Define D=lnρ−Eln(candidate old projection ratio |cloud), M=ln(candidate own/old), Q=ln(candidate own/selected own). Exact identity
 \[
 v_N=\ln\rho-ED+EM-EQ.
 \tag{3}
 \]
Relative logG and log w telescope, physical normalization original lnβ, not retilted raw. Frame motion extra −q lnU/lnβ and trim derivative extra −q ln(U/T)/lnβ have expected O(L^-4), negligible. 

Broad pad projector and conditional signed variance estimate give weighted Stieltjes F(t)≤Ct+(C/L)∫dF/(s+t), F=L²E[P2 1_{G≤t}], absorb at t≥A0 l/L. Deduce ED, signed conditional M and E|Q|=O(l/L³), weighted E P2/G=O(l/L²). Variable short-block inverse-projection UI via centered broad projector and killed halfline expected raw/variance:
\(P(G≤t)≤C a t^\nu+C L^{-1/2}t^{1-\nu}\), a=l/L, ν∈(0,1/2), positive floor ca. Weighted anchors \(L²E[P2/G;w>w0]\le C l²(l+\ln w0)/w0\). Ordinary unpadded J only small probability, not inverse moment. KMT log-log diffusive smoothing T=C ln l L² plus narrow genuine-label and wide leakage gives ordinary profile rate arbitrary l^-p after denominator bound e^-Kb J, independent-family variance. Broad raw telescope and phase Fourier yield arbitrary inverse-polylog interval/BV discrepancy. No discrete reversible spectrum needed.

### 4. Actual overshoot rare packets and harmonic entropy finite part

Unselected threshold-h packet occupation normalized mass β^-h U_h. First seam at h−r overshoots j bounded and tilted seam count weight distribution π_{h-r}(j). Counted successful marks mixture \(\sum_j \pi_{h-r}(j)U_{r-j}\mathcal P_{r-j}\), excess relative to U_h geometric small. Compare two heights using common r≈half min heights and exponential residual overshoot mixing, yielding Cauchy in strong weighted-gap metric by bounded pair MRCA + fractional raw+gap norm. True threshold overshoot tail β^-k via exact shift, independent of recentered μ. Actual adaptive overshoot flux at seam position u+j: \(\beta^{-j_{\rm root}-u-j}H_{s,j}\cdot \beta^{-(r-j)}g_{r-j,n}\) exact β product cancellation. Aggregate coefficient via dual V flux, integrate sine gives K e^-Kb/2. True rare label brackets (narrow retained, wide low ancestry upper), big seam success union and small seam short mark, actual omitted sibling strong norm, root-deleted independent ordinary/fresh background, Haar one-site logarithmic mesh imply actual continuum background density \(c_* L^{-2}dB\,\mu\), \(c_*=(1-\beta^{-1})K D_* /(2\lnβ)\), arbitrary polylog-window test rates. Exact tip occupation factor \(1-\beta^{-1}\) not first seam overshoot. Additive entropy normalization \(c_*EH=K/2\) via unrestricted telescope.

Upper harmonic finite part must use renewal V rather than H−x. At killed tip harmonic depth k weights V(k+g) exact including positive overshoot zero. On central k=r+O(log r) replace by affine k+g+c with exp-small error; omit finitely small k≤R_++1 from affine sum and bound actual harmonic log separately; high prior contact occupation negligible by first seam/middle and MRCA charges, overshoot bounded. Log telescope initial V(H)=H+c+o(1), derivative reward γ, gives
 \(A_D\sum_{k≥k_{\rm safe}}\beta^{k-r+u} E j_{k+c}=r+c-u-\gamma(u)+o(1)\).
Continuum compare actual affine sine depth \(k_\mathrm{ref}=s+\log_\beta(C_* A)\), s=(α−2)l: parameter difference from harmonic staircase includes −c, producing −c EH against derivative-weighted entropy Haar. Exactly cancels initial +c EH. Hence no extra renewal c in harmonic D reference: all overshoot-mechanism correction outside γ is local C_*,g_*. Conditional Hessians and harmonic derivative use bounded fresh marks, weighted gap variance (not unconditional gap expectation).

### 5. Actual absolute M,D,Q and cancellation

J-sensitive terminal upper via late seam overshoot aggregate near-wall kernel and narrow genuine central mass, tiny projection exp-cap rank forest (normalize raw weights so all positive oversized child weights≤1), small wrel top-root recovery, conditional weighted w/G bound and anchors remove all actual large/low/high adaptive complements and atypical starts. Central-good rare state denominator at least c(a+B). Normalize M test by (a+d)/θ per adaptive bin, D centered test by (a+d)²/a², polylog Lipschitz strong-gap tests; actual kernels control winner angular error on scale a alone, background on scale d. q exponential deep actual gap>2L handled by particle count, not stronger μ moment. Conditional centered D Taylor removes independent background fresh variance; signed M Hessian handles packet integrals and angular denominator perturbation without unconditional EA or EA1. Let ℋ=E[t(ln(t/A))²] finite by compact raw multiplier ratio and Var(t|P)≤CA. Actual component expansions:
 \[
 \begin{aligned}
 L³ EM_\alpha&=2K[l-\log_\beta l-\log_\beta(4(\alpha-2))]-2c_*\mathcal H/\ln\beta+o(1),\\
 L³ ED_\alpha&=2K[(\alpha-2)l-\log_\beta l-\log_\beta(\alpha-2)-\bar\gamma+\log_\beta C_*]
                -2c_*\mathcal H/\ln\beta+o(1),\\
 L³ EQ_\alpha&=2K g_*+o(1).
 \end{aligned}
 \tag{4}
 \]
Actual Q: variable-wall count heat stopped independent parent noise and opposite-end bound, candidate conditional count threshold x−R_+ (bounded positive overshoot), regular/tiny/recovery central lower plus inverse-log UI yield joint projected discard-distance UI. Deep negative modified exp q tail controlled by deterministic count and lnβ+q>0. Uniform own-frame derivative on bounded distances has multiplier \(Lθ/(\pi/4)\to4\), cosine and q terms negligible. Thus actual expectation uses Haar local centroid, not just distributional convergence. Actual M−D cancels log-square and logloglog; lnρ=−K/L²+2Kαl/L³+o(L^-3) cancels α; (3)+(4) yields (1).


## Detailed proof record and independent internal review
- [Foundations](foundations.md): exact ladder renewal, full clipped invariant wave, signed curvature centroid and dual flux; two independent cold audits.
- [Microscopic terminal](microscopic-terminal.md): derivative reward and geometric terminal occupation via a two-sided convolution resolvent; independent reconstruction and cold audit.
- [General kernel/flux](kernel-flux.md): quantitative nonreversible renewal entrance and overshoot flux, using the [prior kernel base](../4413-upward-skipfree-exact-speed/kernel-flux.md) and [short-block lower](../4413-upward-skipfree-exact-speed/short-block-lower.md) explicitly with both wall overshoots.
- [Stationarity, local law and trim](stationary-local-trim.md): absolute signed trim and actual stationary proof; independent cold audit, plus fresh separate recheck of §§1–6.
- [Quantitative projection and phase](quantitative-projector-phase.md): exact real modified projection, Stieltjes, inverse-log UI, stopping anchors and KMT profile/Haar; independent cold audit.
- [Actual adaptive strong packet](actual-adaptive-kernel.md): actual overshoot rare law, exact intensity, strong marks; independent cold audit.
- [Harmonic finite part](harmonic-finitepart.md): actual family reward and exact cancellation of renewal intercept; independent cold audit.
- [Actual absolute M and D](actual-M-D.md): conditional complements and centered absolute moment transfer; independent cold audit.
- [Prior complete upward skip-free record](https://github.com/blakestone-x/math/tree/1a0e13ecea2d7cac4524495ea48be0a81dcb59d3/science/computational-time/audits/4413-upward-skipfree-exact-speed) and [coarse speed input](../4285-first-moment-speed/theorem.md). Shared estimates were rechecked for two-sided overshoots, not assumed by analogy.

All reviews are internal mathematical reviews, not external peer review or formal verification. No general periodic, nonlattice, or unbounded-jump result is asserted.

Primary references: B. Mallein, [N-Branching random walk with α-stable spine](https://arxiv.org/abs/1503.03762) (leading boundary slowdown); [Asymptotic of the maximal displacement in a branching random walk](https://arxiv.org/abs/1605.08292), Theorem4.1 and Lemma4.2 (terminal). J. Komlós, P. Major, G. Tusnády, [An approximation of partial sums of independent RV's, and the sample DF. II](https://www.renyi.hu/~tusnady/gtpapers/gt44b.pdf), Z. Wahrscheinlichkeitstheorie verw. Geb.34 (1976), 33–58, Thm1/1B (maximal strong approximation with bounded skew law). D. Buraczewski, A. Iksanov, B. Mallein, [On the derivative martingale in a branching random walk](https://arxiv.org/abs/2002.05215) (general derivative context). No independent priority assertion.
