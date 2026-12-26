# Explicit hard-distortion scalar partition function for real \(\ell^\infty\) coverings

26 December 2026. Candidate mathematical companion to the finite-input, infinite-covering-norm entropy extension of Allard–Bölcskei's diagonal ellipsoids. This is an exact **scalar** theorem, independent of any unproven covering-number asymptotic. The infinite-dimensional consequence is conditional here on the separately audited endpoint covering theorem. No separate named problem-solve count, no settled priority or external review.

## 1. Exact scalar theorem

Fix \(1\le p<\infty\), \(h>0\). For a real law \(P\) with \(M_p(P)=E|X|^p<\infty\), let
\[
F_h^{\rm hard}(P)=\inf_{Y|X:\ |X-Y|\le h\ {\rm a.s.}} I(X;Y).
\]
Logarithms and mutual information are natural. Define \(J_p^{\rm hard}(s)=\sup_P(F_1^{\rm hard}(P)-sM_p(P))\) for \(s>0\). Then
\[
\boxed{J_p^{\rm hard}(s)=\log\max_{0\le a\le2}\ \sum_{k\in\mathbb Z} e^{-s|2k+a|^p}.}
\tag{1}
\]
More generally \(\sup_P(F_h^{\rm hard}(P)-sM_p(P))=J_p^{\rm hard}(s h^p)\) by scaling. Formula (1) is not average-distortion rate distortion, which has a different scalar objective. In particular the closed interval allowed radius one requires **strict** separation \(>2\) for disjoint reconstruction intervals; equality cases at distance exactly two are accounted for by a limiting supremum.

For any \(s>0\) the periodized sum in (1) is finite and continuous in \(a\in[0,2]\) by uniform convergence, so its maximum exists. The integral
\[
C_p(m)=\int_0^\infty\log\max_{a\in[0,2]}\sum_{k\in\mathbb Z}e^{-t^{mp}|2k+a|^p}\,dt
\tag{2}
\]
is positive and finite for every \(m>0\).

## 2. Hard information functional and reduction to finite packings

For any real source \(P\), one has the usual conditional KL representation with the hard support constraint:
\[
F_h^{\rm hard}(P)=\inf_Q\int -\log Q([x-h,x+h])\,P(dx).
\tag{3}
\]
Here infimum over all probability laws \(Q\), and \(-\log 0=+\infty\). Indeed the KL chain rule gives \(I(X;Y)=\inf_Q E\,D_{\rm KL}(P_{Y|X}\|Q)\). Infima over \(Q\) and the admissible kernels commute. For each fixed \(x,Q\), the least KL over laws supported on the interval is \(-\log Q([x-h,x+h])\), attained by normalized restriction of \(Q\) if its mass there is positive. If zero, every such law has infinite KL. The map \(x\mapsto Q([x-h,x+h])\) and the corresponding positive-mass restriction kernel are Borel measurable by integrating the Borel indicator \(\mathbf1_{\{|x-y|\le h\}}\); at zero-mass x choose e.g. \(\delta_x\) without affecting the identity in the extended sense. This proves (3) and concavity in P (infimum of affine functions). For finite p-moment the objective is finite by deterministic rounding toward zero on hZ, whose integer index K has finite entropy by the Gibbs moment bound.

Fix \(s>0\), weight \(w(x)=e^{-s|x|^p}\), and let \(M(s)\) be the supremum of \(\sum_{x\in A} w(x)\) over nonempty finite sets \(A\subset\mathbb R\) with pairwise distance \(>2\). It is finite: partition into half-open length-two intervals, at most one packing point per interval, and sum their weight suprema, a convergent exponential tail. It is at least one (singleton zero) and indeed strictly greater than one (e.g. {0,3}).

For any such finite A, its distinct closed reconstruction intervals [x-1,x+1] are disjoint, so any admissible Y determines X when X supported on A. Then \(F_1^{\rm hard}(P)=H(P)\) (reconstruct X itself achieves the same). Choosing masses \(P(x)=w(x)/\sum_{z\in A}w(z)\) gives \(H(P)-sM_p(P)=\log\sum_{x\in A}w(x)\). Taking supremum gives \(J_p^{\rm hard}(s)\ge\log M(s)\).

We prove the reverse using elementary weighted interval hitting, no infinite-dimensional minimax swap.

Let \(x_1<\cdots<x_N\) be a finite set of locations and \(w_i=w(x_i)\). We place nonnegative real masses at right endpoints \(x_i+1\), processing i in increasing order, with total mass after step i denoted \(T_i\), \(T_0=0\). If the existing measure has interval mass at least \(w_i\), do nothing; otherwise add exactly its deficit at \(x_i+1\). Earlier constraints remain true because the measure only increases. Put \(j(i)=\max\{j<i:x_j<x_i-2\}\), with value zero if empty. Exactly the previous endpoints indexed \(j(i)+1,...,i-1\) lie in the current closed interval (the strict inequality in \(j(i)\) retains the left boundary when equality holds). Therefore the current mass before filling is \(T_{i-1}-T_{j(i)}\), and
\[
T_i=\max(T_{i-1},\,T_{j(i)}+w_i). \tag{4}
\]
This is exactly the elementary weighted independent-set recurrence for a subset of the first i ordered locations with spacing \(>2\): either exclude \(x_i\), or include it and select remaining points among first \(j(i)\). By induction \(T_N\) is the maximum such packing weight on this finite set, in particular \(T_N\le M(s)\). The greedy fractional hitting measure of mass \(T_N\) covers every reconstruction interval to its weight demand. This standard interval packing-piercing duality is supplied explicitly to fix closed-boundary conventions, not claimed as a new scheduling theorem.

Normalize after padding the measure with arbitrary mass \(M(s)-T_N\) at any allowed output location. This gives a probability \(Q\) with
\(Q([x_i-1,x_i+1])\ge w_i/M(s)\) simultaneously. For a finite source, (3) immediately yields \(F_1^{\rm hard}(P)-sM_p(P)\le\log M(s)\).

For **all bounded sources**, fix \(T>0\) and consider the compact space of probability measures on \([-T-1,T+1]\) with weak topology. For each real x in [-T,T], impose closed condition \(Q([x-1,x+1])\ge w(x)/M(s)\). It is weakly closed by the Portmanteau upper bound on mass of closed sets. Every finite subfamily feasible by the greedy construction just proved (the endpoints and padding can all lie inside the compact range). Finite intersection property yields a probability satisfying all uncountably many constraints in this compact space, with no exchange of maximum and integral. Using (3) proves the same upper for any bounded source (even singular or continuous).

For arbitrary finite-p-moment source, let \(X_T=X\mathbf1_{\{|X|\le T\}}\), \(B=\mathbf1_{\{|X|>T\}}\), \(b=P(B=1)\to0\). Take any channel for \(X_T\) with hard unit error and information near \(F_1^{\rm hard}(P_T)\), where \(P_T\) is its law. Use it on \(B=0\); on tail reproduce \(\operatorname{trunc}(X)\in\mathbb Z\) (hard error <1). The combined channel is admissible for X. Including B in the information only increases it; its overhead \(H(B)\to0\). The central weighted conditional information is no larger than full \(I(X_T;Y_c)\), since \(B\to X_T\to Y_c\) (simulate this whole central channel on both events), by chain rule. The weighted discrete tail entropy of its reproduction is bounded by
\[
b\log Z_p(1)+E(|X|^p\mathbf1_{\{|X|>T\}})\to0,\quad
Z_p(v)=\sum_{\ell\in\mathbb Z} e^{-v|\ell|^p},
\]
using Gibbs entropy bound for the conditional integer index. Thus \(F_1^{\rm hard}(P)\le F_1^{\rm hard}(P_T)+o(1)\) with arbitrary near-optimality error taken to zero. As \(M_p(P_T)\le M_p(P)\), the bounded-source result passes to every P. Therefore \(J_p^{\rm hard}(s)=\log M(s)\).

## 3. Exact lattice compression

Take any finite \(>2\)-separated packing A. If A lies in [0,∞), order its points as \(x_0,\ldots\); then \(x_j\ge2j\), so sending them to \(2j\) weakly decreases absolute values and weakly increases weights. Likewise for A entirely negative by reflection. If A has both nonnegative and strictly negative points, let a≥0 be the smallest nonnegative point and −b<0 the largest negative, with a+b>2. Choose \(a'\in[0,2]\) satisfying
\[
a'\le a,\qquad 2-a'\le b,
\]
possible because \(a+b>2\) (intersection \([\max(0,2-b),\min(2,a)]\) nonempty). Map successive nonnegative points in increasing order to \(a'+2j\), j=0,1,..., and successive negative points in decreasing order to \(a'-2-2j\), j=0,1,... . Each image has absolute value no larger than its original, including endpoints \(a'=0\) or 2 (one point may move to zero). Images all distinct and form a finite subset of the single lattice \(a'+2\mathbb Z\). Thus weight sum ≤the periodized sum of that shift. This shows \(M(s)\le \max_a\sum_{k}w(a+2k)\).

Conversely fix a shift a and a finite subset of its lattice. Multiplying every point by \(1+\eta\), η>0, makes all gaps strictly >2, including adjacent sites. As η↓0 the weight sum tends the original by continuity. Hence \(M(s)\) dominates every finite subset sum, and by monotone convergence the infinite lattice sum. Uniform convergence for a in [0,2] follows from \(|2k+a|\ge2|k|-2\) for |k|≥2. This proves (1) exactly.

## 4. Scalar integral and a concrete explicit endpoint

Large s: rounding toward zero at unit mesh gives output index K with \(|K|\le |X|\), hard error ≤1, and entropy bound \(H(K)\le \log Z_p(s)+sM_p(P)\). Thus \(J_p^{\rm hard}(s)\le \log Z_p(s)=O(e^{-s})\) as s→∞, using p≥1. For small s the same bound \(Z_p(s)\le 1+2\Gamma(1+1/p)s^{-1/p}\) from a monotone integral gives \(J_p^{\rm hard}(s)=O(1+|\log s|)\). Strict positivity for every finite s follows from packing {0,3}. Therefore (2) converges for m>0.

For **p=1** the theta-like sum reduces exactly. For 0≤a≤2,
\[
\sum_{k\in\mathbb Z}e^{-s|2k+a|}
=\frac{e^{-sa}+e^{-s(2-a)}}{1-e^{-2s}}.
\]
The numerator is convex in a, so its maximum at a=0 or 2 yields \(J_1^{\rm hard}(s)=\log\coth s\). Expanding \(\log(1+e^{-2u})-\log(1-e^{-2u})=2\sum_{j\ {\rm odd},j\ge1}e^{-2ju}/j\) with nonnegative terms and integrating \(u=t^m\), we obtain
\[
\boxed{C_1(m)=2^{1-1/m}\Gamma(1+1/m)
(1-2^{-(1+1/m)})\zeta(1+1/m).}
\tag{5}
\]
This is an explicit zeta constant, not merely variational. Each term integral is \(\Gamma(1+1/m)(2j)^{-1/m}\) by elementary change variable, and odd sum evaluated by its Euler split; Tonelli applies.

## 5. Consequence for the q=∞ entropy endpoint, conditional here on its separate proof

Allard–Bölcskei JFA2026 arXiv2504.18321v2 asks for precise metric entropy asymptotics of Banach diagonal ellipsoids and gives order/upper estimates for finite p with q=∞, while q=p=∞ hyperrectangle has separate exact classical expression. In the finite-p q=∞ case with axes regularly varying index −m, let \(n_\varepsilon=\max\{j:\mu_j j^{-1/p}\ge\varepsilon\}\). The accompanying hard-distortion finite-block/continuum theorem gives
\[
\frac{\log N(\mathcal E_p,\varepsilon B_{\ell^\infty})}{n_\varepsilon}
\longrightarrow K_{p,\infty}=(mp+1)\left(\frac{C_p(m)}{mp}\right)^{mp/(mp+1)}.
\]
Our scalar theorem makes \(C_p(m)\) explicitly an integral of only a one-dimensional periodic lattice sum and a shift maximum; for p=1 substitute (5). This statement here relies on completion and independent audit of the endpoint covering theorem; it is not a stand-alone claim that scalar rate alone suffices for covering every point.

The optimized volume lower constant has baseline scalar \([\log\Gamma(1+1/p)-(1/p)\log s]_+\), which follows from averaging the shifted lattice sum over a∈[0,2]:
\[
\frac12\int_0^2\sum_k e^{-s|2k+a|^p}\,da
=\frac12\int_{\mathbb R} e^{-s|x|^p}dx=\Gamma(1+1/p)s^{-1/p}.
\]
Maximum ≥average and also ≥1; applying log gives exactly baseline. Since \(J_p^{\rm hard}(s)>0\) for every finite s while baseline vanishes for \(s\ge\Gamma(1+1/p)^p\), integrating yields strict gap relative to volume for every finite p, elementary without any generalized-Gaussian non-factorization theorem. This supplies the q=∞ rigidity proof independently of the separate finite-p,q case.

## 6. Prior and scope

Standard hard support conditional KL, Gibbs entropy, weighted interval selection and piercing duality are classical. For finite locations, construct the graph whose edges connect locations at distance >2; independent sets correspond to sets with common radius-one reproduction because closed intervals in one dimension have Helly number two. The hard information functional is a graph-entropy special case, so there is established general perfect-graph entropy context: Körner, Coding of an information source having ambiguous alphabet and the entropy of graphs, 1973; Csiszár, Körner, Lovász, Marton and Simonyi, Entropy splitting for antiblocking corners and perfect graphs, Combinatorica 10 (1990), 27–40; and the consecutive-ones weighted interval covering context. These mechanisms are not presented as novel. Targeted current conventional searches "hard distortion maximum distortion scalar interval graph entropy weighted packing", "weighted interval stabbing demands greedy fractional piercing", and shifted generalized-Gaussian theta periodizations located related graph entropy and interval-covering results but not this exact scalar hard-distortion lattice formula. Further comprehensive prior gating needed; no first-priority assertion. The p=1 series computation is elementary once (1) established, no novelty of zeta identities. No complex q∞ claim: complex allowed disks have different intersection graph and no interval Helly/packing identity of this form. No p=∞ claim here.
