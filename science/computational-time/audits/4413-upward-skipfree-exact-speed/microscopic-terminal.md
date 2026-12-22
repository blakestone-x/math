# Upward skip-free microscopic arithmetic reward and terminal occupation finite parts

December 22, 2026. Fixed β>1. Bounded nonempty offspring families with integer displacements δ∈{−R,…,−1,0,1}, iid across parents/generations, arbitrary sibling dependence. Tilted probabilities \(p_\delta=E\sum_{\rm family:\delta}\beta^\delta\) satisfy \(\sum p_\delta=1,\sum\delta p_\delta=0,p_1,p_0>0\). Write σ², μ3 for tilted second and third moments. Physical positions (lnβ)X. This note proves microscopic arithmetic remainder and terminal occupation asymptotics, and checks harmonic/reference analytic transfer. Actual stationary selected speed not yet asserted.

## 1. Upper harmonic and derivative limit

Because positive jump ≤1, first upper barrier exit at integer H occurs exactly H. \(D_n^H=\sum_{\text{paths}<H}\beta^X(H-X)\) is nonnegative martingale mean H. Parent conditional variance in harmonic family sum ≤\(C\beta^{2x}(1+H-x)^2\) by finite bounded jumps and family. Upper tilted killed Green integrated visits to x=H−d≤C d uniformly starting below H: from x, one +1 with p1, then probability to hit H before returning≤x at least1/d by optional position, so geometric visit bound d/p1. Thus second moment of D_n^H≤H²+Cβ^H, uniformly n, by summed variance geometric. Fixed H limit L². These limits increase H. Full global upper contact probability≤β^-H from additive martingale; full additive tends0 via killed survival mean→0 (centered bounded nondegenerate recurrent tilt) and global max finite. Full derivative limit \(\mathscr D=\lim \sum(-X)\beta^X\) equals killed harmonic limit for H beyond global max, hence finite nonnegative. Positive probability from killed mean>0 and monotonicity. Branch identity (additive vanishes) implies zero probability p=E p^{\#family}; mean family E β^{-δ}>1 and nonempty give p=0. Tail ≤C/x by comparing killed second moment and hit probability at H=floor(log_β x).

For \(\phi(s)=Ee^{-s\mathscr D}\), \(p(s)=1-\phi(s)\), use H=floor(log_\beta(1/s)): \(p(s)/s=\log_\beta(1/s)+O(1)\). Indeed killed expectation H and \(1-e^{-z}=z+O(z²)\) give killed value Hs+O(s²(H²+Cβ^H)); full contact error O(β^-H)=O(s). Bounded family product recursion gives
 \[
 p(s)=\sum_\delta (p_\delta/\beta^\delta)p(\beta^\delta s)-e(s),
 \quad 0\le e(s)\le Cs²(1+\log_\beta(1/s))².
 \]
All pair deficits bounded by O(s log 1/s); no sibling independence assumed (conditional child descendant trees independent). Divide by s, use centered tilted moments. For s=β^{-n-u}, u∈[0,1], \(r_n(u)=p(s)/s-(n+u)\) bounded and continuous u, obeys
 \[
 \sum_\delta p_\delta r_{n-\delta}-r_n=e_n(u),\quad |e_n|\le C(n+1)²\beta^{-n}.
 \tag{1}
 \]
Write p_+=p_1, q_k=p_{-k}, \(w_i=\sum_{k\ge i}q_k/p_+\), i≥1 through maximal negative jump R' (≤R), sum1, w1>0. For differences \(d_n=r_n-r_{n-1}\), centered p_+=∑k q_k implies
 \[
 d_n=\sum_{i=1}^{R'} w_i d_{n+i}-e_n/p_+.
 \tag{2}
 \]
Let S_j be independent positive-step renewal with increments i under w, S0=0. Particular solution \(d_n^0=-p_+^{-1}\sum_{j\ge0}E e_{n+S_j}\) converges absolutely and uniformly u, bounded O((n+1)²β^-n) because S_j≥j (polynomial times geometric monotone for n large); verify by splitting j=0 and conditioning first step. Homogeneous sequence d−d^0 is bounded; finite forward recurrence characteristic \(\sum_i w_i z^i=1\) has only simple root1 on |z|≤1 by strict positive w1, all others modulus>1 (if R'=1 immediate). Standard finite recurrence solution polynomial-times-characteristic powers implies bounded homogeneous difference constant c(u). Since r_n bounded and ∑|d_n^0| finite, c=0. Hence d_n=O((n+1)²β^-n) uniformly u and r_n converges uniformly to continuous r(u), with periodic seam r(1)=r(0) by \(r_n(1)=r_{n+1}(0)\).
 \[
 1-\phi(s)=s\log_\beta(1/s)+s r(\log_\beta(1/s))+O(s²(1+\log_\beta(1/s))²).
 \]
Log reward integral \(\ln(1+x)=\int_0^\infty e^{-z}(1-e^{-zx})dz/z\) gives
 \[
 E\ln(1+s\mathscr D)=s\log_\beta(1/s)+s\gamma(\log_\beta(1/s))
       +O(s²(1+\log_\beta(1/s))²)
 \]
with \(\gamma(u)=\int_0^\infty e^{-z}[r(u-\log_\beta z)-\log_\beta z]dz\). Error via integrating s² z e^-z(1+log 1/s+|log z|)² on sz small, exponentially small remaining z by p(sz)≤1, valid uniformly phases. This is exact actual law microscopic coefficient (no symmetric recurrence or time change).

## 2. Terminal occupation limit using the same renewal recurrence

Set g_{r,n}=β^r P(M_n≥r) from one root, V_r=∑_{n≥0}g_{r,n}; g≤1 via additive martingale. For r≥1, Mallein terminal upper (arXiv:1605.08292 Lemma4.2 in physical boundary units) gives
 \(g_{r,n}\le C(1+r+\ln(n+1))/(n+1)^{3/2}\).
For early n≤r²/(ln r)^2, tilted many-to-one first moment shows g≤P(S_n≥r)≤e^{-c r²/(n+1)} (n=0 zero); bounded centered increments Hoeffding, hence sum o(1). Later sum O(ln r), so V_r=o(r). All fixed integer thresholds finite by terminal upper at sufficiently large n, including negative. For lower bounds V_r≥c>0 for large r, use Mallein terminal lower (Theorem4.1 in same preprint) for n in [c r²,C r²] and arbitrary span-one real shift: its bound at physical y=(lnβ)r+(3/2)ln n in diffusive range yields g≥c(r+1)/(n+1)^1.5; summing r² times gives constant. This is same assumption/gate checked for earlier bounded two/three-level laws, verify exact lower theorem hypotheses again for longer jumps.

Bounded family independent subtrees union expansion:
 \[
 g_{r,n}=\sum_\delta p_\delta g_{r-\delta,n-1}-e_{r,n},\quad
 0\le e_{r,n}\le C\beta^{-r}\sum_\delta p_\delta g_{r-\delta,n-1}.
 \]
The scaled pair product bound follows p_success≤\(C\beta^{-r}g\) after bounded δ shifts, one factor g≤1, bounded counts and finitely many support probabilities fixed positive. For r≥R+2 (indeed r≥2 sufficient since positive step≤1) initial time g_{r,0}=0 and time summation gives \(\sum p_\delta V_{r-\delta}-V_r=E_r\), \(E_r≤C r \beta^{-r}\) using V_r=o(r). Then differences V_r−V_{r-1} satisfy same (2) with forcing E_r. Particular solution ∼O(r β^-r), homogeneous difference polynomial bounded (V_r=o(r)), all roots but simple1 outside unit circle, so constant; sublinear V forces constant0. Therefore
 \[
 V_r=D_*+O(r\beta^{-r}),\quad 0<D_*<\infty .
 \]
Exact-tip time occupation \(m_h=\sum_n P(M_n=h)=\beta^{-h}(V_h-\beta^{-1}V_{h+1})\), giving coefficient \(A_D=(1-\beta^{-1})D_*\). For negative threshold h, early truncate n≈β^{-2h/3}, then Mallein tail, giving \(\sum_n P(M_n≥h)\le C(1+|h|)\beta^{-2h/3}\). All-time terminal probabilities at positive threshold summed ≤Cβ^-r. Same packet seam MRCA and exact-tip overshoot extraction as lazy three-level since upper seam hit exactly (no upward overshoot), Green O(d), bounded negative steps alter only constants. Strong weighted-gap coupling and time truncation require quantitative seam point kernel (proved separately in upward-skipfree-kernel-flux note), not time parity. The packet raw/gap power-tail mechanism uses killed harmonic H−x exact, untouched.

## 3. Harmonic finite-part and reference normalization (transfer)

For a tip-centered packet at gap g≥0, harmonic weight at upper barrier H with tip depth k=H−h is β^{-g}(k+g); fresh child harmonic weight \(\beta^{-g}\beta^\delta(k+g-\delta)\) exact, including δ=1 reaching H when k=1 gives zero. Negative jump bounded R increases harmonic weight only by bounded factor. For k≥2 ratios of fresh total to old harmonic total uniformly positive compact, conditional mean exact since EY=1,EZ=0 (Z=Σδβ^δ); variance of fresh harmonic sum ≤\(C k²A\) by \(\sum\beta^{-2g}(k+g+R)^2 P(g)\le C k² A\). Thus j_k Jensen kernel bounds and \(|∂_k j_k|\le CkA/(x+kA)^2\) same. Prior-high occupation tail: split first middle seam crossing (upper skipfree exact, mean β^-m), charge fresh negative-height terminal occupation as above; otherwise MRCA of terminal successful path and prior upper-hit path lies below middle seam, use independent sibling trees, bounded positive jump ≤1 and lower ≥−R, upper Green ≤C(m−x), same geometric sums. Gives normalized prior contact occupancy ≤C(1+k)^C β^-k/6. Killed harmonic log telescope finite B works as before with \(D_\infty^H\), microscopic log reward now from §1. Passage to exact tip occupation in central k=r+O(log r) yields
 \[
 (1-\beta^{-1})D_*\sum_{k\ge1}\beta^{k-r+u}E_\mu j_k(P,\beta^{k-r+u})
 =r-u-\gamma(u)+o(1)
 \]
after strong packet limiting law established. Negative tips and far k tails bounded by same uniform raw/gap occupation tails; no factor σ² or μ3 in this *unselected* identity. It uses upward seam/kill exactness crucially; arbitrary positive jumps with overshoot would require harmonic renewal function and new first moment terms.

Additive mass entropy telescope uses EY=1, positive lower multiplier bound β^-R, same phase mesh span1. Hence \((1-\beta^{-1})D_* E H(P)=\ln\beta\). Actual adaptive upper flux (proved kernel note (4)) integrates sine density to K/2 where \(K=\kappa_0\sigma²,\kappa_0=\pi²/2\), giving \(c_*=(1-\beta^{-1})K D_* /(2\ln\beta)\) and \(c_* EH(P)=K/2\). If strong adaptive law transferred, harmonic continuum and M reference evaluations identical (same reciprocal integrals, phase Haar, log moments, no derivative covariance identity), with k_ref=s+log_\beta(C_*A); no extra skew term from harmonic reference because harmonic H−x exact and derivative γ actual law. The skew contribution is expected solely from local clipped trim centroid \(\mu_3/(3\sigma²)\) (plus possible projection transfer corrections, checked separately). No need finite unconditional packet raw/gap mean.

## Gates
§1 derivative/log expansion rigorous and independent of selected process; §2 terminal D positive uses primary lower theorem with same broad assumptions, independent cold audit passed. §3 harmonic analytic transfer conditional only on strong packet convergence/occupation tails and phase neutrality, supplied by [the actual adaptive kernel](actual-adaptive-kernel.md). No full speed claim.

Primary check completed December 22, 2026: Mallein arXiv:1605.08292 PDF pp.1,8 Theorem 4.1 assumptions (1.1) supercritical, (1.2) physical boundary mean/mass and finite tilted variance, (1.3) weighted log² integrability, no nonlattice condition. All hold for fixed bounded nonempty skip-free family. For D_* lower choose n∈[A r²,2A r²] with A>(2 lnβ)^2+1, so physical y=(lnβ)r+(3/2)ln n∈[0,√n] for large r; then β^r P(M_n≥r)≥c r/n^{3/2}. Lemma 4.2 gives all y≥0 upper. Source https://arxiv.org/pdf/1605.08292 .
