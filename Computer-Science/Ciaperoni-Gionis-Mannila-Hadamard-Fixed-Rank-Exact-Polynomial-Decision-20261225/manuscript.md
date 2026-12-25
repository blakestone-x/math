# Exact fixed-rank Hadamard decomposition is polynomial-time decidable: all fixed factor tuples and the additive/multiplicative model

**Independently audited mathematical manuscript, 25 December 2026.** In *The Hadamard decomposition problem*, Ciaperoni, Gionis and Mannila (2024), Problem 1 and §4.3, formulate the optimization problem for two low-rank Hadamard factors, and note that deciding exact (zero-error) feasibility belongs to the existential theory of the reals. The Schaefer–Cardinal–Miltzow compendium lists the decision problem as A-Open9, with the prescribed ranks exact rather than upper bounds. We prove polynomial-time decidability for **every fixed tuple of ranks**, including both the source's at-most formulation and the compendium's exact-rank formulation. The argument extends to an arbitrary fixed number of factors and the source's mixed additive/multiplicative model. Thus no fixed pair of ranks yields an NP-hard decision problem unless P=NP. The variable-rank complexity and the best approximate decomposition problem are not resolved here. Standard fixed-dimensional real-algebraic quantifier elimination, and related bounded-rank methods for nonnegative and PSD factorizations, are prior, as is the tensor-feature representation in the 2026 work of Gillis–Saha–Sicilia–Vandaele [6]; we give a self-contained reduction of the Hadamard problem to those tools without generic-position or full-product-rank assumptions.

## 1. Problem statements and result

For equally sized real matrices \(D^{(h)}\), the Hadamard product \(\bigodot_hD^{(h)}\) has entries \(\prod_hD^{(h)}_{ij}\). Fix a positive integer \(b\); for each \(h\in\{1,\ldots,b\}\) fix a positive integer \(k_h\). On input a rational matrix \(M\in\mathbb Q^{m\times n}\), consider the existence of real matrices \(D^{(1)},\ldots,D^{(b)}\in\mathbb R^{m\times n}\) satisfying
\[
  M=\bigodot_{h=1}^b D^{(h)},\qquad
  \operatorname{rank}D^{(h)}\le k_h\quad(1\le h\le b).
 \tag{1}
\]
In the exact-rank variant any chosen subset of these rank inequalities may be replaced by equalities. In particular \(b=2\) and both rank equalities give A-Open9.

**Theorem 1.** For every fixed tuple \((k_1,\dots,k_b)\), the feasibility problem (1) is decidable deterministically in polynomial bit time, with or without any designated exact ranks. The algorithm allows arbitrary rational matrices, with negative entries, zeros, singular factors, rank-deficient product, and arbitrary degeneracies. Its running time is polynomial for fixed ranks and fixed number of factors; no fixed-parameter tractable dependence on variable rank parameters is asserted.

Here and below the number of explicitly encoded matrix entries is included in input length. Nonempty rectangular dimensions may be assumed. Zero rank bounds, if admitted, are handled by replacing that factor with the zero matrix. Then the product is zero regardless of the other factors, and existence depends only on whether \(M=0\) and the specified exact ranks of remaining factors do not exceed \(\min(m,n)\).

The following variant includes the source's §5 mixed model, with an additive low-rank residual.

**Theorem 2.** Fix \(a\ge1\), positive counts \(b_1,\ldots,b_a\), and positive rank bounds \(k_{th}\), \(1\le t\le a,1\le h\le b_t\). Deciding
\[
 M=\sum_{t=1}^a\bigodot_{h=1}^{b_t}D^{(t,h)},\qquad
       \operatorname{rank}D^{(t,h)}\le k_{th}
 \tag{2}
\]
is deterministic polynomial bit time, with any subset of the rank bounds prescribed exactly. Fixed rational or supplied rational scalar coefficients on the summands are also allowed. The tuple and the number of summands are fixed. For example \(a=2,(b_1,b_2)=(2,1)\) is an exact two-factor Hadamard product plus an ordinary low-rank additive matrix.

Theorems 1–2 follow from an elementary finite-feature lemma, a useful general form of the bounded-dimensional algorithm.

## 2. Finite-feature lemma

Let \(u,v,R\) be fixed positive integers. Let \(\Phi:\mathbb R^u\to\mathbb R^R\) and \(\Psi:\mathbb R^v\to\mathbb R^R\) be fixed polynomial maps with rational coefficients. Alternatively their polynomial coefficients may be supplied in the input, with degrees bounded by a fixed constant. For each row \(i\) and column \(j\) allow arbitrary real semialgebraic constraints on its own parameters \(x_i\in\mathbb R^u\) or \(y_j\in\mathbb R^v\), described by Boolean combinations of polynomial equalities and inequalities of bounded degree with rational coefficients. Their encoded size is part of the input. We ask whether
\[
             M_{ij}=\langle\Phi(x_i),\Psi(y_j)\rangle
             \quad(1\le i\le m,\ 1\le j\le n)
 \tag{3}
\]
admits such parameters.

**Lemma.** This problem is deterministic polynomial bit time for fixed \(u,v,R\) and fixed degree bound. Furthermore one may impose finitely many conditions of the following kind: some prescribed coordinate projections of the \(x_i\) collectively span their full coordinate spaces, and similarly for the \(y_j\). The number of projections and their dimensions are fixed.

The same proof applies to any fixed supplied rational linear projections rather than coordinate projections. We require full span only when prescribed; no other cross-row or cross-column restrictions are asserted. We prove the lemma with those restrictions included.

### 2.1. Tensor/feature spans and index choices

Write \(\rho=\operatorname{rank}M\), computable by rational elimination in polynomial bit time. If \(\rho>R\), reject, since in (3) the rank of a product of two feature matrices is at most \(R\).

For a putative solution define \(z_i=\Phi(x_i)\) and \(w_j=\Psi(y_j)\). Each belongs to \(\mathbb R^R\). Their respective spans have dimensions at most \(R\), but may be **strictly larger than \(\rho\)**, because the bilinear pairing between the two spans can be degenerate. Therefore do not equate either feature-span dimension with the ordinary rank of \(M\).

Enumerate all index subsets \(I\subseteq[m]\), \(J\subseteq[n]\), of cardinalities at most \(R\). We use them as candidate spanning sets for the feature vectors. It is unnecessary to enforce linear independence; every genuine solution has actual basis subsets among these choices. Allow either set empty, which is important when the corresponding feature span is zero. Let \(D=M_{I,J}\), including rectangular or empty matrices.

Only keep choices satisfying
\[
                    \operatorname{rank}D=\rho.
 \tag{4}
\]
Every genuine solution is represented by at least one kept choice: choose \(I,J\) to be actual basis subsets of the two feature spans. Then \(M=ADB^{\mathsf T}\) for coefficient matrices \(A,B\) expressing all feature rows in the selected spans. Hence \(\rho\le\operatorname{rank}D\le\rho\) by the submatrix rank bound. This remains true when either span is zero.

For each desired full-span condition on coordinate projections of the \(x_i\), enumerate a witness subset of row indices of size equal to the projection dimension. Such a subset must exist if the condition holds; require the determinant of the square matrix of the projected chosen vectors to be nonzero. Do the same for the \(y_j\) projections. Let \(I^+\) be the union of \(I\) with all these chosen row witness subsets, and \(J^+\) the analogous column union. Duplicate indices are retained only once, and witness subsets for different projections may overlap. Their cardinalities are bounded by \(R\) plus the sum of the fixed witness dimensions. If the matrix has too few rows or columns for any required full span, reject.

The number of all combinations is polynomial in \(m,n\) for the fixed parameters. For every kept combination all \(x_i\) at \(i\in I^+\) and \(y_j\) at \(j\in J^+\) are **global variables**, a total number bounded by a parameter-only constant. Impose the relevant local semialgebraic restrictions on these parameters and the chosen full-span determinant conditions. Their features \(z_i,w_j\) are explicit polynomial functions of the global variables. Impose also the constant-size set of equations
\[
                    \langle z_i,w_j\rangle=M_{ij},
                  \quad i\in I^+,\,j\in J^+ .
 \tag{5}
\]
In particular the pairing between the selected feature sets \(I,J\) is exactly the known matrix \(D\).

### 2.2. Independent row and column constraints

For every row \(i\notin I\), require that it be represented by some local parameter \(x\) satisfying that row's local restrictions and coefficients \(\alpha_i\in\mathbb R^{|I|}\) such that
\[
            \Phi(x)=\sum_{\ell\in I}(\alpha_i)_\ell z_\ell,
 \qquad
            \langle\Phi(x),w_j\rangle=M_{ij}\quad (j\in J).
 \tag{6}
\]
For rows \(i\in I^+\setminus I\), \(x\) is the already chosen global variable \(x_i\), so quantify only the coefficients and impose consistency with the same global \(x_i\). For all other rows both \(x\) and its coefficients are local existential variables. For rows \(i\in I\), take the formal identity coefficient vector in \(\mathbb R^{|I|}\); consistency is already imposed by (5).

Similarly for every column \(j\notin J\) require a local parameter \(y\) satisfying that column's restrictions and coefficients \(\beta_j\in\mathbb R^{|J|}\) such that
\[
            \Psi(y)=\sum_{\ell\in J}(\beta_j)_\ell w_\ell,
 \qquad
            \langle z_i,\Psi(y)\rangle=M_{ij}\quad (i\in I).
 \tag{7}
\]
For \(j\in J^+\setminus J\) reuse global \(y_j\), with only coefficient variables local, and for \(j\in J\) use the identity vector.

These formulas are meaningful for empty spans: an empty sum is the zero vector and a coefficient space of dimension zero has a unique empty vector. Each actual factorization satisfying the constraints gives an assignment to all variables for the choice of its genuine feature bases and full-span witnesses.

### 2.3. The key full-entry reconstruction

Conversely suppose some kept combination has feasible global variables and local formulas. Choose a witnessing parameter and coefficients for every row and column formula (there are finitely many independent local choices). Write their realized features \(z_i,w_j\). We have the selected pairing \(D\) from (5), and (6)–(7) imply for all rows and columns
\[
             M_{i,J}=\alpha_i^{\mathsf T}D,\qquad
             M_{I,j}=D\beta_j .
 \tag{8}
\]
Their feature inner product is therefore
\[
                \langle z_i,w_j\rangle=\alpha_i^{\mathsf T}D\beta_j.
 \tag{9}
\]
We must show this is the correct entry even when \(D\) is rank deficient and the coefficient representations are not unique.

By (4), \(M_{I,J}\) has rank \(\rho\). It follows that the rows of \(M_{I,*}\) span the full row space of \(M\), and restriction of this row space to coordinates \(J\) is injective: its dimension is \(\rho\), and its image has dimension \(\rho\) since the restrictions of the selected rows form \(D\). By the first equation in (8), the row
\[
                       M_{i,*}-\alpha_i^{\mathsf T}M_{I,*}
\]
belongs to this row space and restricts to zero on \(J\). Injectivity forces it to vanish. Therefore for every \(i,j\),
\[
          M_{ij}=\alpha_i^{\mathsf T} M_{I,j}
                 =\alpha_i^{\mathsf T}D\beta_j
                 =\langle z_i,w_j\rangle.
 \tag{10}
\]
This includes the case \(\rho=0\). No inverse of \(D\) is taken. Equation (10) is exact for any feasible choices of local coefficient representations, not only for those that would arise from a full originally feasible decomposition.

Consequently the global and local conditions give exactly (3), and the selected witness determinants enforce every required full span. Independence of the many local feasibility problems conditional on the global variables is genuine: two different row formulas have no common local variables; likewise the columns; any chosen row and column solutions are automatically cross-consistent by (10). This is the reduction that avoids an input-sized simultaneous existential block.

### 2.4. Polynomial-time exact elimination

We use the standard bit-complexity fact from fixed-dimensional quantifier elimination over real closed fields: for a fixed number of free plus quantified real variables and bounded polynomial degree, a Boolean combination of rational polynomial conditions can be converted to an equivalent quantifier-free formula in the free parameters in time polynomial in the input bit length. Infeasibility or feasibility of the resulting fixed-variable formula is also decidable in polynomial bit time. The constant and degree of the polynomial time bound may depend on the fixed numbers of variables and degrees. This is the fixed-dimension case of Renegar's decision and quantifier-elimination bounds.

Apply this separately to each row condition (6), eliminating its local variables and leaving only the shared global variables. Likewise each column condition (7). The number of local variables and global variables in each call is bounded solely by the fixed parameters. The polynomial degrees are bounded: they arise from the fixed polynomial feature maps, inner products, linear coefficient combinations, the fixed-dimensional determinant witnesses, and the assumed bounded-degree local restrictions. Rational coefficients have polynomial input bit length (including any supplied feature coefficients). Thus each resulting quantifier-free formula has polynomial encoding length and takes polynomial time. Conjoin all these formulas with (5), the global local restrictions and the witness determinant tests. This is a Boolean formula in a **constant** number of global real variables; it has polynomial total length, and every polynomial in it has degree bounded in terms of the fixed parameters and original degree bound, by fixed-dimensional QE. Decide its existential satisfiability by the same fixed-dimensional algorithm.

Accept if any kept choice succeeds. By §§2.1–2.3 this is equivalent to (3). The polynomial number of choices, each taking polynomial time, proves the lemma. One may also eliminate all local variables constructively and recover exact real-algebraic sample-point descriptions using the corresponding fixed-dimensional sampling algorithms; the theorem here needs only exact feasibility. There is no claim the polynomial exponent is independent of the fixed dimensional parameters.

## 3. Application to Hadamard products

For each \(h\), a matrix of rank \(\le k_h\) admits ordinary rank factorization \(D^{(h)}=X^{(h)}(Y^{(h)})^{\mathsf T}\), where \(X^{(h)}\in\mathbb R^{m\times k_h}\), \(Y^{(h)}\in\mathbb R^{n\times k_h}\). Lower rank is allowed by padding zero coordinates. Write the \(i\)-th row of \(X^{(h)}\) as a vector \(x_i^{(h)}\in\mathbb R^{k_h}\), and the \(j\)-th row of \(Y^{(h)}\) as \(y_j^{(h)}\in\mathbb R^{k_h}\). Parse each parameter \(x_i\in\mathbb R^{\sum_h k_h}\) into its \(b\) blocks \(x_i^{(h)}\), likewise for \(y_j\). Let
\[
  R=\prod_{h=1}^b k_h,\qquad
  \Phi(x)=\bigotimes_{h=1}^b x^{(h)},\qquad
  \Psi(y)=\bigotimes_{h=1}^b y^{(h)} .
 \tag{11}
\]
The tensor products are identified with their \(R\) real coordinates; the maps have degree \(b\). The tensor inner product identity gives
\[
 \langle\Phi(x_i),\Psi(y_j)\rangle
 =\prod_{h=1}^b\langle x_i^{(h)},y_j^{(h)}\rangle
 =\prod_{h=1}^b D^{(h)}_{ij}.
 \tag{12}
\]
Thus (1) with the upper bounds is exactly (3) without further restrictions. This already proves deterministic polynomial time for the original source Problem 1's exact-feasibility subproblem.

For an exact rank requirement \(\operatorname{rank}D^{(h)}=k_h\), it is equivalent in this representation to both
\[
      \operatorname{span}\{x_i^{(h)}:1\le i\le m\}=\mathbb R^{k_h},
 \qquad
      \operatorname{span}\{y_j^{(h)}:1\le j\le n\}=\mathbb R^{k_h}.
 \tag{13}
\]
The forward implication follows because the dimension-\(k_h\) factors' ranks cannot be below their product's rank. For the converse, full column rank of \(X^{(h)}\) means it is an injective linear map from \(\mathbb R^{k_h}\) into \(\mathbb R^m\), and full column rank of \(Y^{(h)}\) means \((Y^{(h)})^{\mathsf T}\) is onto \(\mathbb R^{k_h}\); their product has rank exactly \(k_h\). Every genuine exact-rank matrix has a full rank factorization over \(\mathbb R\), so the existence problems are equivalent. Conditions (13) are precisely the optional fixed-dimensional coordinate-projection full-span conditions in the lemma. They refer to the individual factors, not only the tensor features; the witness enlargement of \(I^+,J^+\) is necessary because even a zero tensor vector can have some nonzero constituent blocks. The lemma therefore proves the exact-rank variant and completes Theorem 1.

## 4. Multiple products and mixed sums

The mixed model (2) uses a separate coordinate block of size \(k_{th}\) for every factor, let \(s=\sum_{t,h}k_{th}\). Define the polynomial feature maps by direct sum of tensors:
\[
    \Phi(x)=\bigoplus_{t=1}^a
                  \left(\bigotimes_{h=1}^{b_t} x^{(t,h)}\right),
 \qquad
    \Psi(y)=\bigoplus_{t=1}^a
                  \left(\bigotimes_{h=1}^{b_t} y^{(t,h)}\right),
 \qquad R=\sum_{t=1}^a\prod_{h=1}^{b_t}k_{th}.
 \tag{14}
\]
Their inner product is the sum of the products of the constituent inner products. A supplied rational scalar coefficient \(\lambda_t\) on term \(t\) is implemented by multiplying the \(t\)-th feature block of \(\Phi\), not \(\Psi\), by \(\lambda_t\). No square roots or positivity are needed; coefficients can be zero or negative. The same rank-factorization argument and optional span constraints on each chosen pair of coordinate blocks give the exact equivalence to (2), including zero summands with prescribed nonzero individual factor ranks. If desired, zero-rank factor bounds in a mixed term can be treated by deleting an identically zero term after checking feasibility of any remaining exact rank specifications for factors in that term. This proves Theorem 2. There is no approximation or variable-factor-count claim.

## 5. Source relation, related methods and priority limitations

[1] Martino Ciaperoni, Aristides Gionis, Heikki Mannila, *The Hadamard decomposition problem*, Data Mining and Knowledge Discovery 38 (2024), 2306–2347, [DOI 10.1007/s10618-024-01033-y](https://doi.org/10.1007/s10618-024-01033-y), [author institution electronic reprint](https://acris.aalto.fi/ws/portalfiles/portal/154627464/The_Hadamard_decomposition_problem.pdf). Problem 1 on PDF physical p12 uses **at-most** target ranks, minimizing reconstruction error. Section 4.3 on physical p14 explicitly identifies membership of zero-error feasibility in ETR but does not provide a fixed-rank complexity classification. Section 4.2 discusses more than two factors and leaves thorough analysis to future work, and §5 introduces a sum of an ordinary low-rank term and a Hadamard term. The known product rank bound and model definition are prior. Our exact case uses the fixed rank tuple, rather than making a claim about the unrestricted stated optimization problem.

[2] Marcus Schaefer, Jean Cardinal, Tillmann Miltzow, *The Existential Theory of the Reals as a Complexity Class: A Compendium*, [arXiv:2407.18006](https://arxiv.org/abs/2407.18006), A-Open9, physical p85 (printed p84 in the rendered version). This states the Hadamard product decision problem with input two ranks and asks for factors of those ranks, and credits [1] with ETR membership. Theorem 1 solves only the fixed-rank tractability restriction, not the complete variable-rank classification.

[3] Yaroslav Shitov, *Matrices of Bounded Psd Rank are Easy to Detect*, SIAM J. Optim. 28 (2018), 2067–2072, [DOI 10.1137/17M1141345](https://doi.org/10.1137/17M1141345). Related fixed-rank cone-factorization algorithm using constant-dimensional real quantifier elimination is prior. We make no first claim about the general idea of solving fixed-rank factorizations by elimination.

[4] Ankur Moitra, *Computing nonnegative factorizations and structural results for nonnegative rank*, SIAM J. Comput. 45(4) (2016), 1562–1580. Fixed nonnegative-rank tractability and algebraic compression are related prior. The Hadamard model here is real signed ordinary matrix factor rank, not nonnegative rank.

[5] James Renegar, *On the computational complexity and geometry of the first-order theory of the reals*, J. Symbolic Comput. 13 (1992), parts I–III, 255–352. Use of the standard fixed-dimensional exact decision and elimination bounds, not a new quantifier elimination algorithm.

[6] Nicolas Gillis, Subhayan Saha, Stefano Sicilia, Arnaud Vandaele, *Manifold-based Algorithms for the Hadamard Decomposition*, [arXiv:2605.28980v1](https://arxiv.org/abs/2605.28980), May 27, 2026. Lemmas 2.3–2.4 explicitly use the row-wise tensor-feature reformulation for manifold-based numerical optimization. This representation is prior; our exact decision procedure adds the span reconstruction and fixed-dimensional quantifier-elimination argument. Related Hadamard–Hitchcock tensor decomposition work of Oneto and Vannieuwenhoven [arXiv:2308.06597](https://arxiv.org/abs/2308.06597) studies identifiability and computation, not the present arbitrary-matrix fixed-rank decision algorithm.

We directly checked [1] §4.3, Problem 1, §4.2, §5 and [2] A-Open9 in the primary PDFs. Current conventional indexed searches for exact fixed-rank Hadamard decomposition and polynomial-time recognition located [1], heuristic/numerical followups (e.g. *Efficient algorithms for the Hadamard decomposition*, MLSP 2025), and adjacent fixed-rank work; no exact matching deterministic algorithm surfaced. Direct World Research State catalog (12,447 works, 12,637 versions), exact DOI 10.1007/s10618-024-01033-y, "Hadamard decomposition fixed ranks", "Hadamard decomposition polynomial time", and "A-Open9" returned zero. Exact DOI and A-Open9 internal repository code searches were zero; broad "Hadamard decomposition" returned unrelated Hadamard perturbation/rank-approximation and other notes, not this factor-decomposition decision. Indexed targeted Hexagon/EvidencePress searches did not reveal an exact matching paper. These are provisional negative screens, not established priority; the finite-feature lemma and fixed-dimensional elimination mechanism may have broader precedents. This candidate should not be represented as a complete resolution of the general A-Open9 problem. The exact original source (21,552 bytes, SHA-256 `003c940678c413ee50ee14f18a60cf1a1c5971693bbade0e8104191b19dc8008`) received two independent internal cold mathematical audits, both passing: `Hadamard-Fixed-Rank-Exact-Decision-Director-Independent-Cold-Audit-20261225.md` and `Ciaperoni-Gionis-Mannila-Hadamard-Fixed-Rank-Independent-Taranenko2-Cold-Audit-20261225.md`. This edition changes status and prior attribution only; the mathematics is unchanged. These reviews are not external peer review or Lean formalization.
