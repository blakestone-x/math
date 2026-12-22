# General bounded centered span-one two-sided overshoot foundations

Dec22. New research frontier, not yet an actual selected speed theorem. Let \(p_j=E\sum_{\mathrm{family}:\delta=j}\beta^\delta\) be finite-support tilted probabilities, centered, nondegenerate, \(p_0>0\), gcd of nonzero support=1, β>1 fixed. Arbitrary bounded nonempty iid family law underlying p. Positive and negative jumps both bounded, need not skip-free in either direction. Let Q act on positions with increment δ∼p, P its reverse. σ²=E_pδ², μ3=E_pδ³, κ0=π²/2. Define b0=1−β^-1.

## 1. Exact finite-support ladder overshoot harmonic and constants

Strict ascending ladder height J of Q started at zero is positive integer at most maximal positive jump R_+. The walk is recurrent (centered finite variance, irreducible), hits arbitrarily high levels a.s.; successive strict ascending heights iid by strong Markov. J=1 has positive probability: using gcd support1 choose integer coefficients representing net1; add a sufficiently large positive zero combination to make all coefficients nonnegative (for each positive k and negative −m, balanced cycle m copies k and k copies −m; sum cycles to cover each nonzero supported step). Arrange all negatives first then positives. Before final net1, running sum is integer≤0 until first positive; monotone positive tail means first positive exactly1 at end. Such finite path has positive probability. Same proof for descending ladder of Q / ascending of P.

At integer threshold d≥1, overshoot \(O_d=S_{\tau_{\ge d}}-d\in[0,R_+-1]\) is renewal overshoot for ladder heights J. As d increases one, residual chain decrements from j≥1 to j−1, from0 draws J−1. On reachable states 0..R_lad−1 (R_lad=max supported J), finite irreducible (max jump from0, downward chain), self-loop at0 since P(J=1)>0. Thus exponential convergence uniformly to unique stationary distribution
 \[
 \pi(j)=\frac{P(J>j)}{EJ},\qquad j\ge0
 \]
(check balance π(j)=π(j+1)+π(0)P(J=j+1), normalization). Let \(O\sim\pi,\ c=EO,\ C=E\beta^{-O}\in(0,1]\). Then \(EO_d=c+O(e^{-c'd})\), \(E\beta^{-O_d}=C+O(e^{-c'd})\).

For upper-kill Q at H, distance d=H−x. Exact killed harmonic
 \[
 V(d)=d+E O_d\quad(d>0),\qquad V(d)=0\ (d≤0).
 \]
To check, distance process increments −δ centered; condition first step. If first step lands ≤0, overshoot is −new distance; otherwise future overshoot expectation. E new distance=d. Combining gives killed harmonic expectation V(d). Also \(V(d)=EJ\,E K(d)\) by Wald at ladder renewal index K(d)=first sum≥d, bounded by d since J≥1. Hence V increasing, positive, \(V(d)=d+c+O(e^{-c'd})\). For P killed below0, same V(d) in distance coordinate, and overshoot payoff \(b(d)=E_d β^{X_{\tau_{\le0}}}=E\beta^{-O_d}\), \(b(d)=β^d\) for d≤0, harmonic above0, tends C exponentially. This identification uses reverse count walk P. The dual harmonic for upper-killed P instead corresponds to *descending* ladder heights of Q; denote \(V_{\mathrm{dual}}\), also slope1 with bounded exp correction, generally different constant.

## 2. Full deterministic clipped-wave admissibility, without phase assumption

Weighted upper-count tail \(u(x)=\beta^x H(x)\), H nonincreasing [0,1]. Clipped update \(u\mapsto\min(\beta^x,Pu)\) where \(P f(x)=E_p f(x-\delta)\). Law invariant, \(E\sum_x\ell(x)<∞\), \(\ell=(Pu-\beta^x)_+\). Explain fixedness and classify all proper waves.

Define centered ramp kernel \(J_0(z)=E_p(z-\delta)_+-(z)_+\ge0\), finite support, \(J_0(0)=E_p(-\delta)_+>0\). Since \(\Delta(x)_+=1_{x=0}\), \(\Delta J_0=(P-I)1_0\). Hence as convolution operators \(P-I=\Delta\mathcal R\), where \(\mathcal R u=J_0*u\) (finite convolution, nonnegative coefficients). On stationary mean m=Eu, \(\Delta(\mathcal Rm)=E\ell\ge0\) summable; left exponential bound m≤β^x and finite convolution give left slope zero, hence \(\mathcal Rm=O(1+x_+)\). As J_0(0)>0 and m≥0, m itself has same linear bound. This generalizes skipfree positive-renewal linear mean without any assumption on symmetry.

Set \(d(x)=E|u_{t+1}(x)-u_t(x)|\). Nonexpansive clipping d≤Pd, d→0 left. Iterate exact loss equation over n=x positive integer: expected loss difference from free convolution at x ≤n sup_{y≥x/2}Eℓ(y)+C n e^{-c x}=o(x) by bounded centered Chernoff. Adjacent-time free distributions TV O(n^-1/2): for every nonzero supported step j of P, split off positive mixture of Bernoulli(0,j) (because p0>0), condition binomial number of such steps, get translation-by-j TV bound O(n^-1/2); average over possible last increment j. No unit step required. Weighted mean m on reachable interval O(x) ⇒ free-convolution difference o(x); hence d=o(x). Stop subharmonic d on exiting (−A,B) with bounded overshoots; right-exit probability O((x+A+R)/(B+A)), take B→∞ then A→∞, d≡0. Thus invariant law supported on fixed tails.

Fixed nonzero H: left limit solves H_left=min(1,mbar H_left), mbar=E_pβ^-δ>1, hence H_left=1 and clipping saturates sufficiently negative sites. Right limit0 by mean linear and monotone H. Translate last saturation to0. Above0 harmonic Pu=u; below0 u=β^x. Polynomial growth a.s. by mean linear/Borel-Cantelli. Finite-order recurrence characteristic \(E_p z^{-\delta}=1\) has only root z=1 on unit circle (gcd support1, centered gives multiplicity exactly2). Polynomial growth excludes all roots |z|>1, so on right u(x)=A+B x+exponentially decaying polynomial-modes, B≥0. Optional centered walk exit below0 or to high m, using upper continuation asymptote, bounded overshoot, harmonic V for lower kill, yields exact
 \[
 u_B(x)=b(x)+B V(x)\ (x>0),\quad u_B(x)=β^x\ (x≤0),
 \tag{W}
 \]
where b,V from §1 for reversed P. In detail, exit lower contributes expectation b(x) as upper wall→∞ by recurrence; upper hit probability times high height tends V(x) by harmonic optional sampling since V(y)=y+c+o1, while u(y)=By+A+o1. Therefore u_B unique harmonic extension with slope B and specified boundary. As x→∞, its intercept A=C+B c.

**Admissibility exactly one slope tile.** For any B≥0 consider (W). Put \(d_B(x)=\beta u_B(x)-u_B(x+1)\). On x≥1 it is P-harmonic (both x,x+1 positive); boundary d_B=0 on x≤−1 and d_B(0)=β−u_B(1). Its slope asymptotically (\beta−1)B. The same harmonic representation (bounded boundary, optional upper exit) yields
 \[
 d_B(x)=d_B(0)\Prob_x(P\text{ first exit }≤0\text{ lands exactly }0)
       +(\beta-1) B V(x)\quad(x≥1).
 \]
Thus H nonincreasing iff d_B(0)≥0, and strictly decreases at every x≥1 for B>0. Define \(B_{\max}=(\beta-b(1))/V(1)>0\), s.t. d_Bmax(0)=0. Then d_Bmax=(β−1)Bmax V on all integers (V=0 below0). Let \(L_B(x)=Pu_B-u_B\) (zero x≥1). Apply P−I to d_Bmax:
 \[
 \beta L_{B_{\max}}(x)-L_{B_{\max}}(x+1)
   =(\beta-1)B_{\max}(PV-V)(x)\ge0,\quad x≤0,
 \]
since V=0 below and ≥0. Backward induction from L_Bmax(1)=0 proves clipping inequality for every x≤0. Thus Bmax wave is fixed but saturation extends to x=1 (and no farther by strict adjacent decreases x≥1).
Translate that wave left by one and scale weight: v(x)=β^-1 u_Bmax(x+1). Then v=β^x below0 including x=0, harmonic above, slope Bmax/β, so uniqueness of extension implies v=u_Bmin with Bmin=Bmax/β. Clipping follows from translated fixedness, \(L_{B_{\min}}(0)=β^{-1}L_{B_{\max}}(1)=0\). Intercepts compare:
 \(C+B_{\max}c=\beta[C+B_{\min}c-B_{\min}]\) ⇒ \(B_{\min}= (1-\beta^{-1})C=b_0 C\).
For B<Bmin clipping fails at0 because L_B(0) strictly increases in B (P has positive step, so PV(0)>0). For B>Bmax H1>1. For intermediate B clipping inequalities below0 monotone in B (V≥0 above), H monotone by d_B representation, proper H1<1 until Bmax. Thus **exact admissible proper waves for every centered finite-range span-one law** are
 \[
 H(m+j)=\beta^{-j}(b(j)+B V(j)),\ j>0,\qquad H=1\text{ below/min},
 \quad B\in[b_0 C,\beta b_0C).
 \]
No actual macro nonescape or Haar assumption is needed for classification. Existence and endpoint translation proved directly.

## 3. General centroid from signed curvature

For proper min-zero wave, \(u(x)=β^x\) below, \(C+B(x+c)+O(e^{-c'x}(1+B))\) above. Signed curvature ν=Δu absolutely summable with all polynomial moments, \(\sum\nu=B\), \(\sum y\nu(y)=-(C+B c)\) by ramp representation. Loss ℓ=ν*J_0, no positivity of ν assumed. For centered increments, \(\sum J_0=\sigma²/2,\ \sum zJ_0=\mu_3/6\): add δ1_{z>0} inside expectation; +k contributes k−z at z=1,..,k−1, −k contributes k−r at z=−r,r=0,..,k−1; sums as earlier. Then \(\sum\ell=B\sigma²/2,\ \sum x\ell=-(C+B c)\sigma²/2+B\mu_3/6\). Exact raw discarded point total and centroid:
 \[
 T_{\rm raw}=b_0 B\sigma²/2,\quad M_{\rm raw}/T_{\rm raw}
 =-C/B-c+\frac1{\beta-1}+\frac{\mu_3}{3\sigma²}.
 \]
If actual macro point slope \(\kappa_0\xi=b_0 \beta^m B\) matched as in earlier lower-entrance method (V_P(x)~x+c), then \(C_*=\kappa_0/(b_0² C)\), \(m=\lfloor\log_\beta(C_*\xi)\rfloor,\ f=\{\dots\},\ B=b_0 C\,\beta^f\). Centroid relative h=c_frame+m+f becomes
 \(g(f)=1/(\beta-1)-c-\beta\beta^{-f}/(\beta-1)-f+\mu_3/(3\sigma²)\).
Haar phase average proposed \(g_*=1/(\beta-1)-1/2-1/\ln\beta-c+\mu_3/(3\sigma²)\), scaled trim K/2, K=κ0σ². These latter are conditional on actual local matching; deterministic centroid exact unconditionally.

Overshoot contribution to proposed effective-width constant \(\bar\gamma-\log_\beta(4C_*)-g_*\) relative to zero-overshoot universal terms (keeping own γ and skew μ3) is
 \[
 c+\log_\beta C= EO+\log_\beta E\beta^{-O}\ge0,
 \]
strict when O nonconstant, Jensen gap. Upward skip-free yields O=0; symmetric ±1/±2 formula recovers previous r expressions.

## 4. General derivative and terminal recurrence core

Exact killed harmonic from §1: \(D_n^H=\sum_{\rm paths<H}\beta^X V(H-X)\), mean V(H). Parent variance ≤C β^{2x}(1+H−x)^2, integrated upper-killed tilted Green≤C(H−x+1) (force one positive outward step, optional gambler lower before return, bounded overshoot; if near wall step overshoots immediate). Uniform L²≤C(H²+β^H). Global upper contact ≤β^-H via raw additive supermartingale even with overshoot, global max finite; killed raw survival mean→0 by recurrence. Beyond global max, \(V(H-X)=(H-X)+O(1)\), so full derivative limit exists equal to killed monotone limit (V increasing), positive via branching nonempty supercritical fixed-point argument, tail C/x. Laplace p(s)/s−log_\beta(1/s)=O(1) via H≈logβ1/s, killed mean H+O(1), second moment and contact. 

For s=β^-n-u, bounded family product recurrence gives \((P-I)r_n=e_n\) for log-subtracted remainder, e_n=O(n²β^-n), with P reverse tilted as above. Use \(P-I=\Delta\mathcal R\) and positive kernel J_0. Its Fourier/Laurent symbol satisfies
 \( (z+z^{-1}-2)\widehat{\mathcal R}(z)=\sum_j p_j z^{-j}-1\).
On |z|=1 no zeros of R (since gcd support1, only root of P-I on unit circle z=1 double; limit R(1)=σ²/2). Hence inverse convolution kernel decays exponentially on both sides (Laurent analytic \(1/\widehat{\mathcal R}\) on annulus containing unit circle; Cauchy estimates). Extend bounded r_n for n below n0 arbitrarily, \(\tilde r=\mathcal Rr\) globally; right Δ\tilde r=e_n, bounded ⇒ \tilde r tends constant uniformly phase with geometric forcing error. Recover r via inverse kernel; convergence uniform exponentially with possible polynomial factor. Period-one seam correct, derivative log reward as previous with at least o(s) remainder, indeed O(s^{1+ε} polylog) fixed model. Same general terminal U_h sublinear via Mallein late and Hoeffding early, recurrence \((P-I)U_h=E_h=O(hβ^{-h})\) for h>max positive jump. \(\mathcal R U_h\) sublinear, second difference tiny nonnegative, slope→0 and constant limit; inverse kernel recovers U_h→D_* exponentially, D_*>0 by Mallein lower. No symmetry needed.

## 5. General upper flux and overshoot packet gate

KMT killed bulk-target LLT and all-time opposite heat bounds are general bounded aperiodic laws; only required p0>0 and gcd support1 for Fourier local CLT (uniform small character away0). For actual upper exit density from bulk x to last point H−d, transpose to reversed P from fixed gap d. Its upper killed harmonic \(V_{\rm dual}\) (distance increments Q, descending Q ladder), slope1; gambler escape to m via optional V_{\rm dual} gives prob \(V_{\rm dual}(d)/(m+O1)\), late times negligible by quadratic exit expected O((d+1)m), then KMT point lemma. Thus quantitative endpoint coefficient V_dual(d), error O(L^-c polylog) relative L^-2 for fixed d, bulk l^-B margins. Overshoot j≥0 last step from H−d by δ=d+j has limiting flux factor \(\sum_{d≥1}p_{d+j}V_{\rm dual}(d)\) times BM inward derivative. Sum over j equals σ²/2:
 set v=V_dual on d>0,0 below; affine asymptote slope1, signed curvature ν sums1, \(Qv-v=ν*J_{\rm reverse}\) same ramp kernel sum σ²/2. Since killed harmonic on d>0, total support loss at d≤0,
 \[
 \sum_{d≤0}(Qv)(d)=\sum_{j>0}p_j\sum_{a=1}^j v(a)=\sum_{a≥1}v(a)P_p(\delta≥a)=\sigma²/2.
 \]
Hence aggregate exit flux universal, individual overshoot coefficients positive/nonnegative. This avoids exact Kemperman identity in full two-sided setting.

Seam threshold occupation coupling as in symmetric ±2 frontier now overshoot j bounded 0..R_+−1, tilted seam weighted counts total1 and overshoot law exponential convergence (same ascending ladders of Q §1). For h>r large, seam u=h−r, normalized mark measure mixture \(\pi_u(j)U_{r-j} P_{r-j}\), excess mass ≥0 and exponentially small in r; couple full success and marks by normalized counts. MRCA omitted sibling strong metric bound C(1+r)^qβ^-qr via upper killed harmonic V≥d and fractional gap tails. Compare h,h' using r=floor(min(h,h')/2), overshoot mixing exp-small, mixtures of P_{r-j} common, hence P_h Cauchy strong with geometric rate. Exact-tip occupation factor still \(A_D=(1-\beta^{-1})D_*\), because integer thresholds shift exactly1 independent first seam overshoot. Tip overshoot J geometric β^-k in limiting occupation and recentered packet independent. Adaptive rare transfer uses aggregate flux σ²/2 after V_{r-j},P_{r-j} close to common D_*,P; actual narrow/wide label and bounded overshoot MRCA same. Need standalone actual proof audit for general laws.

Harmonic log finite part: killed initial harmonic V(H)=H+c+o1. Tip depth k at barrier H, weights \(V(k+g)\), fresh \(V(k+g-\delta)\) with zeros on d≤0 even overshoot. For k≫R_+, positive ratios compact, harmonic exact mean, variance ≤C k²A; affine approximate \(k+g+c\) exp error normalized O(e^-c'k/k), so sum at central mesh k=r+O(log r) negligible. Small k far mesh controlled by crude log norm and geometric x, large k by harmonic variance. Therefore if strong packet entropy transfer as above, harmonic finite part has
 \(A_D\sum\beta^{k-r+u}Ej_{k+c}=r+c-u-\gamma(u)+o1\).
Continuum actual sine depth k_ref=s+logβ(C_*A) vs staircase shifted c yields correction −c EH, cancelling +c initial finite part. Reference D same with own γ and C_*, additive entropy c_* EH=K/2 from aggregate flux. This is independent of symmetry/skew.



The full actual speed result, with stationary and absolute-moment arguments beyond these deterministic foundations, is in [theorem.md](theorem.md). Sections 1–3 and the flux identity received a second independent cold audit.
