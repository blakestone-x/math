# Universal positive-definite input hardness of entrywise rank-one approximation, except at exponent two

Reviewed manuscript, 25 December 2026. Two independent internal mathematical audits of the exact predecessor passed. This is a standalone follow-on to three internally reviewed companion theorems; it supplies new positive-definite input and PSD rank-one fitting restrictions in the fractional, linear and subquadratic regimes. It does not alter any frozen companion proof or claim a separate solution of the earlier unconstrained hardness questions already credited.

## Abstract

For every fixed real \(p>0,\ p\ne2\), numerical evaluation of best entrywise rank-one \(p\)-power loss, or of the corresponding entrywise \(p\)-(quasi-)norm, is NP-hard at logarithmic-bit absolute precision, even when the input is a **real symmetric positive definite integer matrix** and the fitted matrix is constrained to be a **real positive semidefinite matrix of rank at most one**. Hardness holds also with unrestricted rank-one fitting for the same inputs. For fixed rational \(p\), the reductions give polynomial-time many-one inverse-polynomial-gap threshold hardness. For arbitrary fixed real p, the statements use polynomial-length dyadic value oracles, with calibration that requires no computation of an unknown exponent. The exponent \(p=2\) remains polynomial-time solvable in this input class (spectral/SVD).

Two new proof mechanisms close the structured-input gaps. For \(0<p\le1\), symmetrize the sign hardness data using polynomial-size Sylvester Hadamard blocks so that an optimal bipartite signing is realized by a PSD rank-one test up to a negligible vanishing error. Diagonal loading then makes the input positive definite while preserving the objective gaps. For \(1<p<2\), diagonal loading of the previously established subquadratic Hadamard-block instance introduces only a graph-independent constant and a negligible rank-one-dependent error, despite increasing each loaded diagonal to order the full dimension. The latter estimate uses the Hölder continuity of the subquadratic derivative and \(\sum_i|u_iv_i|\le\|u\|_p\|v\|_p\) for \(p<2\). The earlier superquadratic proof already works with positive definite integer input and either fitting domain.

## 1. Definitions, previous results, and theorem

For a real matrix \(B\) and fixed real \(p>0\), define
\[
 V_p(B)=\min_{\operatorname{rank}X\le1}\sum_{ij}|B_{ij}-X_{ij}|^p,\qquad
 V_{p,+}(B)=\min_{X=zz^\top,\ z\in\mathbb R^N}\sum_{ij}|B_{ij}-X_{ij}|^p .
\]
The second expression applies to square input of order \(N\). Both minima exist by closedness and boundedness of their sublevel sets. Their positive \(1/p\)-powers are the entrywise norm for \(p\ge1\) or quasi-norm for \(p<1\). Write \(W\) for either optimum; assertions made uniformly for \(W\) are about each domain separately, not equality of the minima.

**Theorem 1 (structured dichotomy).** For each fixed positive rational \(p\ne2\), there is a deterministic polynomial-time reduction from an NP-hard discrete decision problem to computing \(W(B)\) or \(W(B)^{1/p}\) to inverse-polynomial additive accuracy, with equivalent promise-gap threshold decision formulation, where every \(B\) is symmetric positive definite with integer entries bounded in magnitude by a polynomial in its encoding length. For each fixed real \(p>0,\ p\ne2\), there is a deterministic polynomial-time reduction to a dyadic value oracle for the same structured input class. The oracle accepts \(B\) and unary integer precision \(J\), returning a dyadic of denominator \(2^J\) within \(2^{-J}\) of the actual requested value; a polynomial-length dyadic rounded to this grid suffices. The exponent is fixed, not an encoded input, and may itself be uncomputable. At most three oracle queries suffice in every exponent case, with \(J=O_p(\log N)\) and output length polynomial. The reductions are for the exact or inverse-polynomial-accuracy evaluation problem, not a constant-factor approximation hardness claim or a general NP-membership claim. Rank exactly one may be required on the hardness instances.

For \(p=2\) and symmetric positive definite \(B\), the largest eigenvalue and its unit eigenvector supply an optimal PSD rank-one fit, and it is also an optimal unrestricted rank-one fit by Eckart–Young. Polynomial-bit numerical evaluation is therefore tractable. This is a numerical complexity split in the stated setting; it makes no assertion on arbitrary exact symbolic output for irrational powers.

The discrete hardness source for \(p\le1\) is Gillis–Vavasis (2018), *On the Complexity of Robust PCA and \(\ell_1\)-norm Low-Rank Matrix Approximation*, DOI10.1287/moor.2017.0895, arXiv:1509.09236v2, Theorem 1: computing \(\|A\|_{\infty\to1}=\max_{s,t\in\{\pm1\}}s^\top At\) on explicit sign matrices is NP-hard; their proof uses Hadamard matrices. Their Theorems 2–3 give sign-input rank-one hardness at \(p=1\). Our use of Hadamard symmetrization below credits this earlier Hadamard hardness method, not a first use claim. Ban et al., *A PTAS for \(\ell_p\)-Low Rank Approximation*, SODA2019, arXiv:1807.06101, proves approximation and higher-rank hardness results (especially rank \(d-1\)); those are distinct and credited. Gillis–Shitov arXiv:1706.00078 proves rank-one maximum-norm hardness. Prior semi-nonnegative fitting with a nonnegative vector constraint, weighted/missing-data rank-one approximations, rank-two nonnegative factorization, and low-rank completion are different fitting problems; no first general hardness of them is asserted.

We use three companion results as explicit inputs, each already internally reviewed (not external peer-reviewed):

1. **Fractional sign rounding:** Gillis-Vavasis-Fractional-Entrywise-Rank-One-Approximation-Exact-Sign-Rounding-Concave-Loss-Hardness-Reviewed-v2-20261225.md, 17,471 bytes, SHA-256 52aad58878b661d0bea860904a9f8302b3a62357f8a9672c0783478323f21a06. For \(0<p\le1\), the exact unrestricted rank-at-most-one optimum on every sign matrix \(S\) of shape \(a\times b\) equals \(2^{p-1}(ab-\|S\|_{\infty\to1})\). The p=1 endpoint is already prior Gillis–Vavasis. This identity, not a claim about PSD-restricted sign rounding, is used in §2.
2. **Subquadratic block realization:** Gillis-Vavasis-Ban-Subquadratic-Entrywise-Rank-One-Hardness-Hadamard-Block-Realization-Completes-Finite-Exponent-Dichotomy-Reviewed-v2-20261225.md, 31,275 bytes, SHA-256 29486010105e4b4162526f6c6d42d45c30847efeade404d7c0e15c0df77bbde4. For \(1<p<2\), the symmetric real matrix \(B_A\) constructed from a graph adjacency matrix in its §5 (order \(mL\), \(L\) power of two, diagonal blocks all ones, off-diagonal blocks \(3H_L-\epsilon A_{ij}\mathbf1\mathbf1^\top\) with \(\epsilon=m^{-K}\)) has, in both fitting domains,
\[
 L^{-2}W(B_A)=B_*+c_m\epsilon(2e-4C_{\max})+O_p(\epsilon m^{-12}),\quad
 B_*\asymp_p m^2,\quad c_m=g'(q)\asymp_p m^{-1}.
 \tag{1}
\]
All graph parameters have the companion meaning. The same bound holds if the fixed polynomial block exponent for \(L\) is enlarged; this follows directly from the explicit monotone discrepancy upper bound in its §5 for sufficiently large \(L\). \(B_*,c_m\) depend on \(m,p\) but not on \(A\), and can be evaluated to polynomial precision in polynomial time for fixed rational \(p\), as proved there.
3. **Superquadratic SPD identity perturbation:** Gillis-Vavasis-ABH-Superquadratic-Rank-One-Approximation-Positive-Definite-Hardness-Quantitative-Identity-Stability-All-Real-Precision-Reviewed-v2-20261225.md, 20,926 bytes, SHA-256 8076ab9d09c8ce05d00a20373b3e7299d95b346f82001446b2010497e92d1ac8. For each fixed \(p>2\) it already proves Theorem 1's hardness (both fitting domains and norm/power, integer SPD input). No new superquadratic proof is claimed here.

Thus it suffices to strengthen the first two regimes to the asserted SPD input and PSD fitting restriction, with arbitrary-real norm calibration checked explicitly.

## 2. Fractional and linear powers: symmetric sign data

Let \(A\) be an arbitrary \(m\times n\) sign matrix, with \(m,n\ge1\) and \(h=\|A\|_{\infty\to1}\). Put \(T=m+n\). For a power of two \(L\), let \(H=H_L\) be the symmetric Sylvester Hadamard matrix with entries \(H_{\alpha\beta}=(-1)^{\alpha\cdot\beta}\) (binary dot product mod two). It satisfies \(HH^\top=LI\).

Form a symmetric sign matrix \(S_A\) of order \(N=TL\), with coarse blocks each of size \(L\times L\). Label the first \(m\) groups "left" and the next \(n\) "right." Within either side, every coarse block is \(H\), diagonal blocks included. Between left group \(i\) and right group \(j\), the block is \(A_{ij}J_L\), \(J_L=\mathbf1\mathbf1^\top\); the reverse block is its transpose. Every entry is ±1. In particular the diagonal pattern (diagonal of \(H\) repeated \(T\) times) is independent of \(A\).

For any sign vectors \(s,t\in\{\pm1\}^N\), define normalized group sums in \([-1,1]\). The left-to-right contribution to \(s^\top S_A t\) is \(L^2 u^\top A v\) with \(u\in[-1,1]^m,v\in[-1,1]^n\). Its maximum over these boxes is \(L^2 h\), since optimizing a linear function on each box permits a vertex, or since any point of the cube is a convex combination of vertices. The reverse cross contribution is independently at most \(L^2 h\). Every within-side block contributes at most \(L^{3/2}\) in absolute value by \(\|H\|_{\mathrm{op}}=\sqrt L\) and the Euclidean norms \(\sqrt L\) of sign vectors. There are \(m^2+n^2\) such blocks. Therefore
\[
 \|S_A\|_{\infty\to1}\le2L^2h+(m^2+n^2)L^{3/2}.
 \tag{2}
\]
For a matching PSD rank-one test, take a maximizing pair of sign vectors \(u,v\) for \(h\) and form one sign vector \(s\) by repeating each left coordinate \(u_i\) and each right coordinate \(v_j\) \(L\) times. Then \(s^\top S_A s\) has cross contribution exactly \(2L^2 h\), with within-side contribution at least \(-(m^2+n^2)L^{3/2}\).

For \(0<p\le1\), companion 1 gives unrestricted \(V_p(S_A)=2^{p-1}(N^2-\|S_A\|_{\infty\to1})\). This is a lower bound also for \(V_{p,+}(S_A)\), without assuming a PSD sign rounding. The explicit PSD test \(ss^\top\) has sign mismatch loss \(2^{p-1}(N^2-s^\top S_A s)\). Combining the two bounds proves, uniformly for either fitting domain,
\[
 L^{-2}W(S_A)=2^{p-1}K_A+O_p(T^2/\sqrt L),\qquad
 K_A=T^2-2h .
 \tag{3}
\]
The integer \(K_A\) obeys \(m^2+n^2\le K_A\le T^2\) because \(0\le h\le mn\). The block construction amplifies the unknown \(h\) by \(L^2\), whereas the sign-discrepancy cost grows only as \(L^{3/2}\). No averaging of nonconvex scalar losses at arbitrary factors is used here.

### 2.1 Diagonal load for \(0<p<1\)

Let \(\lambda=N+1\) and \(D_A=S_A+\lambda I\). It is symmetric positive definite by strict diagonal dominance with positive diagonal: each diagonal is at least \(N\), and the off-diagonal absolute row sum is \(N-1\). Its integer entries are among \(\{-1,1,\lambda-1,\lambda+1\}\).

For \(0<p<1\), subadditivity of \(x^p\) on nonnegative arguments and the triangle inequality imply
\[
 \bigl||a+b|^p-|a|^p\bigr|\le |b|^p\qquad (a,b\in\mathbb R).
\]
One direction follows from \(|a+b|\le |a|+|b|\); the other by interchanging \(a+b\) and \(a\) with \(-b\). Thus for **every** fit \(X\), loaded and unloaded total losses differ by at most \(N\lambda^p\), independently of the entries of \(X\). The same holds for their minima in either fixed domain. Combining with (3) gives
\[
 L^{-2}W(D_A)=2^{p-1}K_A+O_p\left(T^2L^{-1/2}+T^{p+1}L^{p-1}\right).
 \tag{4}
\]
Since \(p-1<0\), choose a fixed integer \(B\) large enough that both \(T^{2-B/2}\) and \(T^{p+1+B(p-1)}\) are at most \(T^{-14}\). Let \(L\) be the least power of two at least \(T^B\). It lies below \(2T^B\), and the total error is at most \(T^{-12}\) for all sufficiently large \(T\). This choice is a polynomial in the original input size because p is fixed. Every integer input entry and the dimension are polynomially bounded. The zero approximant is not optimal for all sufficiently large padded sizes: after division by \(L^2\), its unloaded loss is \(T^2\), whereas (3) is at most \(2^{p-1}T^2+o(1)\) with \(2^{p-1}<1\). The diagonal-loading change for each value is \(o(1)\). Hence both fitting domains can insist on rank exactly one.

### 2.2 Diagonal load for \(p=1\)

The crude previous bound \(N\lambda\) is not negligible at the linear endpoint; instead subtract the known graph-independent constant
\[
 C_\lambda=\sum_{i=1}^N(|S_{ii}+\lambda|-|S_{ii}|)
 = N\lambda+\sum_i S_{ii}-N.
\]
For \(b\in\{-1,1\}\) define
\[
 D_\lambda(x)=|b+\lambda-x|-|b+\lambda|-(|b-x|-|b|).
\]
Then \(D_\lambda(0)=0\). Two triangle inequalities applied to the differences with basepoints \(b+\lambda,b\) give \(|D_\lambda(x)|\le2|x|\). Applying them to the differences with argument shift \(\lambda\) instead gives \(|D_\lambda(x)|\le2\lambda\). Consequently
\[
 |D_\lambda(x)|\le2\min(\lambda,|x|)\le2\sqrt{\lambda}\sqrt{|x|}.
\]
For rank-at-most-one \(X=uv^\top\), put \(Q=\sum_{ij}|X_{ij}|=(\sum_i|u_i|)(\sum_j|v_j|)\). By Cauchy–Schwarz,
\[
 \sum_i\sqrt{|X_{ii}|}=\sum_i\sqrt{|u_i||v_i|}\le\sqrt Q.
\]
Thus the **total** loaded loss minus \(C_\lambda\) differs from the unloaded loss at \(X\) by at most \(2\sqrt{\lambda Q}\), including \(X=0\).

An unloaded optimizer has unloaded loss at most \(N^2\) (compare zero), so \(Q\le2N^2\) by the triangle inequality. A loaded optimizer compared with zero after subtraction of \(C_\lambda\) obeys
\[
 Q-N^2-2\sqrt{\lambda Q}
 \le\sum_{ij}|(S_A)_{ij}-X_{ij}|+\sum_iD_\lambda(X_{ii})
 \le N^2.
\]
Here unloaded loss is at least \(Q-N^2\) by ordinary triangle inequality. Hence \(Q\le 2N^2+2\sqrt{\lambda Q}\le 2N^2+\tfrac12 Q+2\lambda\), giving \(Q\le4(N^2+\lambda)\). Therefore by testing each optimizer in the other domain (same fitting constraints, only input changed),
\[
 |W(D_A)-C_\lambda-W(S_A)|\le C N\sqrt\lambda .
\]
With \(\lambda=N+1\), division by \(L^2\) yields \(O(T^{3/2}/\sqrt L)\). Combined with (3), for \(p=1\),
\[
 L^{-2}(W(D_A)-C_\lambda)=K_A+O(T^2/\sqrt L).
 \tag{5}
\]
Choose \(L\ge T^{32}\) (power of two) to make this error at most \(T^{-12}\) for sufficiently large \(T\). The zero fit has normalized unloaded loss \(T^2\); the improvement \(2h>0\) is at least 2 because the sign matrix is nonzero and \(h\) is a positive integer (the maximum absolute signed sum cannot vanish on a nonzero bilinear form). Hence the same discrepancy permits rank exactly one.

## 3. Complexity and calibration for \(0<p\le1\)

Throughout we can replace \(A\) by an exactly duplicated matrix, repeating each row and each column twice, if needed to make both \(m,n\) even. This multiplies \(\|A\|_{\infty\to1}\) by four: for any sign choices on duplicated rows/columns the normalized duplicated sums are in the original cube, yielding upper bound four times the original norm, achieved by duplicating optimal signs. Recovering the new norm thus recovers the original. Both sizes are then at least 2. To avoid exceptional small dimensions where asymptotic constants have not stabilized, repeat all rows and columns a fixed further number of times depending only on fixed p; same argument gives known multiplicative scaling of h and ensures sufficiently large T. This is legitimate finite padding.

For rational \(0<p<1\), the value in (4) separates successive possible integers \(K_A\) by \(2^{p-1}\), a positive constant after normalization. Rational \(p\) allows computing \(2^{p-1}\) to inverse-polynomial accuracy by positive-root bisection; the error multiplied by \(K_A\le T^2\) can be made less than a small fraction of the gap. Thus testing whether \(h\) is at least the given integer threshold reduces to a rational midpoint threshold for the actual integer matrix (multiply normalized threshold by \(L^2\)). The promise gap is inverse-polynomial, indeed grows at integer scale. For \(p=1\), use (5) and the explicitly computable integer constant \(C_\lambda\). For the corresponding norm or quasi-norm at rational p, evaluate the monotone fixed rational power \(1/p\) at certified separation intervals; on polynomially bounded positive inputs bounded below by an inverse polynomial its derivative has at least an inverse-polynomial lower bound. Thus a rational separating threshold with inverse-polynomial gap is available for either objective. This is a many-one reduction from the prior NP-hard sign norm decision.

Now fix an arbitrary real \(0<p<1\), not necessarily computable. To obtain a power-loss oracle reduction without computing \(2^{p-1}\), construct also the all-ones reference \(A_0=J_{m,n}\), with \(h_0=mn\) and \(K_0=m^2+n^2\). The loaded reference uses exactly the same T,L,λ as the input. Query both \(W(D_A)\) and \(W(D_{A_0})\) at precision \(J=20\lceil\log_2 T\rceil\). Divide the returned values (not each separately by any unknown factor), multiply by the known integer \(K_0\), and round. Equation (4) with error at most \(T^{-12}\), plus normalized oracle errors at most \(T^{-20}\) since \(L^2\ge1\), gives
\[
 K_0\frac{\widehat W(D_A)}{\widehat W(D_{A_0})}=K_A+O_p(T^{-12}).
\]
Indeed denominator after analysis normalization has order \(K_0\asymp T^2\), and \(K_A/K_0\le2\). The error tends to zero and rounding is exact. Solve \(h=(T^2-K_A)/2\). At p=1, oracle evaluation and subtraction of the integer constant in (5) directly recovers \(K_A\) by rounding after division by known \(L^2\). For each fixed p this requires only dyadic arithmetic and fixed polynomial padding.

For a **quasi-norm** oracle \(W^{1/p}\) at arbitrary fixed \(0<p<1\), the ratio above equals approximately \((K_A/K_0)^{1/p}\), so rounding the power-loss ratio would be invalid. Instead construct a second reference \(A_1\) of the same even dimensions, with its four equal rectangular quadrants equal respectively to entries of
\[
 \begin{pmatrix}1&1\\1&-1\end{pmatrix}.
\]
Its sign norm is exactly \(h_1=mn/2\) by aggregation of normalized half-row and half-column sums and the 2×2 sign norm equal to 2; constant signs on the halves realize it. Thus \(K_1=T^2-mn=K_0+mn\) is explicitly known. Construct the same SPD input \(D_{A_1}\). With \(h\in[0,mn]\), all \(K_A/K_0\in[1,2]\), and \(K_1/K_0\in(1,3/2]\). Also \(\log(K_1/K_0)\ge c/T\): since even \(m,n\ge2\), \(mn\ge2(T-2)\), and \(K_0\le T^2\).

Query the quasi-norms \(Z_A,Z_0,Z_1\) of the three matrices at the same logarithmic precision. By (4), divide their true powers by \(L^2\) for analysis only; each is \(2^{p-1}K+O(T^{-12})\). The common multiplicative norm scale is \(L^{2/p}\), unknown but positive and at least one. The ratios of the dyadic outputs obey
\[
 \widehat Z_A/\widehat Z_0=(K_A/K_0)^{1/p}+O_p(T^{-14}),
 \quad
 \widehat Z_1/\widehat Z_0=(K_1/K_0)^{1/p}+O_p(T^{-14}),
 \tag{6}
\]
because the relative errors of the normalized power values, of order \(T^2\), are \(O_p(T^{-14})\); the \(1/p\)-power and the ratios have bounded local derivative in their **relative** deviations for fixed p, and the normalized oracle errors are negligible by \(L^{2/p}\ge1\). Both true ratios are in a fixed compact positive interval depending only on p. Thus compute
\[
 \widehat p=\frac{\log(K_1/K_0)}{\log(\widehat Z_1/\widehat Z_0)},\qquad
 \widehat K=K_0\exp(\widehat p\log(\widehat Z_A/\widehat Z_0))
\]
to, say, \(T^{-16}\) absolute precision in the final scalar log/exp calculations, using certified approximations with enough extra bits for their polynomially conditioned division. The true logarithm of the first reference ratio is at least \(c_p/T\), and (6) perturbs it by \(O_p(T^{-14})\), so the ratio is positive and away from zero in this sense for large T. The estimate of p has error \(O_p(T^{-13})\): write \(a=\log(K_1/K_0)>0\), measured log \(a/p+O_p(T^{-14})\) and divide, using \(a\ge c/T\). The second measured log differs from \((1/p)\log(K_A/K_0)\) by \(O_p(T^{-14})\), and its magnitude is bounded for fixed p. Therefore \(\widehat K-K_A=O_p(T^{-11})\). Round to recover the integer exactly. Polynomial-bit logarithms and exponentials of positive dyadic/rational numbers on the indicated bounded or polynomially bounded ranges are standard, e.g. range reduction to compact intervals and rapidly convergent Taylor series with explicit remainders; only polynomial precision is required and all constants can be hardcoded for fixed p. No numerical calculation of the exponent itself from an external source is presumed. This verifies the arbitrary-real quasi-norm claim, not just the power-loss one.

Every input has polynomial dimensions and integer bit complexity. Every objective value is at most the value at zero, of polynomial magnitude for every fixed p, and the oracle uses polynomially many output bits; calculations above are polynomial-time. This completes the fractional and linear structured cases.

## 4. Subquadratic powers: a general stable-loading estimate

Fix \(1<p<2\). We first prove an estimate independent of the particular Hadamard encoding. Suppose \(B\) is any real symmetric matrix of order \(N=mL\), all entries bounded in absolute value by 4, and all diagonal entries 1. Put \(\lambda=5N\) and \(D=B+\lambda I\). It is symmetric SPD because every diagonal is \(1+5N>4(N-1)\). The rank-one fitting domain is unchanged.

Define
\[
 C_\lambda=N((1+\lambda)^p-1),\quad
 d_\lambda(x)=|1+\lambda-x|^p-(1+\lambda)^p-(|1-x|^p-1).
\]
Then the loaded loss minus \(C_\lambda\) equals the unloaded loss plus \(\sum_i d_\lambda(X_{ii})\). We claim that
\[
 |d_\lambda(x)|\le C_p\lambda^{p-1}|x| \quad\hbox{for all real }x .
 \tag{7}
\]
Indeed \(s\mapsto \operatorname{sgn}(s)|s|^{p-1}\) is globally Hölder of order \(p-1\in(0,1)\): for same-sign arguments use subadditivity of the \((p-1)\)-power (so the difference is bounded by the power of the difference); for opposite signs use concavity to bound the sum of powers by \(2^{2-p}\) times the power of their sum. The derivative of \(|s|^p\) is \(p\,\operatorname{sgn}(s)|s|^{p-1}\), continuous at zero. The derivative of \(d_\lambda(x)\) is the difference of these derivatives at arguments a distance \(\lambda\) apart, with minus signs from differentiation in x. Thus its magnitude is at most \(C_p\lambda^{p-1}\) everywhere; \(d_\lambda(0)=0\) proves (7).

For any rank-at-most-one \(X=uv^\top\), put \(Q=\sum_{ij}|X_{ij}|^p=\|u\|_p^p\|v\|_p^p\). Cauchy–Schwarz and monotonicity of unnormalized finite-dimensional \(\ell_p\) norms give
\[
 \sum_i |X_{ii}|=\sum_i |u_i v_i|
 \le\|u\|_2\|v\|_2
 \le\|u\|_p\|v\|_p=Q^{1/p},
\]
since \(p<2\). Hence (7) bounds the absolute total loading error after subtracting \(C_\lambda\) by \(C_p\lambda^{p-1}Q^{1/p}\), with no bound assumed on individual products.

To control Q uniformly at loaded and unloaded optimizers, the unloaded loss satisfies the elementary global estimate
\[
 \sum_{ij}|B_{ij}-X_{ij}|^p
 \ge 2^{1-p}Q-\sum_{ij}|B_{ij}|^p
 \ge2^{1-p}Q-C_pN^2
\]
using \(|X|^p\le2^{p-1}(|B-X|^p+|B|^p)\). An unloaded optimizer has value ≤\(C_pN^2\), hence \(Q\le C_pN^2\). A loaded optimizer has value minus \(C_\lambda\) at most the unloaded value at zero, because \(d_\lambda(0)=0\). Thus
\[
 2^{1-p}Q\le C_pN^2+C_p\lambda^{p-1}Q^{1/p}.
\]
Young's inequality with powers \(p\) and \(p/(p-1)\) bounds the last term above by \(2^{-p}Q+C'_p\lambda^p\). Since \(\lambda=5N\) and \(p<2\), we obtain \(Q\le C''_pN^2\) also for loaded optimizers. The argument works in either fitting domain, including the option of zero. Testing each optimizer for the other problem gives
\[
 \left|W(B+\lambda I)-C_\lambda-W(B)\right|
 \le C_p \lambda^{p-1}N^{2/p}.
 \tag{8}
\]
This is an estimate on the optimum, rigorously uniform over bounded-entry symmetric inputs of the given order and diagonal pattern. It does not use a closeness or symmetry assumption about the optimizer.

Applying (8) to the companion matrix \(B_A\) of order \(N=mL\), and dividing by \(L^2\), gives an error bound
\[
 C_p m^{p-1+2/p}L^{p-1+2/p-2}
   =C_p m^{p-1+2/p}L^{-\eta_p},
 \quad \eta_p=\frac{(p-1)(2-p)}p>0.
 \tag{9}
\]
The sign of \(\eta_p\) is the key: this effect can be made smaller than any inverse polynomial in m by increasing the fixed polynomial exponent of the block size \(L\).

## 5. Structured subquadratic hardness and oracle calibration

Retain \(\epsilon=m^{-K}\), \(K\ge40\), in the earlier audited subquadratic companion, and choose \(L\) to be the least power of two at least \(m^B\), with fixed integer exponent \(B\) large enough for both that companion's discrepancy bound and
\[
 B\eta_p > K+20+p-1+2/p.
\]
Then (9) is at most \(C_p\epsilon m^{-20}\), negligible relative to the companion's \(\epsilon m^{-12}\). Since \(B\) is fixed for fixed p and \(L<2m^B\), all matrices remain polynomial size. Put
\[
 D_A=m^K(B_A+\lambda I),\quad \lambda=5mL,\quad
 \beta_m=B_*+C_\lambda/L^2.
\]
This is an integer SPD matrix, with all six entry values in a polynomial range (diagonal loaded value \(m^K(1+\lambda)\), original diagonal-block off-diagonals \(m^K\), and four off-block types \(\pm3m^K\) and \(\pm3m^K-1\)). Positive homogeneity under scaling and (1),(8) give, uniformly in the graph and both domains,
\[
 (m^{Kp}L^2)^{-1}W(D_A)
   =\beta_m+c_m\epsilon(2e-4C_{\max})+O_p(\epsilon m^{-12}).
 \tag{10}
\]
The offset is graph-independent and positive. Explicitly \(\beta_m\asymp\) a sum of \(B_*\asymp_p m^2\) and \(m((1+\lambda)^p-1)/L\), with a fixed polynomial upper bound \(m^{D}\) for a sufficiently large integer \(D\) depending only on \(p,B\). In particular choose \(D\) so \(\beta_m\le m^{D}\) and \(\beta_m\ge c_p m^2\) for all sufficiently large \(m\).

A zero fit cannot be optimal for large m: the companion's block-constant sign candidate has normalized unloaded advantage at least \(c/m\) over zero after allowing perturbation and realization errors (its strict baseline improvement proof), and the loaded/unloaded comparison (8) adds at most \(o(m^{-1})\) in normalized loss for the candidate as well as for zero. The latter bound follows directly from (7) and the candidate's \(Q=O(N^2)\); at zero the correction is exactly zero. Scale by \(m^K\) as appropriate. Thus rank exactly one is allowed.

For rational p, evaluate \(\beta_m\) and \(c_m\) to sufficient certified precision using the companion's explicit one-dimensional equation for q and fixed rational root arithmetic, plus the explicit offset \(C_\lambda/L^2\) evaluated the same way. Equation (10) separates MaxCut at k from below k using the midpoint \(\beta_m+c_m\epsilon(2e-4k+2)\), then multiply by \(m^{Kp}L^2\) and approximate by a rational dyadic. The graph-independent offset is polynomially bounded, scales are polynomially bounded, and \(c_m\epsilon\asymp\epsilon/m\); certified rounding to less than a small fraction of the scaled gap is polynomial time. The corresponding norm formulation follows by converting separated intervals through the increasing fixed rational power map; again its derivative on the polynomially bounded strictly positive value range has inverse-polynomial lower bound. This yields the claimed many-one inverse-polynomial promise-gap threshold.

For arbitrary fixed real \(1<p<2\), use a graph with no edges \(A_0\), a single-edge graph \(A_1\), and the input adjacency \(A\), all of the same padded vertex count, same \(L,K,\lambda\). In the power-value oracle, the two normalized true differences in (10) are
\[
 d_1=-2c_m\epsilon+O_p(\epsilon m^{-12}),\qquad
 d_A=c_m\epsilon(2e-4C_{\max})+O_p(\epsilon m^{-12}).
\]
Form the ratio of oracle-returned differences without actually computing the common unknown normalization \(m^{Kp}L^2\). Query precision \(J=(K+D+20)\lceil\log_2 m\rceil\) is more than sufficient: normalized oracle errors are at most \(O(\epsilon m^{-D-20})\) since the normalization is at least one. The ratio lies within \(O_p(m^{-9})\) of the integer \(2C_{\max}-e\), because the denominator has magnitude \(\asymp_p\epsilon/m\), and \(|2C_{\max}-e|\le m^2/2\). Round and recover maximum cut exactly. No exponent computation needed.

For the norm oracle, the normalized values have undergone the increasing transform \(z^{1/p}\) of the right side of (10); common norm scale is \(m^K L^{2/p}\). Let \(a_m=(1/p)\beta_m^{1/p-1}>0\), so \(a_m\ge c_p m^{-D}\). The crucial relative Taylor bound is
\[
 \sup_{z\in[\beta_m/2,2\beta_m]}\left|\frac{d^2}{dz^2}z^{1/p}\right|
 \le C_p a_m/\beta_m.
\]
This follows by direct differentiation, since \(1/p-2<0\) and \(z/\beta_m\) is bounded above and away from zero. Equation (10) has changes from baseline \(O_p(m\epsilon)\), so these points lie in the indicated interval for large m. Taylor expansion proves the normalized norm difference
\[
 d_A^{\rm norm}=a_m c_m\epsilon(2e-4C_{\max})
       +O_p(a_m\epsilon m^{-12}+a_m m^2\epsilon^2/\beta_m),
\]
and similarly with single edge, leading term \(-2a_m c_m\epsilon\). The offset-free Taylor error divided by the common leading scalar \(a_m c_m\epsilon\) is \(O_p(m^{-11}+m^3\epsilon/\beta_m)\), which times \(O(m^2)\) still tends to zero (indeed \(\beta_m\ge c_p m^2,\ K\ge40\)). The oracle errors after normalization are \(O(\epsilon m^{-D-20})\) by the same precision and scale at least one; the actual normalized denominator has order \(a_m c_m\epsilon\ge c_p\epsilon m^{-D-1}\), so the propagated oracle ratio error tends to zero as well. The ratio of returned norm differences therefore rounds to the same integer \(2C_{\max}-e\). This argument explicitly accounts for growth of the graph-independent diagonal-loading offset in the norm conversion.

The matrix order \(mL\), all entries and normalization scales are polynomially bounded in m for fixed p, and the objective magnitude has a polynomial bound by testing zero. Dyadic oracle outputs have polynomial bit lengths at the requested precision. This proves all computational statements for \(1<p<2\).

## 6. Dichotomy and exact validation status

Sections 2–3 extend the fractional and linear sign matrix hardness to symmetric positive definite integer input and either rank-one fitting domain. Sections 4–5 extend the subquadratic companion to the same structured class. The already reviewed superquadratic companion covers \(p>2\); the Frobenius exception is the classical SVD and for SPD data the optimal leading eigenvector fit is itself PSD. Thus Theorem 1 is a structured rank-one complexity dichotomy over every finite fixed positive exponent. The arbitrary-real statement concerns polynomial-length dyadic numerical value access, not an algorithm for uncomputable numbers and not exact symbolic algebraic output. No statement of approximate-fitting hardness at fixed relative error follows from these reductions.

A small exact integer regression accompanies the new symmetrization/loading part: Gillis-Vavasis-Universal-SPD-Rank-One-Hardness-Symmetrization-Loading-Exact-Checker-20261225.js, 1,707 ASCII bytes, SHA-256 53d54914d2b5c8af8d74f28270aed4f92b612b4449dd00c28817fe13a6e72de1. It checks exact sign norms by exhaustive sign row enumeration with optimized column signs for 180 symmetric block realizations (coarse m,n≤3, L=1,2), verifies the integer-squared Hadamard error bounds and PSD sign test, and checks 58,898 exact integer scalar instances of the p=1 loading inequality. All PASS. This checks finite arithmetic, not the entire asymptotic or complexity proof.

Additional direct WRS searches "rank one approximation positive definite integer p norm", "rank one approximation diagonal loading Hadamard hardness", "low rank approximation positive semidefinite rank one entrywise hardness" returned no records; earlier exact source and rank-one p-norm gates likewise found no matching theorem. Conventional targeted prior searches identified the earlier Gillis–Vavasis Hadamard sign norm proof, distinct weighted/missing/semi-nonnegative hardness, and Ban et al. corank-one proofs, not the present all-exponent SPD-input and PSD-fit dichotomy. Direct EvidencePress catalog had no matching Gillis/Vavasis/entrywise rank-one titles or summaries (454 visible releases in the related program's check); direct Hexagon for the exact structured follow-on remains unverified, with indexed searches not sufficient for complete priority. Prior searches are bounded and not proof of priority. Two independent internal mathematical audits passed the exact predecessor (32,219 UTF-8 bytes, SHA-256 108e314153fd6b82ed760ca59de27c5b1be9c65005e8250cf84ae361f40dd060). Director cold audit: Gillis-Vavasis-Universal-SPD-Loading-Director-Independent-Cold-Audit-20261225.md, 2,822 bytes, SHA-256 06f29e3c1ded782c96c05af541cfa439ec0dd28d57ebdc58af9521402c7c451c. Independent audit of the new SPD-loading theorem, by a reviewer who previously audited (but did not author) the subquadratic companion: Gillis-Vavasis-Universal-SPD-Rank-One-Hadamard-Loading-Independent-Cold-Audit-20261225.md, 6,968 bytes, SHA-256 0900f3cf7f2d39345eb56ea8ded14886f767bcdc59b72a2e0d7c4169f00debbe. Both separately confirmed the new symmetrization/diagonal-loading mechanisms and computational gap arguments. The fractional, subquadratic and superquadratic predecessors remain separate, expressly credited dependencies, and this revision changes review metadata and dependency links only; all mathematical statements and proofs are unchanged. Public immutable predecessor copies: [fractional sign rounding](https://github.com/blakestone-x/math/blob/a689d26eb0cf8ba879d177868f9712a415c979a4/Optimization/Gillis-Vavasis-Fractional-Rank-One-Approximation-Exact-Sign-Rounding-20261225/manuscript.md), [superquadratic hardness](https://github.com/blakestone-x/math/blob/a689d26eb0cf8ba879d177868f9712a415c979a4/Optimization/Gillis-Vavasis-ABH-Superquadratic-Rank-One-Approximation-Hardness-20261225/manuscript.md). Reviewed subquadratic dependency exact 31,275 bytes, SHA-256 29486010105e4b4162526f6c6d42d45c30847efeade404d7c0e15c0df77bbde4. No external peer review or Lean verification is asserted.

**End of manuscript.**