# Linear-size approximate supports for positive nonsymmetric diagonal spectral-radius maximization

Blake Stone — January 1, 2027

## Abstract

For arbitrary positive, not necessarily symmetric, matrices with entry ratio at most \(R\), the unit-simplex diagonal spectral-radius maximum has a rationally certified \((1+\varepsilon)\) approximation supported on \(O(R/\varepsilon)\) coordinates. Enumerating the corresponding simplex grid yields a deterministic \(n^{O(R/\varepsilon)}\) relative approximation scheme, improving the exponential-in-\(1/\varepsilon\) support bound of our preceding general nonnegative tropical-additive scheme in this restricted positive regime. The dependence on \(1/\varepsilon\) in support size cannot be improved in order even when \(R=2\). A parameterized clique reduction rules out an efficient PTAS (an EPTAS) unless FPT equals W[1]; under ETH its exponent cannot be \((1/\varepsilon)^{1-\delta}\) for any fixed \(\delta>0\), by the recent parameterized gap-clique theorem; under Gap-ETH it cannot even be \(o(1/\varepsilon)\). The older symmetric identity, unrestricted clique hardness, no-FPTAS result and simplex-grid methods are credited; these are not claimed new.

## 1. Objective and exact antecedents

For a nonnegative \(n\times n\) matrix \(M\) put
\[
 \Delta_n=\{y\in\mathbb R^n:y_i\ge0,\ \sum_i y_i=1\},\qquad
 v(M)=\max_{\gamma\in\Delta_n}\rho(\operatorname{diag}(\gamma)M). \tag{1}
\]
Kjellson–Tegling [1, Proposition 2, equation (3)] relate this abstract spectral-radius optimization to their robustness measure. Their current revision v2, December 5, 2026, states in the closing section that scalable computational techniques remain a future direction. Their Section III explicitly cites Dasaratha–Golub–Shah [2] for equal-weight maximum-clique support in the undirected adjacency special case and notes the resulting hardness indication. Their Theorem 4, equation (5), credits Elsner–Hadeler [3] for the positive-matrix reciprocal ratio formula
\[
 v(M)=\left[\min_{y\in\Delta_n}F_M(y)\right]^{-1},\qquad
 F_M(y)=\sum_i\frac{y_i}{(My)_i}\quad(M>0). \tag{2}
\]
Neither the spectral formulation, the reciprocal ratio formula, nor the clique connection is new.

Our prior December 28 manuscript [4] proves a deterministic additive approximation scheme for **all** nonnegative matrices, with support and enumeration exponent \(\exp(O(1/\varepsilon))\) at relative-to-tropical-upper-bound additive accuracy \(\varepsilon\). It already implies a relative PTAS when the objective is bounded below by a fixed positive fraction of that upper bound. In particular positive bounded-entry-ratio matrices belong to that regime; hence existence of a PTAS is not a new claim. We substantially improve the approximation-support and running-time dependence for this positive class. The same previous manuscript's Section 6 explicitly derives the symmetric identity, Motzkin–Straus formula for strictly positive matrices in \([1,2]\), and no-FPTAS result. Its closing qualification does not assert the no-EPTAS refinement below. The ordinary-rank exact algorithm and parameterized hardness in our December 25 manuscript [5] concern a different parameter.

All statements here concern (1) for explicit finite rational matrices, not a controller synthesis procedure, validation of any system, or computing the magnitude matrix of a transfer-function representation.

## 2. Main theorem

**Theorem 1 (relative certified approximation with linear support).** Let all entries satisfy \(0<a\le M_{ij}\le b\), set \(R=b/a\ge1\), and fix \(0<\varepsilon\le1\). Let
\[
 k=\left\lceil\frac{1+2R}{\varepsilon}\right\rceil.
\]
There is a probability vector \(\gamma\) supported on at most \(\min(n,k)\) coordinates such that
\[
 \rho(\operatorname{diag}(\gamma)M)
 \ \ge\ \frac{v(M)}{1+\varepsilon}. \tag{3}
\]
For rational \(M,a,b,\varepsilon\), one can compute rational \(L>0,\gamma\) such that
\[
 \rho(\operatorname{diag}(\gamma)M)=L,\qquad
 L\le v(M)\le(1+\varepsilon)L \tag{4}
\]
in at most \(n^{O(R/\varepsilon)}\operatorname{poly}(\text{input bit length})\) time for fixed \(R,\varepsilon\). In particular the exponent in the dimension is linear in the stated ratio/accuracy parameter. No symmetry assumption is imposed. We prove the bound by direct empirical rounding of the rational objective in (2).

**Theorem 2 (limits of approximation).** Even restricted to positive symmetric matrices with entries in \(\{1,2\}\):
- For every \(0<\varepsilon\le1/4\), some dimension requires support of size at least \(c/\varepsilon\) for (3), for an absolute \(c>0\).
- Existence of an EPTAS, meaning a \((1+\varepsilon)\) approximation in time \(f(1/\varepsilon)n^C\) times a polynomial in the input bit length with absolute exponent \(C\), would imply FPT \(=\) W[1].
- Under the Exponential Time Hypothesis (ETH), for every fixed \(0<\delta<1\) no relative approximation has running time \(f(1/\varepsilon)n^{(1/\varepsilon)^{1-\delta}}\) times a polynomial in the input bit length, uniformly in \(n,\varepsilon\), for any computable \(f\). This uses the 2024/2025 gap-clique theorem [10]. Under the stronger Gap-ETH assumption no such scheme has running time \(f(1/\varepsilon)n^{o(1/\varepsilon)}\), by [11]. The corresponding standard no-FPTAS conclusion is already in [4], and is recalled, not claimed new.

The support lower bound matches the \(1/\varepsilon\) dependence of Theorem 1 for fixed \(R\). The time exponent is conditionally near-optimal under ETH and order-optimal under Gap-ETH for fixed \(R=2\); the stronger assumption is explicitly distinguished. No optimal dependence on \(R\), and no all-nonnegative relative scheme, are claimed.

## 3. Proof of the approximation scheme

We recall the constructive form of (2), including probability vectors with zero coordinates. For any \(y\in\Delta_n\), every \(q_i=(My)_i>0\). Let \(F=F_M(y)>0\) and
\[
 \gamma_i=\frac{y_i/q_i}{F}. \tag{5}
\]
Then \(\gamma\in\Delta_n\) with exactly the support of \(y\), and \(\operatorname{diag}(\gamma)My=y/F\). On that support, \(y\) is strictly positive and the row-sum similarity by \(\operatorname{diag}(y_i)\) gives the principal matrix Perron radius exactly \(1/F\). All rows outside this support vanish, so the full radius is the same. This gives \(\rho=1/F\) and the upper bound \(1/F\le v(M)\). Conversely any maximizing \(\gamma\) and its nonnegative Perron vector \(y\) normalized to sum one give, on \(\{y_i>0\}\), \(y_i/q_i=\gamma_i/v(M)\). Consequently \(F_M(y)\le1/v(M)\), proving (2) and attainment. This argument and its more general treatment of zeros were already given in [4]; here positivity is important for the rounding, not for this algebra.

Let \(y\) minimize \(F_M\). Sample independent indices \(I_1,\ldots,I_k\) from distribution \(y\), and let \(\widehat y=k^{-1}\sum_{j=1}^k e_{I_j}\). The exact empirical cost is
\[
 F_M(\widehat y)=\frac1k\sum_{j=1}^k \frac1{(M\widehat y)_{I_j}}. \tag{6}
\]
All denominators are in \([a,b]\). To bound the expectation, use exchangeability and condition on \(I_1=i\), with \(y_i>0\). Put
\[
 \mu=(My)_i,\qquad
 Z=(M\widehat y)_i=\frac{M_{ii}+\sum_{j=2}^k M_{i I_j}}k,\qquad
 \delta=Z-\mu.
\]
Conditionally the \(k-1\) random entries are independent, take values in \([a,b]\), and have mean \(\mu\). Thus
\[
 \mathbb E\,\delta=(M_{ii}-\mu)/k,\qquad
 \mathbb E\,\delta^2=\frac{(k-1)\operatorname{Var}(M_{iI})+(M_{ii}-\mu)^2}{k^2}
 \le\frac{b\mu}{k}+\frac{b^2}{k^2}. \tag{7}
\]
For the variance bound we used \(\mathbb E M_{iI}^2\le b\,\mathbb E M_{iI}=b\mu\), which is stronger than using a uniform \(b^2\) bound. The deterministic self-entry can have any value in \([a,b]\); no deletion of the sampled index or independence of numerator and denominator is presumed.

The following identity holds exactly for positive \(Z,\mu\):
\[
 \frac1Z=\frac1\mu-\frac{\delta}{\mu^2}+
                         \frac{\delta^2}{\mu^2 Z}.
\]
Using \(Z\ge a\), \(\mu\ge a\), and \(M_{ii}\ge0\), equations (7) give
\[
 \begin{split}
 \mathbb E[1/Z\mid I_1=i]
 &\le \frac1\mu+\frac1{k\mu}+\frac{b}{ak\mu}
       +\frac{b^2}{ak^2\mu^2}\\
 &\le \frac1\mu\left(1+\frac{1+2R}{k}\right),
 \qquad k\ge R.
 \end{split} \tag{8}
\]
Indeed the last term relative to \(1/\mu\) is \(b^2/(a k^2\mu)\le R^2/k^2\le R/k\). The choice of \(k\) in Theorem 1 ensures \(k\ge R\) and \((1+2R)/k\le\varepsilon\).

Average (8) over \(i\) with weights \(y_i\), and then use (6). We obtain
\[
 \mathbb E F_M(\widehat y)
 \le \left(1+\frac{1+2R}{k}\right)F_M(y)
 \le (1+\varepsilon)\min_{\Delta_n}F_M.
\]
In particular some empirical distribution of \(k\) indices satisfies this bound (the collection of possible empirical distributions is finite). Formula (5) now gives (3) with support at most \(k\). This derivation uses only expectation of the empirical reciprocal, not a simultaneous concentration bound for every row.

For a deterministic algorithm enumerate the empirical vectors with denominator \(k\), at most \(n^k\) ordered samples. For each, compute the objective exactly over its at most \(k\) supported coordinates; only the corresponding principal submatrix is needed. Select one minimizing the exact rational value, set \(L=1/F_M(\widehat y)\), and recover \(\gamma\) by (5). Positivity makes all divisions legitimate. The proof gives the certified two-sided interval (4), and the algebraic identity gives exact objective value for the returned candidate, so no numerical eigenvalue calculation or condition-number sensitivity analysis is needed. For fixed \(k\), the \(O(k^2)\) rational summation and division operations use polynomial bit complexity in the rational input length. For variable \(k\) their bit overhead is polynomial in \(k\) and input length (a sum of \(k\) rational entries requires at most the sum of their denominator bit lengths). One can use the ratio of the maximum and minimum positive input entries for \(R\); a supplied smaller bound is not needed. The number of multiset vectors is \(\binom{n+k-1}{k}\), and the simpler ordered enumeration bound suffices. If \(n=1\) the answer is immediate. This proves the algorithm and its stated complexity.

Compared to the general theorem [4], which must trim costly low-denominator rows and then round using an exponential cutoff, positivity with bounded ratio permits the direct expectation estimate (8). Its support exponent is \(O(R/\varepsilon)\) rather than exponential in reciprocal accuracy. Classical polynomial-simplex grid PTAS results [6] and their sampling proofs [7] are relevant antecedents, but \(F_M\) is a sum of \(n\) rational terms with different linear denominators rather than a polynomial of bounded fixed degree. We do not claim the grid idea as new.

## 4. Support-optimality and parameterized limitations

For completeness we recall the symmetric equivalence from [4, Section 6] and [5, Section 3]. If \(M=M^T\ge0\),
\[
 v(M)=\max_{y\in\Delta_n}y^TMy. \tag{9}
\]
For any \(\gamma\in\Delta_n\), its diagonal spectral radius equals the largest eigenvalue of the symmetric nonnegative \(\operatorname{diag}(\sqrt{\gamma})M\operatorname{diag}(\sqrt{\gamma})\), by the determinant identity for \(AB,BA\) (valid with zero coordinates). Choose a unit nonnegative Perron vector \(w\) and set \(z_i=\sqrt{\gamma_i}w_i\). Then \(z^TMz=\rho\), while \(\sum z_i\le1\) by Cauchy–Schwarz. If \(\rho>0\), renormalizing \(z\) into the simplex preserves its support inside \(\operatorname{supp}\gamma\) and cannot decrease its nonnegative quadratic value. The other inequality follows by the choice \(\gamma=y,\ w_i=\sqrt{y_i}\) in the Rayleigh quotient. Thus (9) holds, including zeros. On a restricted support the same assertion holds by applying (9) to the principal submatrix.

Take now \(M=2J_n-I_n\), with entries in \(\{1,2\}\); then \(y^TMy=2-\sum_i y_i^2\). The unconstrained maximum is \(2-1/n\) and the maximum on any support of size at most \(k\le n\) is \(2-1/k\). If (3) is to hold for this matrix, then
\[
  (1+\varepsilon)(2-1/k)\ge 2-1/n,
  \qquad \frac{1+\varepsilon}{k}\le 2\varepsilon+1/n.
\]
Take \(n\ge1/\varepsilon\), so the right side is at most \(3\varepsilon\). Necessarily \(k\ge (1+\varepsilon)/(3\varepsilon)\). If the support is the whole set, this inequality remains valid (with \(k=n\)). This proves the support lower bound for a fixed entry ratio \(R=2\). It is consistent with the exact-rank examples of [5]; the quantitative approximation-order obstruction is the scope here.

For the parameterized lower bounds, let \(G\) be a simple undirected graph with adjacency \(A_G\); take \(M=J_n+A_G\), in \(\{1,2\}\). By (9) and the classical Motzkin–Straus formula [8],
\[
 v(M)=2-\frac1{\omega(G)}. \tag{10}
\]
This formula, the ordinary NP-hardness and the no-FPTAS consequence already appear in [4]. Given a clique target \(h\ge2\), YES (\(\omega\ge h\)) and NO (\(\omega\le h-1\)) are separated in (10) by
\[
 \Delta_h=(2-1/h)-(2-1/(h-1))=\frac1{h(h-1)}.
\]
Set \(\varepsilon=\Delta_h/8\). Any usual feasible lower-value \((1+\varepsilon)\) approximation has \(L\ge v/(1+\varepsilon)\ge v-2\varepsilon\) and \(L\le v\), since \(v<2\). Threshold at the midpoint of the two endpoints separates YES and NO. Even a two-sided relative guarantee with the same \(\varepsilon\) separates them, as the absolute error is at most \(2\varepsilon\). A returned feasible optimizer can be reduced to a certified value by the guarantee's ordinary value output (or in the symmetric setting by standard rational eigenvalue approximation with smaller than \(\Delta_h/8\) error). This reduction uses explicit matrices with constant-size entries and size \(O(n^2)\). If a proposed EPTAS had time \(f(1/\varepsilon)n^C\) times polynomial input length, this would yield a fixed-parameter tractable algorithm for Clique parameterized by \(h\), contrary to W[1]-hardness unless FPT \(=\) W[1]. For the ETH claim use the standard consequence that Clique cannot be solved in \(f(h)n^{o(h)}\) time under ETH [9]. For clarity, the ETH implication can also be seen by the standard reduction from sparse 3-SAT: divide its \(O(N)\) clauses into \(h\) groups, enumerate the satisfying assignments of the \(O(N/h)\) variables within each group, and connect choices from distinct groups precisely when they agree on common variables. The resulting graph has at most \(h2^{O(N/h)}\) vertices and has an \(h\)-clique exactly for satisfiable inputs. An \(f(h)n^{o(h)}\) algorithm, taking the arbitrarily large group count \(h\) fixed before \(N\to\infty\), would violate the sparse form of ETH (equivalent by the sparsification lemma). Since \(1/\sqrt{\varepsilon}=\Theta(h)\), a scheme with the exponent \(o(1/\sqrt{\varepsilon})\) would contradict that consequence. The polynomial input-bit factor only changes the dimension exponent by a constant. This proves the conditional lower bounds of Theorem 2.

**Sharper lower bound via gap clique.** The exact-Clique reduction above has accuracy proportional to \(h^{-2}\). Modern gap-clique hardness enables a target proportional to \(h^{-1}\), yielding a substantially sharper exponent. In particular Guruswami–Lin–Ren–Sun–Wu [10, actual Theorem 1.1, p. 3, footnote 1] show under ETH that, for any fixed positive approximation fraction and computable \(f(h)\), the parameterized gap-clique problem needs \(f(h)n^{h^{1-o(1)}}\) time. Their formulation explicitly includes the gap decision between a graph with an \(h\)-clique and one without even an \(h/2\)-clique. In particular, for each fixed \(0<\delta<1\) that gap cannot be decided in time \(f(h)n^{h^{1-\delta}}\). Under the stronger Gap-ETH assumption, Chalermsook et al. [11, actual Theorem 5.1, p. 20] establish constants \(\delta_0,r_0>0\) such that for every \(h\ge r\ge r_0\), distinguishing \(\omega(G)\ge h\) from \(\omega(G)<r\) is impossible in \(O_{h,r}(n^{\delta_0 r})\); take \(r=\lfloor h/2\rfloor\).

For this gap reduction use the same \(M=J_n+A_G\) and (10). If \(\omega(G)\ge h\) then \(v(M)\ge2-1/h\); if \(\omega(G)<h/2\), then \(v(M)\le2-2/h\). The separation is at least \(1/h\). Choose \(\varepsilon=1/(8h)\). A positive approximate value with multiplicative error at most \(1+\varepsilon\), either one-sided feasible or two-sided, has absolute error at most \(2\varepsilon=1/(4h)\) because \(v(M)<2\). Thus threshold at \(2-3/(2h)\) separates the promised instances. Even if one uses \(\omega(G)\le h/2\) in the no-case, this remains valid.

If such a spectral approximation ran in \(f(1/\varepsilon)n^{(1/\varepsilon)^{1-\delta}}\) times polynomial input length, its substitution at \(1/\varepsilon=8h\) would give a gap-clique algorithm of time \(f(8h)n^{O(h^{1-\delta})}\). For all large \(h\) the exponent here is at most \(h^{1-\delta/2}\), contradicting [10]. The factor \(f(8h)\) is an allowed computable parameter prefactor. Likewise a running time \(f(1/\varepsilon)n^{o(1/\varepsilon)}\) would give \(f(8h)n^{o(h)}\), contradicting [11] once the exponent is below \(\delta_0\lfloor h/2\rfloor\). The fixed polynomial input factor is absorbed in the same estimates. This proves the stronger accuracy-exponent bounds in Theorem 2.

These bounds already hold at entry ratio at most two. Thus for fixed \(R=2\) the \(n^{O(1/\varepsilon)}\) scheme is near-optimal in the exponent under ETH and order-optimal in the exponent under Gap-ETH. The gap hypotheses and exact-Clique distinction are kept separate; no unconditional exponential-time lower bound or precise best leading constant in the exponent is asserted.

## References and precise scope

[1] C. Kjellson and E. Tegling, *Computing Robustness to Sparse Diagonal Uncertainty*, arXiv:2609.14445v2, 5 December 2026, https://arxiv.org/html/2609.14445v2 , related DOI 10.1109/LCSYS.2026.3759334. Proposition 2, §III clique discussion, Theorem 4 / equation (5), §VI scalability discussion.

[2] K. Dasaratha, B. Golub, A. Shah, *Equity Pay in Networked Teams*, arXiv:2308.14717, https://arxiv.org/abs/2308.14717 ; direct author manuscript https://bengolub.net/wp-content/uploads/2023/09/equity.pdf , Theorem 2. The graph optimizer connection is already credited by [1].

[3] L. Elsner, K. P. Hadeler, *Maximizing the spectral radius of a matrix product*, Linear Algebra and its Applications **469** (2015), 153–168, DOI 10.1016/j.laa.2014.10.046. Reciprocal ratio formulation and gradient minimization are prior; we could verify the abstract and [1]'s direct attribution, not the full Elsevier body. No novelty claim about that formulation.

[4] Blake Stone, *Dimension-independent additive approximation for diagonal spectral-radius maximization*, 28 December 2026, immutable https://github.com/blakestone-x/math/blob/116d7d12904685412e4e77ff51487350c73018ca/Optimization/Kjellson-Tegling-Spectral-Radius-Tropical-Scale-Additive-PTAS-20261228/README.md . Sections 2–5: general nonnegative tropical additive PTAS, exponential support bound; Section 6: symmetric equivalence, relative symmetric PTAS and no-FPTAS for \([1,2]\) matrices. This theorem is explicitly a quantitative refinement in a restricted positive class; no duplicate named question count.

[5] Blake Stone, *Rank bounds and parameterized complexity of a nonnegative spectral-radius maximum*, 25 December 2026, https://github.com/blakestone-x/math/blob/116d7d12904685412e4e77ff51487350c73018ca/Optimization/Kjellson-Tegling-Abstract-Matrix-Spectral-Radius-Rank-Complexity-20261225/manuscript.md . Ordinary-rank support and W[1]-hardness for rank, distinct from accuracy parameter.

[6] E. de Klerk, M. Laurent, P. A. Parrilo, *A PTAS for the minimization of polynomials of fixed degree over the simplex*, Theoretical Computer Science **361** (2006), 210–225, https://www.mit.edu/~parrilo/pubs/files/DeKlerk-Laurent-Parrilo-final.pdf . Classical rational simplex-grid approximation.

[7] E. de Klerk, M. Laurent, Z. Sun, *An alternative proof of a PTAS for fixed-degree polynomial optimization over the simplex*, arXiv:1311.0173, https://arxiv.org/abs/1311.0173 . Classical probabilistic rounding antecedent; the present reciprocal expectation estimate is separate.

[8] T. S. Motzkin, E. G. Straus, *Maxima for graphs and a new proof of a theorem of Turán*, Canadian Journal of Mathematics **17** (1965), 533–540.

[9] J. Chen, X. Huang, I. A. Kanj, G. Xia, *Strong computational lower bounds via parameterized complexity*, Journal of Computer and System Sciences **72** (2006), 1346–1367. Standard Clique lower bound \(f(h)n^{o(h)}\) under ETH used only for that conditional claim.

[10] Venkatesan Guruswami, Bingkai Lin, Xuandi Ren, Yican Sun, Kewen Wu, *Almost Optimal Time Lower Bound for Approximating Parameterized Clique, CSP, and More, under ETH*, arXiv:2404.08870, STOC 2025, https://arxiv.org/pdf/2404.08870 . Actual Theorem 1.1 and its footnote 1, printed p. 3, explicitly include constant-ratio parameterized gap clique and the lower bound with exponent \(h^{1-o(1)}\).

[11] Parinya Chalermsook, Marek Cygan, Guy Kortsarz, Bundit Laekhanukit, Pasin Manurangsi, Danupon Nanongkai, Luca Trevisan, *From Gap-ETH to FPT-Inapproximability: Clique, Dominating Set, and More*, FOCS 2017, arXiv:1708.04218v1, https://arxiv.org/pdf/1708.04218 . Actual Theorem 5.1 printed p. 20, constants and quantifiers for gap between \(q\) and \(r\), implies the linear-exponent lower under Gap-ETH.

The latest actual source v2 acknowledges the clique connection more explicitly than v1. The current and historical targeted searches located classical polynomial simplex discretization and ratio-objective optimization, not an identical direct bounded-ratio reciprocal expectation support estimate or accuracy-parameter no-EPTAS theorem for this spectral objective. Full Elsevier [3] body was not recovered, so no universal first priority assertion about all possible earlier positive-matrix approximation bounds is made. The proved novelty scope relative to the pinned earlier manuscripts is the explicit \(O(R/\varepsilon)\) support and enumeration exponent, its fixed-ratio order sharpness, and the W[1] accuracy-parameter obstruction and the near-matching ETH/matching Gap-ETH exponent bounds, by direct use of the credited gap-clique theorems.
