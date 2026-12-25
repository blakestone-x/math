# Exact Gibbs/MST agreement, probability spectrum and excess-energy universality for every power-law lower tail

**Candidate manuscript, 25 December 2026.** Independent mathematical and priority audits required. This extends the previously audited uniform-disorder critical law to the exact local power-law hypothesis of Makowiec's thesis; it is not a fresh first result for the uniform special case. It concerns Gibbs tree edge sets and energies, not algorithm discovery order or diameter.

## 1. Model and results

Let \(K_n\) have \(m=\binom n2\) edges with independent identically distributed nonnegative finite costs \(X_e\). Assume their CDF satisfies
\[
 F(x)=c_0x^\gamma\quad(0\le x\le\varrho),\qquad c_0,\gamma,\varrho>0 . \tag{1}
\]
The tail above \(\varrho\) is arbitrary, including atoms; no moment assumption is needed. Couple using independent uniforms \(U_e\in(0,1)\) and \(X_e=F^{-1}(U_e)\) (generalized quantile). Kruskal on the uniforms gives a minimum tree \(M\) for the actual costs, even in a tie. In fact whp the MST is unique for actual costs because Kruskal completes in the continuous strictly increasing part of \(F\) (see below).

For \(H(T)=\sum_{e\in T}X_e\), \(\Delta(T)=H(T)-H(M)\ge0\), write
\[
 Q_\beta(T)=\frac{e^{-\beta\Delta(T)}}{Z_*(\beta)},\qquad
 Z_*(\beta)=\sum_T e^{-\beta\Delta(T)},\qquad
 D_\beta=\sum_TQ_\beta(T)\Delta(T).
\]
Define
\[
 a=1/\gamma,\qquad \nu_n=c_0^a n^{1+a},\qquad
 I_\gamma=\frac{\gamma}{2}\mathbb E[C^{1-a}],
\]
where the random variable \(C\) has distribution function \(\rho(s)^2\) at \(s\ge0\). Here \(\rho(s)=0\) for \(s\le1\), and for \(s>1\), \(\rho(s)\in(0,1)\) is the positive solution of \(1-\rho=e^{-s\rho}\). This distribution has support in \([1,\infty)\), no atom at 1, and an exponential upper tail, because \(\rho(s)\to1\) and \(1-\rho(s)\le e^{-s/2}\) for sufficiently large \(s\). Thus \(0<I_\gamma<\infty\) for every \(\gamma>0\), even for \(\gamma<1\). For uniform disorder \(\gamma=c_0=1\), \(\nu_n=n^2\), \(I_1=1/2\).

**Theorem.** Under (1), if \(\beta_n/\nu_n\to b\in(0,\infty)\), let \(\Pi_\gamma\) be a homogeneous Poisson process on \((0,\infty)\) with rate \(I_\gamma\). Then
\[
 Q_{\beta_n}(M)\ \Longrightarrow\
 \prod_{x\in\Pi_\gamma}(1+e^{-bx})^{-1},\qquad
 \mathbb E Q_{\beta_n}(M)\longrightarrow2^{-I_\gamma/b}. \tag{2}
\]
Every fixed positive moment of the conditional agreement probability also converges. The entire decreasingly sorted conditional probability vector, padded with zeros, converges in law in \(\ell^1\) to the decreasingly sorted sequence indexed by finite subsets of \(\Pi_\gamma\), with probabilities
\[
 p_S=\frac{e^{-b\sum_{x\in S}x}}{\prod_{x\in\Pi_\gamma}(1+e^{-bx})}. \tag{3}
\]
For each fixed target \(w\in(0,1)\), the smallest rank count capturing mass \(w\) converges in distribution to the analogous functional of (3).

The conditional joint law of the count \(|T\setminus M|\) and excess \(\nu_n\Delta(T)\), \(T\sim Q_{\beta_n}\), converges as a random probability measure to the conditional law given \(\Pi_\gamma\) of
\[
 \left(\sum_{x\in\Pi_\gamma}B_x,\ \sum_{x\in\Pi_\gamma}xB_x\right),\qquad
 B_x\mid\Pi_\gamma\ {\rm independent\ Bernoulli}((1+e^{bx})^{-1}).
\]
These conditional-measure and spectrum limits hold jointly. The annealed limit is a marked compound Poisson process with intensity \(I_\gamma dx/(1+e^{bx})\), giving Poisson off-tree count of mean \(I_\gamma\log 2/b\). Moreover
\[
 \nu_n D_{\beta_n}\ \Longrightarrow\
 \sum_{x\in\Pi_\gamma}\frac{x}{1+e^{bx}},
 \qquad
 \nu_n\,\mathbb E D_{\beta_n}\longrightarrow\frac{I_\gamma\pi^2}{12 b^2}. \tag{4}
\]
The exact agreement threshold is \(\nu_n\): if \(\beta_n/\nu_n\to0\), conditional MST mass tends to zero in probability and annealed agreement tends to zero; if the ratio tends to infinity, both tend to one. Conversely, agreement tending to zero or one requires the respective ratio limit. The rank count capturing any fixed mass \(w\in(0,1)\) tends to infinity in probability in the first regime and equals one whp in the second. No supercritical mean asymptotic beyond the fixed critical ratios, algorithm-order threshold, or diameter statement is made.

**Source and prior.** Makowiec, *Observables of random spanning trees in random environment*, arXiv:2507.07702, Assumption 5.3.1 (PDF p.83, printed p.76), is precisely (1) in the notation \((\alpha,\varrho,c_\mu)\). The thesis uses this hypothesis to study diameter in Theorem 5.3.2, not the agreement and spectrum law above. Its Questions 4.1.5 and 5.4.5 concern respectively conditional expected excess energy and energy-ranked Gibbs counts; the first is posed in the uniform model and the latter in the broader chapter. Kúsz, arXiv:2410.18269v2, Problem 2, concerns the logarithmic gap in uniform-disorder agreement, with exact conditional off-tree label law in Lemma 3.2. We credit Kúsz, the classical Erdős–Rényi giant component theorem, and our own previously independently audited uniform critical-law and critical-spectrum companion proofs, as detailed next. The new ingredient is a uniform trace/tail control under the full local power CDF including arbitrarily singular densities \(\gamma<1\) and arbitrary upper tails. Diameter and other inverse temperature regimes are outside scope.

## 2. Determinant and exact uniform-model inputs

For off-tree edge \(e\), let \(f_e\) be maximum-uniform-label edge of its MST path \(P_M(e)\), \(u_e=U_{f_e}\), \(d_e=X_e-X_{f_e}\ge0\). The sigma field \(\mathcal G=\sigma(M,(U_f)_{f\in M})\) determines these maxima and the paths. Given \(\mathcal G\), the off-tree uniforms \(U_e\) are independent uniform on \([u_e,1]\), by the exact conditional cycle criterion. In the actual weighted MST incidence basis, relative matrix-tree theorem gives \(Z_*(\beta)=\det(I+A)\) where \(A=\sum_{e\notin M}z_ez_e^\mathsf T\), with entries \(\pm e^{-\beta(X_e-X_f)/2}\) on the path, zero elsewhere. Let \(z_e^0\) retain only the maximum path coordinate \(f_e\), \(A_0=\sum z_e^0(z_e^0)^\mathsf T\), and
\[
 q_e=e^{-\beta d_e},\quad
 T_0=\sum_e q_e,\quad
 T_1=\sum_e q_e\sum_{f\in P_M(e),\, f\ne f_e}e^{-\beta(X_{f_e}-X_f)}.
\]
Then \(0\le\log Z_*\le T_0+T_1\), and
\[
 |\log Z_*-\log\det(I+A_0)|\le\|A-A_0\|_1
 \le2\sqrt{T_0T_1}+T_1. \tag{5}
\]
All these identities hold even on tie events because \(M\) is a minimizing tree.

Use two previously established exact rank-process inputs from *Kúsz Problem 2: Exact Critical Tree Agreement, Poisson Product Law*, 25 Dec 2026, frozen review source 22605 bytes, SHA-256 cb1474286202432af2309e7f3aecbe3a1b8d4d58a30f09de47f4849db6c7adcf, Sections 3–6, including the \(L^1\) reinforcement explicated in the critical probability-spectrum companion:
\[
 \text{for each }d>0,\quad
 E\sum_e\sum_{f\in P_M(e),\,f\ne f_e}e^{-d n^2(u_e-U_f)}=o(n^2);
 \qquad
 \frac1{n^2}\max_f|\{e\notin M:f_e=f\}|\ \xrightarrow{p}\ 0. \tag{6}
\]
These assertions only use uniform labels, not actual energy costs. To recall the \(L^1\) step, restrict to rank gaps at most fixed \(L\). Uniform supercritical ER component bound (unique giant, rest logarithmic) and conditional next-edge endpoints yield near-pair count \(o_p(n^2)\); it is bounded by \(mL\), hence convergence of expectations. Outside that finite rank gap, independent uniform spacings have exponentially decaying Laplace transforms in the rank distance (plus exponentially small total-spacing exception); summing their geometric tail proves the first assertion of (6). The second follows because in the rank core a Kruskal merge class has size at most \(O(n\log n)\), and outside the core the total assigned fraction is arbitrarily small by the ER giant theorem. The exact proofs, including all local rank and conditioning details, are dependencies rather than claimed anew here.

The rank permutation \(\pi\) of the uniforms is independent of their ordered values \(V_1<\dots<V_m\). All paths, maximum edge ranks, and assignment multiplicities \(B_j=|\{e\notin M:u_e=V_j\}|\) depend only on \(\pi\). In particular \(\sum_j B_j=m-n+1\). We repeatedly integrate the off-tree gap using \(\mathcal G\) *first*, and only then use rank/order statistics on the already integrated expression. We do not treat the rank of \(f_e\) as \(\mathcal G\)-measurable.

## 3. Conditional power-gap estimates

Choose fixed \(p_0\in(0,1)\) with \(p_0<c_0\varrho^\gamma\), and \(p_* =p_0/2\). On \(G=\{\max_{f\in M} U_f\le p_*\}\), all path costs have the exact form \(c_0^{-a} U_f^a\). A fixed off-tree \(U_e>p_0\) then has actual gap at least \(c_0^{-a}(p_0^a-p_*^a)=:\kappa>0\). The complement \(G^c\) has exponentially small probability in \(n\) by the cut union bound in \(G(n,p_*)\); also \({\rm Tr} A\le mn\) on every environment, since all cost differences along MST exchanges are nonnegative. Thus any trace contribution restricted to \(G^c\) is negligible in expectation. On \(G\) the chosen tree is unique as a minimum for actual costs: every off-tree cost is strictly larger than its maximum path cost, either in the strictly increasing power part or above it.

Write \(b'=\beta c_0^{-a}\), so at critical inverse temperatures \(b'\asymp n^{1+a}\). Given \(\mathcal G\), for \(u_e=u\le p_*\), conditional integration gives
\[
 E(q_e\mid\mathcal G)\le \frac1{1-u}\int_u^{p_0}
       e^{-b'(v^a-u^a)}\,dv + \frac{e^{-\kappa\beta}}{1-u}.
\]
The last term times all path lengths is negligible uniformly (bounded by \(Cmn e^{-\kappa\beta}\)); hence omit it in the subsequent trace bounds, and call the first term \(q_0(u)\). Extend its integral to 1 and change variable \(y=v^a-u^a\), with \(dv=\gamma(u^a+y)^{\gamma-1}dy\). Since \(1-u\ge1-p_*>0\),
\[
 q_0(u)\le
 \begin{cases}
 C[(b')^{-1}u^{1-a}+(b')^{-\gamma}], & 0<a\le1,\\
 C\min((b')^{-\gamma},(b')^{-1}u^{1-a}), & a>1 .
 \end{cases} \tag{7}
\]
For the first line, bound \((x+y)^{\gamma-1}\le C_\gamma(x^{\gamma-1}+y^{\gamma-1})\) and integrate on \(y\ge0\); for the second line the same power is at most both \(x^{\gamma-1}\) and \(y^{\gamma-1}\).

For the other path coordinates, conditional on the rank permutation and \(V_j=u\), the earlier \(j-1\) values form the ordered iid-uniform sample on \([0,u]\). Hence
\[
 E\left[\sum_{i<j}e^{-b'(u^a-V_i^a)}\mid V_j=u,\pi\right]
 =\frac{j-1}{u}\int_0^u e^{-b'(u^a-v^a)}dv
 \le\frac{C_a j}{1+b'u^a}. \tag{8}
\]
Indeed \(u^a-v^a\ge\min(a,1)u^{a-1}(u-v)\), by the elementary power inequality \(1-z^a\ge\min(a,1)(1-z)\) for \(0\le z\le1\). The integral after division by \(u\) is at most \(\min(1,1/(\min(a,1)b'u^a))\). Each actual earlier path edge is one of these lower ranks. Conditional on \(\pi\) and \(V_j\), after the previous \(\mathcal G\) integration, the path sum is therefore bounded in expectation by \(1+C_aj/(1+b' V_j^a)\).

For any fixed real \(r\), and \(j\) large enough depending on \(r\), the beta density gives
\[
 E V_j^r=\frac{\Gamma(j+r)\Gamma(m+1)}
                 {\Gamma(j)\Gamma(m+1+r)}
 \le C_r(j/m)^r, \tag{9}
\]
with \(j+r>0\). This follows from the beta integral and uniform fixed-offset gamma ratio asymptotic plus enlarging constants for finitely many small \(j\).

## 4. Uniform trace tails, including singular lower endpoints

We establish that, at any fixed positive critical ratio \(\beta/\nu_n\to b\), the *integrated* trace contributions from off-tree maxima outside a fixed rescaled-label core can be made arbitrarily small, and that the total trace has bounded expectation. This is the crucial extra argument beyond uniform disorder.

### 4.1 Intermediate and late ranks

For \(j\ge n/8\), by (7)–(9),
\[
 E\left[q_0(V_j)
      \left(1+\sum_{i<j} e^{-b'(V_j^a-V_i^a)}\right)
       {\bf1}_{\{V_j\le p_*\}}\mid\pi\right]
 \le Cn^{-2}\bigl(1+(j/n)^K\bigr) \tag{10}
\]
for a fixed \(K=K_a<\infty\). More explicitly, the \((b')^{-1}u^{1-a}\) term produces bounds \((b')^{-1}(j/m)^{1-a}\) and \((b')^{-2}j(j/m)^{1-2a}\), respectively \(O(n^{-2}(j/n)^{1-a})\) and \(O(n^{-2}(j/n)^{2-2a})\). If \(a\le1\), the extra \((b')^{-\gamma}\) term produces \(O(n^{-(1+\gamma)})\) and \(O(n^{-(1+\gamma)}(j/n)^{1-a})\); since \(\gamma\ge1\), these are bounded by \(Cn^{-2}(1+(j/n)^K)\). If \(a>1\), use the \((b')^{-1}u^{1-a}\) part of the minimum. All negative powers are harmless for \(j/n\ge1/8\). Constants depend on \(b,a,p_*,c_0\) but not \(j,n\).

Let \(H_r\) be the graph of the first \(r\) edges in the uniform permutation. A pair assigned to rank \(j>r\) has endpoints disconnected at time \(r\). We claim that for \(r\ge Cn\), uniformly up to \(m\),
\[
 E\!\sum_{j>r}B_j\le C' m e^{-c r/n} . \tag{11}
\]
In any graph the number of disconnected unordered vertex pairs is at most \(n\) times the number of vertices in components of size \(\le n/2\): if there is a larger component, each disconnected pair has at least one endpoint outside it; otherwise the bound is trivial. Fix vertex \(v\). To have a component \(S\) of size \(k\le n/2\) containing \(v\), some spanning tree on \(S\) must be present in \(H_r\) and all \(k(n-k)\) cross edges absent. For a prescribed tree of \(k-1\) edges, the first event has probability at most \((r/m)^{k-1}\); conditional on it, the other \(r-k+1\) edge choices are a uniform subset of the remaining \(m-k+1\). The probability of no cross edge is at most \(\exp[-(r-k+1)k(n-k)/(m-k+1)]\), also valid if absence is impossible. For \(r\ge Cn\) with \(C\ge1\), this is at most \(\exp[-rk/(2n)]\). Cayley's formula, with one trivial tree for \(k=1\), then gives
\[
 P(|C_{H_r}(v)|\le n/2)
 \le\sum_{k=1}^{\lfloor n/2\rfloor}
 \binom{n-1}{k-1} k^{k-2}(r/m)^{k-1}e^{-rk/(2n)}.
\]
Use \(k^{k-2}/(k-1)!\le e^k\), \(nr/m\le C_1 r/n\), and sum the geometric series for sufficiently large \(r/n\), obtaining \(O(e^{-c r/n})\). This proves (11).

The integrated trace assigned to rank \(j\) is bounded by \(B_j\) times the expression in (10), independent of the permutation after the estimate. By (11), summing over ranks \(j>Rn\), in unit-width bins in \(j/n\), bounds its expectation by \(C\sum_{\ell\ge\lfloor R\rfloor}(1+(\ell+1)^K)e^{-c\ell}\to0\) as \(R\to\infty\), uniformly for large \(n\).

For ranks \(n/8\le j\le c_1 n/2\) with fixed \(c_1>1\), (10) is \(O(n^{-2})\) per assigned pair. The total assigned pair count by this rank is at most the number of already connected pairs in \(H_{\lfloor c_1n/2\rfloor}\), whose fraction of \(m\) converges in probability, hence expectation, to \(\rho(c_1)^2\) by the ER giant theorem and negligible square sum of non-giant sizes. Thus the expectation of this integrated early part is bounded by \(C\rho(c_1)^2+o(1)\), where \(C\) may be chosen uniformly for \(1<c_1<2\). Let \(c_1\downarrow1\).

### 4.2 Very early ranks and every \(\gamma<1\)

This proof avoids any claim that negative moments of the earliest order statistics all exist. For \(j\le n/8\), the expected sum of lengths of all off-tree paths whose maximum edge is at rank \(j\) is \(O(j/n)\). To prove, condition on the identity of the edge at rank \(j\). A path of length \(\ell\ge2\) through this edge is one of at most \(2\ell n^{\ell-1}\) oriented simple paths; its other \(\ell-1\) edges must all lie in the preceding uniform \((j-1)\)-subset of the remaining \(m-1\) edges. This occurs with probability at most \(((j-1)/(m-1))^{\ell-1}\). Each assigned off-tree endpoint pair corresponds to its unique path, of length at least two. Multiply by \(\ell\) and sum the expectation over \(\ell\ge2\); \(n(j-1)/(m-1)\le1/3\) for large \(n\), so the resulting geometric-polynomial sum is \(O(j/n)\), also covering \(j=1\) where it is zero.

After integrating off-tree gaps, each entire path contribution to trace is at most its length times \(q_0(V_j)\). The path-count estimate and numerical order statistics are independent, so early expected trace is bounded by
\[
 C\sum_{j\le n/8}(j/n)\, E[q_0(V_j){\bf1}_{\{V_j\le p_*\}}].
 \tag{12}
\]
For \(a\le1\), use (7),(9); each rank expectation is \(O(n^{-2})\) uniformly \(j\le n/8\), since nonnegative exponent \(1-a\), and \(\gamma\ge1\). Then (12) is \(O(n^{-1})\).

For \(a>1\), use \(q_0\le C(b')^{-\gamma}=O(n^{-1-\gamma})\) at all ranks. For \(j>J_a\) fixed sufficiently large that (9) applies to \(r=1-a\), use also \(E q_0\le C n^{a-3} j^{1-a}\). Finitely many first ranks contribute \(O(n^{-2-\gamma})\). Split the sum at \(L_n=\lceil n^{1-\gamma}\rceil\) (if \(L_n\) exceeds \(J_a\), which eventually holds). The part \(j\le L_n\) is \(O(n^{-2-\gamma}L_n^2)=O(n^{-3\gamma})\). For \(L_n<j\le n/8\), use the other bound, giving \(O(n^{a-4}\sum_{j>L_n}^{n/8}j^{2-a})\). If \(1<a<3\), this is \(O(n^{-1})\); if \(a=3\), \(O(n^{-1}\log n)\); if \(a>3\), it is \(O(n^{a-4} L_n^{3-a})=O(n^{-3\gamma})\) since \(a\gamma=1\). In all cases (12) tends to zero. Thus arbitrarily singular densities at zero do not alter the critical threshold or create a competing early-rank contribution.

### 4.3 Passing from ranks to numerical cutoffs

Equations (10)–(12), plus the exponentially negligible bad-MST and off-tree upper-tail parts, imply bounded expected trace. They also imply for fixed \(\delta>0\) sufficiently small and \(R\uparrow\infty\) that the integrated trace from numerical \(n u_e\notin[\delta,R]\) tends to zero in the sequential limit. Precisely choose \(\delta<1/16\). For \(j>n/8\), the event \(nV_j<\delta\) implies at least \(n/8\) of \(m\) independent uniforms are below \(\delta/n\), a binomial upper tail \(e^{-\eta n}\) (ceil/floor immaterial). After gap integration the expression is bounded by \(n\) per pair, since the conditional gap expectation is at most 1 and each path coordinate factor at most 1. At \(j\le n/8\) use (12). For upper cutoff \(nV_j>R\), split \(j>Rn/4\), handled by (11), and \(j\le Rn/4\), a binomial lower tail \(e^{-\eta_R n}\) for fixed \(R\) and large \(n\). Thus
\[
 \lim_{R\to\infty}\limsup_n
 E\sum_{e:\,nu_e\notin[\delta,R]}q_e
 \left(1+\sum_{f\in P_M(e),f\ne f_e}e^{-\beta(X_{f_e}-X_f)}\right)=0. \tag{13}
\]
Here the numerical \(u_e\) restriction is \(\mathcal G\)-measurable, so the gap integration is legitimate *before* splitting it by ranks. The rank cut estimates from 4.1 also show that maxima near the critical ER rank do not force any uncontrolled trace, though the numerical-cut statement itself already follows from (10)–(12) and (11).

## 5. Critical residual determinant and Poisson intensity

For \(nu_e\in[\delta,R]\) and on \(G\), all maximum path labels lie in the power zone for large \(n\). Equation (7) gives \(q_0(u_e)\le C_{\delta,R}n^{-2}\) (and exponentially small contribution from actual off-tree tail). By the elementary inequality preceding (8), for all path \(U_f\le u_e\),
\[
 b'(u_e^a-U_f^a)\ge d_{\delta,R} n^2(u_e-U_f)
\]
with \(d_{\delta,R}>0\) for all large \(n\), because \(b'\asymp n^{1+a}\) and \(u_e\asymp n^{-1}\). Integrate gaps first and apply the first assertion of (6) to the bound on the remaining sum. Thus the expected \(T_1\) contribution on this numerical core tends to zero. Outside the core use (13). Therefore
\[
 E T_1\longrightarrow0,\qquad E T_0=O(1),\qquad
 E\|A-A_0\|_1\longrightarrow0. \tag{14}
\]

The empirical rescaled maximum-label law has the deterministic limit
\[
 \frac1m\sum_{e\notin M}\delta_{n u_e}
     \ \xrightarrow{p}\ {\rm Law}(C) \quad\text{weakly}. \tag{15}
\]
Indeed its cumulative mass at fixed \(s\) equals the fraction of vertex pairs already connected in \(G(n,s/n)\), minus at most \(n-1\) tree pairs divided by \(m\). Kruskal's forest has the same components as the graph of all prior edges. The ER giant component theorem gives the limit \(\rho(s)^2\) by summing squared component sizes, including \(s\le1\) where the maximum component is \(o_p(n)\). This cumulative limit is continuous and proper; pointwise probability convergence on a finite continuity grid plus tail bounds yields weak convergence in probability.

On numerical core \(nu_e\in[\delta,R]\), conditional on \(\mathcal G\), the density of \(x=\nu_n d_e=n^{1+a}(U_e^a-u_e^a)\) for bounded \(x>0\) is
\[
 p_e(x)=\frac{\gamma (u_e^a+x/n^{1+a})^{\gamma-1}}{n^{1+a}(1-u_e)}
       =\frac{\gamma ((nu_e)^a+x/n)^{\gamma-1}}{n^2(1-u_e)}.
 \tag{16}
\]
For large \(n\) these bounded \(x\) correspond to \(U_e\le p_0\), so the formula is exact there even with arbitrary upper tails. Uniformly for bounded \(x\) and \(nu_e\in[\delta,R]\), \(n^2p_e(x)\to\gamma (nu_e)^{1-a}\) in the sense of a uniform difference tending to zero. By (15) and \(m/n^2\to1/2\), conditional sums of these probabilities against a bounded compactly supported test function converge in probability to the integral against constant rate \((\gamma/2)E[C^{1-a};\delta\le C\le R]\). Each individual probability is \(O(n^{-2})\), so conditional independence and the product Laplace-functional formula give local Poisson convergence on this restricted set: expand \(\log(1-y)=-y+O(y^2)\) for the independent small Laplace deficits. For the discarded maxima outside the numerical core, the expected number of gaps with \(\nu_n d_e\le D\) is at most \(e^{(\beta/\nu_n)D}\) times their expected sum of \(q_e\), hence tends to zero as \(R\to\infty\) by (13), since \(\delta<1\) is fixed. The restricted rate tends to \(I_\gamma\). Consequently
\[
 \sum_{e\notin M}\delta_{\nu_n d_e}\ \Longrightarrow\ \Pi_\gamma . \tag{17}
\]
On the negligible tie event, points at zero may occur; they do not affect local convergence. This proof gives convergence of annealed point processes, via the conditional Laplace functional tending in probability to the deterministic Poisson functional and bounded convergence of its expectation.

For any fixed gap cutoff \(D\), the relevant edges have distinct \(f_e\) with probability tending to one. On numerical core, each gap event has conditional probability at most \(C_{\delta,R,D}/n^2\) and different edges are conditionally independent. The conditional expected number of pairs sharing \(f_e\) is bounded by a constant times \(n^{-4}\sum_f |\{e:f_e=f\}|^2\), which tends to zero in probability by (6) and \(\sum_f|\{e:f_e=f\}|\le m\); it is uniformly bounded. Thus collision probability tends to zero. Outside numerical core the expected number of selected edges can be made arbitrarily small, as just shown; send \(R\to\infty\). Likewise the far trace \(E\sum_{e:\nu_n d_e>D}q_e\) tends to zero as \(D\to\infty\) after \(n\to\infty\). On the core and within the power zone use (16), now at all available \(x\), bounded by \(C_{\delta,R}n^{-2}(1+x)^{\max(\gamma-1,0)}\). Integrate \(e^{-(b/2)x}\) over \(x>D\), and sum at most \(m\) terms. Above the power zone, on \(G\), each \(q_e\) is at most \(e^{-\kappa\beta}\). Outside numerical core apply (13). This establishes the asserted sequential tail bound. Finally the same conditional density integration and (15), with bounded core and tails, show
\[
 E T_0\longrightarrow I_\gamma\int_0^\infty e^{-bx}dx=I_\gamma/b. \tag{18}
\]
For detail, on each finite numerical core and finite gap interval, the conditional sum converges in probability by uniform (16) and (15), is bounded by a constant and so expectations converge; discarded maxima and gap tails have arbitrarily small expectations. All limits are taken in legal order: \(n\to\infty\) at fixed cutoffs, then the two cutoffs to infinity.

## 6. Full Gibbs limits and energy moments

The conclusions now follow from the exact finite-swap and convexity mechanisms in the uniform critical-spectrum companion, with proofs recalled to specify scope. Fix \(D<\infty\), and let \(E_D=\{e:\nu_n d_e\le D\}\). With probability tending to one the associated maximum edges \(f_e\) are distinct. For every subset \(S'\subset E_D\), replacing the \(f_e,e\in S'\) by the inserted edges gives a spanning tree: the path-incidence matrix on the replaced rows is triangular with diagonal \(\pm1\) after sorting both lists by maximum uniform label (a path cannot contain a higher-label edge). Thus these distinct subset trees have exact excess \(\sum_{e\in S'}d_e\), with partition factor \(Z_D=\prod_{e\in E_D}(1+q_e)\). Their conditional mass \(Z_D/Z_*\) differs from one by at most
\[
 1-Z_D/Z_*\le \log Z_*-\log Z_D
 \le \|A-A_0\|_1+\sum_{e\notin E_D}q_e,
\]
using the diagonal of \(A_0\) and distinct maxima. By (14) and the far bound this tends to zero in probability in the sequential limit. Conditional on these subset trees, the Gibbs sample is an independent Bernoulli selection with probabilities \(q_e/(1+q_e)\). At fixed cutoff, (17) gives all finite subset probabilities, counts and scaled costs continuously (sorting continuous even with ties; the limiting process has no cutoff atom). The infinite Poisson subset probability vector exists since \(\sum_{x\in\Pi_\gamma}e^{-bx}<\infty\) almost surely; the probability of choosing any point beyond \(D\) tends to zero almost surely as \(D\to\infty\). Sorting nonexpansive in \(\ell^1\), the distance from the full finite tree vector to the sorted restricted normalized vector is at most \(2(1-Z_D/Z_*)\); the corresponding laws of counts and scaled energies have total variation distance at most \(1-Z_D/Z_*\). Hence joint weak convergence in distribution follows by bounded-Lipschitz approximation. The empty subset has maximal probability; boundedness yields moment convergence, and the Poisson product formula gives its expected limit \(\exp(-I_\gamma\int_0^\infty dx/(1+e^{bx}))=2^{-I_\gamma/b}\).

For each fixed rank \(k\), the \(k\) largest raw subset weights depend only on the first \(k-1\) ordered Poisson points, since the empty set and first \(k-1\) singleton weights exceed any subset containing a later point. Conditional on these first points and all increments after the next point, the next Poisson gap has a continuous exponential density and the denominator \(\prod(1+e^{-bx})\) is strictly decreasing continuously in this gap, while numerator is fixed. Thus the top-\(k\) cumulative probability has no atom at any fixed target \(w\); countable union and finite total mass give almost surely a continuity point of the quantile rank functional. This proves rank convergence. Independent thinning gives the stated annealed count/cost law.

For (4), for every finite list of \(t>0\), the arguments above at inverse temperatures \(t\nu_n\) yield joint convergence of \(F_n(t)=\log Z_*(t\nu_n)\) to \(F_\infty(t)=\sum_{x\in\Pi_\gamma}\log(1+e^{-tx})\), with a common process since the gaps do not depend on temperature. The finite functions are convex differentiable and \(-F_n'(t)=\nu_nD_{t\nu_n}\). The limit is differentiable on \(t>0\) by summability of \(x e^{-a'x}\) for any \(a'>0\). For \(t_n\to b\), bound \(F_n'(t_n)\) between the secants on \([b-2h,b-h]\) and \([b+h,b+2h]\), \(0<h<b/3\), valid for sufficiently large \(n\). For fixed \(h\) the secants converge jointly in law to those of \(F_\infty\), and as \(h\downarrow0\) both limiting secants converge almost surely to its derivative. The bounded-Lipschitz sandwich (or CDF sandwich at continuity points) proves the distributional derivative limit, giving the first assertion of (4).

The far-tail bound for \(T_0\) and (17) give \(T_0(t\nu_n)\Rightarrow\sum_{x\in\Pi_\gamma}e^{-tx}\); (18) matches its limiting expectation. Nonnegative convergence in distribution with convergent finite means implies uniform integrability, by bounded truncations. Together with \(ET_1\to0\), this gives uniform integrability of \(F_n(t)\le T_0+T_1\). Hence
\[
 EF_n(t)\to EF_\infty(t)
   = I_\gamma\int_0^\infty\log(1+e^{-tx})dx
   =\frac{I_\gamma\pi^2}{12t}.
\]
No moment of the cost distribution was assumed; differentiating the expectation at fixed \(n,t>0\) is nevertheless justified by the deterministic convexity bound \(|F_n'(s)|\le \log(\#\text{trees})/(s/2)\) for \(s>0\), since the secant at \(s/2,s\) bounds the negative derivative and the log partition lies between 0 and \(\log(\#\text{trees})\). Thus the deterministic convex functions \(EF_n\) have derivative expectations, and the same secant sandwich gives the second assertion of (4) as \(t_n\to b\). The evaluation of the integral follows by integrating the series of \(\log(1+e^{-x})\), with absolutely summable integrated magnitudes. The limiting quenched mean has finite positive expectation equal to the second limit, and is strictly positive/nondegenerate by the nonzero Poisson variance integral.

Finally \(\beta\mapsto Q_\beta(M)=1/Z_*(\beta)\) is monotone nondecreasing in every environment. Comparison with \(t\nu_n\) for each fixed \(t>0\) and then \(t\downarrow0\) or \(t\uparrow\infty\), using (2), proves the divergent-ratio conclusions. Conversely, if a ratio does not tend respectively to zero or infinity, a subsequence bounded below or above by a positive constant contradicts agreement going respectively to zero or one by the same monotone comparison and strictly intermediate finite-ratio limit. The rank implications follow since all probabilities are at most the MST mass and the MST is one tree of maximal mass.

## 7. Audit and limitations

Independent checks should focus particularly on the *order of conditioning*, estimates (10)–(13), the very early rank path counting with \(\ell\ge2\) (essential for all singular powers), and the conditional rare-gap density (16); all constants are allowed to depend on fixed \((c_0,\gamma,\varrho,b)\). Note that the Erdos–Rényi giant and rank-order inputs were already used explicitly in the uniform companion, and are credited dependencies. Source assumption (1) is exact local power, not merely a regular-variation asymptotic with unrestricted oscillating density; the latter is not claimed. The source's open diameter conjecture and general graph geometry are untouched. No formal Lean or expert verification is asserted. Direct WRS priority gate on 25 December 2026 (12,447 works): title/summary searches 'Gibbs spanning tree power law disorder exact agreement', 'minimum spanning tree Gibbs nonuniform disorder critical temperature', and full-text 'Kusz Makowiec power law disorder tree agreement' all returned zero. Exact primary thesis checked in PDF for Assumption 5.3.1 and Theorem 5.3.2; no external priority guarantee. Priority screening is provisional, and the theorem should not be represented as new for uniform disorder.
