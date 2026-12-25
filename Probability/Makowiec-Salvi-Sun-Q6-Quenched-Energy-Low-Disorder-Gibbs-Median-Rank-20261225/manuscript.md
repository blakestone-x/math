# Quenched energy laws, Gaussian partition fluctuations and Gibbs-rank entropy for random spanning trees on the complete graph

**Candidate manuscript, December 25, 2026.** Independent mathematical and priority audits required.

## Abstract

We give partial answers to Makowiec–Salvi–Sun's Question 6 about the energy spectrum and median energy rank of a random spanning tree in random environment. In the complete graph with iid uniform edge energies, for every deterministic temperature sequence \(0\le\beta_n\le Cn/\log n\) the quenched partition free energy is asymptotic to its explicit annealed formula at precision \(o(n)\), almost surely. This yields an explicit logarithmic asymptotic for the median energy-ranked Gibbs count, including \(\log k_0=n\log(en/\beta_n)+o(n)\) when \(\beta_n\to\infty\) in the stated range. An analytic determinant argument further yields quenched asymptotics for all fixed cumulants of the rescaled energy per vertex and a centered quenched central limit theorem throughout that range. For the empirical energy law of all spanning trees we obtain the uniform-summand Cramér large-deviation principle and Gaussian central limit. For any fixed finite collection of temperature values, the random logarithm of the partition function has an explicit joint Gaussian fluctuation of order one. These statements concern energies and Gibbs rank, not the open diameter-versus-rank problem or intermediate-disorder diameter conjecture.

## 1. Model and statements

Let \(K_n\) have iid uniform \([0,1]\) disorder labels \(U_e\) on its \(m=\binom n2\) edges. For a spanning tree \(T\), put \(H(T)=\sum_{e\in T}U_e\), and let
\[
Z_n(\beta)=\sum_{T\text{ spanning tree}}e^{-\beta H(T)},\quad
Q_{n,\beta}(T)=Z_n(\beta)^{-1}e^{-\beta H(T)} .
\]
The environment may be coupled across different \(n\) in any way, with independence of its edges for each fixed \(n\); all almost-sure claims below use summably small failure probabilities and do not require independence across \(n\). The conditional tree measure \(Q_{n,\beta}\) is called quenched. Write \(m(t)=\int_0^1 e^{-tu}\,du\) for the single-edge Laplace transform for real \(t\) (the notation \(m\) for the number of edges will always appear without an argument). It equals \((1-e^{-t})/t\) for \(t\ne0\) and one at zero. Let \(h(t)\) and \(v(t)\) be the mean and variance of a random variable \(X_t\) with density \(e^{-tu}/m(t)\) on \([0,1]\). Thus \(h(t)=1/t-1/(e^t-1)\), \(v(t)=1/t^2-e^t/(e^t-1)^2\) off zero, with continuous values \(1/2,1/12\) at zero.

The source is L. Makowiec, M. Salvi and R. Sun, *Random spanning trees in random environment*, arXiv:2410.16830v4, May 17, 2026, §1.3 Question 6, preprint p.6. They ask about the empirical Hamiltonian law of all spanning trees, the relation between diameter and energy rank, and the smallest rank \(k_0\) whose cumulative Gibbs mass is at least \(1/2\). We address the energy law and the median rank in a specified low-disorder regime. The question's diameter portion and rank behavior outside our range are not resolved. Their Theorem 1.1 is about the diameter and identifies, among other regimes, a low-disorder range of constant multiple \(n/\log n\). Separate work of Makowiec (arXiv:2410.16836, Theorem 1.4, and thesis arXiv:2507.07702, Theorem 4.1.4) obtains the expected length asymptotic in the strict low-disorder regime; Kúsz (arXiv:2410.18269, Theorem 1.8(c)) also states that expected-length formula. Those are credited prior, not claimed new here.

For any deterministic sequence with \(0\le\beta_n\le C n/\log n\), consider also \(a_n=\max(1,\beta_n)\). Let \(\kappa_j(Y)\) denote the \(j\)-th cumulant of a real variable \(Y\) with moment generating function near zero, in particular mean for \(j=1\) and variance for \(j=2\).

**Theorem 1 (free energy and quenched energy fluctuations).** Almost surely,
\[
\log Z_n(\beta_n)=(n-2)\log n+(n-1)\log m(\beta_n)+o(n).
\tag{1}
\]
For each fixed integer \(j\ge1\), almost surely,
\[
\kappa_j^{Q_{n,\beta_n}}(a_n H)
=(n-1)\kappa_j(a_n X_{\beta_n})+o(n).
\tag{2}
\]
On one event of probability one, for the conditional distribution of a tree,
\[
\frac{H-\mathbb E_{Q_{n,\beta_n}}H}{\sqrt{(n-1)v(\beta_n)}}\Longrightarrow N(0,1).
\tag{3}
\]
In particular its variance is asymptotic to \((n-1)v(\beta_n)\). The centering in (3) is the actual quenched mean; we do not replace it by its annealed approximation at varying temperature on the central-limit scale.

**Theorem 2 (median Gibbs energy rank).** Sort all \(n^{n-2}\) trees in increasing energy, and let \(k_0(\beta_n,U)\) be the least positive index such that the sum of their first \(k_0\) quenched Gibbs probabilities is at least \(1/2\), breaking any ties arbitrarily. For \(0\le\beta_n\le C n/\log n\), almost surely
\[
\log k_0(\beta_n,U)
=(n-2)\log n+(n-1)\bigl[\log m(\beta_n)+\beta_n h(\beta_n)\bigr]+o(n).
\tag{4}
\]
If \(\beta_n\to\infty\) in this range then \(\log k_0=n\log(en/\beta_n)+o(n)\). At fixed positive \(\beta\) the logarithmic fraction of all trees is \(-n I(h(\beta))+o(n)\), where \(I\) is the Cramér rate below.

**Theorem 3 (empirical energy spectrum of all trees).** On one event of environment probability one, the empirical distribution of \(H\) over all spanning trees has
\[
\frac{H-(n-1)/2}{\sqrt{(n-1)/12}}\Longrightarrow N(0,1)
\tag{5}
\]
and the distributions of \(H/(n-1)\) obey a large-deviation principle of speed \(n-1\) and good rate function
\[
I(x)=\sup_{t\in\mathbb R}\left\{tx-\log\int_0^1e^{tu}\,du\right\}.
\tag{6}
\]
Here the empirical law is precisely \(Q_{n,0}\), and “quenched” means that the environment is fixed on the stated probability-one event. The rate is infinite off \((0,1)\) and diverges at its endpoints.

**Theorem 4 (partition fluctuations at fixed temperatures).** For any finite collection \(\beta_1,\ldots,\beta_k\in\mathbb R\) fixed independently of \(n\), define \(w_i(u)=e^{-\beta_i u}\), \(m_i=m(\beta_i)\), \(c_{ij}=\operatorname{Cov}(w_i(U),w_j(U))\) for a single uniform \(U\). Under the disorder law the vector
\[
\left(\log Z_n(\beta_i)-(n-2)\log n-(n-1)\log m_i\right)_{i=1}^k
\]
converges in distribution to a joint Gaussian vector with mean coordinates \(-c_{ii}/m_i^2\) and covariance entries \(2c_{ij}/(m_i m_j)\), allowing degeneracy (e.g. \(\beta_i=0\)). This is an order-one fluctuation statement, not a quenched fluctuation of the sampled tree. The random unweighted graph spanning-tree count log-normal prior is credited in §6.

## 2. Uniform free-energy estimate

We prove (1) also for deterministic real temperatures \(t_n\) bounded below by any fixed \(-B\) and bounded above by \(C n/\log n\). Constants may depend on \(B,C\). Put \(q=m(t_n)>0\), and \(w_e=e^{-t_n U_e}\). Then \(q\ge c_{B,C}\log n/n\) for large \(n\). The weights are uniformly bounded above by \(e^B\); their variance is at most \(C_B q\).

Let \(b_e\) be the signed incidence vector of the edge \(e\), and work on the \((n-1)\)-dimensional subspace \(\mathcal H={\bf1}^\perp\). Its weighted Laplacian \(L=\sum_e w_e b_e b_e^{\mathsf T}\) has expectation \(nq I\), because the unweighted complete graph Laplacian restricts to \(nI\). The matrix-tree theorem gives \(Z_n=\det(L|_{\mathcal H})/n\). Define
\[
B_n=(L-nq I)/(nq)
\]
on \(\mathcal H\). Then
\[
\log Z_n=(n-2)\log n+(n-1)\log q
+\log\det(I+B_n).
\tag{7}
\]

### 2.1. Lower eigenvalue bound

If \(t_n\le1\), all weights are at least \(e^{-1}\), and since \(q\le e^B\), \(L/(nq)\succeq e^{-1-B}I\). For \(t_n>1\), choose
\[
p_n=\max\left(1/t_n,\;K\log n/n\right)
\]
for a sufficiently large universal constant \(K\); this is at most one for large \(n\). Every edge with \(U_e\le p_n\) has weight at least \(e^{-t_n p_n}\ge e^{-\max(1,CK)}\). These edges form an independent Erdős–Rényi graph of parameter \(p_n\). Its Laplacian \(L_p\) on \(\mathcal H\) has expectation \(np_n I\).

For completeness apply the self-adjoint matrix Bernstein inequality to independent centered matrices \(Y_e=(\mathbf1_{\{U_e\le p_n\}}-p_n)b_e b_e^{\mathsf T}\). Each has norm at most two and \(\|\sum\mathbb E Y_e^2\|\le2 n p_n\), since \((b_e b_e^{\mathsf T})^2=2b_e b_e^{\mathsf T}\). The standard inequality
\[
\mathbb P(\|\textstyle\sum Y_e\|>u)
\le 2(n-1)\exp\left(-\frac{u^2}{2(\|\sum\mathbb E Y_e^2\|+2u/3)}\right)
\]
at \(u=np_n/2\) gives failure probability at most \(2n e^{-c np_n}\), summable if \(K\) is large. Therefore almost surely for all large \(n\) in this regime \(L_p\succeq (np_n/2)I\). Since \(p_n\ge1/t_n\ge q\), the comparison of the weighted Laplacians gives
\[
L/(nq)\succeq c_C I
\tag{8}
\]
with \(c_C>0\) independent of \(n\). Combining the two temperature cases gives one constant \(c_{B,C}\) in (8) for the whole sequence. Matrix Bernstein here is a prior standard concentration theorem (e.g. J. A. Tropp, *User-friendly tail bounds for sums of random matrices*, Found. Comput. Math. 12 (2012), 389–434, Theorem 6.1); its use above specifies the dimension, uniform bound and variance proxy.

### 2.2. Vanishing normalized Frobenius error almost surely

Write \(X_e=w_e-q\), \(D_i=\sum_{j\ne i}X_{ij}\). For the full Laplacian difference on \(\mathbb R^n\), the squared Frobenius norm is \(\sum_i D_i^2+2\sum_e X_e^2\). It vanishes on the all-one vector, so the same nonzero trace holds on \(\mathcal H\). We prove
\[
\frac1n\operatorname{tr}B_n^2
=\frac{\sum_i D_i^2+2\sum_e X_e^2}{n^3q^2}\longrightarrow0
\quad\text{almost surely}.
\tag{9}
\]

Scalar Bernstein for each independent row-sum \(D_i\), with variance at most \(C_B n q\) and uniformly bounded summands, shows that for a suitable fixed \(A_{B,C}\), \(\max_i |D_i|\le R_n=A_{B,C}nq\) eventually almost surely. Indeed the failure probability is at most \(2n\exp(-c_{A,B}nq)\), and the constant in the exponent can be made arbitrarily large by choosing \(A\) large, using \(nq\ge c_{B,C}\log n\). Consider the clipped sum \(J_n=\sum_i\min(D_i^2,R_n^2)\). Its expectation is at most \(C_B n^2 q\). Changing one independent edge weight changes at most two row sums by at most \(e^B\). The function \(x\mapsto\min(x^2,R_n^2)\) is \(2R_n\)-Lipschitz, so \(J_n\) changes by at most \(4e^B R_n\). McDiarmid's bounded-differences inequality applied to the \(m\) independent edge labels yields, for each fixed \(\varepsilon>0\),
\[
\mathbb P(J_n-\mathbb E J_n>\varepsilon n^3 q^2)
\le \exp(-c_{A,B}\varepsilon^2 n^2 q^2).
\]
The right side is summable, since \(nq\ge c\log n\). Thus \(\limsup J_n/(n^3 q^2)\le0\) almost surely on a countable intersection over positive rational \(\varepsilon\), as its mean divided by the denominator is \(O_B(1/(nq))\to0\). Eventually the clipping changes no row, giving the same assertion for \(\sum_iD_i^2\). Finally \(\sum_e X_e^2\) is a sum of independent uniformly bounded terms with expectation \(O_B(n^2 q)\). The same bounded-differences argument, even with crude sum of squared coordinate bounds \(O_B(n^2)\), gives tail exponent of order \(n^4 q^4\ge c\log^4 n\) at threshold \(\varepsilon n^3q^2\). Therefore the second term in (9) also vanishes after normalization. This proves (9).

Cauchy–Schwarz for the eigenvalues gives \(|\operatorname{tr}B_n|/n\le(\operatorname{tr}B_n^2/n)^{1/2}\). On the interval \(x\ge c_{B,C}-1\), one has \(|\log(1+x)-x|\le C_{B,C}'x^2\): the ratio is continuous away from zero, tends to \(1/2\) at zero and to zero at positive infinity, and the lower endpoint is strictly greater than \(-1\). By (8),(9) we deduce \(n^{-1}\log\det(I+B_n)\to0\) almost surely. Inserting this into (7) proves (1) in the claimed enlarged range of real temperatures.

## 3. Analytic determinant control and quenched cumulants

Fix now a nonnegative deterministic \(\beta=\beta_n\le Cn/\log n\), abbreviate \(a=\max(1,\beta)\), \(q=m(\beta)\). For complex \(z\) consider \(L_z=L(\beta+za)\), with edge weights obtained by analytic exponentiation. The complex determinant matrix-tree identity remains valid because it is polynomial in the weights. We exhibit a fixed disk on which the logarithm of the partition ratio is analytic with uniform bound of order \(n\), almost surely eventually.

For \(|z|\le1/4\), the elementary integral difference formula gives
\[
|e^{-(\beta+za)u}-e^{-\beta u}|
\le |z|\, a u\, e^{-(\beta-a/4)u}.
\tag{10}
\]
The nonnegative variables \(Y_e=a U_e e^{-(\beta-a/4)U_e}\) on the right are uniformly bounded: when \(\beta\ge1\) write \(x=\beta U_e\) and bound \(x e^{-3x/4}\); when \(\beta<1\) use \(a=1\). Moreover \(\mathbb E Y_e\le C_0 q\). Indeed for \(\beta\ge1\), after the same substitution this mean is at most \(\beta^{-1}\int_0^\infty xe^{-3x/4}dx\le C_0 q\), and for \(\beta<1\), \(q\) is bounded below and \(Y_e\) bounded. By scalar Bernstein and the bound \(nq\ge c_C\log n\), there is a large constant \(A_C\) such that \(\max_i\sum_{e\ni i}Y_e\le A_C n q\) eventually almost surely (again choose the tail exponent larger than any needed fixed power of \(n\)). Applying the matrix absolute row/column-sum estimate to (10), the operator norm of the complex symmetric Laplacian difference on the full space or on \(\mathcal H\) is at most \(2A_C n q |z|\). For a real symmetric base Laplacian, conjugation by its inverse positive square root is legitimate on \(\mathcal H\). Define
\[
C_n(z)=L_0^{-1/2}(L_z-L_0)L_0^{-1/2}.
\]
By (8), \(\|C_n(z)\|\le M_C |z|\) for large \(n\) on the same probability-one event. Choose a fixed \(r>0\) with \(r<1/4\), \(M_C r<1/2\). On \(|z|<r\) the convergent matrix power series defines
\[
R_n(z)=\operatorname{tr}\log(I+C_n(z))
=\log Z_n(\beta+za)-\log Z_n(\beta),
\tag{11}
\]
where the right side means the analytic branch equal to zero at \(z=0\). The equality follows from the determinant product and the identity \(\det\exp B=\exp\operatorname{tr}B\); it agrees with real logarithms for real \(z\) near zero by continuity. Its absolute value is bounded by \(C n\) uniformly on this disk, by summing the operator-norm geometric series.

The deterministic ratio \(m(\beta+za)/q=\mathbb E e^{-za X_\beta}\) likewise is uniformly within \(C_1 |z|\) of one, by integrating (10) and dividing by \(q\). Reducing \(r\) if necessary, its analytic logarithm is bounded uniformly there, with branch zero at zero. Define the analytic functions
\[
F_n(z)=\frac{1}{n}\left[R_n(z)-(n-1)\log\frac{m(\beta+za)}{m(\beta)}\right].
\tag{12}
\]
They are uniformly bounded for all large \(n\). At each fixed real rational \(z\in(-r,r)\), the shifted deterministic temperature sequence \(\beta_n+za_n\) is bounded below by \(-r\) and above by a fixed constant multiple of \(n/\log n\). The free-energy result in §2 therefore shows that \(F_n(z)\to0\) almost surely. Taking the intersection of these countably many probability-one events, together with the analytic bounds, we have one probability-one event on which the functions are bounded and converge to zero on a set with a limit point in the disk. By Vitali's convergence theorem (or Montel normal compactness and the identity theorem), they converge locally uniformly to zero throughout the disk, and all their derivatives at zero converge to zero by the Cauchy integral formula.

The derivative of order \(j\) of \(R_n\) at zero is \((-1)^j\kappa_j^{Q_{n,\beta}}(aH)\), since \(Z_n(\beta+za)/Z_n(\beta)=\mathbb E_{Q_{n,\beta}}\exp(-zaH)\). The corresponding deterministic logarithm in (12) has derivative \((-1)^j\kappa_j(aX_\beta)\). Consequently the derivative convergence proves (2) for every fixed \(j\) on this one event.

The single-edge variance \(a^2 v(\beta)\) is uniformly bounded above and bounded away from zero for \(\beta\ge0\): on \([0,1]\) this is continuity and positivity; for \(\beta\ge1\) it is the variance of a mean-one exponential truncated at \(\beta\) and renormalized, converging to one as \(\beta\to\infty\), with positivity on finite intervals. Write \(s_n^2=(n-1)a^2 v(\beta_n)\), so \(s_n\asymp\sqrt n\). The power-series coefficient bounds from (11) and Cauchy's formula on a fixed smaller disk give, uniformly for \(z\) tending to zero in that disk,
\[
R_n(z)=R_n'(0)z+\tfrac12R_n''(0)z^2+O(n|z|^3).
\tag{13}
\]
For fixed real \(t\), substitute \(z=-t/s_n\). The logarithm of the moment generating function of \((aH-\mathbb E(aH))/s_n\) is (13) plus the centering term \(-t\mathbb E(aH)/s_n\), which cancels the linear term. By (2) for \(j=2\) it converges to \(t^2/2\); the remainder is \(O(n^{-1/2})\). The moment-generating-function convergence theorem yields the centered quenched CLT (3). The actual conditional mean is used in (13), so an environmental or finite-temperature bias at scales larger than one has not been silently dropped.

## 4. Gibbs rank and empirical energy laws

From (2) for \(j=1,2\), since \(a\ge\beta\) and \(a^2 v(\beta)\) is bounded, we obtain almost surely
\[
Q_{n,\beta_n}\bigl(|\beta_n H-(n-1)\beta_n h(\beta_n)|>\varepsilon n\bigr)\to0
\tag{14}
\]
for every fixed \(\varepsilon>0\). The mean error after multiplying \(a H\) by \(\beta/a\le1\) is \(o(n)\); its variance is \(O(n)\); Chebyshev gives (14), including \(\beta_n=0\). Let \(S_n=\log Z_n+(n-1)\beta_n h(\beta_n)\). On the set of typical trees in (14), individual Gibbs probabilities lie between \(\exp(-S_n-\varepsilon n)\) and \(\exp(-S_n+\varepsilon n)\). The total Gibbs mass of these trees tends to one. The \(k_0\) largest Gibbs masses are exactly the first \(k_0\) trees in increasing energy (also for \(\beta=0\), all masses then equal). Any set of \(k_0\) trees with mass at least \(1/2\) must carry mass at least \(1/2-o(1)\) in the typical set, hence
\[
k_0\ge (1/2-o(1))e^{S_n-\varepsilon n}.
\]
Conversely the typical set itself has more than half the mass eventually, and its cardinality is at most \(e^{S_n+\varepsilon n}\) since each typical tree has weight at least \(e^{-S_n-\varepsilon n}\); the set of the same number of highest-probability trees carries at least that mass. Thus \(k_0\le e^{S_n+\varepsilon n}\) eventually. It follows that \(\log k_0=S_n+o(n)\), and (1) gives (4). If \(\beta_n\to\infty\), \(\log m(\beta_n)=-\log\beta_n+o(1)\), \(\beta_n h(\beta_n)\to1\), and the difference \((n-2)\log n-(n-1)\log\beta_n+(n-1)-n\log(en/\beta_n)\) is \(O(\log n+\log\beta_n)=o(n)\). This proves the growing-parameter formula.

At fixed positive \(\beta\), the Legendre maximizer in (6) for \(x=h(\beta)\) is \(t=-\beta\), because strict convexity of \(\log m(-t)\) and its derivative, the tilted mean, give the unique stationary condition. Thus \(I(h(\beta))=-\beta h(\beta)-\log m(\beta)\). Subtract Cayley's log number \((n-2)\log n\) from (4) to get the stated rank fraction exponent. At \(\beta=0\), \(k_0=\lceil n^{n-2}/2\rceil\) exactly.

For the empirical energy law over all trees, \(\beta_n=0\) and (3) applies. Its conditional mean is exactly \((2/n)\sum_e U_e\), because each edge lies in a UST with probability \(2/n\) by symmetry and the fixed total \(n-1\) edges. The difference of this mean from \((n-1)/2\) is \(O(\sqrt{\log n})\) almost surely, by scalar Hoeffding on the \(m\) bounded iid labels and choosing a large constant to make the tail summable. This is \(o(\sqrt n)\), proving (5). For the large deviations, for every fixed real \(t\),
\[
\frac{1}{n-1}\log \mathbb E_{Q_{n,0}}e^{tH}
=\frac{\log Z_n(-t)-\log Z_n(0)}{n-1}\longrightarrow \log m(-t)
\tag{15}
\]
almost surely by the extended real-temperature free-energy statement. One probability-one event works for all rational \(t\); since \(0\le H/(n-1)\le1\), the left side as a function of \(t\) is uniformly 1-Lipschitz, and the same is true of \(\log m(-t)\). Thus convergence holds for all real \(t\). The differentiable finite log moment generating function \(\log m(-t)\) on all of \(\mathbb R\) meets the hypotheses of the Gärtner–Ellis theorem (domain all real, differentiable with no finite boundary needing steepness, exponentially tight probability laws since \(H/(n-1)\in[0,1]\)). It yields the stated full large deviation principle and the good rate (6). The rate is infinite at \(0,1\), because taking \(t\to-\infty,+\infty\), respectively, the relevant tilted integral times endpoint exponential tends to zero, and off \([0,1]\) by support. All claims are quenched on the same probability-one event after taking countable intersections.

## 5. Fixed-temperature random partition fluctuations

Fix first one real temperature \(\beta\), independent of \(n\). Use the notation \(q=m(\beta)\), \(X_e=e^{-\beta U_e}-q\), \(s^2=\operatorname{Var}(X_e)\), \(B_n=(L-nq I)/(nq)\) as before. The centered weights are uniformly bounded. Matrix Bernstein as in §2 (now with variance proxy \(O(n)\), and constant \(q>0\)) yields \(\|B_n\|=O(\sqrt{\log n/n})\) eventually almost surely, choosing the constant large enough for summability. Thus the logarithm expansion gives
\[
\log\det(I+B_n)=\operatorname{tr}B_n-\tfrac12\operatorname{tr}B_n^2+o(1)
\tag{16}
\]
almost surely: the absolute remainder is bounded by \(C n\|B_n\|^3=O((\log n)^{3/2}/\sqrt n)\).

The trace is \(\operatorname{tr}B_n=2\sum_e X_e/(nq)\), since each incidence matrix has trace two. The ordinary iid central limit theorem for the \(m=\binom n2\) edge summands gives convergence in disorder distribution to a centered Gaussian of variance \(2s^2/q^2\).

For the quadratic term, expand the same squared Frobenius norm as in §2:
\[
n^2q^2\,\operatorname{tr}B_n^2=
4\sum_e X_e^2+2\sum_{i=1}^n\sum_{\substack{j<k\\ j,k\ne i}}X_{ij}X_{ik}.
\tag{17}
\]
The first term has expectation \(4ms^2\) and variance \(O_\beta(n^2)\). The sum in the second term has mean zero. Its distinct monomials are indexed by unordered pairs of adjacent distinct edges of the complete graph, with the common endpoint unique, hence each pair occurs once. Two different monomials have zero covariance: either their edge sets are disjoint, or share exactly one edge and leave the other two independent centered factors. Therefore its variance is \(O_\beta(n^3)\). It also has zero covariance with the first sum, by centering of the other edge when a monomial shares one edge. Consequently the normalized expression in (17) shows
\[
\operatorname{tr}B_n^2\longrightarrow 2s^2/q^2
\quad\text{in disorder }L^2.
\tag{18}
\]
The variance calculations include \(s=0\), in which case the sums identically vanish. Combining (7),(16),(18) and the trace CLT yields the single-temperature claim.

For simultaneous fixed temperatures \(\beta_1,\ldots,\beta_k\), the corresponding trace terms are a sum over edges of iid bounded centered \(\mathbb R^k\) vectors with covariance of coordinates \(2 X_{e,i}/(nm_i)\) and \(2 X_{e,j}/(nm_j)\). Their multivariate CLT, or Cramér–Wold applied to each fixed linear combination, gives covariance limit \(2 c_{ij}/(m_i m_j)\) after multiplying by the number of edges. The finitely many quadratic terms converge jointly in probability to their deterministic limits (18). Hence Slutsky's theorem gives Theorem 4 including all degeneracies.

## 6. Prior, interpretation, and limits

* L. Makowiec, M. Salvi and R. Sun, *Random spanning trees in random environment*, arXiv:2410.16830v4, §1.3 Question 6, Theorem 1.1, and Conjecture 1.3 (the latter asks about diameter; not claimed resolved here). Their model and question are the basis of our statements.
* L. Makowiec, *Local limits of random spanning trees in random environment*, arXiv:2410.16836, Theorem 1.4(i) and its proof, uses effective resistance estimates for the expected length at \(\beta\ll n/\log n\); the tilt \(h(\beta)\) and prior first-moment formula are explicitly credited. Also L. Makowiec, *Observables of random spanning trees in random environment*, arXiv:2507.07702, thesis Theorem 4.1.4 and Chapter 3 on free energy. The latter proves a free-energy existence result for Euclidean lattice disorder models and standard derivative identities; it is not the complete-graph rank or fluctuation theorem here.
* Á. Kúsz, *The diameter of random spanning trees interpolating between the UST and the MST of the complete graph*, arXiv:2410.18269, Theorem 1.8(c), likewise acknowledges Makowiec's prior asymptotic expected length formula. No novelty claim concerning that formula.
* S. Janson, *The numbers of spanning trees, Hamilton cycles and perfect matchings in a random graph*, Combin. Probab. Comput. 3 (1994), 97–126, DOI 10.1017/S0963548300001012. Log-normal fluctuations of the unweighted spanning-tree count in \(G(n,p)\) are classical prior. The fixed-temperature fluctuation above concerns positive continuous random conductances on the complete graph and gives a joint formula for different temperature parameters in the same environment. It should be read as a weighted determinant extension, not a claim to originate random spanning-tree-count log-normality.
* Kirchhoff's matrix-tree theorem, matrix Bernstein (Tropp 2012 Theorem 6.1, cited in §2), scalar Bernstein and bounded-differences inequalities, standard complex analytic Vitali/Cauchy theorems, and Gärtner–Ellis are established ingredients. The stated contribution is the precision, moving-temperature range, quenched energy fluctuation law and the median-rank consequence in this specific model.

Indexed literature screening on December 25, 2026 found the source, Makowiec's prior expected-energy results, and Janson's random graph counts, but no exact matching moving-temperature quenched CLT or median Gibbs rank formula. Independent direct WRS gate: exact 2410.16830 title/summary zero, 'spanning tree Gibbs rank' and 'random spanning trees random environment Hamiltonian empirical distribution' both zero, full text 'Makowiec Salvi Sun Hamiltonian rank' zero among 12,447 works and 12,635 PDF versions. These priority checks are provisional. No human-expert acceptance or Lean formalization claimed. The main intermediate-disorder diameter problem remains open in our work, and the median-rank asymptotic above is not asserted beyond the stated low-disorder regime.

