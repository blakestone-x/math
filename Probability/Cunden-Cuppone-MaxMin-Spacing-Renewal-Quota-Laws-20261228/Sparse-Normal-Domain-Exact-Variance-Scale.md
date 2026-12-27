# All sparse renewal-spacing quotas in the normal domain of attraction: one Gaussian law with the exact truncated-variance scale

Independently internally audited mathematical theorem. Same Cunden–Cuppone–Gramegna–Vivo program, no additional named conjecture count. This closes the normal-domain endpoint, not just regularly varying tails with index 2, and removes the earlier finite (2+δ)-moment hypothesis. Parent 16268 B Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-GeneralRenewal-AllQuotaEdgeWindows-Exact-InverseRenewalGaussianGamma-MittagLeffler-StableSubordinator-Companion-20261228.md; strict stable 1<α<2 companion 16858 B Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-SparseFiniteMean-InfiniteVariance-AllThree-TruncationPhases-Gaussian-BoundedStableLevy-Exact-PhysicalCenter-Companion-20261228.md; index-one companion 23439 B Cunden-Cuppone-Gramegna-Vivo-MaxMinSpacing-Sparse-IndexOne-AllFiniteInfiniteMean-Complete-HardCriticalSoft-Exact-ClippedCauchyGaussian-TruncatedCenter-JointTotal-Companion-20261228.md. We explicitly reuse the index-one capped-cycle martingale method and the geometry-lane soft coupling via truncation of the actual gaps. No separate priority claim for those methods.

Source F. D. Cunden, N. Cuppone, G. Gramegna, P. Vivo, *Maximal Minimal Spacing for Random Points*, J Stat Phys 193 (2026), 118, DOI 10.1007/s10955-026-03680-5, arXiv:2606.04837v2 https://arxiv.org/html/2606.04837v2, Lemma 2.1 and Theorem 3.1 exact renewal reset identity, §7 explicitly requests sublinear M and critical scaling. Source asks no full normal-domain theorem explicitly; this is a direct sparse quota extension, not an independent named source result. Classical Feller normal-domain criterion, Blackwell and key renewal theorems, Potter bounds, martingale isometry and Lindeberg characteristic expansion are prior. Priority provisional; program prior screen and exact repository screen were done for preceding companion, and this packet makes no claim over standard renewal or normal-domain attraction theory.

## 1. Main statements

Let X_i iid strictly positive, atomless, nondegenerate with finite mean μ and in the centered normal domain of attraction. In particular every such finite-variance law is included, without any higher moment. Set
\[
 V(s)=\operatorname{Var}(\min(X,s)),\qquad a_N^2\sim N V(a_N).
\]
Here V is slowly varying at infinity, with limit σ²=Var(X)>0 (possibly infinite). A norm a_N→∞ of regular variation index 1/2 exists, and with this normalization (P_N−Nμ)/a_N⇒N(0,1), P_N=Σ X_i.

For M=M_N→∞ with M=o(N), let S*=S*_{N,M} denote the maximum, over partitions of all N successive gaps into M nonempty blocks, of their minimum physical length. Let
\[
 T(s)=\inf\{k\ge1:P_k\ge s\},\quad U(s)=E T(s),\quad U(s_N)=N/M,\quad
 b_N=\sqrt{N V(\min(s_N,a_N))}.
\]
Any deterministic solution s_N of the displayed equation is admissible. The full all-sparse theorem is
\[
 \boxed{\ \mu(MU(S^*)-N)/b_N\ \Rightarrow\ N(0,1).\ } \tag{A}
\]
No convergence of s_N/a_N is assumed. In the hard regime s_N/a_N→0 the correct variance is N V(s_N). In the critical regime s_N/a_N→κ∈(0,∞), or the soft regime s_N/a_N→∞, b_N∼a_N. Unlike the index-one and 1<α<2 cases, there is no non-Gaussian critical law. This remains true for arbitrary slowly varying infinite truncated variance, whether or not the tail itself is regularly varying.

For the following physical-coordinate results write R_s=P_{T(s)}−s for the ordinary renewal overshoot and let \(\sigma^2=V(\infty)\). The exact overshoot asymptotics are
\[
 E R_s\sim V(s)/(2\mu)\quad(\sigma^2=\infty),\qquad
 E R_s\to E X^2/(2\mu)\quad(\sigma^2<\infty). \tag{B}
\]

(i) If liminf b_N/M>0, then
\[
 M(S^*-s_N)/b_N\Rightarrow N(0,1). \tag{C}
\]
This includes the entire critical and soft regimes. The same assertion holds even in shrinking physical windows under the additional eventual differentiability hypothesis U'(t)→1/μ. Without local increment control, a shrinking physical window is not inferred from U∼s/μ or Blackwell's fixed-interval theorem; (A) remains unconditional.

(ii) If s_N/a_N→κ∈(0,∞), then physical centering at μN gives
\[
 (M S^*-N\mu)/a_N\Rightarrow N(-c_\kappa,1),
 \qquad c_\kappa=
 \begin{cases}
   1/(2\kappa),&\sigma^2=\infty,\\
   E X^2/(2\kappa\sigma^2),&\sigma^2<\infty .
 \end{cases} \tag{D}
\]
The two sharp constants differ because the overshoot depends on the raw second moment, whereas the finite-variance normalizer is the centered variance.

(iii) If s_N/a_N→∞, then
\[
 P_N-M S^*=o_P(a_N),\qquad
 ((M S^*-N\mu)/a_N,(P_N-N\mu)/a_N)\Rightarrow (Z,Z),
 \quad Z\sim N(0,1). \tag{E}
\]
Thus the soft optimum is coupled at fluctuation scale to the actual total length, not merely Gaussian in distribution. The exact mean-coordinate CLT also follows in this regime without a derivative assumption.

## 2. Normal-domain facts and renewal conventions

Classical normal-domain equivalence: for nondegenerate X with finite mean, slow variation of \(\ell_2(s)=E[(X-\mu)^2 1_{|X-\mu|\le s}]\) is equivalent to the normal domain of attraction; \(s^2 P(|X-\mu|>s)=o(\ell_2(s))\). If variance finite this follows directly by integrable tails. Since X strictly positive and μ fixed, the raw truncated second moment \(H_2(s)=E[X^2 1_{X\le s}]\) is asymptotic to \ell_2(s) when the latter diverges. Indeed expanding the centered square costs only bounded terms, and replacing s by s±μ changes the slowly varying truncation negligibly by squeezing at fixed relative distances. It follows that when variance diverges
\[
 V(s)=H_2(s)+s^2\bar F(s)-(E\min(X,s))^2\sim H_2(s)\sim\ell_2(s).
\]
For finite variance V(s)→σ² by dominated convergence. In both cases
\[
 s^2\bar F(s)=o(V(s)),\qquad
 \int_s^\infty\bar F(t)dt=o(V(s)/s). \tag{1}
\]
The second follows from the first by Potter bounds: for every ε>0, eventually \bar F(t)≤ε V(t)/t² uniformly t≥s, V(t)/V(s)≤C(t/s)^δ with δ∈(0,1), and integrate. The V(s) used here is nondecreasing: with X' an independent copy, the pair difference squared \((\min(X,s)-\min(X',s))^2\) is pointwise nondecreasing in s and V(s) is half its expectation. This also establishes V(s)>0 eventually. Classical asymptotic inversion of s²/V(s) gives the usual normalizing a_N.

The exact source identity, using greedy earliest crossing and independent restart of iid increments, is
\[
 \Pr(S^*\ge s)=\Pr\Big(\sum_{j=1}^{M}T_j(s)\le N\Big), \tag{2}
\]
with T_j iid copies of T(s). Pathwise one can extend the gaps to an infinite iid sequence; greedy threshold cycles complete M blocks by index N iff a feasible partition exists, since all remaining gaps can be added to the last block. In particular the total consumed length Q_M(s)=Ms+Σ_{j≤M}R_s^{(j)} exceeds sM, and feasibility is exactly Q_M(s)≤P_N, since P_k strictly increases in k.

The renewal measure \(\mathcal U(B)=\sum_{k\ge0}\Pr(P_k\in B)\) on [0,∞) satisfies U(s)=\mathcal U([0,s)) for s>0. Atomlessness yields continuity of U and of S* (the latter belongs to a finite list of non-atomic consecutive block sums); U increases to infinity with U(0+)=1. Roots of U are attained; plateaus carry no mass of any block sum since U is a sum of their distribution functions and the endpoints have no atoms. Thus threshold equivalence (2) also holds for events U(S*)≥u using any chosen root U(s)=u. Finite mean gives U(s)∼s/μ, so s_N∼μN/M→∞. 

Two useful renewal bounds, valid for arbitrary positive gaps with our finite mean:
- Uniform mass of any interval of length 1 is bounded by a finite constant C. Indeed stop at first renewal in/above the interval and apply renewal restart; endpoint inclusion costs at most one. More generally interval length h has mass ≤1+U(h+1), bounded by C(1+h).
- E T(s)^2≤C U(s)^2, uniformly s. Markov bounds P(T(s)>ceil(2U(s))) by 1/2, and conditional on such failure the current partial sum is positive below s and the residual crossing time is dominated by a fresh T(s). Inductively the block tail is geometric. This also justifies the stopped martingale computations below.

For a deterministic threshold t→∞, the normalized renewal measure of the residual fraction v=(t-y)/t, y∈[0,t), tends weakly to uniform [0,1], by U(tu)/U(t)→u for u∈(0,1). Therefore by slow variation and monotonicity,
\[
 \int_{[0,t)}V(t-y)\mathcal U(dy) \sim U(t)V(t). \tag{3}
\]
Indeed for v≥ε the ratio V(tv)/V(t)→1 uniformly; elsewhere the ratio is at most 1, and then let ε↓0.

## 3. Overshoot expectation and martingale occupation bound

Define \(g(r)=E[(X-r)_+]=\int_r^\infty\bar F(t)dt\), a nonnegative decreasing function with g(0)=μ. At every pre-crossing renewal y<t the expected excess arising if the next gap crosses is g(t-y). Summing nonnegative terms gives
\[
 E R_t=\int_{[0,t)}g(t-y)\mathcal U(dy). \tag{4}
\]
Also Wald's identity, justified by absolute integrability and E T<∞, gives
\[
 \mu U(t)-t=E R_t. \tag{5}
\]
Uniform unit interval mass of \mathcal U and monotonicity of g bound (4) by C(1+∫_0^t g). A direct interchange of nonnegative integrals gives
\[
 \int_0^t g(r)dr=\int_0^t u\bar F(u)du+t\int_t^\infty\bar F(u)du
 =\tfrac12 H_2(t)+\tfrac12t^2\bar F(t)+t\int_t^\infty\bar F(u)du. \tag{6}
\]
In infinite variance this is asymptotic to V(t)/2 by (1), and in finite variance it tends to EX²/2. Hence \(E R_t\le C(1+V(t))\) uniformly for large t.

For completeness, the exact infinite-variance coefficient in (B) needs no renewal density. Blackwell's theorem, using the nonarithmetic hypothesis, states that \(\mathcal U([y,y+1))→1/\mu\) as y→∞. Divide residual distances r=t-y into unit bins. For all bins with y≥L, their mass is between 1/μ±ε by Blackwell uniformly there; the upper and lower monotone sums for g differ by at most g(0). The remaining y≤L+2 part contributes at most g(t-L-2)\mathcal U([0,L+2])→0 at fixed L. The integrals and sums on [0,t-O(L)] differ from the full ∫_0^t g by o(1) at fixed L. Since ∫g diverges, squeeze by ε and let ε↓0 to obtain \(E R_t\sim\mu^{-1}\int_0^t g\sim V(t)/(2\mu)\). In the finite-variance case g is directly Riemann integrable (nonnegative monotone and integrable), so the key renewal theorem gives \(E R_t→\mu^{-1}\int_0^\infty g=EX²/(2\mu)\). This proves (B).

For one threshold cycle, with residual \(r_i=t-P_{i-1}>0\) for i≤T=T(t), define Y_i=min(X_i,r_i) and centered martingale differences \(D_i=Y_i-E Y_i\mid \mathcal F_{i-1}\), where the latter notation means subtraction of the conditional expectation with r_i fixed. More explicitly \(D_i=Y_i-\mu+g(r_i)\) on i≤T, zero otherwise. Then \(\sum_{i≤T}Y_i=t\). Define \(A_t=\sum_{i≤T}D_i\), \(B_t=\sum_{i≤T}g(r_i)\). Exact identity:
\[
 \mu T-t=-A_t+B_t,\qquad E B_t=E R_t=\mu U(t)-t. \tag{7}
\]
The stopped martingale isometry gives \(E A_t^2=\int V(t-y)\mathcal U(dy)\); the sum is finite since V(t) finite and U(t) finite. For the drift occupation,
\[
 E B_t^2\le C(1+V(t))^2. \tag{8}
\]
To see this, the expectation of the future occupation starting at any residual h≤t, including its first summand, is (4) at h and bounded by C(1+V(t)). Expand the square into ordered pairs i≤j and condition on the pre-i history. The conditional future sum is at most this bound, whence the second moment is ≤2C(1+V(t)) E B_t. This proves (8) using (4)–(6).

## 4. Hard and critical triangular-array CLT

Take any subsequence with \(s_N/a_N\to \kappa\in[0,\infty)\) finite. For fixed real z choose threshold t_N satisfying
\[
 U(t_N)=N/M+z b_N/(\mu M).
\]
Here b_N/N→0 since s_N or a_N is sublinear in N and V is slowly varying. Hence U(t_N)∼U(s_N), t_N/s_N→1. Thus \(V(t_N)\sim V(s_N)\sim b_N^2/N\) by slow variation and either hard s_N<a_N eventually, or fixed positive ratio (including possible oscillation around 1). Write t=t_N,b=b_N.

For M independent cycles the centered drift sum \(\sum_j(B_t^{(j)}-E B_t)/b\) tends to zero in L² by (8):
\[
 M(1+V(t))^2/b^2=O(V(t)/t)\to0.
\]
Here V bounded away from 0 eventually, M/N=O(1/t), and V(t)/t→0 by slow variation.

It remains to show \(\sum_j A_t^{(j)}/b\Rightarrow N(0,1)\). We give the explicit characteristic argument avoiding independence assumptions within a cycle. For each fixed u, conditional characteristic increment \(\psi(r)=E[e^{iu(\min(X,r)-E\min(X,r))/b}-1]\) satisfies
\[
 |\psi(r)|\le C_u V(r)/b^2\le C_u/N,\quad 0<r\le t.
\]
Uniform conditional Lindeberg:
\[
 \sup_{0<r\le t}\frac{N}{b^2}
 E[(\min(X,r)-E\min(X,r))^2
       1_{\{|\min(X,r)-E\min(X,r)|>\eta b\}}]\to0
 \quad(\eta>0). \tag{9}
\]
In the hard case t/b→0: because a_N²∼N V(a_N), Potter gives t/b≤C(t/a_N)^{1−δ/2}→0 for any δ∈(0,2). All centered capped increments then have absolute value≤t. In the critical case t/a_N→κ>0, b∼a_N. A large centered cap implies X>ηb/2 eventually. Bound the squared centered tail by a constant times
\[
 E[X^2\,1_{\{\eta b/2<X\le Cb\}}]+C^2b^2\bar F(Cb)+\mu^2\bar F(\eta b/2)
\]
with fixed C>κ+1. The first is o(V(b)) by slow variation of H_2 when divergent, or integrability when finite; the second is o(V(b)) by (1); the last is negligible. This proves (9). By Taylor expansion and (9), uniformly in r≤t,
\[
 \psi(r)=-u^2 V(r)/(2b^2)+o(1/N). \tag{10}
\]

For one stopped martingale let \(A_i=\sum_{h≤i}D_h\). Telescoping \(e^{iuA_T/b}-1\) and taking conditional expectations gives
\[
 E e^{iuA_T/b}-1=E\sum_{i≤T}e^{iuA_{i-1}/b}\psi(r_i).
\]
Replacing the exponential prefix by 1 costs o(1/M): Doob and isometry give \(E\sup_{i}|e^{iuA_i/b}-1|^2\le C E A_t^2/b^2=O(1/M)\) by (3); the L² norm of Σ|\psi| is ≤C (E T²)^{1/2}/N=O(1/M). Cauchy–Schwarz yields O(M^{-3/2}) as asserted. By (3), (10) and E T=U(t),
\[
 M(E e^{iuA_T/b}-1)
   = -\frac{u^2 M}{2b^2}\int V(t-y)\mathcal U(dy)+o(1)
   \longrightarrow -u^2/2.
\]
Independence of cycles now proves the desired martingale CLT by taking the Mth power of this one-cycle characteristic function. Equation (7) and negligible centered drift show
\[
 \mu\sum_{j≤M}(T_j(t_N)-U(t_N))/b_N\Rightarrow N(0,1).
\]
Using (2) and the continuous centered Gaussian distribution gives \(\Pr\{\mu(MU(S^*)-N)/b_N\ge z\}\to\Pr(Z\le-z)\). This proves (A) along all hard/critical subsequences, with exact continuous mean-coordinate centering regardless of plateau geometry.

## 5. Soft regime and actual total coupling

Suppose s_N/a_N→∞. Then b_N=a_N(1+o(1)) and \(M a_N/N\to0\). Couple original gaps with \(Y_i=\min(X_i,a_N)\). By (1), \(\Pr(\exists i≤N:Y_i\ne X_i)\le N\bar F(a_N)=o(1)\), and \(E Y_i²=O(1+V(a_N))\). We reuse the independently proposed geometry-lane truncation-and-overshoot argument from the index-one companion; in the normal domain a single moving cap suffices.

Let \(\mathcal U_Y\) be the renewal measure of capped gaps. For any fixed threshold h>0 its overshoot expectation obeys
\[
 E R^Y_h\le E[Y\, \mathcal U_Y([\max(0,h-Y),h))]\le C E[Y(1+U_Y(Y+1))].
\]
The first inequality simply bounds each overshoot by the last crossing jump, independently of past renewals; the second uses the renewal interval bound by its length. One may instead use exact mass of a half-open interval of length y ≤1+\mathcal U_Y([0,y]) ≤2+U_Y(y), with endpoint counts charged at most one. For x≤a_N, U_Y(x)=U_X(x) identically: before reaching x the two partial sums coincide unless a gap≥a_N occurs, in which case both cross at that same index. Thus for y=Y≤a_N the latter sharper bound is ≤C(1+y) uniformly N. Consequently
\[
 \sup_h E R^Y_h\le C E[Y(1+Y)]\le C(1+V(a_N)).
\]
In particular expected total overshoot of M independent capped cycles is \(O(MV(a_N))=o(a_N)\), since \(a_N^2\sim N V(a_N)\) and \(Ma_N/N\to0\).

Use a finite deterministic grid of thresholds \(h_z=(N\mu+z a_N)/M\) for z in a bounded interval at mesh ε. All thresholds positive eventually. Markov and union bound imply Σ R^Y_{h_z}=o_P(a_N) simultaneously at these finitely many thresholds. Also P_N and the capped total coincide with probability 1-o(1), and the centered total divided by a_N is tight. On that event, if P_N≥M h_z+ε a_N while the capped aggregate overshoot at h_z is ≤ε a_N, greedy feasibility by (2)'s pathwise form holds in the capped sample and hence in the original. Since always M S*≤P_N, selecting a grid threshold immediately below P_N−ε a_N gives \(0≤P_N-M S*\le 2ε a_N\) with probability arbitrarily close to one by choosing a large bounded grid window first. Then ε↓0 proves (E).

This also gives S*/s_N→1 in probability since P_N/N→μ and a_N/N→0. The nonnegative difference between exact mean coordinate and physical total-relative center is \(M E R_{S^*}\) by (5), where this notation means the deterministic function h↦ER_h evaluated at S*. The overshoot bound of §3 and slow variation imply
\[
 \frac{M E R_{S^*}}{a_N}
 \le O_P\!\left(\frac{M(1+V(s_N))}{a_N}\right)=o_P(1).
\]
Indeed on S*≤2s_N use monotonicity of V and uniform relative ratio; \(M V(s_N)/a_N\sim \mu(a_N/s_N)\,V(s_N)/V(a_N)\to0\) by Potter with exponent<1. Thus (A) follows also in the soft case. Since every subsequence has a subsubsequence with s_N/a_N convergent in [0,∞], the common Gaussian mean-coordinate limit is unconditional for the full sparse sequence.

## 6. Physical centering and scope

All regimes of (A) imply S*/s_N→1 in probability: \(\mu(MU(S^*)-N)=O_P(b_N)\), b_N=o(N), and renewal asymptotic inversion of U gives the ratio result.

To prove (C) without differentiability when liminf b_N/M>0, fix z≠0 and set h=z b_N/M, t=s_N+h. Since |h|/s_N=O(b_N/N)→0, both thresholds diverge; furthermore |h|≥c_z>0 eventually. Blackwell's theorem yields
\[
 (U(s_N+h)-U(s_N))/h\to1/\mu. \tag{11}
\]
For bounded |h|≥c_z, squeeze interval lengths between grid multiples of a fixed small δ and apply Blackwell to finitely many fixed δ intervals, then δ↓0; for diverging |h| break into fixed unit intervals plus one remainder bounded uniformly. Uniformity in the interval starting point beyond a large threshold follows from the ordinary limit in Blackwell. For negative h start at t instead. Consequently \(\mu M(U(t)-U(s_N))/b_N\to z\), and (A) plus exact event equivalence yields (C). If instead U'(t)→1/μ eventually, the mean value theorem gives (11) for arbitrary nonzero h of the same relative size, including shrinking windows. 

At critical κ we have \(b_N/M\sim a_N/M\sim \kappa V(a_N)/\mu\), bounded away from zero, so (C) applies. By (5),
\[
 (M S^*-N\mu)/a_N=M(S^*-s_N)/a_N-M E R_{s_N}/a_N.
\]
The second term converges to \(1/(2\kappa)\) when V diverges, since M∼μ N/s_N and ER_{s_N}∼V(s_N)/(2μ). When variance finite the analogous limit is \(EX²/(2\kappa\sigma²)\). This proves (D). Soft b_N/M→∞ and (E) give zero physical shift. In hard regimes with b_N/M→0 one must not assert physical CLT merely by interpolating U; (A) deliberately permits arbitrary atomless singular distributions.

## 7. Position within the program

The new content is one unified all-sparse CLT in the exact expected renewal count coordinate for every positive atomless gap law in the normal domain, including no additional moment finite-variance laws and arbitrary slowly varying infinite variance. The truncated variance at min(s_N,a_N) is essential: hard clipping below a_N may remove a positive fraction or almost all of the divergent slow variance. The critical overshoot gives explicit distinct finite/infinite variance physical shifts; soft physical fluctuations are jointly identical to the actual sample total. Sources and standard methods are credited; the result is not a first normal-domain limit theorem for renewal counts or sums. Combined with separately audited stable-domain companions, it supplies a coherent set of sparse spacing laws throughout the normal and regularly varying stable domains; it does not cover every possible law outside domains of attraction, or assert unconditional shrinking physical-coordinate windows. No publication action taken.
