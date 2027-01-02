# Complete all-parameter relaxation phase for the polymer partition chain

January 2, 2027. Quantitative critical crossover at \(\beta n^2=O(1)\), with uniform finite-size control and matching asymptotic regimes.

## 1. Theorem and exact scope

Consider the polymer partition chain of [A, H, E], with mass \(n\ge2\), unordered binary coagulations at rate \(2/n\) per pair and each internal binary split at rate \(\beta>0\). Let \(\lambda_n(\beta)\) be the full partition spectral gap. By the finite equality and simplicity theorem [E] proved in the preceding companion, this gap equals the gap of the cluster count \(C_n\) whose birth and death rates are \(\beta(n-s)\) and \(s(s-1)/n\). The earlier companion [S] proves that for bounded positive moving \(\beta_n\) with \(n\sqrt{\beta_n}\to\infty\), \(\lambda_n(\beta_n)\sim\sqrt{\beta_n^2+4\beta_n}\). Here we complete the remaining parameter regimes.

For \(b\ge0\) define the symmetric Jacobi operator \(J_b\) on \(\ell^2(\mathbb N)\), indexed by \(k=1,2,\ldots\), with matrix
\[
(J_b)_{kk}=k(k+1)+b,\qquad
(J_b)_{k,k+1}=(J_b)_{k+1,k}=-\sqrt{b\,k(k+1)}.
\tag{1}
\]
Its quadratic form is closed and bounded below, with compact resolvent, as verified below. Denote its smallest eigenvalue by \(\Gamma(b)\).

**Theorem.** 
1. For each \(B<\infty\), there is \(C_B<\infty\) such that for \(n\ge2,\ 0<b\le B\),
\[
\left|n\,\lambda_n(b/n^2)-\Gamma(b)\right|\le \frac{C_B}{n}.
\tag{2}
\]
In particular \(\beta_n n^2\to b\in[0,\infty)\) gives \(n\lambda_n(\beta_n)\to\Gamma(b)\).
2. \(\Gamma\) is continuous on \([0,\infty)\), \(\Gamma(0)=2\); its lowest eigenvalue is simple and strictly positive, and \(2<\Gamma(b)<2+b\) for \(b>0\). Its two matching endpoint asymptotics are
\[
\Gamma(b)=2+\frac b2+O(b^2)\quad(b\downarrow0),\qquad
\Gamma(b)\sim 2\sqrt b\quad(b\to\infty).
\tag{3}
\]
3. For *every* positive parameter sequence \(\beta_n\), without boundedness or any scale assumption, an all-regime equivalent is
\[
\boxed{\displaystyle
\lambda_n(\beta_n)\sim\frac{\sqrt{4+\beta_n}}{2n}\,\Gamma(n^2\beta_n).}
\tag{4}
\]
For example \(\beta_n n^2\to0\) gives \(2/n\); \(\beta_n n^2\to b>0\) gives \(\Gamma(b)/n\); \(n^2\beta_n\to\infty\) gives \(\sqrt{\beta_n^2+4\beta_n}\) (also for unbounded \(\beta_n\)); and \(\beta_n\to\infty\) gives \(\beta_n\).

The formula (1) is an exact one-variable spectral crossover, not a claim that the eigenvalue is an elementary closed form. It can be computed monotonically by its finite principal truncations, with error \(O_B(1/N)\) on bounded \(b\)-ranges, as shown below.

## 2. The scaled derivative Jacobi matrix

The derivative intertwining of [E] is an elementary finite calculation. If \(L_0\) is the count generator and \(Df(k)=f(k+1)-f(k)\), for \(1\le k\le n-1\), then
\[
D L_0 f=(Q-V)Df,
\]
where \(Q\) has birth rate \(\beta(n-k-1)\), death rate \(k(k-1)/n\), and \(V(k)=\beta+2k/n\). Since \(D\) is an isomorphism modulo constants onto the derivative space, the nonzero eigenvalues of \(-L_0\) are exactly the eigenvalues of \(-Q+V\). In particular its bottom eigenvalue is \(\lambda_n(\beta)\) by [E].

Put \(b=n^2\beta\). The scaled operator \(n(-Q+V)\) has diagonal
\[
k(k+1)+b(1-k/n)
\]
and off-diagonal rates the negatives of \(b(1-(k+1)/n)\) upward and \(k(k-1)\) downward. By finite birth–death detailed balance, conjugation by the square root of the reversible weights for \(Q\) gives a real symmetric tridiagonal matrix \(J_{n,b}\) on \(1\le k\le n-1\) with entries
\[
\begin{aligned}
d^{(n)}_k&=k(k+1)+b(1-k/n),\\
-a^{(n)}_k&=-\sqrt{b(1-(k+1)/n)\,k(k+1)}, &&1\le k\le n-2.
\end{aligned}
\tag{5}
\]
Both boundary off-diagonal rates are omitted. Its lowest eigenvalue is \(n\lambda_n(b/n^2)\). The limiting matrix (1) follows coefficientwise. For completeness, at \(b=0\) the symmetric expressions make sense as diagonal matrices, without needing singular reversible weights.

## 3. Closed forms, compactness and comparison estimates

Use the common weighted form domain
\[
\mathcal H_1=\{u=(u_k)\in\ell^2(\mathbb N):\sum k^2|u_k|^2<\infty\},\qquad
q_b[u]=\sum_{k\ge1}(k(k+1)+b)|u_k|^2-2\operatorname{Re}\sum_{k\ge1}a_k\overline{u_k}u_{k+1},
\quad a_k=\sqrt{bk(k+1)} .
\tag{6}
\]
For \(0\le b\le B\), all these off-diagonal terms have absolute sum bounded by \(\sum (a_k+a_{k-1})|u_k|^2\), taking \(a_0=0\). Since \(a_k+a_{k-1}\le C_B(k+1)\), the elementary inequality \(C_B(k+1)\le k^2/2+C'_B\) gives
\[
q_b[u]\ge\frac12\sum k^2|u_k|^2-C'_B\|u\|^2.
\tag{7}
\]
The same estimate holds for the finite form \(q_{n,b}\) of (5), since its off-diagonals have no larger magnitude and its diagonal is at least \(k(k+1)\). Both forms also have a uniform upper bound in absolute value by \(C''_B\sum k^2|u_k|^2\). Thus \(q_b\) after adding a sufficiently positive scalar times the norm square defines an equivalent Hilbert norm on \(\mathcal H_1\), proving closedness; its self-adjoint operator \(J_b\) is the usual form-represented operator. Equivalently one may work entirely with the Rayleigh variational definition and use this norm equivalence. The embedding \(\mathcal H_1\to\ell^2\) is compact: the norm of the tail beyond \(N\) of a bounded sequence in \(\mathcal H_1\) is at most a common constant divided by \(N\), and the first \(N\) coordinates are finite dimensional. Therefore \(J_b\) has compact resolvent and attains the bottom of its Rayleigh quotient. Finitely supported vectors are a form core by truncation in \(\mathcal H_1\).

For \(b>0\) the finite operator \(-Q+V\) is at least its minimum killing value because \(-Q\) is nonnegative in reversible weights. Consequently
\[
q_{n,b}[u]\ge\sum_{k=1}^{n-1}(2k+b/n)|u_k|^2.
\]
For finitely supported vectors pass \(n\to\infty\) coefficientwise, and then pass by the form core to obtain
\[
q_b[u]\ge\sum_{k\ge1}2k|u_k|^2
\tag{8}
\]
for all \(b\ge0\). In particular \(\Gamma(b)\ge2\), and at \(b=0\) the diagonal matrix has \(\Gamma(0)=2\). Using the unit coordinate vector \(e_1\) gives \(\Gamma(b)\le2+b\) and \(n\lambda_n(b/n^2)\le2+b\).

For \(b>0\) all off-diagonals of \(J_b\) are strictly negative. Replacing a vector by coordinatewise absolute values cannot increase its energy, so it has a nonnegative normalized bottom eigenvector \(\psi_b\). The eigen-equation tested on each coordinate holds from the form eigenvalue characterization. If one of its coordinates were zero, the equation there forces both existing adjacent coordinates to vanish (their coefficients are strictly negative); iterating forces all coordinates zero, impossible. Thus \(\psi_b\) is strictly positive. The recurrence (1) at \(k=1\) determines the second coordinate from the first for a given eigenvalue, and each subsequent row determines the next; an eigenvector with vanishing first coordinate must be zero. Hence the bottom eigenvalue is simple, including \(b=0\) directly. By (8), the positive second coordinate gives \(\Gamma(b)>2\) for \(b>0\). The strict upper bound \(\Gamma(b)<2+b\) follows by testing \(e_1+t e_2\) with sufficiently small \(t>0\): its linear energy coefficient is \(-2t\sqrt{2b}\), whereas normalization and diagonal contributions have only quadratic changes.

Uniformly for \(0\le b\le B\), (7) and the upper bound \(2+B\) give
\[
\sum k^2|\psi_{b,k}|^2\le C_B,\qquad
\sum k^2|\psi^{(n)}_{b,k}|^2\le C_B
\tag{9}
\]
for unit lowest eigenvectors of the infinite and finite forms. Constants may depend on \(B\), but not on \(n\) or \(b\) in this interval.

These estimates also prove continuity of \(\Gamma\). For \(0\le b,b'\le B\),
\[
|q_b[u]-q_{b'}[u]|
\le |b-b'|\|u\|^2+C|\sqrt b-\sqrt{b'}|\sum (k+1)|u_k|^2.
\]
Use (9) with the bottom eigenvector for each parameter as a test at the other, proving two-sided continuity, indeed a locally uniform Lipschitz bound in \(\sqrt b\).

## 4. Uniform finite-size approximation

Embed the finite coordinate interval in \(\ell^2(\mathbb N)\) by zeros. For every \(u\) on it, the inequality \(1-\sqrt{1-x}\le x\) for \(0\le x\le1\), applied to (5), gives
\[
\begin{aligned}
|d^{(n)}_k-d_k|&=bk/n,\\
|a^{(n)}_k-a_k|&\le \sqrt{B\,k(k+1)}(k+1)/n\le C_B k^2/n .
\end{aligned}
\]
When summing off-diagonal errors use \(2|u_k u_{k+1}|\le |u_k|^2+|u_{k+1}|^2\), to conclude
\[
|q_{n,b}[u]-q_b[u]|\le\frac{C_B}{n}\sum k^2|u_k|^2
\tag{10}
\]
for all such vectors and \(b\in[0,B]\). Apply to the finite unit ground state and (9): its finite Rayleigh quotient is at least the infinite minimum \(\Gamma(b)-C_B/n\). This is the lower bound in (2).

For the upper bound, take the infinite normalized ground vector \(\psi_b\), and let \(u=P_N\psi_b\) be its truncation to \(N=n-1\) coordinates. By (9), \(\|u\|^2\ge1-C_B/N^2\) for \(N\ge1\) (and in particular \(\ge1/2\) for all sufficiently large \(n\) uniformly in \(b\)). From the exact coordinate form eigenvalue identity, or from \(q_b(u,\psi_b)=\Gamma(b)\langle u,\psi_b\rangle\), the only cross-term between \(u\) and the omitted tail is the edge \(N,N+1\). It follows that
\[
q_b[u]=\Gamma(b)\|u\|^2+a_N\psi_{b,N}\psi_{b,N+1}.
\tag{11}
\]
We took a nonnegative real ground eigenvector, so the boundary correction is nonnegative (zero if \(b=0\)). By (9), \(|\psi_{b,k}|\le C_B/k\), \(a_N\le C_B(N+1)\), and hence the correction is at most \(C_B/N\). Applying (10) to \(u\), dividing by \(\|u\|^2\), and using (9) again gives an upper Rayleigh quotient \(\Gamma(b)+C_B/n\) for all sufficiently large \(n\), uniformly in \(0<b\le B\). For the finitely many smaller \(n\), the bounds \(2\le n\lambda_n(b/n^2),\,\Gamma(b)\le2+B\) absorb their errors into an enlarged \(C_B\). This proves (2) in full.

The same cutoff argument (11) without (10) proves that the smallest eigenvalue of the \(N\times N\) principal truncation of \(J_b\) is at least \(\Gamma(b)\) and at most \(\Gamma(b)+C_B/N\). Since the test subspaces are nested, these approximants decrease monotonically to the exact crossover value. This is a quantitative computational characterization; the proof does not rely on numerical extrapolation.

## 5. Small-\(b\) asymptotic

We derive the stated first correction at zero by elementary Schur complements. Denote by \(J_b^{\ge j}\) the restriction of the form to coordinates \(k\ge j\), with Dirichlet truncation at \(j-1\). On that tail,
\[
q_b^{\ge j}[u]\ge\sum_{k\ge j}
[k(k+1)+b-2\sqrt b(k+1)]|u_k|^2 .
\]
This bound follows from the same off-diagonal estimate as (7) and \(a_k+a_{k-1}\le2\sqrt b(k+1)\); removing the crossing at the initial edge can only improve it. For sufficiently small \(b\), the expression in brackets is increasing for \(k\ge2\). Hence \(J_b^{\ge2}\ge6-O(\sqrt b)\), and \(J_b^{\ge3}\ge12-O(\sqrt b)\). Since \(2\le\Gamma(b)\le2+b\), both tails minus \(\Gamma(b)\) have positive lower bounds for small \(b\) and bounded inverse norms. Their forms are closed by the earlier argument.

Write \(r_3=\langle e_3,(J_b^{\ge3}-\Gamma(b))^{-1}e_3\rangle=O(1)\). The strictly positive first coordinate of the infinite ground vector and the single coupling to \(e_2\) give the first Schur equation
\[
\Gamma(b)=2+b-2b\,\langle e_2,(J_b^{\ge2}-\Gamma(b))^{-1}e_2\rangle .
\]
Explicitly, solve the tail equation for the remaining vector as the coupling amplitude times the inverse applied to \(e_2\), then substitute in the first coordinate equation. Apply the same argument to the \((2,2)\) entry of the resolvent of the tail: it equals \((6+b-\Gamma(b)-6b r_3)^{-1}\) because the second edge squared is \(6b\). Both denominators are positive because the corresponding full tail operators are positive definite. Thus
\[
\Gamma(b)=2+b-\frac{2b}{6+b-\Gamma(b)-6b r_3}
=2+b-\frac{2b}{4+O(b)}
=2+b/2+O(b^2).
\]
This uses only the already established bounds and ordinary bounded resolvents on the tails, not an analytic eigenvalue perturbation assumption.

## 6. Matching large-\(b\) asymptotic and all parameters

The uniform critical convergence already proved and the earlier sharp intermediate-regime theorem [S] imply the large-\(b\) limit by a diagonal argument, avoiding a separate uncontrolled large-parameter spectral calculation. For any sequence \(b_j\to\infty\), choose strictly increasing integers \(n_j\ge j\max(1,b_j)\) sufficiently large that the uniform-in-\([0,b_j]\) estimate (2) has error at most \(1/j\) at \(b=b_j\). This is possible since each \(C_{b_j}<\infty\). Set \(\beta_j=b_j/n_j^2\). Then \(\beta_j\le1\) eventually and \(n_j\sqrt{\beta_j}=\sqrt{b_j}\to\infty\), so [S] applies along this sequence of increasing sizes. Its conclusion and (2) give
\[
\Gamma(b_j)+O(1/j)=n_j\lambda_{n_j}(\beta_j)
\sim n_j\sqrt{\beta_j^2+4\beta_j}
=\sqrt{b_j^2/n_j^2+4b_j}\sim2\sqrt{b_j}.
\]
As this holds along every \(b_j\to\infty\), it proves the second part of (3).

For any finite \(n\) and \(\beta>0\), the derivative operator \(Q-V\) gives the simple universal bounds
\[
\beta+2/n\le\lambda_n(\beta)\le\beta+2(n-1)/n.
\tag{12}
\]
For the lower bound, \(-Q\) is positive semidefinite in its reversible inner product and \(\min V=\beta+2/n\). For the upper bound, the constant vector has no \(Q\) energy and Rayleigh quotient at most \(\max V\). This is exactly the form of the earlier Granovsky–Erlihson/Zeifman crude bounds, now applicable to the full partition gap by [E]. It gives \(\lambda_n(\beta_n)\sim\beta_n\) if \(\beta_n\to\infty\).

Finally, write \(b_n=n^2\beta_n\). If \(b_n\) stays bounded, then \(\beta_n\to0\), and (2) with \(\Gamma(b_n)\ge2\) proves (4). If \(b_n\to\infty\) and \(\beta_n\) stays bounded, [S] gives \(\lambda_n\sim\sqrt{\beta_n^2+4\beta_n}\). Since \(\Gamma(b_n)\sim2\sqrt{b_n}\), the right side of (4) has exactly this equivalent. If \(\beta_n\to\infty\), (12) and the same large-\(b_n\) evaluation give (4) too. For a completely arbitrary sequence, any subsequence admits a further subsequence with \(b_n\) bounded or tending to infinity; in the latter case take yet a further subsequence with \(\beta_n\) bounded or tending to infinity. All cases have the ratio in (4) tending to one, proving the full statement by the subsequence criterion.

## 7. Source boundary and dependencies

[A] David Aldous, *A special aggregation-fragmentation process*, https://www.stat.berkeley.edu/~aldous/Research/OP/coag_frag_mix.pdf , Proposition 1 and Remarks p. 4, source of the original sharp-order question at \(\beta\sim b/n\).

[G] Boris L. Granovsky and Michael M. Erlihson, *On time dynamics of coagulation-fragmentation processes*, arXiv:0711.0503, https://arxiv.org/pdf/0711.0503 , §2.3 pp. 26–27, prior count reduction, asserted full gap equality, and Zeifman's positive-function bounds, with conditional-Gibbs applicability in Remark 3. The equality assertion is not claimed new.

[H] Zixuan He, *Square-root relaxation in the low-fragmentation polymer partition chain*, December 7, 2026, WRS-P004178-v1, https://worldresearchstate.com/research/papers/WRS-P004178/v/1/ , actual Theorem 1 proves the \(\Theta(\sqrt n)\) relaxation when \(n\beta\asymp1\); actual Proposition 2 proves the stationary cut Dirichlet comparison and discusses the earlier equality assertion without deciding it. Exact prior credited.

[S] *Sharp relaxation asymptotics for the polymer aggregation–fragmentation chain*, companion January 2, 2027, immutable https://github.com/blakestone-x/math/blob/d492ceb845baa3ca06cccd4935a0cfabcdf62529/Probability/Aldous-GranovskyErlihson-He-PolymerAggregationFragmentation-ExactRelaxationLeadingConstant-BooleanHarmonicCutSectors-20270102/proof.md (proof blob e9d42b4d296b6df3c309fe8cfff025da7089b3e6), proves \(\lambda_n\sim\sqrt{\beta^2+4\beta}\) in the bounded moving regime \(n\sqrt\beta\to\infty\).

[E] *Exact finite-size equality of polymer partition and cluster-count spectral gaps*, companion January 2, 2027, immutable https://github.com/blakestone-x/math/blob/1ed27e3b11f4e05271830a3e91e63fcb492c2c56/Probability/Aldous-GranovskyErlihson-He-PolymerAggregationFragmentation-ExactFiniteSpectralGapEquality-AllParameters-MonotoneGroundStateComparison-20270102/proof.md (proof blob c5bc1692f716189a42f7dd8aacf4f2046b9c76ab), proves the prior asserted equality in the constant-coagulation model at all sizes and parameters and strict simplicity of the gap. Its derivative count intertwining is used here, and its proof of the full equality is indispensable to transfer the critical estimate to the entire shape chain.

Classical finite birth–death symmetrization, closed quadratic forms, compact resolvent and Rayleigh–Ritz are used in their standard forms. No first birth–death tridiagonal spectrum claim. Our scope is the exact critical crossover for this polymer system, the uniform quantitative comparison, its two matching endpoints and the full all-parameter relaxation equivalent. Independent normalized statement-only dual native searches at 15:14 UTC January 2, 2027 over AIRR 5,397 records and the latest complete WRS catalogue of 14,045 records (direct index returned transient 403, so complete recent index fallback) used polymer/fragmentation/cluster/gap/critical/Bessel and constant birth/quadratic death/Jacobi/finite size aliases. The only exact-model nearest record was He P004178, whose actual v1 theorem covers the order when nβ stays in a compact positive interval, not n²β. Direct current and explicit related search returned standard birth–death truncation and killed-spectrum work, not the exact polymer crossover above. This is scoped prior screening, not an absolute priority certification. Root, discovery and comb independently reconstructed the complete 16,156-byte mathematical version, finding no gap, including the scaled Jacobi coefficients, uniform coercivity and cutoff energy, both endpoint asymptotics and unrestricted sequence equivalent. Subsequent edits only insert immutable dependency pins and this receipt. No Lean formalization or journal peer review is asserted.
