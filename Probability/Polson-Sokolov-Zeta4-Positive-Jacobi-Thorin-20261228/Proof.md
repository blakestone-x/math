# Polson–Sokolov Open Problem 30.5: positive Jacobi and Thorin measure for the Cohen–Rhin–Sorokin–Zudilin ζ(4) recurrence

Status: two independent internal cold mathematical audits and director review passed; priority provisional. This answers the ζ(4) branch of Open Problem 30.5, not its higher-order Ball–Rivoal/Dupont branch. The exact original three-term recurrence has the wrong sign for a real symmetric Jacobi realization on consecutive levels. Classical alternate-level contraction repairs it. We give an explicit positive selfadjoint operator with compact resolvent, probability Thorin measure and gamma convolution of mean ζ(4)/13. A general positive continued fraction version is also established under naturally verifiable growth hypotheses.

## 1. Source and prior

Polson–Sokolov, *On Langlands Conjectures: Probabilistic Methods*, edition 1, v1.4.0, Chapter 30, Open Problem 30.5 p. 561, label op:zvbanded, https://github.com/VadimSokolov/langlands/blob/v1.4.0/book/chapters/ch_zeta.tex and author list https://vsokolov.org/books/langlands/results.html (lines 1776–1783). The source asks to repeat the Apéry Jacobi construction for Zudilin's second-order recurrence for ζ(4) and the higher-order recurrences attached to odd zeta values. We solve only the first part explicitly, without claiming all banded recurrences are symmetrizable.

Primary recurrence: W. Zudilin, *Well-poised hypergeometric service for diophantine problems of zeta values*, J. Théor. Nombres Bordeaux 15 (2003), 593–626, §2 equations (3)–(7), Theorems 1–2, https://numdam.org/item/JTNB_2003__15_2_593_0/ and author PDF https://wain.mi-ras.ru/PS/z234.pdf#page=4. Zudilin himself credits Sorokin's independent Padé calculation, and Cohen–Rhin in 1981 for the earlier differently normalized recurrence. We use his normalization.

For n≥1, write

(n+1)^5 u_{n+1} − b_n u_n − 3 n³(3n−1)(3n+1)u_{n−1}=0,
b_n=3(2n+1)(3n²+3n+1)(15n²+15n+4)
=270n⁵+675n⁴+702n³+378n²+105n+12.

The independent solutions have (u_0,u_1)=(1,12), (v_0,v_1)=(0,13). Zudilin Thm1 proves v_n/u_n→ζ(4); Thm2 gives the exact generalized continued fraction

ζ(4)/13 = 1/[b_0 + c_1/(b_1+c_2/(b_2+...))],   c_n=3 n⁸(9n²−1)>0 (n≥1).

This fraction, its convergence, and the original recurrence are prior, not new. Alternate-level contraction of a continued fraction is likewise classical, e.g. NIST DLMF §1.12, equation 1.12.23 https://dlmf.nist.gov/1.12 and Lorentzen–Waadeland, *Continued Fractions with Applications* (1992). We give the matrix proof because it supplies strict positivity and the infinite-operator realization directly. Exact source/Thorin/Jacobi keyword searches and live repo search "Zudilin zeta Thorin" found no existing exact application; no guaranteed priority.

## 2. Why the literal one-level recurrence does not yield a real symmetric Jacobi matrix

For a tridiagonal operator with positive diagonal b_n and real offdiagonal d_n, the leading principal inverse continued fraction at zero is 1/(b_0−d_1²/(b_1−d_2²/(...))). Equivalently the determinant recurrence has coefficient −d_n² at the previous-principal-minor term. Zudilin's continued fraction instead uses +c_n. The product of opposite off-diagonals of the associated nonsymmetric recurrence matrix is −c_n<0. Under any invertible diagonal similarity this product is preserved; a real symmetric pair would have nonnegative product. Thus a literal diagonal symmetrization retaining consecutive original recurrence levels is impossible. This does not imply the scalar limit ζ(4)/13 lacks a positive Jacobi representation; contraction gives one.

## 3. Explicit Jacobi coefficients

Let d_n=√c_n for n≥1 and d_0=0. On even indices 2j (j≥0) define

B_j=b_{2j} + c_{2j}/b_{2j−1} + c_{2j+1}/b_{2j+1},

where the term with c_0 is omitted for j=0, and

A_{j+1}=√(c_{2j+1} c_{2j+2})/b_{2j+1} >0, j≥0.

The desired positive Jacobi operator J_4 has diagonal B_j and offdiagonal +A_{j+1}. In particular B_0=12+24/2142=12+4/357 (b_1=2142), and A_1>0. The diagonal and squared offdiagonal are explicit rational functions of j; this is an actual contraction of the given recurrence, not an arbitrary spectral representation of the scalar ζ(4).

For verification, first use the negative offdiagonal gauge J_- (unitarily conjugate by alternating signs, fixing e_0). On finite-support sequences x=(x_j) define the closed-form candidate

q(x)=Σ_{j≥0} b_{2j}|x_j|² + Σ_{j≥0} |d_{2j+1} x_j−d_{2j+2}x_{j+1}|²/b_{2j+1}.

Expanding shows it has precisely diagonal B and offdiagonal −A. In particular q≥Σ b_{2j}|x_j|²≥12||x||². Since c_n=O((n+1)^{10}), b_n≈(n+1)^5, all square coefficients d_{2j+1}²/b_{2j+1}, d_{2j+2}²/b_{2j+1} are bounded by C b_{2j}, C b_{2j+2}, respectively; hence q≤C'Σ b_{2j}|x_j|². The form is closed on the weighted ℓ² domain {Σ b_{2j}|x_j|²<∞}; finite support is a form core by truncation in the equivalent weighted norm. It determines a unique positive selfadjoint operator in the form sense. Compactness of the weighted-domain embedding into ℓ² (b_{2j}→∞) gives compact resolvent. The tridiagonal action on finite support lies in ℓ², so e_j are in its operator domain. The gauge Ux_j=(-1)^j x_j defines J_4=U J_- U, preserving positivity and compact resolvent.

No claim about other selfadjoint extensions is needed: the canonical Friedrichs form operator is sufficient and explicit. The form realization suffices and does not require an essential-selfadjointness claim.

## 4. Exact inverse moment via finite Schur complements

Let M_N be the (2N+2)-dimensional real tridiagonal matrix, indexed 0,...,2N+1, with diagonal b_n, upper diagonal d_{n+1}, lower diagonal −d_{n+1}. It is invertible since real part of x* M_N x is Σ b_n|x_n|²>0. Eliminating one row/column from the right at a time gives

(M_N^{-1})_{00}=1/[b_0+c_1/(b_1+...+c_{2N+1}/b_{2N+1})].

There are no zero scalar denominators: all b_n,c_n positive, so backing up from the last positive b preserves strict positivity.

Now group all even indices 0,2,...,2N first and odd indices 1,3,...,2N+1 last. The matrix is the block matrix [D_E C; −C^T D_O], with both D positive diagonal. Its even Schur complement is D_E+C D_O^{-1}C^T. Each odd column of C has entries +d_{2j+1} in even row j and −d_{2j+2} in even row j+1 if that row exists. Therefore the complement is exactly the principal restriction of q to x_0,...,x_N, with x_{N+1}=0. In particular its final diagonal retains the c_{2N+1}/b_{2N+1} contribution; choosing odd last index is essential. This equals the principal block J_-^{(N)}, not a different Neumann truncation. Since U fixes e_0,

(e_0,J_4^{(N)−1}e_0)=(M_N^{-1})_{00}.

Pass to the limit through the elementary variational identity

(e_0,J_4^{-1}e_0)=sup_{x in form domain} [2 Re(x_0)−q(Ux)].

On the nested finite-support spaces the suprema are exactly the finite inverse moments and converge monotonically to the full supremum by the form-core property. Zudilin's convergent subsequence tends to ζ(4)/13. Therefore

(e_0,J_4^{-1} e_0) = ζ(4)/13.

This proves exact operator identification without assuming convergence of an unbounded nonsymmetric skew matrix or its inverse.

## 5. Thorin measure and additional exact structure

Let μ_4 be the spectral probability measure of J_4 at e_0. Positivity and compact resolvent imply support on eigenvalues Λ_k≥12 tending to infinity, each eigenspace simple by the coordinate recurrence from e_0 and A_{j+1}>0. Every normalized eigenfunction has nonzero zeroth coordinate, so μ_4=Σ W_k δ_{Λ_k} with W_k>0 and Σ W_k=1. By Section 4,

∫ x^{-1} μ_4(dx)=ζ(4)/13.

By e_0 in the operator domain, ∫x μ_4(dx)=B_0=12+4/357. Thus finite log moment and spectral Thorin integrability hold. With independent unit-rate gammas G_{W_k}, the variable

Y_4=Σ G_{W_k}/Λ_k

is finite a.s. by its finite expectation, its Laplace transform is exp[−∫log(1+s/x) μ_4(dx)], and its mean is ζ(4)/13. This is the exact analog of the source's ζ(3)/6 GGC, now using the even-contracted operator.

The spectral measure is fully specified by explicit Jacobi coefficients and the Friedrichs form; no closed formulas for individual Λ_k,W_k are claimed. As a computational characterization, its transform resolvent at nonreal z is the limit of the corresponding finite principal block inverse (Galerkin form convergence; alternatively apply the bounded functional calculus to the strongly convergent positive inverses). Thus the full atomic measure is characterized by a concrete continued fraction, not just its first inverse moment. The separate Apéry GGC Open30.4 argument applies verbatim to this nontrivial discrete probability Thorin measure: its density is not HCM and it has no Wald partner in the same convention, using the separately internally audited proof, already available in the repository.

## 6. General positive continued fraction version

Take any positive sequences b_n,c_n (c_0=0) with inf b_n>0, b_{2j}→∞ and

sup_j c_{2j+1}/(b_{2j+1} b_{2j})<∞,
sup_j c_{2j+2}/(b_{2j+1} b_{2j+2})<∞.

Then all form and Schur arguments above apply literally. The odd-ending continued fractions at zero increase in value and converge to the first inverse moment of the explicit positive even-contracted Jacobi operator. Indeed their values are the suprema on nested form subspaces; no independent convergence theorem is needed for this subsequence. If the full original fraction converges, this is its exact value. The full fraction need not converge under just these hypotheses, and we make no such claim. Offdiagonal coefficients strictly positive ensure all spectral weights positive; the first moment equals b_0+c_1/b_1, so this is a probability Thorin measure. This includes the positive-numerator Cohen–Rhin–Sorokin–Zudilin recurrence as a special case. It does not automatically turn arbitrary higher-order recurrences into positive banded matrices, as multi-step offdiagonal products and their signs pose separate conditions.

## 7. Scope and prior disclaimer

This is a prior-aware operator/probability application of classical continued-fraction contraction, not a new ζ(4) recurrence or continued fraction. The literature search did not find the particular compact positive Jacobi / Thorin realization, but priority remains provisional. The source question's ζ(4) branch is answered by the explicit construction; its Ball–Rivoal/Dupont higher-order branch remains open here. No claim about irrationality or arithmetic denominators beyond Zudilin's cited result.
