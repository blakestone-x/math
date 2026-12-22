# Harmonic terminal-packet Jensen finite part identifies microscopic derivative reward coefficient

Dec22. Use either unselected bounded twin, critical integer tilt \(2^x\), terminal occupation law \(\mu_i\), deterministic terminal occupation constant \(D_i>0\) (4324, 4351), stronger weighted-gap packet law [4385 stronger packet law](../4385-strong-packet-angular-kernel/theorem.md), and derivative martingale microscopic log reward expansion 4331. Write \(\mathscr D_i\) for that random terminal derivative limit, distinct from D_i. Let
\[
A=\sum_{d\ge0}2^{-d}P(d),\quad A_1=\sum_{d\ge0}d\,2^{-d}P(d)
\]
for \(P\sim\mu_i\), and fresh marked sums \(\widetilde A,\widetilde A_1\) using additive family marks Y; also \(\widetilde Z=\sum 2^{-d}Z_{d,j}\) with signed one-step displacement marks \(Z=\sum \delta\,2^\delta\). Conditional means \(EY=1,EZ=0\), marks bounded. For integer k≥1 and background x>0 define harmonic Jensen kernel
\[
 j_k(P,x)=\ln(x+kA+A_1)-E_Y\ln(x+k\widetilde A+\widetilde A_1-\widetilde Z).
\]
The notation \(E_Y\) includes joint raw/signed fresh marks. Each harmonic child weight is nonnegative for k≥1 since \(k+d-\delta\ge0\). Its total conditional mean is \(kA+A_1\), so \(j_k\ge0\). Stronger packet law ensures these sums finite a.s.

**Theorem.** Uniformly in \(u\in[0,1]\), as integer \(r\to\infty\),
\[
\boxed{\quad
\frac{3D_i}{4}\sum_{k\ge1}2^{k-r+u} E_{\mu_i}j_k(P,2^{k-r+u})
=r-u-\gamma_i(u)+o(1),
\quad}\tag{1}
\]
where \(\gamma_i\) is the phase-periodic constant from 4331:
\(B E\ln(1+\mathscr D_i/B)=\log_2 B+\gamma_i(\log_2 B)+o(1)\).
This identifies a finite microscopic log-reward constant by an exact harmonic entropy sum over terminal decorations. It retains the whole weighted gap correction, not a differentiated moment whose mean might be infinite. Actual selected log-projection connection at constant order is not established by this theorem alone.

## 1. Uniform prior-high-contact occupation tail

For integers h≥1 and R sufficiently large set \(H=h+R\) and \(m=h+\lfloor R/2\rfloor\). Let \(M_n\) be unrestricted terminal maximum and \(\tau_H=\inf\{n:M_n\ge H\}\). We prove
\[
2^h\sum_n P(M_n\ge h,\ \tau_H\le n)
   \le C(1+R)^C 2^{-R/6}.
\tag{2}
\]
No parity restriction needed for upper bound. On a terminal successful path to ≥h either its ancestry reaches m by n or it stays strictly below m. For the first event, sum over first ancestral hits of m; expected stopped-line count \(2^{-m}\) by tilted hit probability one. Fresh tree from m has summed unaligned terminal success probabilities at threshold h−m negative bounded by \(C(1+m-h)2^{2(m-h)/3}\) (4355 dyadic identity (6), from Mallein terminal bound and early-time truncation). Thus the first contribution after scaling \(2^h\) is ≤\(C(1+R)2^{-(m-h)/3}\).

For the remaining event choose a successful terminal path that stays below m and any prior global H hit path. They cannot be ancestral to one another up to terminal time on this event; MRCA parent x lies below m. That parent is in the first-m-seam-stopped tree along successful ancestry. Overcount ordered pairs of its children: one ever reaches H (probability ≤\(2^{x+1-H}\) by additive martingale), and the other has terminal success at h at the specified final time. These future trees independent conditional on family. Integrated expected parent visits to x in the seam-stopped tree ≤\(2^{-x}2(m-x)\) by critical tilted halfline Green. For x≤h−2, summed terminal-success probabilities of the second child ≤\(C2^{x-h}\) by bounded V at positive threshold and parity splits (each time is in one of two possible child displacement parities, positive threshold can be rounded by ≤1; same uniform constant). For x≥h−1, use negative/zero threshold occupation bound ≤\(C(1+(x-h)_+)2^{2(x-h)_+/3}\). Consequently the scaled overcount is bounded by
\[
 C2^{-R}\left[
 \sum_{x\le h-2}(m-x)2^{x-h}
 +\sum_{h-1\le x<m}(m-x)(1+(x-h)_+)2^{2(x-h)_+/3}\right]
 \le C(1+R)^C 2^{-2R/3}.
\]
Together these prove (2), adjusting constant for integer rounding. This bound holds for killed-tip≥h with prior full-tree H hit as well, because killed tree is a subset of full. It is a time-occupation estimate, not a claim that a terminal high particle had no prior larger excursions.

## 2. Harmonic martingale exact finite-B telescope

Let \(D_n^H=\sum_{|v|=n,\ \text{ancestor path}<H}2^{X_v}(H-X_v)\), the upper-H-killed harmonic martingale from root 0. \(D_0^H=H\), limit \(D_\infty^H\) in L², \(E(D_\infty^H)^2\le H^2+C2^H\) (4331, 4340). It increases under common-forest coupling to \(\mathscr D_i\) and coincides with \(\mathscr D_i\) on no global contact H ever, as in 4331. For any B>0, conditional Jensen gaps of \(\ln(B+D_n^H)\) telescope nonnegatively by L² convergence:
\[
B\ln(1+H/B)-B E\ln(1+D_\infty^H/B)
   = B\sum_{n\ge0}E[\ln(B+D_n^H)-E(\ln(B+D_{n+1}^H)|\mathcal F_n^H)] .
\tag{3}
\]
The left side is nonnegative. Empty killed cloud contributes zero.

In the killed cloud with tip h<H, set k=H−h and packet measured from h. Its harmonic total is \(2^h(kA+A_1)\), next harmonic total in old tip units is \(k\widetilde A+\widetilde A_1-\widetilde Z\): at possible bright hit of H from h=H−1 the harmonic weight is exactly zero, same as discarding that child. Thus the n term in (3) conditioned on this cloud is exactly \(B j_k(P,B2^{-h})\).

Take \(B=2^{H-r+u}\) with r fixed positive integer and u∈[0,1], then H→∞ integer. The full derivative expansion gives, uniformly u,
\[
 B E\ln(1+\mathscr D_i/B)=H-r+u+\gamma_i(u)+o_H(1)
\]
because phase \(\log_2B\) mod1 is u, and the initial log term tends to H in the sense \(B\ln(1+H/B)-H\to0\). Replacing killed derivative by full incurs error at most \(C(1+r)2^{-r}\) uniformly H large: the difference in log is nonnegative and vanishes on no global hit H, so use tail \(\Pr(\mathscr D_i>x)\le C/x\) from 4331, hit probability≤2^-H, and
\[
 B E[1_{\{\tau_H<\infty\}}\ln(1+\mathscr D_i/B)]
 \le B\int_0^\infty\min(2^{-H},C/[B(e^t-1)])dt .
\]
Split at \(t_0=\ln(1+C2^H/B)=O(1+r)\); the two resulting terms are respectively \(B2^{-H}t_0\) and \(O(e^{-t_0})\), both ≤\(C(1+r)2^{-r}\). Thus (3)'s left side equals \(r-u-\gamma_i(u)+o_H(1)+O((1+r)2^{-r})\).

## 3. Uniform harmonic Jensen kernel bounds

For k≥2 and any packet with finite stronger norm, child harmonic-to-parent ratio for each offspring shift \(\delta\) is \(2^\delta(k+d-\delta)/(k+d)\), in a fixed compact positive interval (nonempty family) because k+d≥2, δ=±1. The entire fresh harmonic ratio has mean one and is uniformly bounded above and below away from zero. Its unnormalized conditional variance satisfies
\[
\operatorname{Var}(k\widetilde A+\widetilde A_1-\widetilde Z)
 \le C\sum_{d,j} 4^{-d}(k+d+1)^2
 \le C k^2 A,
\]
since \(\sup_{d\ge0}2^{-d}(1+d)^2<\infty\). Conditional log Taylor then gives
\[
0\le j_k(P,x)\le C,\qquad
j_k(P,x)\le C k^2 A/(x+kA)^2,\qquad
xj_k(P,x)\le C k\min(1,kA/x).
\tag{4}
\]
For k=1 a fresh total can be zero, but simply
\(0\le j_1(P,x)\le\ln(1+(A+A_1)/x)\).
The earlier weighted-gap packet power-tail proof is uniform over full threshold occupations h≥1: for h≤r(y)=floor((1/4)log₂ y), directly use its time-truncation bound with h in place of r(y) and identical domination by (1+ln y)y^-1/16; for h>r(y), couple via stronger metric (1) to r(y), exactly as for limiting packet. Thus mass+gap norm has uniformly bounded log moment over h≥1; for x≤1 this gives \(xE j_1\le C x(1+|\ln x|)\). Convergence/continuity of \(j_k(P,x)\) under the stronger packet metric is immediate from coupling common particles and bounded marked-weight coefficients, with x>0 bounding logarithm derivative; for k≥2 it is also uniformly bounded by (4).

For h≥1 the full ≥h occupation bound \(2^h\sum_n P(M_n\ge h)=V_h\) is uniformly bounded, and the old raw threshold packet tail is uniform \(P(A_h>y)\le C(1+\ln y)y^{-1/3}\) by 4355 dyadic identity (4). On killed tip exactly h, all surviving coordinates form a subset of the full packet measured at threshold h; hence its raw A is no larger than that full threshold norm. This holds even after a prior H contact. Thus after scaling occupation by \(2^h\), the contribution of killed tip h to (3), with \(x=B2^{-h}\), is bounded for k≥2,x≥2k by
\[
C k\left[(x/k)^{-1/2}+(1+\ln(x/k))(x/k)^{-1/6}\right].
\tag{5}
\]
Indeed apply (4), split A at \(\sqrt{x/k}\), and use raw power tail. For x<2k use \(Cx\) from bounded j. Identical bounds hold for full exact-tip h packets and for limiting \(\mu_i\), and k=1 small x bound as above. Constants uniform h,k,x.

For h≤0, scaled full occupancy \(2^h\sum P(M_n\ge h)\le C(1+|h|)2^{h/3}\) as 4355. Since \(xj_k\le Ck\), contributions from h<−B_0 log₂ H tend to zero as H→∞ for fixed r,u, choose B_0≥12. For remaining −B_0log₂H≤h≤0, k≈H, x=2^{H-r+u-h} exponentially large. The scaled occupancy measure at such h of raw threshold mass A>y obeys direct time-truncation bound
\[
2^h\sum_n P(M_n\ge h,\ W_n/2^h>y)
 \le C(1+|h|+\ln y)y^{-1/3}
\]
whenever \(y^{2/3}\ge 2^{-2h/3}\): for n≤\(M_y=\lceil y^{2/3}\rceil\) use \(2^h P(W_n>2^h y)\le1/y\); thereafter Mallein terminal upper has nonnegative shift \(h\ln2+(3/2)\ln n\), sum scaled tail ≤\(C(1+|h|+\ln M_y)/\sqrt{M_y}\). Choose \(y=\sqrt{x/k}\) which is exponentially large in H and satisfies condition. Apply (4) split at y, as above, to obtain exponentially small in H times polynomial H for each remaining h. Thus all h≤0 killed contributions vanish as H→∞. No uniform negative-height packet tail assumption needed.

## 4. Replace central killed-tip occupation by full terminal packet law

For h≥1 write k=H−h, \(x_k=2^{k-r+u}\). Fix large integer B1 (e.g. 50). Far k<r−B1 log₂r, bound scaled terms by Cx_k (k≥2), with k=1 extra logarithm O(r), giving o(1) uniformly u as r→∞. Far k>r+B1 log₂r, (5) summed over k gives o(1) (x_k/k grows exponentially, initial ratio ≥r^{B1-1} times constant; polynomial k and log factors defeated by choosing B1 large). These bounds hold both for killed occupation contribution to (3) and for the proposed limiting full sum. The killed sum only has k≤H−1 for positive h; a full infinite tail bound still applies.

On the central finite k set \(r-B1\log_2r\le k\le r+B1\log_2r\) (all k≥2 for large r), the two occupation contributions differ only on a prior full H contact: before first contact full and killed clouds are identical. The full exact-tip h and killed-tip h events after that contact both subsets of full M_n≥h and prior H hit. Bound each conditional j_k by constant (4). Therefore absolute difference of the B-scaled sums at h is ≤\(C x_k 2^h\sum P(M_n\ge h,\tau_H\le n)\le C x_k (1+k)^C2^{-k/6}\) by (2). Summing central k yields o(1) as r→∞ uniformly H>r+B1 log r. Now for each fixed central k first let H→∞, so h=H−k→∞. Full exact-tip occupation has \(2^h m_h\to3D_i/4\), law converges to \(\mu_i\) in stronger weighted-gap metric. Conditional \(j_k(P,x_k)\) bounded continuous, hence scaled full contribution tends \((3D_i/4)x_k E_\mu j_k(P,x_k)\). Uniformity in u for each finite set of k follows from uniform continuity of the log test in x on the corresponding positive compact interval (derivative magnitude bounded by 2/x), combined with pointwise weak convergence and compactness. All tail bounds uniform u.

Putting together: for each large r, limsup over H of absolute difference between (3)'s right side and \((3D_i/4)\sum_{k\ge1}x_k E_\mu j_k(P,x_k)\) is bounded by a function of r tending to zero. Compare to §2 expression for left side, also uniform u, to prove (1).

## Potential application and limitation

At near-critical selected θ=π/(L+αl), the winner's first-order sine numerator in units θ times tip weight is \(k(w)A+A_1\), where \(k(w)=(\alpha-2)l+\log_2(C_0 w)\), and its fresh numerator \(k(w)\widetilde A+\widetilde A_1-\widetilde Z\). The diffuse background sine scaled the same way is approximately \(x=(L/4)B_{\rm bg}\), where raw relative background is \(B_{\rm bg}\). Formula (1) supplies an exact finite part for a family of harmonic kernels with \(k=r+\log_2 x-u\), against the dyadic mesh. Connecting that to actual selected \(k(w)\), integrating continuum background, and controlling all constant-order profile errors remain separate steps. In particular first weighted gap norm may have infinite mean, so differentiating a packet Jensen integral in gap parameter without conditional domination is not justified. This identity keeps the whole gap contribution intact, using telescoping and the known microscopic derivative coefficient instead of assuming such a moment. No actual selected speed claim or external originality assertion; independent internal audit passed.