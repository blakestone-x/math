# Sharp finite orthogonality bound and exact many-query asymptotic for random exclusion codes over Euclidean-ball state spaces, arbitrary alphabet sizes and query probabilities

**Internally reviewed mathematical result, 25 December 2026.** Exact v1 (19,217 bytes, SHA-256 `5942a011f9a64c723f5b213727ce6bdd4b2e88ab5a7295c26b18ffa12b2423d9`) passed two independent internal mathematical audits, director and Recovery4. V2 changes review status only; mathematics and prior scope unchanged. Mathematical extension of the random exclusion coding model of Bae et al. No external priority, experimental implementation, or formal verification claimed. The previously solved one-qubit length-two case and all-length strict quantum advantage are explicitly prior; the binary one-qubit asymptotic is also prior. The new target is arbitrary alphabets, arbitrary Euclidean dimensions, sharp finite equality classification and weighted asymptotic, including varying alphabets and arbitrary label POVMs.

## 1. Model and statement

Let \(D\ge1\) be fixed and let the state space be the Euclidean unit ball \(K=B_2^D\), with all affine effects \(K\to[0,1]\) and all finite measurements summing to one. For \(D=3\) this is the standard qubit Bloch state space; for \(D=1\) it is a classical bit. There are \(n\ge2\) independent uniform letters \(A_i\in\{1,\ldots,m_i\}\), where integers \(m_i\ge2\) may differ. Independently of the word, a query \(i\) is drawn with positive probabilities \(q_i\), \(\sum_i q_i=1\). Alice encodes the entire word into one state before the query is known; Bob receives it, learns the query, and outputs a label different from \(A_i\) to succeed. Let \(p^*\) be the maximum mean success probability, allowing arbitrary label measurements, encodings and input-independent shared randomness. Zero probabilities can be removed, leaving the positively weighted queries; we assume at least two.

Write \(p_0=1-\sum_i q_i/m_i\). Let \(B_i\) be independent Bernoulli variables of mean \(2/m_i\).

**Theorem 1 (sharp finite upper bound).**
\[
 p^*\le p_0+\frac12\mathbb E\sqrt{\sum_{i=1}^n q_i^2 B_i}.
 \tag{1}
\]
Equality holds if and only if \(n\le D\). Furthermore, if equality holds, every maximizing family of effective label measurements consists at each query of two opposite sharp effects and all other effects zero, and the \(n\) chosen axes are pairwise orthogonal. Conversely all such families admit an encoding attaining (1). Shared randomness may mix maximizing families only; the assertion about effective measurements holds conditional on almost every shared seed. The same statement for \(n=1\) would hold for the optimum value, but not for the stated uniqueness of the measurement form, so we exclude \(n=1\).

In particular, for the unweighted \(n\)-letter problem with a common alphabet \(m\),
\[
 p^*\le 1-\frac1m+\frac1{2n}\mathbb E\sqrt{\mathrm{Bin}(n,2/m)}.
 \tag{2}
\]
For qubits, equality holds at \(n=2,3\) and is strictly impossible for \(n\ge4\). The \(n=2\) value and equality characterization are exact prior; \(n=3,m=2\) is also classical QRAC prior. For the length-three qubit problem at arbitrary \(m\),
\[
 p^* =1-\frac1m+\frac16\left[
 3b(1-b)^2+3\sqrt2\, b^2(1-b)+\sqrt3\,b^3
 \right],\quad b=2/m.
 \tag{3}
\]

**Theorem 2 (all diffuse query arrays, exact first-order optimum).** Consider any sequence of the above problems (fixed \(D\); the number of queries, alphabet sizes and query probabilities may vary). Put
\[
 s=\sum_i \frac{q_i^2}{m_i}>0,\qquad
 \frac{\max_i q_i}{\sqrt{s}}\longrightarrow0.
 \tag{4}
\]
Then
\[
 p^*=p_0+\sqrt{s}\left(\frac{\mathbb E\chi_D}{\sqrt{2D}}+o(1)\right),
 \qquad
 \mathbb E\chi_D=\sqrt2\,\frac{\Gamma((D+1)/2)}{\Gamma(D/2)}.
 \tag{5}
\]
For common \(m=m_n=o(n)\), equal query probabilities, this is
\[
 p^*=1-\frac1m+
 \frac{\Gamma((D+1)/2)}{\sqrt D\,\Gamma(D/2)}
 \frac{1+o(1)}{\sqrt{nm}}.
 \tag{6}
\]
For qubits \(D=3\), the coefficient in (6) is \(2/\sqrt{3\pi}\); the binary case \(m=2\) is known with stronger higher-order results. Condition (4) holds in particular whenever \(n/m_n\to\infty\).

We also obtain an exact asymptotic characterization of optimal effective label measurements, given below. No claim of the global finite optimum for \(n>D\), nor the rare-letter regime \(n/m=O(1)\), is made.

## 2. Reduction to a sum of independent geometric vectors

Write the effective effect of label \(a\) at query \(i\) as \(e_{ia}(x)=\alpha_{ia}+v_{ia}\cdot x\), \(x\in B_2^D\). Positivity on the unit ball implies \(\|v_{ia}\|\le\alpha_{ia}\). Completeness gives
\[
 \sum_a\alpha_{ia}=1,\quad \sum_a v_{ia}=0.
 \tag{7}
\]
Conversely these conditions give valid probabilities: each effect is nonnegative and all sum to one, hence each is also bounded by one. Any classical output processing has been absorbed by using the effective effects indexed by final labels. Define \(r_{ia}=\|v_{ia}\|\), \(t_i=\sum_a r_{ia}\). Then
\[
 t_i\le1,\qquad
 r_{ia}\le\sum_{b\ne a}r_{ib}=t_i-r_{ia},\qquad
 r_{ia}\le1/2.
 \tag{8}
\]
Let \(V_i=v_{i,A_i}\), a centered independent random vector. For fixed measurements and word \(A\), failure probability at the preparing state \(x\) is
\[
 \sum_i q_i \alpha_{i,A_i}+x\cdot \sum_i q_i V_i.
\]
Its minimum over the ball is the first sum minus the norm of the second sum, attained by the opposite unit vector when the second sum is nonzero, and by every state otherwise. This is an admissible encoding given the word alone. Taking the uniform word mean proves that the best score for these measurements is precisely
\[
 p_0+\mathbb E\left\|\sum_i q_i V_i\right\|.
 \tag{9}
\]
Each measurement space is compact in finite dimension; the objective is continuous, so the deterministic maximum exists. Independent shared randomness cannot exceed the deterministic maximum because its mean is a convex mixture of fixed-seed scores.

## 3. Finite inequality and equality rigidity

We first prove a one-query bound valid for any \(w\in\mathbb R^D\), \(c\ge0\), and fixed query \(i\):
\[
 \mathbb E\sqrt{\|w+q_iV_i\|^2+c}
 \le (1-2/m_i)\sqrt{\|w\|^2+c}
  +(2/m_i)\sqrt{\|w\|^2+c+q_i^2/4}.
 \tag{10}
\]
For nonzero \(v_a=v_{ia}\), let \(u_a=v_a/r_a\); terms with \(r_a=0\) will have weight zero. The function \(z\mapsto\sqrt{\|z\|^2+c}\) is convex (the Euclidean norm of the lifted vector \((z,\sqrt c)\)). Since \(0\le2r_a\le1\),
\[
 \sqrt{\|w+q_iv_a\|^2+c}
 \le (1-2r_a)\sqrt{\|w\|^2+c}
   +2r_a\sqrt{\|w+q_i u_a/2\|^2+c}.
\]
If \(t_i>0\), average the last square roots with probabilities \(r_a/t_i\). Concavity of the square root and \(\sum_a r_a u_a=0\) give
\[
 \sum_{a:r_a>0}\frac{r_a}{t_i}
 \sqrt{\|w+q_i u_a/2\|^2+c}
 \le \sqrt{\|w\|^2+c+q_i^2/4}.
\]
Before replacing \(t_i\) by one, the resulting coefficients are \(1-2t_i/m_i\) and \(2t_i/m_i\). The second square root is strictly greater than the first since \(q_i>0\), so \(t_i\le1\) proves (10), also when \(t_i=0\).

Apply (10) successively, conditioning on all other \(V\)'s and the independent Bernoulli variables already introduced. Its right hand side is exactly the expectation of \(\sqrt{\|w\|^2+c+q_i^2B_i/4}\). Iterate until no \(V\)'s remain. At \(w=0,c=0\) this proves (1) from (9).

If the axes \(u_i\) are orthonormal, choose effects with \(\alpha=1/2,v=\pm u_i/2\) at each query's two chosen labels, and zero effects at other labels. Then \(\|q_i V_i\|^2=q_i^2B_i/4\), and cross terms vanish identically. This attains (1) if \(n\le D\).

For necessity and classification suppose (1) is attained. Every application of (10) has a nonnegative gap, so each gap has expectation zero in **any** chosen iteration order. First note replacing \(t_i\) by one in (10) is strictly improving whenever \(t_i<1\), so \(t_i=1\) for each query. For any particular query \(i\), run some different query first. There is a positive-probability event \(B_j=1\), so when query \(i\) is handled second its parameter \(c=q_j^2/4\) is strictly positive. For such \(c\), the lifted norm function \(z\mapsto\sqrt{\|z\|^2+c}\) is strictly convex: equality in Euclidean triangle inequality for lifted vectors with equal positive last coordinate forces their first coordinates equal. Thus the interpolation inequality is strict for any \(0<r_{ia}<1/2\), on this whole event. Equality forces all \(r_{ia}\in\{0,1/2\}\). With \(t_i=1\), exactly two are nonzero. Their vectors sum to zero by (7), and \(\sum_a\alpha_{ia}=1\), \(\alpha_{ia}\ge r_{ia}\), force precisely the two sharp opposite effects.

It remains to show their axes orthogonal. In an execution order beginning at query \(i\), its square-root Jensen step conditional on \(w=\sum_{j\ne i}q_j V_j\) must attain equality. The two input norm-squares differ by \(2q_i w\cdot u_i\); strict concavity on \([0,\infty)\) gives \(w\cdot u_i=0\) on every support point of \(w\). Fix an arbitrary supporting label at every query except \(j\ne i\), and compare the two equally possible choices of \(j\)'s sharp labels. The two resulting \(w\)'s differ by \(q_j u_j\), so \(q_j u_i\cdot u_j=0\). This holds for every pair and proves \(n\le D\). A mixed-seed optimizer has all its fixed-seed expected gaps zero almost surely and hence the same conditional classification. No finite positive gap uniform in all weights is claimed.

## 4. Exact asymptotic optimum

For the sequence in (4), define the normalized covariance matrix
\[
 C_s=\frac1s \sum_i \frac{q_i^2}{m_i}\sum_{a=1}^{m_i} v_{ia}v_{ia}^{\mathsf T}.
 \tag{11}
\]
It is positive semidefinite, and by (8) its trace satisfies
\[
 \operatorname{tr} C_s
 =\frac1s\sum_i\frac{q_i^2}{m_i}\sum_a r_{ia}^2
 \le\frac1s\sum_i\frac{q_i^2}{m_i}\frac{t_i}2\le\frac12.
 \tag{12}
\]
Its set of possible values is therefore a compact set of \(D\times D\) real symmetric matrices.

For any deterministic sequence of measurement families, along any subsequence with \(C_s\to C\), the normalized sums
\[
 X_s=\frac1{\sqrt s}\sum_i q_i V_i
\]
converge in distribution to a centered Gaussian \(G_C\) of covariance \(C\), possibly singular. Indeed the independent summands are centered, have deterministic norm bound \((\max_iq_i)/(2\sqrt s)\to0\), and their covariance sums converge. For every scalar projection this supplies the triangular-array Lindeberg condition (all summands eventually have magnitude below any prescribed positive threshold); if the limiting projected variance is zero, convergence in probability to zero follows by its second moment. The usual scalar Lindeberg central limit theorem and Cramér–Wold therefore give the assertion. This also gives the first norm moment:
\[
 \mathbb E\|X_s\|\longrightarrow F(C)=\mathbb E\|G_C\|,
 \tag{13}
\]
since \(\sup_s\mathbb E\|X_s\|^2\le1/2\) gives uniform integrability. No density or nondegeneracy is needed.

For covariance eigenvalues \(\lambda_1,\ldots,\lambda_D\ge0\),
\[
 F(C)=\mathbb E\sqrt{\sum_\ell \lambda_\ell Z_\ell^2},
 \quad Z_\ell\ \text{independent }N(0,1).
\]
This is a symmetric concave function of the eigenvalue list. If two eigenvalues differ, permutation averaging of the square-root argument gives a strict improvement compared to the original expected square root, because \(Z_i^2\ne Z_j^2\) almost surely. Equivalently average all permutations; strict concavity gives the maximum at the constant list for fixed trace, strictly unless all entries already equal. For \(D=1\) there is no permutation condition. Homogeneity and strict increase as positive trace grows show that over (12) the unique maximizing covariance is \(I_D/(2D)\), with value
\[
 F_{\max}=\mathbb E\chi_D/\sqrt{2D}.
 \tag{14}
\]
The same conclusion follows at trace zero, since \(F=0<F_{\max}\).

Take deterministic exact maximizers for each member of the sequence. Compactness of their \(C_s\)'s, (13), and (14) bound the limsup of their normalized bias by \(F_{\max}\). For the matching lower bound, use binary sharp effects as in §3, choosing each axis from a fixed orthonormal coordinate basis but possibly repeated. Put the positive weights \(w_i=q_i^2/(m_i s)\) into \(D\) groups by sequentially adding each weight to a smallest current group. The largest minus smallest group total never exceeds \(\max_i w_i\), by induction: after adding to the minimum, either the old maximum remains largest or the newly increased group exceeds the former minimum by at most the new weight; the new minimum cannot decrease. Under (4), \(\max_i w_i\le(\max_i q_i)^2/(2s)\to0\). Consequently each group's weight converges to \(1/D\). These measurements give \(C_s=\operatorname{diag}(\text{group weights})/2\to I_D/(2D)\). Equations (13)–(14) imply the matching liminf, establishing (5).

## 5. Asymptotic rigidity and consequence for classical versus qubit bias

Precisely, for any deterministic sequence of effective measurements with optimal wordwise encoding, its normalized bias tends to \(F_{\max}\) if and only if
\[
 C_s\longrightarrow I_D/(2D).
 \tag{15}
\]
The forward direction is by subsequence compactness and the uniqueness in (14); the reverse is (13). Any suboptimal encoding attaining the optimum to first order must additionally lose only \(o(\sqrt s)\) compared with the wordwise optimum; this is immediate from (9). We claim (15) forces, in a natural query-weighted average, asymptotically binary sharp effects. Define
\[
 \Delta_i=\frac12-\sum_a r_{ia}^2\ge0.
\]
The trace convergence in (15) implies \(\sum_i w_i\Delta_i\to0\). There is an absolute constant \(C_0\) such that for each query its label coefficient list \((\alpha_{ia},v_{ia})\) lies within
\[
 \sum_a \big(|\alpha_{ia}-\widetilde\alpha_{ia}|
        +\|v_{ia}-\widetilde v_{ia}\|\big)\le C_0\Delta_i
 \tag{16}
\]
of some sharp antipodal binary list \((\widetilde\alpha_{ia},\widetilde v_{ia})\) with the same labels. To prove this, write the descending two largest lengths \(r_1\ge r_2\) (choose any order at ties). Since \(\sum r_a^2\le r_1 t_i\le r_1\), we have \(r_1\ge1/2-\Delta_i\). Also
\[
 1/2-\Delta_i\le r_1^2+r_2(1-r_1),\qquad
 r_2\ge \frac{1/4-\Delta_i}{1/2+\Delta_i}\ge1/2-3\Delta_i
\]
when \(\Delta_i<1/8\). Thus \(\sum_{a\ge3} r_a\le4\Delta_i\). Take \(u=v_1/r_1\); compare to the coefficient list \(\widetilde\alpha_1=\widetilde\alpha_2=1/2,\ \widetilde v_1=u/2,\ \widetilde v_2=-u/2\), all others zero. The discrepancy of \(v_1\) is at most \(\Delta_i\); that of \(v_2\) is at most \(\Delta_i+4\Delta_i\) by \(\sum_a v_a=0\); remaining vector discrepancies sum to at most \(4\Delta_i\). For scalar coefficients, \(\sum_a (\alpha_a-r_a)=1-t_i\le2\Delta_i\) by (12) query-wise. Their total discrepancy from the target is at most \(2\Delta_i+(\Delta_i+3\Delta_i+4\Delta_i)=10\Delta_i\). Hence (16) holds with \(C_0=20\) in this case. In the remaining case \(\Delta_i\ge1/8\), choose any binary sharp measurement: the two scalar lists and the two vector lists have combined discrepancy at most \(4\le32\Delta_i\). Thus \(C_0=32\) works uniformly. This proves average proximity to binary sharp measurements with weights \(w_i\), even for heterogeneous unbounded alphabet sizes. No claim of pointwise proximity at every negligible-weight query is made.

For equal probabilities and common \(m=o(n)\), the ratio of qubit to classical-bit optimal biases above the common baseline \(1-1/m\) tends to
\[
 \frac{2/\sqrt{3\pi}}{1/\sqrt\pi}=\frac2{\sqrt3},
\]
strictly above one. This is a new quantitative formulation for arbitrary alphabet growth in the stated regime, not a claim of first existence of an advantage, which is already known.

## 6. Primary source and novelty boundary

- J. Bae et al., *Random Exclusion Codes: Quantum Advantages of Single-Shot Communication*, Phys. Rev. Research 8, 013171 (2026), DOI [10.1103/196j-lmzl](https://doi.org/10.1103/196j-lmzl), [arXiv:2506.07701v3](https://arxiv.org/html/2506.07701v3), §II and §VI define the independent uniform exclusion model, use classical bits and qubits, generalize the alphabet size, and ask about optimality of the two-query quantum code and strict advantage for general parameters. Their two-query three-letter optimum and orthogonal binary decoder are established, and the binary RAC equivalence is explicit. Section IV / Appendix A/B develops the Bloch parametrization. Our weighted version changes only the input/query distribution in the explicit way specified in §1.
- Zixuan He, *Random exclusion: quantum advantage, optimal decoders and a GPT separation*, [WRS-P000309-v1](https://worldresearchstate.com/research/papers/WRS-P000309/v/1/), 30 November 2026, historical DOI [10.5281/zenodo.24666568](https://doi.org/10.5281/zenodo.24666568), Theorem 1 gives the exact classical bit benchmark for all common alphabets and lengths; Theorem 2 the strict qubit advantage for all \(n,m\ge2\); Theorem 3 and Appendix A give the exact two-query qubit optimum and full effective measurement equality classification; Theorem 4 concerns a nonregular hexagon decoder requiring more than two outcomes. Direct full source and exact theorem statements inspected. These original questions are already resolved there. Our (10) differs from their pairwise rationalized deficit argument but recovers the prior length-two result as a corollary; it gives the higher-dimensional and higher-query finite orthogonality statement. We do not claim novelty for the prior special cases.
- A. Ambainis, D. Leung, L. Mančinska and M. Ozols, *Quantum Random Access Codes with Shared Randomness*, [arXiv:0810.2937v3](https://arxiv.org/pdf/0810.2937v3), §§3.3, 3.6, 3.8.1–2, 5.2: the binary orthogonal two- and three-query exact cases; the random-step leading constant lower bound and their repeated orthogonal-axis construction, with asymptotics explicitly raised in §5.2. The binary REC is equivalent to the binary RAC by complementing the answer.
- *When do three measurement directions suffice? Asymptotics of one-qubit random access codes*, [PrincipiaPhys PP-005, draft v1](https://quanllm.com/principia-qrac-general-v1), 20 December 2026, §2 and Theorem 1 derive the binary one-qubit covariance CLT and isotropic optimal asymptotic, with a stronger second-order expansion; Theorem 2 studies exact eventual support of optimal axes. This is exact prior for the \(D=3,m=2\), equal-query leading asymptotic and covariance rigidity, and an especially close antecedent to our proof. We credit that binary argument; our extension treats arbitrary multioutcome measurements, varying alphabets, heterogeneous query weights, arbitrary Euclidean dimensions, and weighted near-binary rigidity. We do not claim the binary asymptotic or its higher-order analysis.

Direct World Research State catalog as of 25 December 2026 (12,447 papers / 12,637 versions): “random exclusion spin factor”, “qubit random exclusion Gaussian” zero; “random exclusion three queries” only the exact He paper above; “random exclusion asymptotic” returned fourteen unrelated works on other probabilistic/combinatorial exclusion phenomena; “Euclidean ball random exclusion” returned one unrelated beta-polytope paper. Conventional indexed search directly identified the important PrincipiaPhys binary prior above and the original REC sources; no exact arbitrary-alphabet weighted Euclidean result was found. This is provisional screening, not independent external priority confirmation.

The model excludes pre-shared entanglement, input-correlated shared randomness, multi-transmission and restricted effect spaces. All statements are about finite-dimensional affine probabilities; no physical realization is asserted for generic \(D\)-dimensional balls.


## Internal review record

- Director independent cold audit, 1,852 bytes, `Bae-REC-Weighted-Euclidean-Ball-Director-Independent-Cold-Audit-20261225.md`.
- Recovery4 independent cold audit, 6,698 bytes, SHA-256 `af484a4a7b239f4bdf6e6628170cfc447d33ceb8667ffa27b98beb943bdbd98b`, `Bae-REC-Weighted-All-Alphabet-Euclidean-Spin-Factor-Independent-Recovery4-Cold-Audit-20261225.md`.

Neither audit is an external expert review or formal Lean verification.
