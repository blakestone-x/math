# Exact sign rounding for fractional entrywise rank-one approximation: the Gillis–Vavasis hardness question for \(0<p<1\)

Internally reviewed research manuscript, 25 December 2026. Two independent mathematical reviews passed the exact predecessor; see Section 6. No external or machine-formal verification is claimed.

## Abstract

A single correlated sign rounding shows that, for each real exponent \(0<p\le1\), an optimal entrywise rank-one approximation to a sign matrix can itself be chosen to be a sign matrix. This remains true for arbitrary nonnegative weights and, more generally, for all entrywise nondecreasing concave losses vanishing at zero. If \(0<p<1\) and all weights are positive, every optimal rank-at-most-one matrix is already a sign matrix. The rounding exists for all real input factors and has a deterministic polynomial-bit implementation for rational input factors and weights. It therefore settles the rank-one \(\ell_p\)-LRA hardness direction for \(0<p<1\) explicitly suggested by Gillis and Vavasis in 2018, extending their known \(p=1\) theorem. For rational \(p\), the normalized sign-input threshold decision problem is NP-complete; arbitrary fixed real \(p\) has a polynomial-bit precision-oracle hardness statement. For \(p>1\) the sign-optimality property is false even for a \(2\times2\) sign matrix. No unrestricted higher-rank or \(1<p<2\) hardness claim is made here.

## 1. Prior and scope

Nicolas Gillis and Stephen A. Vavasis, *On the Complexity of Robust PCA and \(\ell_1\)-norm Low-Rank Matrix Approximation*, Mathematics of Operations Research 43(4) (2018), 1072–1084, DOI 10.1287/moor.2017.0895, arXiv:1509.09236v2, Theorem 1 proves hardness of the infinity-to-one norm of a sign matrix; Theorems 2–3 prove that rank-one entrywise \(\ell_1\) approximation has a sign optimum on such matrices and is NP-hard. At the end of §6, p.13 printed number / PDF p.14, they explicitly propose extending their rank-one technique to prove hardness for \(0<p<1\). This is the stated direction answered here, by a different, short correlation rounding. The original \(p=1\) theorem and hardness reduction are prior results and are not claimed as novel. Their separate high-rank question \(r=\min(m,n)-2\) is not resolved in this note.

Frank Ban, Vijay Bhattiprolu, Karl Bringmann, Pavel Kolev, Euiwoong Lee and David P. Woodruff, *A PTAS for \(\ell_p\)-Low Rank Approximation*, SODA 2019, DOI 10.1137/1.9781611975482.47, arXiv:1807.06101, provides approximation algorithms for \(0<p<2\) and approximation hardness in other exponent/rank regimes, including conditional \(1<p<2\) hardness and \(p>2\) high-rank hardness. These do not imply the weighted rank-one exact sign conclusion below. The earlier \(\ell_\infty\) rank-one question was separately settled by Gillis–Shitov, arXiv:1706.00078. Those results are not duplicated. Recent arXiv:2604.22699, *Entrywise Low-Rank Approximation and Matrix \(p\to q\) Norms via Global Correlation Rounding*, concerns a separate additive approximation program; no claim of first use of correlated rounding in low-rank approximation is made.

## 2. Weighted exact rounding theorem

Let \(A\in\{-1,1\}^{m\times n}\), where \(m,n\ge1\). Let \(w_{ij}\ge0\) be arbitrary finite weights, which may be zero. For each coordinate let \(\phi_{ij}:[0,\infty)\to[0,\infty)\) be finite, nondecreasing and concave, with \(\phi_{ij}(0)=0\). Define
\[
 L_A(u,v)=\sum_{i,j}w_{ij}\phi_{ij}(|A_{ij}-u_i v_j|),\quad u\in\mathbb R^m,\ v\in\mathbb R^n.
\]
**Theorem 1.** For every real pair of factors \(u,v\), there exist sign vectors \(s\in\{-1,1\}^m,t\in\{-1,1\}^n\) for which \(L_A(s,t)\le L_A(u,v)\). In particular
\[
 \inf_{u,v} L_A(u,v)=
 \min_{s,t}\sum_{i,j}w_{ij}\phi_{ij}(2)\mathbf 1\{A_{ij}\ne s_i t_j\}.
\]
The infimum is attained by a rank-one sign matrix. No existence assumption on a general minimizer is needed.

The assumptions on the losses can equivalently be weakened to monotonicity, \(\phi(0)=0\), and the chord bound \(\phi(x)\ge (x/2)\phi(2)\) for \(0\le x\le2\); concavity is only used to deduce this bound. Concave losses can be different for every entry and need not be continuous at zero. The zero function causes no difficulty.

### Proof

We construct a finite family of jointly distributed fair signs with correlation determined by positive magnitude ratios. For every nonzero \(u_i\), attach the real position \(x_i=\log|u_i|\). For every nonzero \(v_j\), attach the position \(y_j=-\log|v_j|\). Form the sorted list of distinct positions \(z_1<\cdots<z_\ell\) (if none, all signs below are independent fair). Choose \(X_1\) uniformly in \(\{-1,1\}\); for each gap choose an independent sign \(B_k\) with
\[
 \mathbb E B_k=e^{-(z_{k+1}-z_k)},\qquad X_{k+1}=X_k B_k.
\]
This is a finite construction; no existence result for a continuous process is required. Every \(X_k\) is fair, and, for \(z_k\le z_l\),
\[
 \mathbb E X_kX_l=\prod_{h=k}^{l-1} e^{-(z_{h+1}-z_h)}
 =e^{-(z_l-z_k)}.
\]
The empty product for coincident positions equals one. This is also the usual two-state sign telegraph process observed at those positions.

Round \(u_i\ne0\) to \(s_i=\operatorname{sgn}(u_i) X(x_i)\) and \(v_j\ne0\) to \(t_j=\operatorname{sgn}(v_j)X(y_j)\), using the same sign for equal positions. Each zero factor receives an independent fair sign, independent of everything else. These signs are shared across the relevant row or column; independence of different errors is neither assumed nor needed.

Fix one entry with both factors nonzero and let \(r=|u_i v_j|>0\). The rounded product preserves the original product's sign with probability
\[
 q(r)=\frac{1+\exp(-|\log r|)}2
     =\frac{1+\min(r,r^{-1})}2.
\]
The new error magnitude is either zero or two. We compare its expectation under the corresponding loss \(\phi=\phi_{ij}\) to the old deterministic loss.

If \(A_{ij}\) has the same sign as \(u_iv_j\), the old error is \(|1-r|\), and the new expected loss is \((1-q(r))\phi(2)\). For \(0<r\le1\), \(1-q(r)=(1-r)/2\), exactly the chord coefficient. For \(r\ge1\), \(1-q(r)=(1-r^{-1})/2\le(r-1)/2\), and if \(r-1\le2\) the chord bound proves the inequality. If \(r-1>2\), monotonicity gives \(\phi(r-1)\ge\phi(2)\), which also suffices.

If the sign is opposite, the old error is \(1+r\) and the new expected loss is \(q(r)\phi(2)\). For \(0<r\le1\) one has \(q(r)=(1+r)/2\), so the chord bound applies. For \(r\ge1\) the old error is at least two and \(q(r)\le1\), so monotonicity applies. Finally, if a factor is zero, old error is one and the rounded product is fair (independent factor signs in this case); its expected loss is \(\frac12\phi(2)\le\phi(1)\) by the chord bound. This covers every entry and every degeneracy.

Multiply by nonnegative \(w_{ij}\) and sum. The expected rounded loss is at most the original loss. Its support is finite sign pairs, so at least one outcome does at least as well as its expectation. This proves the theorem and its exact optimization identity. Since sign pairs are a subset of all real factors, the infimum must equal the finite sign minimum; there is no limiting nonattainment issue.

## 3. Exact fractional loss and complete endpoint boundary

Take \(\phi(x)=x^p\) with \(0<p\le1\), or common positive multiples absorbed into the weights. Then
\[
 \min_{\operatorname{rank}B\le1}\sum_{ij}w_{ij}|A_{ij}-B_{ij}|^p
 =2^p \min_{s,t}\sum_{ij} w_{ij}\mathbf1\{A_{ij}\ne s_i t_j\}.
\]
This applies to all real dimensions and all sign matrices, including arbitrary zero weights. Every rank-at-most-one real matrix has a vector outer-product representation, including the zero matrix, so no rank convention has been silently altered.

For \(0<p<1\) all the one-coordinate inequalities in §2 are **strict** when \(r\ne1\). For \(0<r<1\), the chord is strictly below \(x^p\) at every \(0<x<2\); for \(r>1\) and equal target sign, the coefficient bound is strict for \(r-1>0\) or the larger error exceeds two, and the opposite sign error is strictly larger than two. At \(r=0\), \(2^{p-1}<1\). At \(r=1\), both sign cases are exact. Thus if any positive-weight entry of a candidate optimum has magnitude different from one, the expected rounded cost is strictly smaller; this contradicts optimality. In particular when every weight is positive all optimal rank-at-most-one matrices are sign matrices. More generally their magnitudes equal one on every positive-weight entry. For \(p=1\) the theorem asserts existence, not that all optimizers must be sign matrices.

This range is exact as a universal sign-minimizer assertion. For \(p>1\), take
\[
 A=\begin{pmatrix}1&1\\1&-1\end{pmatrix}.
\]
Every rank-one sign product has an even number of negative entries (product of its four entries one), whereas \(A\) has product minus one. Thus at least one entry disagrees, and one disagreement is attainable, so its smallest sign-product loss is \(2^p>2\). The rank-one real matrix \(\begin{pmatrix}1&1\\0&0\end{pmatrix}\) has loss two. Therefore no sign-product optimum exists in this instance. This is not a claim of polynomial-time solvability outside the sign-rounding regime.

For data with factorizable positive entry magnitudes \(A_{ij}=\alpha_i\beta_j S_{ij}\), \(\alpha_i,\beta_j>0\), \(S_{ij}\in\{-1,1\}\), divide factors by these scales. The \(p\)-loss then reduces to the same theorem with weights \(w_{ij}\alpha_i^p\beta_j^p\). It yields an optimum \(B_{ij}=\alpha_i\beta_j s_i t_j\). This is optional direct scaling, not a claim about arbitrary unrelated entry magnitudes.

## 4. Efficient deterministic rounding

The proof is also a deterministic postprocessing algorithm, given rational factors and rational nonnegative effective weights \(c_{ij}=w_{ij}\phi_{ij}(2)\). It never computes logarithms. Sort the distinct positive rational magnitudes in the combined list \(\{|u_i|:u_i\ne0\}\cup\{|v_j|^{-1}:v_j\ne0\}\) and regard the logs as labels. For successive magnitudes \(a<b\), the mean of the sign transition is exactly the rational number \(a/b\). Unconditioned pair correlation is the ratio of the smaller magnitude to the larger.

Generate no random bits: in order fix the first sign and successive signs by the conditional-expectation method. At any stage the conditional expected sign-disagreement objective is explicitly a rational sum: both positions already fixed contribute their actual indicator, both positions in the future retain the pair correlation ratio because the intervening increments are independent of the past, and when one position is fixed the future sign has expectation equal to the current last fixed sign times the ratio of the corresponding current and future magnitude. The fixed sign from the earlier coordinate multiplies this expectation. The deterministic sign factors \(\operatorname{sgn}(u_i)\operatorname{sgn}(v_j) A_{ij}\) are included in each expected disagreement, using probability \((1-\mathbb E[A_{ij}s_i t_j])/2\). Independent signs assigned to zero factors can be fixed after the nonzero positions by the same rule. If a position's earlier sign happens to have already been fixed because of coincidence, it is a single shared variable and not fixed separately.

At each choice, the current conditional expected cost equals the weighted average of its two possible continuations; choose the lower-cost continuation. The transition probabilities at distinct finite positive magnitudes lie strictly between zero and one, so both choices are admissible. If all factors vanish use only independent fair signs. Iteration makes the final cost no greater than the initial expectation. One may compute each conditional cost directly in O(mn) rational arithmetic operations, for at most m+n sign variables, plus sorting and comparisons. Every needed correlation is a ratio of two input magnitudes, not a long product of computed decimals. Rational bit lengths of sums of at most mn rational products are polynomial in the encoded input length. Thus arithmetic and bit complexity are polynomial. For uniform power loss \(\phi(x)=x^p\), the common factor \(2^p\) can be removed and the effective weights \(w_{ij}\) are rational even if \(p\) is not computable. With unweighted input, the algorithm only requires rational factor magnitudes and sign comparisons. This is a rounding of any supplied feasible approximation, not a polynomial-time algorithm to find optimal factors.

## 5. Complexity and representation details

The unweighted optimum is exactly \(2^p h(A)\), where
\[
 h(A)=\min_{s,t}\#\{(i,j):A_{ij}\ne s_it_j\}
     =\frac{mn-\max_{s,t}s^\top A t}{2}.
\]
The maximum is \(\|A\|_{\infty\to1}\): for fixed t, choose signs of \(At\); and the maximum over the cube t is attained at a vertex by convexity. Gillis–Vavasis Theorem 1 directly proves NP-hardness for explicitly given sign matrices. This earlier theorem is the only complexity reduction we need. The minimum discrepancy h is an integer. Hence for all \(0<p<1\), exact minimization of entrywise rank-one p-power loss is NP-hard even on explicit unweighted sign matrices. The same conclusion for p=1 is their previous result. If \(p\) is a fixed positive rational ≤1, the threshold decision with input integer k and comparison to \(2^p k\) is NP-complete (equivalently compare the normalized optimum to k). NP membership is by the sign vectors giving h≤k; NP-hardness follows from the norm reduction. Rational p makes the threshold an algebraic number of fixed degree and a compact exact representation; one need not represent all real matrices by certificates. The theorem does not assert NP membership of arbitrary real-valued thresholds and arbitrary real input matrices.

For any fixed real \(0<p\le1\), including one not stipulated to have a computable exact representation, consider an oracle returning a dyadic rational within \(2^{-K}\) of the optimum value for any sign matrix and precision integer K. Input size includes K written in unary, and output length is polynomial in K and matrix encoding (the optimum is between 0 and 2mn). For the fixed \(2\times2\) matrix above the optimum is exactly \(2^p\); query it and the input matrix at precision \(K=\lceil\log_2(16(mn+1))\rceil\). Let its approximate value be \(\hat c\) and the approximate input optimum \(\hat z\). Write \(c=2^p\in(1,2]\), \(z=ch\), \(h\le mn\). Then \(\hat c\ge1-2^{-K}\ge1/2\) and
\[
 \left|\frac{\hat z}{\hat c}-h\right|
 \le\frac{|\hat z-z|+h|\hat c-c|}{\hat c}
 \le 2(1+mn)2^{-K}\le1/8.
\]
Round to the nearest integer to recover h exactly, via two polynomial-cost queries and polynomial-bit rational computation. This gives a precise polynomial-time oracle reduction for every fixed real p, without pretending that an arbitrary real exponent or its algebraic representation can be encoded as a finite input. In particular for all conventional rational fixed p, even logarithmic precision suffices for NP-hardness on sign data. If the evaluator returns the norm \((\sum|A-B|^p)^{1/p}\) rather than power loss, the displayed numerical oracle assertion is not automatically an assertion for noncomputable p; the exact optimization statement is identical because the transformation is increasing, and for computable fixed rational p polynomial-bit power conversion is standard.

The proof above is independent of any conjectured complexity result for \(1<p<2\), and the known SODA 2019 and other loss regimes should not be described as newly solved by it. More general nonconstant weights permit signed bipartite mismatch instances, but already the unweighted sign case gives the claimed hardness.

## 6. Priority and validation

Direct WRS live catalog (12,447 papers) queries exact arXiv1509.09236, Gillis Vavasis, rank-one sign matrix approximation, low-rank approximation hardness, and low rank approximation p norm identified no matching theorem. The nearest titles P011262 weighted rank-one graph parameters, P011249 rank-two nonnegative approximation, P011238 binary power factorizations concern distinct settings. Direct Hexagon 9,531 works searches Gillis Vavasis and rank-one low-rank approximation zero. Internal GitHub exact source ID zero. Conventional targeted searches identified prior p=1 and p=infinity hardness, Ban et al. SODA2019 and recent additive approximation as cited, not this fractional rank-one sign-optimality result. Direct EvidencePress release catalog (454 visible articles) showed no title or summary matches for Gillis, Vavasis, rank-one approximation, low-rank matrix approximation, or entrywise approximation. These searches are bounded and do not settle priority. The source explicitly suggested the \(0<p<1\) hardness direction, and its \(p=1\) theorem is credited. No novelty claim is made for that endpoint. Two separate internal skeptical mathematical reviews passed the exact predecessor (16,535 UTF-8 bytes, SHA-256 0c6f13d9ac580489aa7d841a9f6528a1f4699b97baedd7f7a110f330507da5ed): Recovery4 independent audit, 7,888 bytes, SHA-256 bb522bc09e83e9597d81d2c4ad8ae68758596da97136375cbb5ec5373d5ac100 (Gillis-Vavasis-Fractional-Entrywise-Rank-One-Approximation-Recovery4-Cold-Audit-20261225.md); Director independent audit, 1,417 bytes, SHA-256 1fb211768baa5a758c0cd0d03da2f5a891f388f399fedc1ee6bb5db4285b8fa5 (Gillis-Vavasis-Fractional-LRA-Director-Independent-Cold-Audit-20261225.md). This revision changes only review status and the supplementary direct priority-gate record; the mathematical text is unchanged. No Lean formalization or external review is claimed.

**End of manuscript.**
