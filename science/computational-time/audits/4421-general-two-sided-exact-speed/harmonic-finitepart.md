# Sharp harmonic finite part with two-sided overshoot renewal (complete analytic proof)

Dec22. General bounded nonempty integer family, finite tilted centered support, p0>0 gcd1, β>1. Ladder foundations [foundations.md](foundations.md) give equilibrium upward overshoot O, c=EO, harmonic V(d)=d+c+O(e^{-c' d}) for d>0, zero d≤0, and actual derivative periodic reward γ. Terminal occupation U_h→D_*>0 geometrically, strong packet occupation μ with exact-tip mass A_D=(1−β^-1)D_* and normalized raw/gap tails. Here prove the new upper renewal correction cancels from actual harmonic finite part; no selected law assumed. All positive and negative overshoots bounded by fixed R. Independent cold proof audit passed.

## 1. Uniform prior-high occupation charge with overshoot

Let h≥1, high barrier H=h+R0, m=h+floor(R0/2); τ_H first unrestricted path contact ≥H. We prove
 \[
 \beta^h\sum_n P(M_n≥h,\tau_H≤n)\le C(1+R0)^C \beta^{-R0/6}.
 \tag{1}
 \]
On terminal success, either some successful path crossed seam m by n or there exists a successful path wholly below m. First event charge first-m crossing at location m+j, 0≤j≤R_+−1. Expected weighted count total1 under tilted recurrent stopping, so expected (unweighted) counts ≤β^-m. Fresh summed terminal successes at threshold h−m−j≤0 ≤C(1+R0)β^{2(m+j-h)/3} by negative-height terminal occupancy bound. Thus scaled charge ≤C(1+R0)β^{-R0/6}.

Otherwise choose successful terminal path below m and prior high-hit path to ≥H. They cannot be ancestor of one another through terminal n (successful path below m), MRCA x<m in first-seam-stopped tree. Expected integrated parent visits ≤C(m−x+1)β^-x by upper killed Green. Ordered child pairs bounded M². One subtree ever reaches H with prob≤Cβ^{x-H} by raw upper martingale; other subtree terminal success at h, summed over delays ≤Cβ^{x-h} for x≤h−R (positive threshold V bounded), or C(1+(x−h)_+)β^{2(x−h)_+/3} for x>h−R (negative threshold bound, fixed shift constants). Conditional independence of descendant subtrees and summed times give scaled total
 \[
 C\beta^{-R0}\Big[\sum_{x≤h-R}(m-x+1)\beta^{x-h}
 +\sum_{h-R<x<m}(m-x+1)(1+(x-h)_+)\beta^{2(x-h)_+/3}\Big]
 \le C(1+R0)^C\beta^{-2R0/3}.
 \]
Thus (1). Killed-tip event after prior full high hit is also included since killed subset full. No exact high hit required.

## 2. Killed harmonic log telescope (true renewal weight)

For integer upper barrier H, killed harmonic martingale \(D_n^H=\sum_{\rm path<H}\beta^X V(H-X)\) mean V(H), L² limit. For packet P at tip h<H, depths g≥0, k=H−h, define
 \[
 B_k(P)=\sum_g\beta^{-g}V(k+g)P(g),\quad
 \widetilde B_k(P)=\sum_{g,i,child}\beta^{-g+\delta}V(k+g-\delta).
 \]
Renewal V=0 on nonpositive, so even overshooting upper children carry zero exactly. Conditional \(E\widetilde B_k=B_k\). Define \(J_k^V(P,x)=\ln(x+B_k)-E\ln(x+\widetilde B_k)\ge0\).
General entropy telescope, summing nonnegative conditional Jensen differences and using killed L² limit:
 \[
 B\ln(1+V(H)/B)-B E\ln(1+D_\infty^H/B)
 = B\sum_n E[\ln(B+D_n^H)-E(\ln(B+D_{n+1}^H)|\mathcal F_n)].
 \tag{2}
 \]
For nonempty killed tip h, summand conditional equals \(B J_k^V(P,B\beta^{-h})\); empty contributes0.

Choose \(B=\beta^{H-r+u}\) with r positive integer fixed (then r→∞), u∈[0,1]. \(B\ln(1+V(H)/B)=H+c+o_H(1)\) uniformly u. Full derivative reward \(B E\ln(1+\mathscr D/B)=H-r+u+\gamma(u)+o_H(1)\) by generic phase lemma. Difference killed/full nonnegative and zero on no contact H (monotone V and harmonic equality above full max), contact probability≤β^-H, derivative tail≤C/x. Therefore
 \[
 B E[1_{\tau_H<∞}\ln(1+\mathscr D/B)]
 \le B\int_0^\infty\min(\beta^{-H},C/[B(e^t-1)])dt
 \le C(1+r)\beta^{-r},
 \]
split t at ln(1+Cβ^H/B). Thus (2) left side is \(r+c-u-\gamma(u)+O((1+r)\beta^{-r})+o_H(1)\).

## 3. Harmonic kernel dominance and central affine replacement

For k≥R_++2, each child harmonic-to-parent multiplier \(\beta^\delta V(k+g-\delta)/V(k+g)\) in a fixed positive compact interval since V(d)=d+O(1), V(d)≥d, bounded δ. Entire fresh ratio likewise compact. Conditional parent variance
 \(\operatorname{Var}(\widetilde B_k)\le C\sum_g\beta^{-2g}(k+g+R)^2P(g)\le Ck²A\).
Thus \(0≤J_k^V≤C,\ J_k^V≤C k² A/(x+kA)^2,\ x J_k^V≤Ck\min(1,kA/x)\).
For 1≤k≤R_++1 use merely \(J_k^V≤\ln(1+C(kA+A_1)/x)\). Uniform threshold occupation log norms from capped time truncation and strong d1 coupling as established in general packet proof, including exact tip conditioning. On killed tip h>0, its packet subset full threshold packet measured at h, even after upper contacts. Uniform scaled occupation raw-tail bound C(1+ln y)y^-1/3 and bounded occupation mass give for x≥2k
 \[
 x E_{\rm scaled\,occ} J_k^V
 \le Ck[(x/k)^{-1/2}+(1+\ln(x/k))(x/k)^{-1/6}]
 \tag{3}
 \]
by split A≤√(x/k), larger raw tail. For x<2k use Cx; finitely many small k use Cx(1+|ln x|). Same bounds for limiting exact-tip μ and affine harmonic kernels \(j_{k+c}\).

Negative h≤0: scaled occurrence \(\beta^h\sum_n P(M_n≥h)≤C(1+|h|)\beta^{h/3}\). Far \(h<-B_0\log_\beta H\) contributes o_H(1) by xJ≤Ck ≤C(H-h) and geometric h decay. Remaining h≤0 give k≈H and x=Bβ^-h exponentially large; direct time truncation at y^{2/3} and Mallein later yields scaled raw-tail >y bound C(1+|h|+\ln y)y^-1/3 for y≥β^-h (ensures later shifted deviation nonnegative). Choose y=√(x/k), exponentially large, condition holds; split as (3) giving negligible exponential contribution. Thus negative/zero tips vanish H→∞.

Positive h write k=H−h, \(x_k=\beta^{k-r+u}\). Near/far central cut k∈[r−B_1 log_β r,r+B_1 log_β r] for large fixed B1. Smaller k contributes o_r(1) by Cx_k and fixed small k log term r×β^-r; larger by (3) summably with x/k initially ≥r^{B1−1}. Uniform H,u. Central killed vs full exact-tip occupation differs only after full prior contact H: each scaled error ≤C x_k (1+k)^C β^-k/6 by (1) and bounded j. Sum central o_r(1). For each fixed r,k central, H→∞, normalized full exact-tip occupancy coefficient \(A_D=(1-\beta^{-1})D_*\), packet μ strong limit; bounded continuous kernels j by log denominator≥x and linear harmonic V(k+g) in weighted-gap metric. Uniform u via Lipschitz log derivative ≤2/x on compact positive x windows.

Now central k≫R_+, \(V(k+g)=k+g+c+O(e^{-c'(k+g)})\). Old/fresh affine replacement with k+c changes each total by ≤C e^{-c'k} A (bounded δ shifts); both denominator totals ≥c k A, so \(|J_k^V-j_{k+c}|\le C e^{-c'k}/k\) uniformly packet and x. Central polynomial x_k times this sum negligible. The few small k outside central may have k+c<2 but are already negligible; if c≥0 (overshoot mean), k+c≥1; affine harmonic fresh weights may be negative at such k when δ large, so define mesh sum **only k≥k_{\rm safe}=R_++2** (or omit any fixed sufficiently large initial range). Those omitted true harmonic terms vanish by crude log bound. All central limits unaffected.

Hence comparing (2) proves the finite part
 \[
 A_D \sum_{k≥k_{\rm safe}}\beta^{k-r+u} E_\mu j_{k+c}(P,\beta^{k-r+u})
   =r+c-u-\gamma(u)+o(1)
 \tag{4}
 \]
uniform u∈[0,1], where affine harmonic \(j_\ell(P,x)=\ln(x+\ell A+A1)-E\ln(x+\ell t+t1-Z)\). Here A1 weighted gaps, t fresh raw, t1 fresh first gap, Z signed displacement mark; Ey=1,EZ=0 conditional, |Z|≤R t. k_safe avoids any invalid small affine depth. No σ² factor in this unselected telescope.

## 4. Phase-average continuum and renewal cancellation

Additive entropy sum on span-one mesh (separate theorem) gives \(A_D\sum_k\beta^{u-k}Ej(P,\beta^{u-k})=1,\ EH=\ln\beta/A_D\), with j(P,x)=ln(x+A)−E ln(x+t). Thus averaged finite measure \(Ej(P,x)dx\) phase logβx mod1 Haar. Integration by parts against smooth periodic g gives phase neutrality also for \(-x E j'(P,x)dx\), since ∫−xj'=∫j=H and derivative term integral zero under Haar. Nonnegative because reciprocal convexity.

For s→∞, k_ref(P)=s+log_β(C0 A), fixed C0>0. Set r=floor(s−log_βs), ξ=s−r−log_βs. Average (4):
 \[
 (A_D/\ln\beta)\int_{\beta^{k_{\rm safe}-r}}^\infty E j_{k_h(x)+c}(P,x)\,dx
 =r+c-\tfrac12-\bar\gamma+o(1),\quad k_h(x)=r+\lfloor\log_\beta x\rfloor .
 \tag{5}
 \]
For real k≫R_+, derivative in k bounded \(|∂_k j_k|\le C k A/(x+kA)^2\) by covariance and bounded conditional variances Var(t)≤CA, Var(kt+t1−Z)≤Ck²A; no EA1. In x=sv and k/s→1, \(s∂_k j_k(P,sv)\to-v j'(P,v)\) uniformly along such parameter paths for fixed packet v. Parameter difference exactly
 \[
 k_{\rm ref}-(k_h(sv)+c)=\xi+\log_\beta(C0 A/v)+\{\log_\beta s+\log_\beta v\}-c.
 \]
On A≤β^{s/8}, v∈[β^{-s/4},β^{s/4}], both k in [s/2,2s] eventually; integrated derivative times bounded log-factor \(C A/(A+v)^2(1+|\ln A|+|\ln v|)\), jointly integrable by substitute v=A y and E ln A finite. For huge A tail conditional integrated reference/harmonic ≤C(s+ln A), as split x≤A(s+ln A+C') using j≤C/A and above using Ck²A/x²; power/log packet tails remove. Very small v contribution negligible by bounded kernels (mesh starts at safe finite k; omitted initial intervals exponentially small). Very large v with A≤β^{s/8} removed by same geometric/log tail. Thus dominated convergence compares:
 \[
 \int E j_{k_{\rm ref}}-\int E j_{k_h+c}
  =(\xi+\log_\beta C0+\tfrac12-c) EH+K_{\log}+o(1),
 \quad K_{\log}=\int E[\log_\beta(A/v)(-v j'(P,v))]\,dv .
 \]
Sawtooth phase mean1/2 by derivative-weighted Haar. Conditional let v=A y, z=t/A, Ez=1:
 \(-v j'=1/(1+y)-E[z/(z+y)]\).
Integrate ln y times this difference; .5 ln² cutoff and constants cancel by Ez=1, leaving \(\tfrac12 E z(\ln z)^2\), hence \(K_{\log}=-\mathcal H/(2\ln\beta)\), \(\mathcal H=E[t(\ln(t/A))²]\). Justification: ratio z bounded positive, conditional centered derivative ≤C Var(z)/(1+y)^2, multiplied by A≤ via Var gives integrable log bound. No EA assumption.

Now (5) contributes \((r+c-1/2-\barγ)EH\), and replacement contributes \((\xi+\logβ C0+1/2-c)EH\). **Renewal constant c cancels exactly**; multiply by 4c_* with c_*=(1−β^-1)D_*K/(2lnβ), c_*EH=K/2:
 \[
 4c_*\int_0^\infty E j_{s+\log_\beta(C0 A)}(P,x)\,dx
 =2K[s-\log_\beta s-\bar\gamma+\log_\beta C0]
     -2c_*\mathcal H/\ln\beta+o(1).
 \]
This is identical formula to upward skipfree with actual own γ and C0, **no** additional upper-renewal correction. Candidate sine ideal harmonic depth contains no c because exact projection uses linear distance, so replacement above is essential. Do not simply use V weight as actual sine leading coefficient without compensating.

Motion reference unchanged: δ0=4s/L, (4c_*/lnβ)∫E[t ln((B+t)/(B+A))/(B+δ0 t)]dB =2K[l−logβl−logβ(4(α−2))]−2c_*ℋ/lnβ+o(1) as prior conditional integral, using bounded raw mark ratio and Var(t)≤CA. Therefore only overshoot renewal contribution to predicted actual fine speed remains local trimmed centroid (through C_*,g_*) plus skew term. Actual M/D transfer requires real stationary rare kernel with overshoot and weighted complement proof; not inferred from this analytic note alone.
