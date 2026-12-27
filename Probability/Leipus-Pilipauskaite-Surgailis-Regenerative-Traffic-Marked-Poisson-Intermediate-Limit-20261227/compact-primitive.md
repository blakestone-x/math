# Regenerative traffic at intermediate scaling: compact primitive marks, all subsequential limits, and an explicit failure of universal convergence

Candidate companion, 27 December 2026, same LPS program as the exact 25995B parent SHA73ccefe8e5b8f2c19b16f4d496be19e90b234bb800803907050fb783ceddecf0. Independent audits pending. No public edits.

Primary source Leipus–Pilipauskaitė–Surgailis (LPS), *Aggregation of network traffic and anisotropic scaling of random fields*, TPMS108 (2023),77–126, arXiv:2112.01893v2 https://arxiv.org/pdf/2112.01893, §5 Theorem6, Cor1 and subsequent discussion, §7. The source asks for critical intermediate regenerative laws beyond (5.50), including independent bounded rewards and more general profiles; our parent proves the law with bounded profiles under tail-law convergence in L¹. This supplement strengthens the sufficient condition to a compact primitive topology and proves that without a tail-shape condition universal convergence is false, while retaining an all-subsequence description. Classical ordinary Telecom and prior Poisson marked law (Kaj–Taqqu, 2008 Theorem1(i) Eq35) credited as in parent. This is not a separate named solve or claim of first priority.

## 1. Compact mark space and theorem

Use exactly parent model: iid cycles \((Z,V)\) in stationary two-sided marked renewal rows, positive lengths with mean μ and \(\overline F(t)=P(Z>t)=t^{-\alpha}L(t)\), 1<α<2, and \(|V(u)|\le K\) a.e. on [0,1]. Here V(u)=W(Zu) is normalized pulse. Define its primitive
\[
P(u)=\int_0^u V(a)\,da,\qquad
\mathcal P_K=\{p\in C([0,1]):p(0)=0,\ |p(u)-p(v)|\le K|u-v|\}.
\]
This space is compact by Arzelà–Ascoli, closed in C, and all P belong to it. The parent stationary mean \(m=E[Z P(1)]/\mu\), row scale \(b_\lambda \lambda\overline F(\lambda)\to c_0\in(0,\infty)\), and centered field \(A_\lambda\) are unchanged. Define the scaled mark measures
\[
M_\lambda(dr,dp)=\frac{P((Z/\lambda,P)\in d(r,p))}{\overline F(\lambda)}
\quad\text{on }(0,\infty)\times\mathcal P_K .
\tag{1}
\]
The letter P in the pair denotes the random primitive; the outer P is probability.

**Theorem.** For any sequence of scales \(\lambda\to\infty\), the family \(M_\lambda\) is relatively compact for locally finite weak convergence on each fixed radial band with limiting boundary mass zero, and every cluster point M has fixed radial marginal \(\alpha r^{-1-\alpha}dr\). For every subsequence on which \(M_\lambda\to M\) in this sense, the same functional convergence as the parent holds in \(D([0,Y],C([0,X]))\) for every finite X,Y, with limit
\[
A_M(x,y)=\int_{0<z\le y}K_x(s,r,p)\,(\mathcal N-\nu)(ds,dr,dp,dz),\quad
\nu=(c_0/\mu)ds\,M(dr,dp)\,dz,
\tag{2}
\]
where \(a=\max(0,\min(1,-s/r))\), \(b=\max(0,\min(1,(x-s)/r))\), and
\[
K_x(s,r,p)=r[p(b)-p(a)-m(b-a)] .
\tag{3}
\]
In particular, if \(\mathcal L(P\mid Z>t)\Rightarrow H\) in uniform C, then \(M_\lambda\to \alpha r^{-1-\alpha}dr\,H(dp)\) and the full sequence converges. Without any mark convergence assumption, the laws of the centered fields are relatively compact in this functional topology, and their cluster laws are exactly the image of the mark-measure cluster points under (2). This does not assert injectivity of that map.

The mark statement follows by compactness. On each band [1/k,k]×\(\mathcal P_K\), the total finite mass is bounded by \(\overline F(\lambda/(2k))/\overline F(\lambda)\) for large λ, uniformly bounded; the base is compact. Given any sequence of λ, extract weakly convergent finite measures on each such compact band by diagonal extraction. Their radial marginals converge to the stated absolutely continuous measure by regular variation, including both band endpoints: any atom at a fixed rescaled length r has mass bounded above by \([P(Z>\lambda(r-\eta))-P(Z>\lambda(r+\eta))]/\overline F(\lambda)\), with limsup tending to zero as η↓0. Consequently restrictions to narrower bands commute with limits, because their boundaries have zero marginal mass. Consistent limits patch to M locally finite with the claimed marginal. For arbitrary fixed [η,M0] the same restriction argument applies. Under the conditional primitive limit, the rectangle-tail calculation
\[
M_\lambda((r,\infty)\times B)
=\frac{\overline F(r\lambda)}{\overline F(\lambda)}
\,P(P\in B\mid Z>r\lambda)\to r^{-\alpha}H(B)
\]
for any H-continuity set B identifies the unique product cluster measure; hence full convergence.

## 2. Why the exact parent proof applies, not just analogy

Parent §2 row variance/short-cycle estimates depend only on the bound \(|W|\le K\), the total reward \(Z(P(1)-m)\), and the length law. In particular predictable stopped reward martingale, truncated renewal-count martingale and length-biased boundary estimates are unchanged. Parent bounds (10)–(13) hold with no profile convergence, and the uniform-in-cutoff dyadic Doob short-process removal (18) holds for the entire original sequence, not solely selected scales.

Parent §3 rare marked cycles on each bounded radial band and start rectangle have the same factorial pair estimate because it depends only on the event \(Z>\eta\lambda\). The intensity calculation uses only convergence of the finite marked measure (the earlier equation (15)); replacing that equation by the assumed \(M_\lambda\to M\) gives precisely intensity \((c_0/\mu)ds\,M(dr,dp)\,dz\) via Campbell and independent row rare-point Laplace expansion. Here count and atom compactness are even easier since \(\mathcal P_K\) is compact. The kernel continuity needed for convergence in C([0,X]) follows directly from (3); on compact r bands, the maps of s,r,x into a,b are uniformly continuous, and
\[
|p(b)-p(a)-p'(b')+p'(a')|
\le 2\|p-p'\|_\infty +K(|b-b'|+|a-a'|).
\]
Thus the jump-sum matching at distinct y labels and uniform deterministic compensation in parent §3 remain valid without any L¹ profile convergence.

For limits, \(|K_x|\le2K |[0,x]\cap[s,s+r]|\) and the same bound holds for time increments with the respective interval. Because the radial marginal of M is exactly αr^-1−αdr, every parent Poisson size-control, short-strip L² and dyadic martingale bound uses unchanged integrals. In particular the long-strip removal M0→∞, L² compensated existence, uniform approximations from r>η, and functional converging-together proof are the same with this intensity. This proves (2)–(3) along every mark-measure convergent subsequence. No topology is stronger than parent: \(J_1\) in y with C in x. The full field family is relatively compact because every scale sequence has a further mark-measure convergent subsequence and therefore a further weakly convergent field subsequence. Conversely if a field subsequence has a weak limit, take a further mark-measure convergent subsequence, which has the same field law limit and (2); hence exactly the stated cluster-law description. No converse uniqueness of M inferred.

The primitive criterion genuinely weakens L¹-tail convergence: if \(V(u)=\sin(2\pi\lfloor Z\rfloor u)\) for Z≥1 (set V=0 for smaller Z), as Z→∞ all normalized primitives tend uniformly to zero because their sup norm is O(1/floor Z). But the L¹ norm of V is constantly 2/π for Z≥1. Conditional profile laws on L¹ as Z>t cannot have any weak cluster law: if they did, continuity of the primitive map L¹→C forces the cluster law to be supported on primitives identically zero, i.e. V=0 a.e., contradicting the continuous norm having the fixed nonzero value. Thus the new compact primitive theorem covers rapidly oscillating bounded pulses absent from the earlier L¹ condition.

## 3. Explicit nonconvergence under otherwise natural bounded hypotheses

Take exact Pareto Z on [1,∞) with \(P(Z>t)=t^{-\alpha}\) for t≥1, μ=α/(α−1), and set increasing \(a_n=a_1^{2^{n-1}}\), \(n≥1\), with \(a_1>1\) so large that \(E[Z{\bf1}_{Z\ge a_1}]/\mu<1/4\). Define a deterministic scalar cycle reward W(Z) equal to zero for Z<a1 and equal to 1 on \([a_n,a_{n+1})\) for odd n, zero there for even n; use constant profile V(u)=W throughout each cycle. Then \(0<m=E[ZW]/\mu<1/4\). There is strictly positive probability of W=1 because the first odd block has positive length and Pareto mass; the upper bound follows from the chosen tail threshold. This is a stationary regenerative input with positive finite cycle mean, continuous nonarithmetic lengths, uniformly bounded (nonnegative) pulse, and pure power-law length tail. It is not claimed to satisfy the source's additional conditions on conditional moments or (5.50), which are precisely absent here.

Let \(\lambda_n=\sqrt{a_n a_{n+1}}\). For any fixed r>0, for large n, \(a_n<r\lambda_n<a_{n+1}\), and
\[
P(Z\ge a_{n+1}\mid Z>r\lambda_n)
=(r\lambda_n/a_{n+1})^\alpha\to0.
\]
Thus for every fixed r>0, conditional on Z>rλ_n the primitive mark equals \(p(u)=u\) with probability tending to 1 for odd n, and \(p(u)=0\) with probability tending to 1 for even n. The exact tail rectangle calculation shows that along odd scales, \(M_{\lambda_n}\to \alpha r^{-1-\alpha}dr\,\delta_{\mathrm{id}}\), and along even scales, the same radial measure times \(\delta_0\). Here use source \(b_\lambda=\lambda^{\alpha-1}\), \(c_0=1\). By (2), the two functional subsequence laws are \((1-m) J\) and \(-m J\) respectively, with J the same ordinary unmarked compensated Telecom field (positive overlap kernel, intensity α/μ). For fixed x,y>0, \(0<\operatorname{Var}(J(x,y))<\infty\) by positive overlap on a finite positive-measure region and parent bound (19). Because \(m<1/4\), these two limits have different variances and hence different distributions. Thus there is no unique intermediate limit even in the one-point distribution under merely bounded regenerative pulses and regularly varying lengths. This negative conclusion concerns the broader class without the source's sufficient mark/decay hypotheses; it does not contradict the original Theorem6, Corollary1, or any convergence statement with those assumptions.

## 4. Prior and scope

The parent direct source and standard Poisson/Telecom prior credits apply. The extension is a compact primitive reduction of the new regenerative proof, not a separate novelty count. Direct exact source-id repo check before and after the program returns no match, barring indexing limitations. Specialist priority remains provisional. No assertion that arbitrary unbounded reward inputs have compact mark tails, or that a single field limit forces a unique mark-tail measure, is made.
