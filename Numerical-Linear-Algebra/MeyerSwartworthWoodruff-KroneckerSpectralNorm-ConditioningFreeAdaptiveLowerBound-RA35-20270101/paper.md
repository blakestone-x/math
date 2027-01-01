# Conditioning-free adaptive spectral-norm lower bounds for exact Kronecker matrix-vector queries

Blake Stone — January 1, 2027

## Abstract

Meyer, Swartworth and Woodruff asked whether their lower bounds for Kronecker matrix-vector algorithms genuinely require a condition-number restriction on their queries. The precise spectral-norm question RA-35 in Townsend's numerical-linear-algebra catalogue asks for \(2^{\Omega(q)}\) queries for real symmetric matrices of dimension \(D=q^q\), even when the concatenated adaptive probes can be arbitrarily ill-conditioned. We prove the stronger bound for general local dimension \(n\ge2\) and order \(q\ge2\), with \(D=n^q\):
\[
 \Omega\!\left(\frac{\sqrt D}{nq\log D}\right),
\]
for a factor-two approximation, with probability \(2/3\) on every fixed input. There is no finite-precision or conditioning restriction. Our hard distribution uses an ambient Haar unit spike, not the product spike in the conditioned lower bound. A polynomial sign-pattern net controls its overlap with every normalized tensor of small CP rank, hence with the entire span of any possible short sequence of product probes. The likelihood-ratio second moment can then be controlled simultaneously for all adaptive trajectories. A cancellation in the Gaussian cross-likelihood drift is central: its sum depends only on the final queried projection. We give the full elementary statistical argument and explicitly import Warren's classical sign-pattern bound. Holden's counterexample to the source's auxiliary product-spike projection conjecture and the prior conditioned lower bounds are credited. No trace-estimation or upper-bound optimality claim is made.

## 1. Exact problem and statement

Let \(n,q\ge2\) be integers and \(D=n^q\). The input is an arbitrary real symmetric \(D\times D\) matrix \(A\). An exact query specifies real vectors \(v_1,\ldots,v_q\in\mathbb R^n\) and returns the full vector
\[
                       A(v_1\otimes\cdots\otimes v_q)\in\mathbb R^D.       \tag{1}
\]
Queries may be chosen adaptively as functions of all prior responses and internal random bits; a zero query is allowed but gives no information. There is no constraint on magnitudes, separation, or the condition number of any concatenated list of probes, and only the number of oracle queries is charged. As usual, algorithms and their output/test events are assumed measurable, as is necessary for their stated success probabilities.

**Theorem.** There exists an absolute constant \(c_0>0\) such that every randomized algorithm which, for each fixed real symmetric input \(A\), estimates \(\|A\|_2\) to a factor two with probability at least \(2/3\) requires at least
\[
            c_0\,\frac{\sqrt{n^q}}{nq\log(n^q)}                          \tag{2}
\]
queries in the worst case, for all \(n,q\ge2\), by reducing the constant to handle bounded \(D\) and right-hand sides below one.

Here a factor-two estimate means \(\|A\|_2/2\le\widehat a\le2\|A\|_2\). The result also implies the same lower bound for any stricter constant-factor accuracy bounded by two. In the RA-35 specialization \(n=q\), (2) is \(\Omega(q^{q/2}/(q^3\log q))\), hence \(2^{\Omega(q\log q)}\), and affirmatively answers the actual target \(2^{\Omega(q)}\). For every fixed \(n\ge2\), the general bound is exponential in the tensor order \(q\), including the local dimension two where the old auxiliary product-spike conjecture fails.

The primary work [1, Theorem 6 and §6] proves an exponential lower bound against well-conditioned Kronecker matrix-vector algorithms. Its proof uses a product spike in noisy Wigner data and the adaptive Gaussian likelihood techniques of [2]. The source's auxiliary Conjecture 23 proposes a projection bound for a random product spike against short spans of product queries. Holden [3, §3, actual proof text] gives a counterexample at local dimension two using interpolation of complex product vectors; this does not settle the RA-35 spectral-norm question. We do not attempt to repair Conjecture 23. Instead our hard spike is Haar in the full ambient space and usually highly entangled (not of low tensor rank), which permits a uniform geometric argument that would be false for a product spike. The statistical second-moment method is antecedent in [1,2]; we supply the precise calculation here to make the elimination of conditioning explicit.

## 2. A uniform geometric cap without condition numbers

Define the set \(\mathcal T_t\) of all unit vectors \(x\in\mathbb R^D\) having real CP rank at most \(t\), i.e.
\[
 x=\sum_{j=1}^{t} x_{j,1}\otimes\cdots\otimes x_{j,q},
 \qquad x_{j,i}\in\mathbb R^n,\qquad \|x\|_2=1.                         \tag{3}
\]
Zero summands are allowed. The individual factor norms may be arbitrarily large, so no bounded decomposition or closedness of this rank set is presumed. Every unit vector in the span of at most \(t\) ordinary product probes lies in this set: scalar coefficients in a linear combination can be absorbed into one factor of each summand. This holds regardless of near-dependence between the probes.

**Lemma 1 (net).** For \(1\le t\le\sqrt D\), the set \(\mathcal T_t\) has a Euclidean \(D^{-1/2}\)-net consisting of its own points, of cardinality at most \(\exp(C t n q\log D)\) for an absolute \(C\) and all sufficiently large \(D\).

*Proof.* Let \(p=tnq\) be the number of real entries in the factors of (3). Each of the \(D\) ambient coordinates of their tensor sum is a polynomial of degree at most \(q\) in those \(p\) real variables. Grid each coordinate interval \([-1,1]\) at spacing \(1/D\), using a fixed half-open convention for boundary points (and a final singleton endpoint if necessary). The total number of threshold tests (coordinate polynomial minus a grid boundary) is at most \(3D^2\). A choice of quantized cell for each of the \(D\) coordinates is determined by the binary signs of these tests, with zero assigned to the upper interval. All unit tensors have coordinates in \([-1,1]\).

Warren's theorem [4] bounds the number of strict sign patterns of \(M\) real polynomials of degree at most \(q\) in \(p\) variables by \((4 e q M/p)^p\) when \(M\ge p\) (an absolute-constant variant gives the same result). It also gives this bound when zero is assigned to the positive sign in every test: for each of the finitely many realized binary patterns choose one realizing parameter vector; add a common sufficiently small positive constant to every test polynomial, smaller than every nonzero absolute test value at this finite set. The weak signs then become exactly the strict signs at those representative vectors. Thus the strict-pattern bound applies to the number of originally realized weak patterns. This argument needs neither bounded parameters nor any regularity of explanations for zero coordinates.

Here \(M=O(D^2)\), \(p\le nq\sqrt D\), and \(nq\le D\); in particular \(M\ge p\) for large \(D\) (retain all grid thresholds), and the logarithm of the pattern bound is at most \(C p\log D\). Choose one unit CP-rank-at-most-\(t\) vector in each occupied cell. Any two such points in a cell differ by at most \(1/D\) in each coordinate, so their Euclidean distance is at most \(D^{-1/2}\). The chosen representatives give the net. ∎

This elementary, deliberately nonoptimal entropy argument is also consistent with the more general prior covering-number theory for polynomial images and low CP-rank tensor sets by Zhang and Kileel [5]. We do not claim a new optimal tensor covering theorem.

Let \(u\) be Haar uniform on the unit sphere \(\mathbb S^{D-1}\). We will use the elementary tail bound, uniformly over unit \(x\),
\[
 \Pr(|\langle u,x\rangle|>s)
 \le 2e^{-Ds^2/8}+e^{-cD}\quad (0\le s\le1) .                          \tag{4}
\]
Indeed \(u=g/\|g\|\) for \(g\) a standard real Gaussian vector. On \(\|g\|\ge\sqrt D/2\), the displayed event implies \(|\langle g,x\rangle|>s\sqrt D/2\); the standard one-dimensional Gaussian tail gives the first term, and a chi-square lower-tail bound gives the second. For completeness the latter follows by exponential Markov from \(\mathbb E e^{-a\|g\|^2}=(1+2a)^{-D/2}\) at any fixed suitable positive \(a\), e.g. \(a=1\).

**Lemma 2 (global good spike).** Put
\[
              \tau=C_1(tnq\log D+\log D)                              \tag{5}
\]
with a sufficiently large absolute \(C_1\). If \(tnq\log D=O(\sqrt D)\), there is a measurable event \(G_t\) for the Haar spike with \(\Pr(G_t)=1-o(1)\) such that, for every \(u\in G_t\) and every span \(S\) of at most \(t\) product vectors in \(\mathbb R^D\),
\[
                         \|P_Su\|_2^2\le \tau/D .                       \tag{6}
\]
The error is uniform over input algorithms.

*Proof.* Take the finite net from Lemma 1. By (4), the probability that any net point has absolute overlap exceeding \(\sqrt{\tau}/(2\sqrt D)\) is at most
\[
 \exp(Ctnq\log D)\left(2e^{-\tau/32}+e^{-cD}\right)=o(1).
\]
The first term is small by the choice of \(C_1\), and the second since the exponent of the net size is \(O(\sqrt D)\). The finite-net event is measurable. On that event, every \(x\in\mathcal T_t\) has overlap at most \(\sqrt{\tau}/(2\sqrt D)+D^{-1/2}\le\sqrt{\tau/D}\) for large \(D\). Each unit vector in any such span \(S\) is in \(\mathcal T_t\), so maximizing the overlap over its unit sphere yields (6), including the zero span trivially. The cap is simultaneous over all such spans, not just over the individual query columns or the random span of one particular algorithm. ∎

It is essential here that the hidden direction is ambient Haar. If we were instead to take \(u\) itself a product vector, a universal statement of the form (6) is impossible (choose its own span). Our use of (6) is only for this ambient Haar distribution, and does not contradict the fixed-product-prior counterexamples in [3].

## 3. Gaussian experiment with arbitrary adaptive product probes

Let \(W\) be the standard real symmetric Gaussian matrix scaled so that independent upper off-diagonal entries have variance \(1/D\), diagonal entries have variance \(2/D\), and all have mean zero. Its distribution is invariant under orthogonal conjugation. Fix a sufficiently large constant \(\lambda\), say 100, and consider the two input distributions
\[
 A_0=W,\qquad A_1=W+\lambda uu^T,                                      \tag{7}
\]
where \(u\) is independent of \(W\), distributed as a Haar unit vector conditioned on the global event \(G_t\) in Lemma 2. We use the conditioned distribution only for the spike, not for the noise.

We will show that if
\[
                         t\le c_2\,\frac{\sqrt D}{nq\log D},            \tag{8}
\]
for sufficiently small absolute \(c_2>0\), the transcript distributions of any adaptive \(t\)-query product algorithm under (7) have total variation distance less than \(1/4\) for all sufficiently large \(q\). In particular the algorithm may choose its queries after learning any of the full-vector responses. First fix its internal randomness, so it is a deterministic measurable strategy. Bounds below will be uniform in that choice.

### 3.1. Orthogonalizing the innovations without restricting the algorithm

Suppose previous actual product probes span \(S_{j-1}\). The algorithm's next probe \(v\) decomposes as its projection onto \(S_{j-1}\) plus \(Q_{j-1}v\), where \(Q_{j-1}=I-P_{S_{j-1}}\). The responses to the previous queries determine \(A\) on \(S_{j-1}\) exactly by linearity. If \(Q_{j-1}v=0\), its response gives no new information and can be computed from previous responses. Otherwise put \(x_j=Q_{j-1}v/\|Q_{j-1}v\|\). This vector is a deterministic function of the past and of the chosen new probe. The response to \(v\) is equivalent to the response to \(x_j\), by subtracting the already known part and dividing by the single nonzero scalar. Conversely one recovers the original answer from that innovation. Thus we can describe the experiment as at most \(t\) successive, mutually orthonormal innovation queries \(x_1,\ldots,x_s\) (the number may depend on the transcript), ignoring dependent queries. Any original algorithm can be simulated this way without changing its transcript or output; no restriction on the probe conditioning has been assumed. All subsequent statistical calculations are on these innovation transcripts, from which the original transcripts are measurable functions.

We include dummy steps carrying no new data if necessary to regard the innovation transcript as having \(t\) slots. Let \(P_j=\sum_{i\le j}x_i x_i^T\) over genuine innovations; for a dummy slot define \(x_j=0\). At every realization \(P_j\) projects onto the span of at most \(t\) original product probes. In particular (6) applies to the final projection \(P_t\), under either hypothesis, on every possible transcript rather than merely with high conditional probability.

Because \(A\) is symmetric and the previous products \(Ax_i\) are known, the component of \(Ax_j\) in \(P_{j-1}\mathbb R^D\) is already determined (its inner product with any previous \(x_i\) equals \(\langle Ax_i,x_j\rangle\)). The new data are exactly the residual vector
\[
                   Y_j=(I-P_{j-1})Ax_j                                  \tag{9}
\]
for each genuine innovation. The previously determined part and this residual recover the full response.

### 3.2. Conditional Gaussian laws

Write \(Q=I-P_{j-1}\) and \(x=x_j\) at a genuine step. Conditional on the previous history under the null \(A_0\), the unknown symmetric block on \(Q\mathbb R^D\) is an independent centered GOE block with the same entry scaling as \(W\), in any orthonormal basis of this subspace. This follows by induction: the original GOE is orthogonally invariant; in an orthonormal basis starting with the first query, its first column is independent of the remaining symmetric lower-right block. After conditioning on that column the residual block is still centered GOE. At the next step the innovation direction is a measurable function of the already revealed history, so, conditional on that history, choose it as the first basis vector of the remaining block and repeat. The unknown block retains orthogonal invariance and the other entries are independent Gaussian coordinates as before. One may choose all orthonormal completions deterministically, for instance by Gram–Schmidt on the coordinate basis, so the conditioning statement is well-defined. Conditional on a fixed spike \(u\), the same induction under \(A_1\) applies to the noise after subtracting the deterministic spike from each observed response. Its unknown block is the same centered GOE block, while the unknown block of \(A_1\) has the additional deterministic mean \(\lambda Q u u^T Q\). This uses fixed \(u\) when comparing the likelihoods, not an assumption that the unknown spike stays independent of the adaptive queries under the alternative.

Consequently the conditional law of the new vector (9), viewed in the Euclidean space \(Q\mathbb R^D\), is Gaussian with covariance
\[
 \Sigma_j=\frac{1}{D}(Q+xx^T)
\]
in both experiments, mean zero under \(A_0\), and mean
\[
                 \mu_{u,j}=\lambda\langle u,x\rangle Q u
\]
under \(A_1\) at fixed \(u\). The covariance statement is immediate in a basis of \(Q\mathbb R^D\) whose first vector is \(x\): the diagonal entry along \(x\) has variance \(2/D\), and all transverse entries have variance \(1/D\). The inverse on this subspace is
\[
                 \Sigma_j^{-1}=D(Q-xx^T/2).
\]
The conditional innovation measures are mutually absolutely continuous, since \(\Sigma_j\) is positive definite on their common subspace. At dummy steps both experiments add only identical deterministic data.

Let \(\mathbb Q\) denote the null innovation transcript law, and \(\mathbb P_u\) the transcript law under fixed spike \(u\). The likelihood ratio up to step \(j\) relative to \(\mathbb Q\), denoted \(L_u^{(j)}\), is the product of the successive conditional Gaussian ratios
\[
 \ell_{u,j}
 =\exp\!\left( \langle\Sigma_j^{-1}\mu_{u,j},Y_j\rangle
       -\tfrac12\langle\mu_{u,j},\Sigma_j^{-1}\mu_{u,j}\rangle\right).      \tag{10}
\]
At dummy steps this factor equals one. This chain-rule description is valid also for variable-rank, adaptive transcripts because the next innovation direction and subspace are fixed by the prior history, and the residual response is described in their common Euclidean space. We write \(L_u=L_u^{(t)}\).

### 3.3. Pairwise cross drift: cancellation and global bound

Take any two fixed spikes \(u,u'\) belonging to \(G_t\). At a genuine step set \(a_j=\langle u,x_j\rangle\), \(a_j'=\langle u',x_j\rangle\), and set both to zero at dummy steps. Let \(\rho=\langle u,u'\rangle\) and \(b_j=\sum_{i\le j}a_i a_i'\), \(b_0=0\). The expectation under the conditional null Gaussian law of the product of the two factors (10) is
\[
 \mathbb E_{\mathbb Q}[\ell_{u,j}\ell_{u',j}\mid\mathcal F_{j-1}]
   =\exp(C_j), \qquad
 C_j=\langle\mu_{u,j},\Sigma_j^{-1}\mu_{u',j}\rangle .
\]
Here \(\mathcal F_{j-1}\) includes the previous history and the deterministic choice of the next query. Using the formula for the covariance inverse and \(Q=I-P_{j-1}\) gives, exactly,
\[
 \begin{split}
 C_j
  &=\lambda^2 D\,a_j a_j'\left(\rho-b_{j-1}-\tfrac12 a_j a_j'\right)\\
  &=\lambda^2 D\left(\rho(b_j-b_{j-1})
                    -\tfrac12(b_j^2-b_{j-1}^2)\right).
 \end{split}                                                           \tag{11}
\]
The same formula gives zero at a dummy step. The second line telescopes along every possible adaptive transcript. Therefore
\[
          \sum_{j=1}^t C_j
              =\lambda^2 D(\rho b_t-b_t^2/2)
              \le \lambda^2\tau|\rho| .                               \tag{12}
\]
In the last inequality, \(b_t=\langle P_tu,P_tu'\rangle\), so (6) and Cauchy–Schwarz give \(|b_t|\le\tau/D\). Importantly, this controls the final span, not a sum of independent worst-case per-query caps.

Indeed adaptivity does not permit us to average (11) as if the directions were deterministic; the following martingale argument accounts for it. The process
\[
 M_j=L_u^{(j)}L_{u'}^{(j)}
             \exp\left(-\sum_{i\le j} C_i\right),\qquad M_0=1,
\]
is a nonnegative mean-one martingale under \(\mathbb Q\), by the conditional product expectation above and the fact that \(C_j\) depends only on the previous history and chosen direction. For the finite number of steps the induction also proves its integrability and mean exactly one. Since (12) is a deterministic upper bound for every transcript for this fixed pair \(u,u'\), we get
\[
              \mathbb E_{\mathbb Q}[L_u L_{u'}]
                    \le e^{\lambda^2\tau|\langle u,u'\rangle|}.
                                                                         \tag{13}
\]
This avoids any conditioning assumption on query vectors and any adaptive escape probability: the only truncation selected an ambient spike satisfying the global geometric property before the algorithm ran.

## 4. Completing the indistinguishability bound

Let \(\pi_t\) be the Haar law conditioned on \(G_t\), and let \(\overline{\mathbb P}=\mathbb E_{u\sim\pi_t}\mathbb P_u\) be the transcript law under the alternative in (7). Its null likelihood ratio is \(\overline L=\mathbb E_{u\sim\pi_t}L_u\). Nonnegative integration (Tonelli) and (13) yield
\[
 \mathbb E_{\mathbb Q}\overline L^2
 \le\mathbb E_{u,u'\ {\rm iid}\ \pi_t}
           e^{\lambda^2\tau|\langle u,u'\rangle|}.                     \tag{14}
\]
Since \(\Pr(G_t)=1-o(1)\), the right side is at most \( (1-o(1))^{-2}\) times the same expectation for two independent unconditional Haar spikes.

For clarity, for \(u,u'\) unconditional Haar and \(a\ge0\), (4) and integration of the tail of the bounded random variable \(|\langle u,u'\rangle|\) give
\[
 \begin{split}
 \mathbb E e^{a|\langle u,u'\rangle|}
 &\le 1+2a\int_0^1 e^{as-Ds^2/8}\,ds +e^{-cD}(e^a-1)\\
 &\le 1+C_3\,(a/\sqrt D)e^{2a^2/D}+e^{-cD+a}.
 \end{split}                                                           \tag{15}
\]
The tail bound applies conditionally on either Haar vector by rotational invariance. The second inequality follows by completing the square in the Gaussian exponent and integrating on the full real line. In particular the expectation tends to one if \(a/\sqrt D\to0\), and is arbitrarily close to one uniformly for \(0\le a\le b\sqrt D\), by choosing the absolute constant \(b>0\) sufficiently small and then taking \(D\) large.

With (5),(8) we have \(\lambda^2\tau/\sqrt D\le \lambda^2 C_1(c_2+o(1))\). Choose \(c_2>0\) sufficiently small, fixed independently of \(n,q\), so that (15) with \(a=\lambda^2\tau\), and the factor \(\Pr(G_t)^{-2}=1+o(1)\), make the right side of (14) at most \(1+1/64\) for large \(D\). Since \(\mathbb E_{\mathbb Q}\overline L=1\), Cauchy–Schwarz gives
\[
 d_{\rm TV}(\overline{\mathbb P},\mathbb Q)
 \le \tfrac12\sqrt{\mathbb E_{\mathbb Q}\overline L^2-1}
 \le 1/16 .                                                            \tag{16}
\]
The numerical value is stronger than required. Directly the same proof gives \(o(1)\) total variation whenever \(tnq\log D=o(\sqrt D)\).

The estimates are uniform over every deterministic adaptive algorithm with the stipulated query bound. For a randomized algorithm, condition on its input-independent internal randomness; the likelihood comparison still applies to the joint transcript including that randomness by integrating the deterministic total variation bounds. Original nonorthogonal or dependent-query transcripts and the final output are measurable functions of these transcripts and the internal randomness, so cannot increase total variation. This proves the claimed indistinguishability in the original exact oracle model (1).

## 5. From the hard experiment to spectral-norm estimation

With probability \(1-o(1)\) the noise matrix \(W\) has \(\|W\|_2\le 10\). An elementary proof suffices: for a fixed unit \(z\), \(z^T W z\) is centered normal of variance \(2/D\). Take a \(1/4\)-net of the real unit sphere of cardinality at most \(9^D\) (standard disjoint-ball volume packing). For a symmetric matrix, replacing a unit vector by a net point changes the quadratic form by at most \(2(1/4)\|W\|_2\). Hence if \(\|W\|_2>10\) some net point has absolute quadratic form greater than 5, whose probability is bounded by \(2e^{-25D/4}\). The union bound tends to zero exponentially. Under the alternative in (7), by the triangle inequality and \(\|uu^T\|_2=1\),
\[
 \|A_1\|_2\ge \lambda-\|W\|_2\ge90
\]
on the same high-probability noise event. This event is independent of the spike conditioning, but even independence is not needed for the displayed deterministic inequality.

If an algorithm makes at most \(t\) queries and estimates the spectral norm to factor two with probability at least \(2/3\) for every fixed input, use its estimate to distinguish the two equiprobable alternatives (7), declaring the spike present if the estimate exceeds 30. On the event \(\|W\|_2\le10\), a successful approximation under \(A_0\) lies at most 20, and a successful one under \(A_1\) lies at least 45. Thus this test succeeds with probability at least \(2/3-o(1)\) by the assumed pointwise guarantee and the noise tail bound. On the other hand any transcript-based test between equiprobable distributions has success probability at most \( (1+d_{\rm TV})/2\), which by (16) is at most \(17/32\). This is a contradiction for all sufficiently large \(D\). Consequently no algorithm with the number of queries in (8) has that factor-two guarantee. Taking integer floors and reducing the absolute constant if needed proves (2) whenever its right side is at least one and \(D\) is sufficiently large. For smaller bounds at least one query is necessary (no input-independent estimate can succeed with probability 2/3 on two fixed inputs whose positive norms have disjoint factor-two intervals). For bounded \(D\) this observation also permits a single smaller universal constant, proving the full stated range.

The result is for worst-case real symmetric matrices, as in RA-35. The hard inputs are continuous Gaussian distributions plus rank-one spikes, and the algorithm receives exact real full-vector responses. No numerical stability cost is charged, no regularity of query choices apart from measurability is required, and there is no restriction to nonadaptive algorithms or to independently random probes. The proof uses no claim about representing an arbitrary high-dimensional vector in a product-query span: the uniform net controls precisely the low-rank vectors arising from at most \(t\) original probes. No claim is made to solve the separate general PSD trace minimax problem RA-11, or to determine optimal spectral-norm query complexity to constant factors.

## 6. Sources and narrow novelty scope

[1] R. A. Meyer, W. Swartworth, D. P. Woodruff, *Understanding the Kronecker Matrix-Vector Complexity of Linear Algebra*, ICML 2025, PMLR 267, 43909–43933, arXiv:2502.08029v2. Actual Theorem 6, §4 and §6 Conjecture 23; Appendix D Theorem 40 and Gaussian likelihood framework. https://arxiv.org/html/2502.08029v2 . Prior conditioned bounds and adaptive likelihood method are credited. We do not claim their first lower bounds or correct their auxiliary projection conjecture.

[2] M. Simchowitz, A. El Alaoui, B. Recht, *On the Gap Between Strict-Saddles and True Convexity: An Omega(log d) Lower Bound for Eigenvector Approximation*, 2017, arXiv:1704.04548; and related adaptive Wigner-spiked matrix query lower-bound analysis cited in [1, Appendix D]. Standard statistical method: Gaussian posterior query blocks, truncated likelihood mixtures and second moments. The present argument uses a different prior and global geometric overlap event, and gives the conditional proof directly.

[3] S. Holden, *RA-11: unrestricted Kronecker trace estimation*, September 13, 2026, the actual proof text https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/references/holden-ra11-2026-09-13/manuscript/ra11_partial_results.tex , §3, explicit product-spike projection counterexample at n=2. Credited; it is distinct from the unrestricted spectral lower bound.

[4] H. E. Warren, *Lower bounds for approximation by nonlinear manifolds*, Trans. Amer. Math. Soc. 133 (1968), 167–178, DOI 10.2307/1994937. Classical strict polynomial sign-pattern bound used in Lemma 1; the finite perturbation argument handles the selected weak-sign convention.

[5] Y. Zhang and J. Kileel, *Covering number of real algebraic varieties and beyond: improved bounds and applications*, arXiv:2311.05116, https://arxiv.org/abs/2311.05116 . Prior polynomial-image and low-CP-rank covering-number bounds; our simple grid argument is at much weaker precision and is not a claim of novelty in covering-number theory.

[6] A. Townsend, *Open Problems in Numerical Linear Algebra*, RA-35, exact canonical statement checked December 30, 2026, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/randomized-and-low-rank-approximation/RA-35/README.md . It asks for \(2^{\Omega(q)}\) queries without a condition-number bound, in precisely the symmetric dimension-\(q^q\) exact oracle model (1). Our bound is stronger.

The new mechanism is using an ambient Haar spike, whose uniformly tiny projection onto all short product-generated spans is established without bounded factors, and summing the cross Gaussian drift through the final projection rather than multiplying per-column conditioning losses. The current exact source, the original ICML 2025 paper and Holden's September 2026 proof were inspected directly. Targeted current-source and broad title/abstract searches of the WRS (14,045 entries) and AIRR (5,212 entries) research catalogues found no matching conditioning-free spectral result. A fresh complete repository tree at 770229bb (87,118 paths) found no matching prior local manuscript. Independent cold mathematical reviews by two separate research agents reconstructed the full conditioning-free proof in the original n=q specialization; the general-parameter editorial extension retains exactly the same argument. A further independent cold review also verified the general-parameter extension, including the uniform net bound, n q ≤ n^q, and the finite-dimensional query-count endpoints.
