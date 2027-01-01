# Every admissible cycle spectrum has a realization with the strong spectral property

Blake Stone — January 1, 2027

## Abstract

We give an affirmative answer to the question posed by Laikhuram and Lin in Section 5 of their work on discrete Schrödinger inverse eigenvalue problems (LAA 2026), recorded as SP-31 in the numerical linear algebra open-problem collection. Every spectrum realizable by a real symmetric matrix with graph exactly a cycle has a realization with the strong spectral property, with any prescribed edge-sign pattern of that cycle that permits the spectrum. In particular this answers the all-negative discrete Schrödinger version as well. A simple arrowhead-coordinate argument converts the inverse problem on a cycle into the inverse problem on a path with variable endpoint weights; it proves local surjectivity onto the full arrowhead parameter space modulo orthogonal similarity. We also prove the more general statement for arbitrary signed real arrowhead data satisfying the natural repeated-eigenvalue parity criterion and obtain arbitrarily small prescribed nonzero products of the cyclic couplings.

## 1. Statement

For a simple cycle \(C_n\), \(n\ge3\), write \(\mathcal S_\sigma(C_n)\) for the real symmetric matrices whose off-diagonal support is exactly the edges of \(C_n\), with sign \(\sigma_e\in\{+1,-1\}\) assigned to every edge. The diagonal is arbitrary. A matrix \(A\in\mathcal S_\sigma(C_n)\) has the strong spectral property (SSP) if a real symmetric \(X\) satisfying
\[
[A,X]=0,\qquad X_{ii}=0,\qquad X_{ij}=0\quad(\{i,j\}\in E(C_n))
\]
must be zero.

Laikhuram and Lin [1, Sec. 5] ask whether every spectrum allowed in \(\mathcal S(C_n)\) is allowed there by a matrix having SSP, and ask the corresponding question for the discrete Schrödinger class (all off-diagonal edges negative) using the alternating interlacing criterion in their Theorem 1.6. The actual registry SP-31 [2] asks the former in exactly these terms. We prove both, more strongly preserving any admissible sign pattern.

**Theorem 1.** Let \(\lambda_1\le\cdots\le\lambda_n\) be real and put \(s=\prod_{e}\sigma_e\). The following are equivalent:

(i) The multiset \(\{\lambda_i\}\) is the spectrum of some matrix in \(\mathcal S_\sigma(C_n)\).

(ii) There is no eigenvalue of multiplicity more than two; whenever \(\lambda_i=\lambda_{i+1}\), its index satisfies
\[
s(-1)^{n-1-i}=-1. \qquad \text{(1)}
\]

(iii) The multiset is the spectrum of some matrix in \(\mathcal S_\sigma(C_n)\) with SSP.

Moreover every sufficiently small prescribed number \(\tau>0\) is attainable as \(\prod_{e}|A_e|\) by such an SSP realization. There is no claim that every realization has SSP; the affirmative result is an existence theorem. In the all-negative class \(s=(-1)^n\), (1) requires \(i\) even, reproducing the known Ferguson alternating-interlacing criterion [1, Thm. 1.6; 3] while adding SSP.

The proof is constructive. We first set out three elementary coordinate facts.

## 2. Jacobi and arrowhead coordinates

### 2.1 Inverse spectral coordinates for a finite path

Let \(m\ge2\), choose real distinct numbers \(\mu_1<\cdots<\mu_m\), and choose \(w_j>0\), \(\sum_jw_j=1\). There is a real symmetric irreducible Jacobi matrix \(B\) of order \(m\) with positive off-diagonal entries, whose spectrum is \((\mu_j)\) and whose unit eigenvectors \(u_j\) can be chosen with first coordinates \(u_j(1)=\sqrt{w_j}>0\). These coordinates depend smoothly on the \(\mu_j\) and \(w_j\), locally on this open ordered domain.

For completeness, regard real polynomials of degree at most \(m-1\) as a Hilbert space with inner product \(\sum_jw_j f(\mu_j)g(\mu_j)\). This inner product is positive definite by the root bound. Orthonormalize \(1,t,\dots,t^{m-1}\), choosing each positive leading coefficient, obtaining polynomials \(q_k\), \(0\le k<m\). Multiplication by \(t\) on the functions on \(\{\mu_j\}\) gives a self-adjoint operator; in this polynomial basis it is tridiagonal, by degree and orthogonality, and each subdiagonal entry is the ratio of successive positive leading coefficients, hence positive. The orthogonal evaluation matrix \(U_{kj}=\sqrt{w_j}\,q_{k-1}(\mu_j)\), \(1\le k,j\le m\), diagonalizes \(B\), with the desired first coordinates. All constructions use positive square roots and nonzero denominators, so are smooth locally.

Write
\[
p(z)=\prod_{j=1}^m(z-\mu_j),\qquad
c=\prod_{k=1}^{m-1}B_{k,k+1}>0.
\]
We need the exact endpoint identity
\[
u_j(1)u_j(m)=\frac{c}{p'(\mu_j)}. \qquad \text{(2)}
\]
Indeed the \(1,m\) entry of \((zI-B)^{-1}\) is \(c/p(z)\), by the cofactor formula for a tridiagonal matrix. Explicitly the deleted last row and first column minor has triangular form with product of the negative subdiagonals on its diagonal; the cofactor sign cancels these \(m-1\) negatives. The spectral expansion is \(\sum_j u_j(1)u_j(m)/(z-\mu_j)\), and residues give (2).

### 2.2 Arrowhead inverse spectra

For distinct \(\mu_1<\dots<\mu_m\), a real vector \(v\), and \(d\in\mathbb R\), define
\[
T(\mu,v,d)=\begin{pmatrix}d&v^{\mathsf T}\\v&\operatorname{diag}(\mu_1,\ldots,\mu_m)\end{pmatrix}.
\qquad \text{(3)}
\]
Its characteristic polynomial equals
\[
f(z)=(z-d)p(z)-\sum_{i=1}^{m}v_i^2\frac{p(z)}{z-\mu_i}. \qquad \text{(4)}
\]
Given an ordered \(m+1\)-tuple \(\lambda\), choose any distinct \(\mu_i\) satisfying \(\lambda_i\le\mu_i\le\lambda_{i+1}\). Let \(f_\lambda(z)=\prod_{i=1}^{m+1}(z-\lambda_i)\). Then
\[
d=\sum_{i=1}^{m+1}\lambda_i-\sum_{i=1}^{m}\mu_i,\qquad
v_i^2=-\frac{f_\lambda(\mu_i)}{p'(\mu_i)}\ge0 \qquad \text{(5)}
\]
give precisely this spectrum. Nonnegativity follows by counting the signs of the factors for interior interlacing; the boundary gives zero. To prove the polynomial equality, the leading coefficient and the next coefficient of (4) match \(f_\lambda\) by the choice of \(d\). The difference has degree at most \(m-1\) and vanishes at the \(m\) distinct \(\mu_i\), hence is zero.

We will choose \(\mu_i\) strictly interior when \(\lambda_i<\lambda_{i+1}\) and at the common endpoint otherwise. In the absence of any triple eigenvalue, these choices are strictly increasing (consecutive open intervals cannot meet their common endpoint), and \(v_i^2>0\) exactly for strict inequalities. We take \(v_i\ge0\).

### 2.3 Local arrowhead completeness modulo similarity

Let a symmetric matrix \(T\) have form (3), with all \(\mu_i\) distinct, including when some \(v_i=0\). Suppose a symmetric matrix \(Y\) commutes with \(T\) and is orthogonal in the trace inner product to every arrowhead variation of the form (3) (arbitrary diagonal and arbitrary real hub-to-leaf entries). Then \(Y=0\).

Indeed orthogonality gives its diagonal and all hub-to-leaf entries zero. It has block form \(0\oplus Z\), with \(Z\) symmetric and zero diagonal. The leaf block of \([T,Y]=0\) is \([\operatorname{diag}\mu,Z]=0\), which gives \((\mu_i-\mu_j)Z_{ij}=0\); all off-diagonal entries of \(Z\) vanish.

This assertion uses the full arrowhead variation space, even when the specific \(T\) has zero hub entries. It is exactly the infinitesimal transversality we will pull back to a cycle.

## 3. The cycle chart

By a diagonal signature similarity, any prescribed cycle edge-sign pattern can be transformed to one in which all edges except the edge from the final path endpoint to the hub are positive and that last edge has sign \(s\). To see this, choose a sign at the hub and propagate it along the spanning path to make successive edges positive; the remaining edge sign is the invariant product \(s\). Signature similarity preserves both the spectrum and SSP, since conjugating \(X\) by the same signature preserves its prescribed zero pattern and commutation. It thus suffices to construct a positive path with one signed closing edge.

Use the hub as the first coordinate and the \(m=n-1\) path vertices as the remaining ones. The desired cycle matrix is
\[
A=\begin{pmatrix}d&(a e_1+b e_m)^{\mathsf T}\\a e_1+b e_m&B\end{pmatrix},
\quad a>0,\quad \operatorname{sign}(b)=s,
\qquad \text{(6)}
\]
with \(B\) the positive irreducible Jacobi matrix of Section 2.1. Its two endpoints are distinct because \(m\ge2\), and its exact off-diagonal support is \(C_n\).

Let \(U\) be the orthogonal polynomial evaluation matrix above. Conjugating by \(Q=1\oplus U\), so that \(Q^{\mathsf T}AQ=T\), yields the arrowhead data
\[
v_i=a\sqrt{w_i}+\frac{bc}{p'(\mu_i)\sqrt{w_i}}.
\]
Put \(x_i=a\sqrt{w_i}>0\), \(\theta=abc\), with \(\operatorname{sign}(\theta)=s\). Then
\[
v_i=x_i+\frac{\theta}{p'(\mu_i)x_i}. \qquad \text{(7)}
\]
Conversely any positive vector \(x\), any nonzero real \(\theta\) of sign \(s\), and any ordered distinct \(\mu\) give a matrix (6) by the formulas
\[
a=\Big(\sum_i x_i^2\Big)^{1/2},\quad w_i=x_i^2/a^2,\quad
B=B(\mu,w),\quad c=\prod B_{k,k+1},\quad
b=\theta/(ac). \qquad \text{(8)}
\]
These formulas are smooth, and \(|\theta|\) is exactly the product of the absolute values of the cycle edge weights.

The benefit of (7) is that for fixed \(\theta\) and \(\mu\), the \(x_i\) are independent variables with no normalization constraint. The weight normalization is already absorbed into the free scalar hub coupling \(a\).

## 4. Necessity of the spectral parity condition

Take a realization of (i) and put it in the form (6) by signature similarity. The path principal submatrix \(B\) has simple real eigenvalues: recurrence along its nonzero edges shows any eigenvector is determined by its first coordinate, which cannot vanish. Denote these eigenvalues by \(\mu_i\), order them increasingly, and apply Cauchy interlacing. A triple eigenvalue of \(A\) would force two consecutive equal \(\mu_i\), impossible. If \(\lambda_i=\lambda_{i+1}\), interlacing forces \(\mu_i=\lambda_i\). In the arrowhead conjugation, (4) evaluated at \(\mu_i\) gives \(v_i=0\), since \(p'(\mu_i)\ne0\).

Formula (7) then requires \(\theta/p'(\mu_i)<0\) because \(x_i>0\). Since \(\operatorname{sign}p'(\mu_i)=(-1)^{m-i}\), this is (1). Necessity does not use the previously known classification of periodic Jacobi spectra.

## 5. Local construction of an SSP cycle

Assume (ii) and choose the arrowhead data of Section 2.2 by strict interlacing away from double eigenvalues. Choose a nonzero \(\theta\) of sign \(s\) sufficiently close to zero that
\[
4\theta/p'(\mu_i)<v_i^2
\quad\text{whenever }\theta/p'(\mu_i)>0. \qquad \text{(9)}
\]
Such a choice is possible: \(v_i=0\) only at repeated eigenvalues, where (1) makes \(\theta/p'(\mu_i)<0\). There are finitely many positive-case indices and all their \(v_i\) are positive. For any sufficiently small prescribed positive \(|\theta|\), (9) holds.

For each \(i\) set
\[
x_i=\frac{v_i+\sqrt{v_i^2-4\theta/p'(\mu_i)}}2. \qquad \text{(10)}
\]
The discriminant is strictly positive by (9) or by the negative sign of \(\theta/p'(\mu_i)\). In the positive case \(v_i>0\) and hence \(x_i>0\); in the negative case the square root is strictly larger than \(|v_i|\), so \(x_i>0\), even if \(v_i=0\). Formula (10) is the positive solution of (7), with the larger branch selected when both roots are positive.

These inequalities are strict. Thus, keeping \(\theta\) fixed, (10) continues smoothly to an open neighborhood of the full arrowhead data \((\mu,v,d)\) in \(\mathbb R^{2m+1}\). This includes arbitrary small independent variations of all real \(v_i\), even through zero at the repeated-eigenvalue indices. Together with (8), (6) and the smoothly varying orthogonal evaluation matrix \(Q\), this yields a smooth family
\[
A(z)=Q(z)T(z)Q(z)^{\mathsf T}\in\mathcal S_\sigma(C_n),\qquad z=(\mu,v,d), \qquad \text{(11)}
\]
in the transformed sign gauge; all cycle edges remain nonzero with the correct signs. At the original \(z_0\) it has the prescribed spectrum.

To prove SSP at \(A=A(z_0)\), suppose \(X\) is any annihilator. It is orthogonal to every symmetric perturbation supported on the cycle and diagonal, hence in particular to each derivative \(\dot A\) of (11). Set \(Y=Q^{\mathsf T}XQ\); this symmetric matrix commutes with \(T\). Differentiating (11) in any of the independent parameter directions gives
\[
Q^{\mathsf T}\dot A Q=\dot T+[K,T],\qquad K=Q^{\mathsf T}\dot Q=-K^{\mathsf T}. \qquad \text{(12)}
\]
Cyclicity of trace and commutation give \(\operatorname{tr}(Y[K,T])=\operatorname{tr}([T,Y]K)=0\). Since \(\operatorname{tr}(X\dot A)=0\), \(\operatorname{tr}(Y\dot T)=0\) for every arrowhead variation. Section 2.3 gives \(Y=0\), so \(X=0\). This proves SSP.

Finally conjugate back by the fixed signature matrix to the prescribed original sign pattern. This proves (ii)\(\Rightarrow\)(iii), preserving the absolute product \(|\theta|\), and (iii)\(\Rightarrow\)(i) is immediate. Theorem 1 follows.

## 6. Consequences and scope

For the unrestricted real symmetric graph class, the criterion says exactly that multiplicities are at most two and that the indices of all repeated adjacent eigenvalues have the same parity (if there are no repetitions, either cycle sign product works). This is the union over the two sign products. For the negative-edge class, the repeated indices must be even, giving exactly \(\lambda_1<\lambda_2\le\lambda_3<\lambda_4\le\cdots\) as in the classical criterion, now with SSP. The prior characterization of the periodic Jacobi spectrum itself is not claimed as new.

The solution is stronger than existence of one transverse matrix: for every admissible spectral multiset and every admissible sign pattern, our explicit procedure has a nonempty interval of choices of the absolute product of cycle weights, and at each such choice the full arrowhead family locally lifts into cycle matrices modulo smooth orthogonal similarity. This gives a constructive transversality certificate at every realization produced by the procedure, with no assumption about simple eigenvalues of the cycle itself.

The proof requires neither generic simplicity of the target spectrum nor an appeal to a general algebraic feasibility oracle. It works for \(n=3\) as well (where SSP is automatic because the cycle is a complete graph); the path-endpoint calculation still applies to the two path vertices. It does not say that every cycle realization is transverse, nor does it characterize all allowable products of edge weights. Neither assertion is needed for the historical question.

As one immediate application, the signed supergraph lemma in [1, Thm. 3.3] now permits adding any missing edges to the constructed signed cycle, with any chosen signs, preserving the cycle spectrum and SSP. This is a consequence of their existing theorem, not a new general supergraph lemma.

## References and verification scope

[1] Anzila Laikhuram and Jephian C.-H. Lin, *Inverse eigenvalue problem for discrete Schrödinger operators of a graph*, Linear Algebra and its Applications 730 (2026), 566–586. DOI 10.1016/j.laa.2025.10.030. Direct primary preprint https://arxiv.org/html/2506.15430v1, Theorem 1.6, Remark 1.7, Proposition 3.1, Theorem 3.3 and Section 5 (concluding explicit SSP questions for cycles; the signed question is understood from Theorem 1.6). Both questions are answered by Theorem 1.

[2] Alex Townsend, *Open Problems in Numerical Linear Algebra*, problem SP-31, canonical exact statement and December 30, 2026 literature check: https://raw.githubusercontent.com/ajt60gaibb/OpenProblemsInNLA/main/eigenvalues-and-inverse-problems/SP-31/README.md . The question asks for every spectrum of a symmetric matrix with off-diagonal graph exactly \(C_n\) to admit an SSP realization.

[3] W. E. Ferguson, Jr., *The construction of Jacobi and periodic Jacobi matrices with prescribed spectra*, Mathematics of Computation 35 (1980), 1203–1220. Classical construction and alternating spectral condition, credited by [1, Thm. 1.6]. Our Gram–Schmidt construction is the classical finite Jacobi inverse spectral mechanism; the new argument is its cyclic endpoint-weight arrowhead chart and differential SSP transfer.

Source statements directly checked. Independent mathematical cold review by three separate agents reconstructed the Jacobi endpoint residue, interlacing parity, smooth full arrowhead coordinate chart and commutator trace transfer without finding a gap. A separate current-source and raw-registry gate over WRS (14,045 records) and AIRR (5,212 records), including broad cycle/SSP and author searches, returned no exact competing theorem; the fresh full own repository tree at immutable snapshot de6ead9eaa08cfed9aea1f753a0e714053c2cc86 (86,784 paths) likewise returned no exact matching path using the source author and cycle/SSP aliases. The classical spectrum classification is explicitly attributed. No external peer-review or formal-verification claim is made.
