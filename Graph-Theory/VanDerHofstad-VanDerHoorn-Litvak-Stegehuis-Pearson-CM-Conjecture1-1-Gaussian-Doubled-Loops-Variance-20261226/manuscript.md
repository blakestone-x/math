# Gaussian Pearson assortativity in the configuration model: full Conjecture 1.1 and corrected conditional variance

Candidate for independent mathematical and priority audits. Source R. van der Hofstad, P. van der Hoorn, N. Litvak, C. Stegehuis, *Limit theorems for assortativity and clustering in null models for scale-free networks*, Adv. Appl. Probab.52 (2020),1035–1084, DOI10.1017/apr.2020.42, arXiv:1712.08097. Published author copy https://ris.utwente.nl/ws/portalfiles/portal/282573833/limit_theorems.pdf. Conjecture1.1 (7), p1041, predicts a Gaussian mixture limit for sqrt(n)r_n; Lemma1.1 (8) gives a purported random limiting conditional variance. We show the limit is instead a single Gaussian with variance 2/μ, and identify the missing reversed orientation term in the source's Eq(50). The full Gaussian theorem is an application of the classical fixed-point-free-involution combinatorial CLT, credited below; no first claim about that general CLT. We use the literal source Eq(2), which explicitly counts loops twice, not another convention.

## Theorem

Let G_n be the ordinary multigraph configuration model with iid nonnegative integer degrees D of regularly varying tail P(D>x)=L(x)x^(−γ), 1<γ<2, and μ=E[D]>0. Use any one-stub parity correction. Define actual d_v, N=Σd_v. With the Pearson assortativity r_n defined by source Eq(2), and arbitrary value 0 if the denominator vanishes, one has

$$
\sqrt n\,r_n \Rightarrow \mathcal N(0,2/\mu),
\qquad
n\,\operatorname{Var}(r_n\mid d_1,\ldots,d_n)\xrightarrow{P}2/\mu.
$$

In fact the conditional standardized laws converge to that Gaussian in probability in Kolmogorov distance. Thus this answers Conjecture1.1 for the exact source model and gives a deterministic, not nontrivial random, limiting variance. The corrected variance statement is stronger than the published asymptotic tightness. This is a correction candidate, not an accepted journal erratum.

## 1. Exact rank-one matching representation

Label all N stubs, attach to stub s the degree a_s of its incident vertex, and let π be a uniformly chosen fixed-point-free involution of [N], the matching permutation. Every edge with two distinct vertices contributes twice to Σ_s a_s a_{π(s)}, once for each direction. Every self-loop contributes twice as well, on its two stubs. This is exactly the numerator's first term in source Eq(2). Write b_s=a_s−\bar a, \bar a=N^{-1}Σ_s a_s, S_2=Σ_s b_s², S_4=Σ_s b_s^4, M=\max_s |b_s|. Direct expansion gives

$$
r_n=\frac{\sum_s b_s b_{\pi(s)}}{S_2},
\qquad
S_2=\sum_v d_v^3-\frac{(\sum_vd_v^2)^2}{N}.
$$

Indeed Σ_s b_s=0 and π is a permutation, so centering subtracts exactly (Σ_vd_v²)²/N. Conditional mean of the matching sum Y=Σ b_s b_{π(s)} is −S_2/(N−1), since π(s) is uniform on all other labels. Consequently E[r_n|d]=−1/(N−1) whenever S_2>0.

## 2. Deterministic matching theorem and exact variance

We first give a useful deterministic criterion valid for arbitrary real stub marks b_s summing to zero and S_2>0. As even N→∞, if

$$
\sqrt N\, M^2/S_2\longrightarrow0,
$$

then sqrt(N)Y/S_2 converges to N(0,2), and N Var(Y)/S_2²→2.

For the proof use the symmetric zero-diagonal matrix e_{st}=b_s b_t for s≠t, e_{ss}=0. Its off-diagonal row sum is r_s=−b_s² and total R=−S_2. Apply the exact row-centering

$$
\widehat e_{st}=e_{st}-\frac{r_s+r_t}{N-2}
+\frac{R}{(N-1)(N-2)}\quad(s\ne t),\qquad
\widehat e_{ss}=0.
$$

The new row sums are zero. The matching statistic changes only by deterministic −R/(N−1), since each label is used exactly once as row and once as column. The correction matrix A=e−\widehat e is orthogonal to every symmetric zero-diagonal zero-row-sum matrix under the ordered Frobenius inner product: its off-diagonal entries are the sum of one row term, one column term and a constant. Thus e decomposes orthogonally into \widehat e and A. Directly,

$$
\sum_{s,t}\widehat e_{st}^{\,2}
=S_2^2-S_4-\frac{2 S_4}{N-2}
+\frac{S_2^2}{(N-1)(N-2)}.
$$

To verify this formula, Σe²=S_2²−S_4 and
⟨e,A⟩=2Σ_s r_s²/(N−2)−R²/((N−1)(N−2)), with Σr_s²=S_4. Orthogonality gives the stated subtraction. Since S_4≤M² S_2, and M²/S_2→0 under the criterion, the Frobenius square is asymptotic to S_2². Also max|\widehat e_{st}|≤M²+2M²/(N−2)+S_2/((N−1)(N−2))=O(M²), as S_2≤NM².

The exact conditional variance formula for a uniform fixed-point-free involution and symmetric zero-diagonal, zero-row-sum matrix is

$$
\sigma^2=\operatorname{Var}Y
=\frac{2(N-2)}{(N-1)(N-3)}\sum_{s,t}\widehat e_{st}^2
\sim 2S_2^2/N.
$$

This is Ghosh, *L^p bounds for a combinatorial central limit theorem with involutions*, arXiv:0905.1150, Eq(9) (https://arxiv.org/pdf/0905.1150). For an independent direct verification, write Yhat=2Σ_{s<t}\widehat e_{st}I_{st}. The single-edge variance is p−p², p=1/(N−1); distinct edges sharing one label have covariance −p²; disjoint distinct edges covariance q−p² with q=1/((N−1)(N−3)). Let H=Σ_{s<t}\widehat e_{st}². The sum of products over unordered edge pairs sharing a label equals −H, by expanding each squared zero row sum. The total sum over all distinct unordered edge pairs is −H/2 because total edge weight is zero. Hence the disjoint-edge product sum is H/2. Dividing the variance by4 gives (p−p²)H+2p²H+(q−p²)H=(p+q)H. Recalling ordered Frobenius square=2H yields the displayed formula.

For the CLT apply Ghosh Theorem2.1 at p=∞, which bounds Kolmogorov distance of (Y−E Y)/σ from standard normal by K∞ (Σ_{s≠t}|\widehat e_{st}|³)/(Nσ³), for N≥9 and positive variance. This bound is at most

$$
K_\infty\frac{\max|\widehat e_{st}|}{\sigma}
\frac{\sum\widehat e_{st}^{\,2}}{N\sigma^2}
\le K'\sqrt N\,M^2/S_2.
$$

The ratio in the middle is bounded uniformly by the exact variance formula. Thus the CLT follows under the stated deterministic criterion. The exact mean −S_2/(N−1) makes the shift after scaling sqrt(N)/S_2 vanish. This proves the deterministic criterion. An alternative credited theorem is Goldstein arXiv:math/0511510 Theorem2.6, covering cycle-type-invariant permutations with no fixed points; row-centered array here satisfies its hypotheses.

## 3. Checking the criterion from the source degree law, without extra moments

Write d_max=max_v d_v. The law of large numbers gives N/n→μ. Since nP(D>K√n)→∞ for each fixed K>0 by regular variation and γ<2, independence gives P(d_max≤K√n)→0. Thus d_max/√N→∞ in probability.

Also (Σd_v²)²/(NΣd_v³)→0. Here is a proof needing only finite mean and infinite third moment. For fixed T≥1, split Σd² into degrees ≤T and >T. The first is ≤TN; divided by sqrt(NΣd³) it tends to zero in probability since Σd³/N→∞. This divergence follows by the weak law for the bounded truncations D³∧B, followed by B→∞; the parity addition cannot decrease it. For the second part Cauchy–Schwarz gives

$$
\frac{\sum_{d_v>T}d_v^2}{\sqrt{N\sum_v d_v^3}}
\le \sqrt{\frac{\sum_{d_v>T}d_v}{N}}.
$$

At any fixed integer T the one-stub parity change alters the numerator by at most T+1 if the vertex crosses the threshold and otherwise by at most1, independently of which vertex is chosen. The iid LLN therefore makes the right side converge to sqrt(E[D 1_{D>T}]/μ), which vanishes as T→∞. Combining both pieces proves the desired ratio tends to zero. In particular S_2∼Σd³≥d_max³ with probability tending to one. More precisely, P(S_2≥(1/2)d_max³)→1.

As all a_s lie between0 and d_max, M≤d_max. Thus on that event sqrt(N)M²/S_2≤2sqrt(N)/d_max→0 in probability, proving the deterministic criterion conditionally. The preceding variance asymptotic and Kolmogorov bound are deterministic inequalities conditional on degrees; hence standardized matching fluctuations are asymptotically normal in probability over the degree sequences. Since N/n→μ, the claimed conditional law for sqrt(n)r_n follows (Kolmogorov distance between Gaussians is continuous as the mean and positive variance converge). Taking expectations of bounded conditional probabilities gives the unconditioned CLT. The exact formula gives the conditional variance convergence independently, so no appeal to uniform integrability of unconditioned r_n² is required.

## 4. Why the source's random variance differs

Source p1038 after Eq(2) explicitly states that self-loops are counted twice (confirmed also by Eq47 and the Appendix A.1 identity E X_ii=d_i(d_i−1)/(N−1)). Let J_{st} indicate unordered distinct stubs s,t at vertex i are matched. Then X_ii=2Σ_{s<t}J_{st}; equivalently X_ii=Σ_{s≠t}J_{st}. In this ordered sum every indicator occurs in two identical orientations. In computing its second moment the ordered pairs of ordered stub indices (s,t),(t,s) contribute the same as (s,t),(s,t). Hence the exact variance is

$$
\operatorname{Var}(X_{ii}\mid d)=
\frac{2(d_i)_2}{N-1}
+\frac{(d_i)_4}{(N-1)(N-3)}
-\frac{(d_i)_2^2}{(N-1)^2}.
$$

Indeed in E X_ii² there are two identical-orientation choices per ordered pair, and exactly (d_i)_4 ordered disjoint stub quadruples. All overlapping but distinct unordered edges have zero joint indicator. The diagonal mean squared uses the exact (d_i)_2. Source Eq(50) uses only (d_i)_2/(N−1) in its first term; its final subtractand also uses d_i^4 rather than the exact (d_i)_2². The latter affects lower-order terms, but the missing orientation halves the leading self-loop variance from 2d_i²/N to d_i²/N when d_i→∞ and d_i/N→0. For example at d_i=2, X_ii is twice the Bernoulli event of those two stubs being paired, so its variance is exactly4p(1−p), p=1/(N−1). The corrected formula gives this directly, whereas Eq(50) does not.

The published leading off-diagonal contribution Eq(49), counted four times, is 4/(μ) times Σ_{i<j}d_i³d_j³/(Σd³)². Correct diagonal contribution is 2/(μ) times Σ_i d_i^6/(Σd³)². Adding gives 2/μ because 2Σ_{i<j}d_i³d_j³+Σ_i d_i^6=(Σd³)². Our full matching variance computation in §2 avoids any reliance on individual remainder bounds, proving that this corrected total limit is exact. The published Lemma1.1 (8) instead has (2−S_{γ/6}/S_{γ/3}²)/μ; the ratio of stable variables is positive almost surely, so is genuinely different. No claim is made for a model where loops are deliberately counted once in an otherwise different Pearson formula.

## 5. Scope and literature

Primary published author PDF direct: Eq(2) p1038 double-loop convention; Conjecture1.1 Eq(7) p1041; Lemma1.1 Eq(8) same page; §3.5 Eq(50), p1063 orientation issue. The source's written conjecture allows some random variance, so a deterministic positive variance is a complete stronger answer, not a disproof of the written Gaussian-limit assertion. It corrects the separate specific variance lemma.

The matching CLT and exact variance formula are credited to S. Ghosh, arXiv:0905.1150, Theorem2.1 and Eq(9), and the related L. Goldstein arXiv:math/0511510 Theorem2.6. No claim of novelty for those general theorems. The new source-specific result is their adaptation to actual double-loop Pearson degree correlation and the simple large-degree criterion. Conventional searches for exact source conjecture, Pearson configuration-model asymptotic Gaussian variance, and indexed aiXiv did not identify an exact prior solution; author source and prior tool gate should be independently reviewed. Distinct from the companion §2.1 deleted-edge conjecture. No ECM, simple-graph conditional, or unconditioned moment-convergence claim, independent human review or Lean claim.
