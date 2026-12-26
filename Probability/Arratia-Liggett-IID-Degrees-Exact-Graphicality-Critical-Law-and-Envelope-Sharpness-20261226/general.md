# Exact all-critical-tail graphicality probability, without summable tail discrepancy

**Current verification status (26 December 2026):** two independent cold mathematical audits passed. Exact frozen source SHA256 `42f1259ae2ea87819b496b413cdcb606b54776b16de9ae6b52616a657a09edce`; editorial status update only, mathematical proofs unchanged. External acceptance and novelty provisional.

December 26, 2026. Mathematical candidate companion to the summable-tail theorem. R. Arratia and T. M. Liggett, Annals of Applied Probability 15 (2005), 652–670, DOI 10.1214/105051604000000693, arXiv:math/0504096, https://arxiv.org/pdf/math/0504096, theorem part (c), requires both local mass comparison and summable absolute discrepancy between critical tail and c/n. Their result gives only nontrivial limit points. This companion removes both conditions and gives an exact asymptotic probability formula under the bare critical hypothesis, including a deterministic criterion describing all subsequential limits. It does not assert that one limiting probability always exists under this weaker hypothesis. Classical order-statistic and Erdős–Gallai ingredients credited to source. Ordinary author/title and critical graphicality searches found original and later summaries retaining only its limit-point statement; no exact stronger moving probability formula identified. Source-ID and author-term internal repo search clear. Priority provisional, independent two independent cold mathematical reviews passed. No claim on noncritical regimes or configuration-model realizations.

## 1. Statement

Let D>0 be integer-valued, with iid copies D_1,...,D_n, and assume only
\[
 F(t):=P(D\ge t),\qquad tF(t)\to c\in(0,\infty)\quad(t\to\infty).
\tag{1}
\]
For real x≥1 define the deterministic residual
\[
 b(x)=\sum_{t=1}^{\lfloor x\rfloor}(F(t)-c/t).
\]
Let E_i independent rate-one exponentials, Γ_i=Σ_{k≤i}E_k, and
\[
 S_j=\sum_{i=1}^j(\Gamma_i^{-1}-i^{-1}),\quad S_\infty=\lim_{j\to\infty}S_j.
\]
The series converges absolutely almost surely, as in the summable-tail theorem. Define a completely specified auxiliary probability depending on n and F,
\[
 \begin{split}
 Z_{n,j}&=cS_j+b(n)-b(n/j)-b(j),\\
 Q_n(D)&=P\left(\max_{1\le j\le\lfloor\sqrt n\rfloor}Z_{n,j}\le0\right).
 \end{split}
\tag{2}
\]
Then
\[
 \boxed{\ P((D_1,\ldots,D_n)\text{ is graphical})
     =\frac{1+\chi^n}{2}Q_n(D)+o(1),\qquad
       \chi=E[(-1)^D].\ }
\tag{3}
\]
In particular (2) determines the exact asymptotic probability even if it oscillates. It contains no random n-sample statistics, only one universal independent exponential sequence and the deterministic tail profile. The same formula without the parity factor gives probability of satisfying every Erdős–Gallai inequality. We also give a scalar deterministic drift criterion for all subsequential limits below. Under summability, this reduces to the previously established single limit q(D) and sharp attainable range.

## 2. Uniform deterministic correction of top-j sums

Use the Pareto-like reference Y=max(1,⌊c/U⌋) coupled with D by the same uniform U through its monotone quantile map. Write G(t)=P(Y≥t), equal to c/t for all sufficiently large integer t; both F,G≤C/t. For iid pairs, denote by M_n(i),Y_n(i) the common decreasing rank order, and
\[
 N_D(t)=\sum_{i=1}^n1_{\{D_i\ge t\}},
 \quad N_Y(t)=\sum_{i=1}^n1_{\{Y_i\ge t\}}.
\]
The elementary exact identity
\[
 \sum_{i\le j}M_n(i)=\sum_{t\ge1}\min(j,N_D(t))
\tag{4}
\]
and its Y counterpart are valid even if mean infinite (finite sample values finite almost surely).

We claim uniformly all integer ranks 1≤j≤n,
\[
 \frac1n\sum_{i\le j}(M_n(i)-Y_n(i))
 =\sum_{t=1}^n [\min(j/n,F(t))-\min(j/n,G(t))]+o_P(1),
\tag{5}
\]
where o_P(1) bounds the maximum of absolute errors. Proof: fix δ∈(0,1) and T=⌊δn⌋. For t≤T, min(j,x) is 1-Lipschitz, so the expected absolute uniform error upon replacing the two empirical counts by means in (4), after dividing by n, is at most
\[
 n^{-1}\sum_{t\le T}(\sqrt{nF(t)}+\sqrt{nG(t)})
 \le C\sqrt{\delta}.
\tag{6}
\]
For the larger t, use
\[
 \begin{split}
 \frac1n\sum_{t>T}|\min(j,N_D(t))-\min(j,N_Y(t))|
 &\le n^{-1}\sum_{t>T}|N_D(t)-N_Y(t)|\\
 &\le n^{-1}\sum_{i=1}^n|(D_i-T)_+-(Y_i-T)_+|.
 \end{split}
\tag{7}
\]
The right-hand side tends to zero in probability for each fixed δ. Indeed under common quantile increasing uniforms U_(i)=Γ_i/Γ_{n+1}, each fixed rank satisfies M_n(i)/n→c/Γ_i and Y_n(i)/n→c/Γ_i almost surely. For the D quantile this follows directly from F(t)~c/t, which implies D(U)/(c/U)→1 as U↓0 (sandwich integer inverse between (1±ε)c/U). The number of sample values exceeding T in either series is tight by Markov, since mean count≤C/δ. Their rankings coincide. On event that at most K in either series exceed T, the right side in (7) is bounded by sum of K fixed-rank normalized absolute differences, tending to zero. First n→∞ then K→∞ proves assertion. The deterministic high-t sum for T<t≤n is also o(1), uniformly j, bounded by Σ_{T<t≤n}|F(t)−G(t)|=o(1) at fixed δ, because each difference=o(1/t) and the harmonic range has bounded total. Combining (6), (7), Markov, and finally δ↓0 proves (5). This handles nonintegrable absolute quantile corrections, not a summability argument.

## 3. Exact deterministic drift on relevant ranks

Write a=j/n and t_0=c/a=cn/j. For every fixed B>0, uniformly 1≤j≤B√n,
\[
 \sum_{t\le n}\big[\min(a,F(t))-\min(a,G(t))\big]
 =b(n)-b(n/j)+o(1).
\tag{8}
\]
To prove it, note t_0≥(c/B)√n→∞. Fix ε∈(0,1/2); for all sufficiently large t, F(t)/(c/t)∈[1−ε/2,1+ε/2], G(t)=c/t. If t≤(1−ε)t_0 and t large, both tails ≥a and their min difference vanishes. The finitely many small t also have both tails>a for large n (F(t)>0 follows from unbounded tail, and a≤B/√n). If t≥(1+ε)t_0 both tails ≤a; min difference is F(t)−c/t. In the remaining multiplicative window around t_0, absolute error in comparing the min difference to (F(t)−c/t)1_{t>t_0} is bounded by |F(t)−c/t| per t. Its sum, restricted t≤n, tends uniformly to zero, since the relative discrepancy sup_{t≥(1−ε)(c/B)√n}|tF(t)−c|→0 and the harmonic sum of the window is bounded by a constant depending on ε. Integer rounding at threshold changes at most one discrepancy tending to zero. This proves the left side equals
\[
 b(n)-b(\min(n,t_0))+o(1).
\]
Finally b(\min(n,t_0))−b(n/j)→0 uniformly since n/j∈[√n/B,n], and the two arguments have ratio bounded above and below by positive constants depending only on c. In general, from F(t)−c/t=o(1/t),
\[
 \sup_{x,y\ge L:\ A^{-1}\le x/y\le A}|b(x)-b(y)|\to0
 \quad(L\to\infty)
\tag{9}
\]
for every fixed A≥1 by the bounded harmonic sum between the arguments. This proves (8), including t_0≥n cases by clamping.

## 4. Random rank cutoff and the moving margin

The exponential order-statistic representation gives, exactly as in the summable-tail proof,
\[
 \sup_{j\le B\sqrt n}\left|
    n^{-1}\sum_{i\le j}Y_n(i)-c\sum_{i\le j}\Gamma_i^{-1}
 \right|\to0
\]
in probability, since each Y_n(i) differs from cΓ_{n+1}/Γ_i by ≤1, the reciprocal harmonic sum is O(log n) almost surely, and Γ_{n+1}/n−1=O_P(n^{-1/2}). Combine with (5),(8), so the D upper sums on all relevant ranks are cΣΓ_i^{-1}+b(n)−b(n/j)+o_P(1) uniformly.

Also E[min(j,D)^2]≤Cj, and the independent truncated summands are bounded by j. Bernstein and a union bound over j≤B√n show that their empirical means differ from m_j=Σ_{t≤j}F(t)=cH_j+b(j) by o_P(1) uniformly. This requires no summability. Hence the Erdős–Gallai margin from §2 of the summable theorem, divided by n, differs uniformly on relevant ranks from Z_{n,j} in (2): explicitly it is n^{-1}Σ_{i≤j}M_n(i)−n^{-1}Σ_i min(j,D_i)+j/n.

Recall exact deterministic EG reduction to L_n=max{j:M_n(j)≥j}, by monotone nondecreasing right-minus-left margin beyond L_n, and simplified right side Σ_i min(j,D_i)−j up to L_n. In fact
\[
 L_n/\sqrt n\to\sqrt c
\]
in probability. If k≈a√n for fixed a>0, N_D(k) has mean nF(k)~(c/a)√n and variance ≤mean=O(√n). The event L_n≥k is N_D(k)≥k; Chebyshev yields probability→1 when a<√c and →0 when a>√c. Thus with probability→1 both L_n and ⌊√n⌋ belong to [A_0√n,A_1√n] for fixed constants 0<A_0<A_1. On this entire band, sup difference of Z_{n,j} values is o_P(1): S_j→S∞ almost surely uniformly in the tail, and two b(j) values, or two b(n/j) values, differ by o(1) uniformly by (9). Therefore the maximum over j≤L_n differs by o_P(1) from the maximum over 1≤j≤⌊√n⌋. The actual normalized maximum EG margin differs from
\[
 \mathcal Z_n:=\max_{1\le j\le\lfloor\sqrt n\rfloor}Z_{n,j}
\tag{10}
\]
by o_P(1) in the common order-statistic coupling.

## 5. Uniform anti-concentration

Since (10) has a moving law, fixed-limit continuity is not enough. Instead condition on E_2,E_3,... and let x=1/E_1. Its density on x>0 is x^−2 e^(−1/x), bounded by 4e^−2. If x′>x, then every summand 1/Γ_i is nondecreasing in x, and the first increases exactly x′−x. Consequently for every n, all functions Z_{n,j}(x) and their maximum increase by at least c(x′−x), independently of the remaining exponential realization. The preimage of an interval of length 2ε under \mathcal Z_n therefore has diameter at most 2ε/c. Integrate the bounded conditional density to get
\[
 \sup_n P(|\mathcal Z_n-a|\le\epsilon)\le 8e^{-2}\epsilon/c
\tag{11}
\]
for every real a. In particular the actual EG inequality event A_n differs in probability by o(1) from {\mathcal Z_n≤0}, using (10) approximation and first n→∞ then ε↓0. This proves P(A_n)=Q_n(D)+o(1).

## 6. Parity despite the moving threshold

For fixed J≥1 and n large with J≤√n, replace S_j by S_{min(j,J)} in (2) and take the same maximum. The change is at most c sup_{j≥J}|S_j−S_J|, tending to zero almost surely as J→∞ since the series converges absolutely. Hence uniformly in n sufficiently large, by (11), the approximate event differs from {\mathcal Z_n≤0} in probability tending to zero as J→∞. For fixed J, now replace each cS_j with j≤J by n^{-1}Σ_{i≤j}M_n(i)−cH_j in the approximation. Their difference tends to zero in probability under the common quantile representation by fixed-rank convergence; no summability needed. This further approximate event B_{n,J} depends only on the top J sampled degrees and deterministic drift values. For each ε>0,
\[
 \limsup_nP(A_n\triangle B_{n,J})
 \le P(c\sup_{j\ge J}|S_j-S_J|>\epsilon)+C_c\epsilon
\]
(with harmless rescaling of ε). Let J→∞ then ε↓0.

If |χ|<1, remove last ⌊√n⌋ labeled iid variables and define B'_{n,J} using the top J retained values but the same original n normalization/drift. With probability≥1−J⌊√n⌋/n, none of removed labels belongs to original top J ranks after exchangeable tie-breaking, so B' agrees. The removed parity factor has expectation χ^{⌊√n⌋}, independent of B' and retained variables. Hence E[1_{B_{n,J}}(-1)^{Σ D_i}]→0 for fixed J. Approximation above gives same for A_n. Therefore P(graphical)=P(A_n)/2+o(1) in mixed parity. When |χ|=1 parity deterministic, giving (3) all cases.

## 7. Scalar drift description of every subsequential limit

The moving probability (2) is already complete and directly computable using finite exponential samples and deterministic F. A useful alternative isolates a single deterministic scalar sequence. By (9), choose any slowly increasing integer J_n→∞ with J_n≤√n and
\[
 \sup_{1\le j\le J_n}|b(n)-b(n/j)|\to0.
\tag{12}
\]
Such a choice exists by diagonalization: for every fixed integer J the supremum over j≤J tends to zero by (9), so choose increasing n thresholds before raising J. Define
\[
 M_0=\sup_{j\ge1}(cS_j-b(j))\in\mathbb R\cup\{+\infty\},\quad
 \beta_n=\max_{J_n\le j\le\lfloor\sqrt n\rfloor}
       [b(n)-b(n/j)-b(j)].
\tag{13}
\]
We can and do choose J_n≤floor(√n) so range nonempty eventually. Along any subsequence with extended-real limit β_n→β∈[−∞,+∞], the maximum over j≤J_n of (2) tends almost surely to M_0, by (12) and increasing finite suprema (J_n need not strictly monotone; tending∞ suffices). On j≥J_n the random term cS_j differs uniformly from cS∞ by o(1) almost surely, so maximum over this portion tends to cS∞+β with natural extended-real convention. Consequently
\[
 Q_n(D)\longrightarrow q_\beta(D):=
 P\{\max(M_0,cS_\infty+\beta)\le0\}.
\tag{14}
\]
When β=+∞ this is zero; when β=−∞ it is P(M_0≤0). The event boundary at zero has probability zero: conditional x=1/E_1, all finite or infinite harmonic expressions have uniform slope lower bound c, by convergence of reciprocal series for every fixed x>0 on a full-measure remaining-sequence event. A supremum of such expressions retains this lower slope wherever finite, so the max in (14) equals zero for at most one x. If it is +∞ then indicator is just zero, and if β=−∞ omit that term. This justifies probability convergence by dominated convergence. The same anti-concentration can alternatively be inherited from (11). Every sequence of n has a subsequence along which β_n converges in the extended-real compactification, so (14) describes every Q_n limit point; every subsequential β limit conversely gives that Q limit. For mixed parity multiply by 1/2, and for deterministic odd parity restrict to even n to obtain actual potentially nonzero limits. If b(j) converges to finite b, (12) automatic for suitable J_n, β_n→−b since all three arguments tend∞ uniformly on range j≥J_n; M_0≥cS∞−b, so (14) recovers exactly q(D) in the summable theorem. Thus even conditional convergence of signed discrepancies (without absolute summability) suffices for existence and the same exact q law and strict range proof.

## Scope

This is an exact asymptotic formula for the entire pure critical tail condition (1). It does not assert all sequences have one limit, or a formula based solely on c. The leading stochastic part is universal, and every additional obstruction is captured by deterministic b-profile and the finite-rank inequalities. Explicit examples of nonunique limit probabilities are a separate investigation. No local mass or finite mean condition; no claims for uniform graphical-degree conditioned graph beyond existence.
