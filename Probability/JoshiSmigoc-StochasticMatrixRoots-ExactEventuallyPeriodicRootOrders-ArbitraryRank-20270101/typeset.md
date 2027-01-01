# Exact root-order spectra of finite stochastic matrices: eventual periodicity, permutation-twisted generators, and effective decisions

Blake Stone — January 1, 2027

## Abstract

For every stochastic matrix \(P\) the set of positive integer orders of its stochastic roots is exactly a periodic divisor-downset core plus finitely many exceptions, with period dividing the least common multiple through the rank. Infinitely many root orders are possible exactly when the zero eigenvalue is semisimple, the nonzero-primary projector is stochastic, and the compressed nonsingular stochastic matrix is a product of a permutation and the exponential of a commuting Markov generator. Compression preserves every root order. We give a terminating procedure to recover the whole spectrum for algebraic inputs conditional on Schanuel's conjecture, using angular localization of root eigenvalues, finite analytic primary/nonprimary root families, algebraic elimination and finite Taylor tests. For structurally excluded finite cases and nonderogatory compressed matrices the procedure is unconditional (using Baker's theorem), in particular all algebraic matrices of rank at most two. Qualitative structure is unconditional for arbitrary real matrices.

## 1. Statements and source scope

A stochastic matrix throughout is a real \(d\)-by-\(d\) matrix with nonnegative entries and row sums one. Write \(\mathbf1\) for the column of ones, and
\[
  \mathcal R(P)=\{n\in\mathbb N:\ \exists R\ge0,\ R\mathbf1=\mathbf1,\ R^n=P\},
  \qquad L=\operatorname{lcm}(1,\ldots,d).
  \tag{1}
\]
In particular \(1\in\mathcal R(P)\). A generator is a real matrix \(Q\) with off-diagonal entries nonnegative and \(Q\mathbf1=0\).

Kingman [K62] characterized nonsingular stochastic matrices with roots at every positive order by continuous-time embedding. Joshi and Šmigoc [JS25] introduced the AFD+ property of infinitely many root orders, giving spectral necessary conditions, constructions and detailed results for two-state, three-state circulant and irreducible rank-two cases. Their thesis source [J25], conclusion pp.109–110, points to further classes including reducible matrices and spectral conditions. We address all orders, not only a prescribed order or special classes.

**Theorem 1 (unconditional, arbitrary real input).** For every finite stochastic \(P\) there are a downset \(D_P\) in the divisor poset of \(L\) and a finite set \(E_P\subset\mathbb N\), disjoint from the corresponding periodic set, such that
\[
       \mathcal R(P)
       =\{n\ge1:\gcd(n,L)\in D_P\}\ \dot\cup\ E_P .
       \tag{2}
\]
Here a downset means that if \(a\in D_P\) and \(b\mid a\), then \(b\in D_P\). The sets in (2) are uniquely determined, with \(D_P\) possibly empty. In particular the set (1) is eventually periodic with period dividing \(L\), its infinite core has no initial omissions, and
\[
 \lim_{X\to\infty} X^{-1}\#(\mathcal R(P)\cap[1,X])
     =L^{-1}\sum_{a\in D_P}\varphi(L/a).
 \tag{3}
\]
It is arbitrarily finely divisible if and only if \(D_P\ne\varnothing\), equivalently \(1\in D_P\). If \(P\) has a nontrivial Jordan block at eigenvalue zero, then all orders \(n\ge d\) fail, so \(D_P=\varnothing\).

**Theorem 2 (unconditional, nonsingular structural characterization).** Suppose \(P\) is nonsingular. For \(r\in\{0,\ldots,L-1\}\), the whole residue class \(n\equiv r\pmod L\) belongs to the infinite core in (2) if and only if there exist a permutation matrix \(S\) and a generator \(Q\) such that
\[
              SQ=QS,\qquad P=S^r e^Q.
              \tag{4}
\]
For each such pair, \(R_n=S e^{Q/n}\) is a stochastic \(n\)-th root for every positive \(n\equiv r\pmod L\). In particular \(P\) is arbitrarily finely divisible exactly when it is a product of a permutation matrix and the exponential of a Markov generator commuting with that permutation. If \(P\) is nonsingular, membership of one multiple of \(L\) in its infinite core is equivalent to ordinary embedding, in which case every order belongs. This does not mean every nonsingular matrix with a root of order \(L\) is embeddable.

**Theorem 3 (conditional exact algorithm).** Suppose all entries of \(P\) are real algebraic, specified effectively, and assume complex Schanuel's conjecture. There is a terminating algorithm that outputs \(D_P,E_P\) in (2), an explicit cutoff \(N\) beyond which membership is periodic, and the exact density (3). In particular existence of an arbitrary large stochastic root and the [JS25] arbitrarily finely divisible property are decidable in every size and rank. For a specified positive integer order, existence and a sample root (if one exists) are unconditionally decidable by ordinary real algebraic geometry; this classical finite-order observation is credited, and is not the novelty of Theorem 3.

**Theorem 4 (unconditional exact algorithm).** The conclusion of Theorem 3 holds without Schanuel if \(P\) is nonsingular and nonderogatory, meaning its complex Jordan form has exactly one block for each distinct eigenvalue. Thus all nonsingular distinct-spectrum algebraic stochastic matrices are covered unconditionally. The computation does not assert any polynomial time bound.

**Theorem 5 (exact all-rank compression and sharpened period, unconditional).** Let \(E\) be the primary projector of \(P\) onto the direct sum of all nonzero generalized eigenspaces. If \(P\) has a nontrivial zero Jordan block or \(E\) is not stochastic, then its root-order set is finite. Otherwise, writing \(h=\operatorname{rank}P\), there are explicit rectangular stochastic matrices \(U,V\) with \(UV=E,\ VU=I_h\), and the nonsingular stochastic matrix \(A=VPU\) has exactly \(\mathcal R(A)=\mathcal R(P)\). Consequently (2) holds with period \(\operatorname{lcm}(1,\ldots,h)\) instead of \(L\) whenever the periodic core is nonempty; in the finite case the period can be taken to be one. The AFD+ property for any real stochastic matrix is equivalent to semisimplicity at zero, stochasticity of \(E\), and a commuting permutation-generator product \(A=S e^Q\) on the compressed space. If \(P\) is algebraic and fails either of the first two structural tests, its finite root-order set is computable unconditionally; if it passes and the compressed matrix \(A\) is nonderogatory, its complete root-order set is likewise computable unconditionally by Theorem 4. In particular all algebraic inputs of rank at most two are covered unconditionally, since their compressed nonsingular matrix, if needed, either has distinct eigenvalues or is the identity (a repeated eigenvalue in a bounded-power stochastic two-state matrix must be one and semisimple).

All structural conclusions are unconditional. Only the full general effective algorithm uses complex Schanuel as a hypothesis, as reported in [O] but not independently validated here. Section 6 uses Baker's theorem instead in its stated scope.

## 2. A uniform effective angular localization lemma

Write
\[
 \Theta_d=\{\mu\in\mathbb C:\ \mu\text{ is an eigenvalue of some stochastic }d\text{-by-}d\text{ matrix}\},
 \quad
 Z_d=\{\zeta:\zeta^q=1\text{ for some }1\le q\le d\}.
\]
The full shape of \(\Theta_d\) is the famous Karpelevič region, but we need only the following elementary properties. It is compact, since it is the projection of the compact set of stochastic matrices and eigenvalues of modulus at most one. Its membership relation is semialgebraic, with rational coefficients: existentially quantify the real entries of a stochastic matrix and the equations for real and imaginary parts of its characteristic polynomial at \(x+iy\). In particular its compact separation from any disjoint compact semialgebraic set is effectively certifiable by real closed field decision procedures.

**Lemma 2.1.** \(\Theta_d\cap\{|\mu|=1\}=Z_d\).

Indeed \(|\mu|\le1\) follows from the induced maximum-row-sum matrix norm. If \(\mu\) is a unit-modulus eigenvalue of a stochastic matrix \(R\), choose an eigenvector \(v\) with \(\max_i|v_i|=1\) and a coordinate \(i\) attaining that maximum. The equation \(\mu v_i=\sum_jR_{ij}v_j\) is a convex combination of points in the closed unit disk whose result has modulus one. Every positive-weight term is equal to \(\mu v_i\), so every accessible successor has modulus one and its value is multiplied by \(\mu\). From each such state follow any positive entry. Within \(d\) steps a state repeats, yielding \(\mu^q=1\) for a cycle length \(1\le q\le d\), since its eigenvector value is nonzero. Conversely a permutation with a \(q\)-cycle realizes every \(q\)-th root of unity, adding fixed points if necessary. This is the familiar unit-circle conclusion of the Karpelevič theorem [Kar51], also given in [J25, Theorem 1.7]; the direct argument has been included to obtain the effective reduction without using the exact region.

**Lemma 2.2.** There are effectively computable constants \(\epsilon_d>0,C_d>0\), depending only on \(d\), such that for each \(\mu\in\Theta_d\) with \(|\mu|>1-\epsilon_d\), some \(\zeta\in Z_d\) satisfies
\[
       |\operatorname{Arg}(\mu/\zeta)|
                   \le C_d(1-|\mu|).
       \tag{5}
\]
Here \(\operatorname{Arg}\) takes principal values in \((-\pi,\pi]\).

Let \(\theta_0=\pi/(2L)\). The two angular wedges \(\theta_0\le|\operatorname{Arg}w|\le2\theta_0\) include no unit-modulus element of \(Z_d\), since any nonidentity element there is at angular distance at least \(2\pi/L\) from one. The closed wedge sectors in the unit disk are semialgebraic over the algebraic numbers (their bounding angles are rational multiples of \(\pi\)); include the origin, avoiding any definition of its argument. By Lemma 2.1 and compactness, there exists a rational \(0<\eta<1\) such that each \(w\in\Theta_d\) in these sectors has \(|w|\le1-\eta\). Find such an \(\eta\) by testing decreasing rational candidates with real algebraic quantifier elimination. No numerical spectral boundary tracing is needed.

Also by Lemma 2.1 and compactness, for sufficiently small rational \(\epsilon_d>0\) every \(\mu\in\Theta_d\) with \(|\mu|>1-\epsilon_d\) lies in one of the open sectors
\[
      |\operatorname{Arg}(\mu/\zeta)|<\theta_0/d,\qquad \zeta\in Z_d.
\]
These sectors likewise have algebraic boundaries, so an adequate \(\epsilon_d\) is effectively found by the same search. The case \(d=1\) is immediate; the wedge angles for this case can also be described by half planes. For \(d\ge2\) fix such a \(\zeta\), of order \(q\le d\). Write \(\mu/\zeta=|\mu|e^{i\alpha}\) with \(|\alpha|<\theta_0/d\). If \(\alpha=0\) the assertion is immediate. Otherwise put \(\delta=q\alpha\) and \(k=\lceil\theta_0/|\delta|\rceil\). Then \(\theta_0\le k|\delta|<2\theta_0\) and \(k\le2\theta_0/|\delta|\). If \(\mu\) is an eigenvalue of a stochastic matrix \(R\), then \(\mu^{qk}\) is an eigenvalue of the stochastic matrix \(R^{qk}\). Its principal angle lies in the chosen sectors (with sign of \(\delta\)), and thus its modulus is at most \(1-\eta\). The elementary inequality \(1-u^j\le j(1-u)\), \(0\le u\le1\), gives
\[
 \eta\le 1-|\mu|^{qk}
       \le qk(1-|\mu|)
       \le \frac{2\theta_0}{|\alpha|}(1-|\mu|).
\]
This proves (5) with \(2\theta_0/\eta\), or any larger computable rational constant. It also covers exactly unit-modulus \(\mu\), for which \(\alpha\ne0\) would give contradiction. \(\square\)

The point of Lemma 2.2 is that an angular displacement from a possible unit limit is only linear in radial displacement. Compactness alone would give no rate, and a merely sublinear modulus would permit an unbounded number of root branches per residue below.

## 3. Finite analytic normal form for all sufficiently large roots

Let \(\Lambda\) be the set of distinct nonzero complex eigenvalues of \(P\). For \(\lambda\in\Lambda\), use the primary spectral projector \(E_\lambda\) and nilpotent
\[
              Z_\lambda=(\lambda^{-1}P-I)E_\lambda.
\]
Write \(E_0\) for the zero-primary projector, or zero if \(P\) is nonsingular. The projector matrices and all nilpotent data are algebraic if \(P\) is algebraic, for example by polynomial Hermite interpolation at the distinct eigenvalues and their Jordan-block sizes. No choice of a numerical Jordan basis is necessary. For general real \(P\) these are finite complex constants. We always have \(\sum_{\lambda\in\Lambda}E_\lambda+E_0=I\). On \(\operatorname{im}E_\lambda\), the matrix \(P\) is \(\lambda(I+Z_\lambda)\); \(Z_\lambda^d=0\).

Suppose \(R^n=P\). Then \(R\) commutes with \(P\), hence with all its primary projectors and their nilpotents. The eigenvalues \(\mu\) of \(R\) on the \(\lambda\)-primary subspace satisfy \(\mu^n=\lambda\); in particular, for nonzero \(\lambda\),
\[
       |\mu|=|\lambda|^{1/n},
       \quad 1-|\mu|\le -\log|\lambda|/n.
       \tag{6}
\]
Choose an integer \(N_0\ge d\) large enough that, for every such \(\lambda\), the first condition of Lemma 2.2 applies for all \(n\ge N_0\). This is possible even for very small nonzero eigenvalues. For algebraic input, find rational upper bounds to the finitely many \(-\log|\lambda|\) by standard certified approximation, and enlarge \(N_0\) using (6).

Fix a residue \(r\) modulo \(L\), put \(t=1/n\), and abbreviate
\[
 \ell_{\lambda,\zeta,r}
       =\log|\lambda|+i\operatorname{Arg}(\lambda\zeta^{-r})
       \qquad (\zeta\in Z_d).
\]
The exponential of this constant is exactly \(\lambda\zeta^{-r}\). By (5), an eigenvalue \(\mu\) of a stochastic root of order \(n\ge N_0\), \(n\equiv r\pmod L\), has some representation
\[
  \mu = \zeta\exp[t(\ell_{\lambda,\zeta,r}+2\pi i k)],
  \qquad |k|\le K_\lambda,
  \tag{7}
\]
where \(K_\lambda\) is a finite integer independent of \(n,r,\zeta\). To see this, use \(\mu/\zeta=|\lambda|^t e^{i\alpha}\) from the lemma. Since \(\zeta^n=\zeta^r\),
\(n\alpha=\operatorname{Arg}(\lambda\zeta^{-r})+2\pi k\). Thus
\(2\pi |k|\le n|\alpha|+\pi\le C_d(-\log|\lambda|)+\pi\).
Choose a larger integer, effectively by certified rational bounds when \(P\) is algebraic. One can use a common \(K\) for all nonzero eigenvalues. Conversely *every* scalar in (7), for any included \(\zeta,k\), satisfies \(\mu^n=\lambda\) at the indicated order. There is no assertion that every scalar branch on the list is realizable by a stochastic root. The list is simply finite, complete for stochastic roots, and consists of exact scalar roots at the discrete times in question.

Define the primary binomial matrix, a polynomial in \(t\) with constant matrix coefficients,
\[
        B_\lambda(t)= E_\lambda+
                  \sum_{j=1}^{d-1}{t\choose j}Z_\lambda^j.
       \tag{8}
\]
As an operator on its primary subspace, this is invertible with inverse \(B_\lambda(-t)\). The truncated binomial identities give
\(B_\lambda(s)B_\lambda(t)=B_\lambda(s+t)\), so
\(B_\lambda(1/n)^n=E_\lambda+Z_\lambda\).
For completeness these identities follow either from the formal power series \((1+x)^t\) modulo \(x^d\) or from the finite nilpotent logarithm and exponential; they hold for arbitrary complex \(s,t\).

**Lemma 3.1 (all large roots, including nonprimary roots).** For each \(\lambda\in\Lambda\), let \(J_\lambda\) denote the finite label set of pairs \((\zeta,k)\) in (7). A stochastic root at order \(n\ge N_0\) and residue \(r\) exists if and only if the following finite system is feasible.

First, \(PE_0=0\) is necessary. If so, introduce a complex matrix \(V_0\) with
\[
       V_0=E_0 V_0 E_0,\qquad V_0^d=0.
       \tag{9}
\]
For every \(\lambda\ne0\), introduce matrices \(F_{\lambda j}\) indexed by \(j\in J_\lambda\), allowing zero matrices, satisfying
\[
 \begin{split}
     F_{\lambda j}&=E_\lambda F_{\lambda j}E_\lambda,\quad
     [F_{\lambda j},Z_\lambda]=0,\\
     F_{\lambda j}^2&=F_{\lambda j},\quad
     F_{\lambda j}F_{\lambda j'}=0\ (j\ne j'),\quad
     \sum_{j\in J_\lambda}F_{\lambda j}=E_\lambda.
 \end{split}\tag{10}
\]
The ordered-pair orthogonality in (10) is imposed both ways, and no Hermitian condition is required. Form the matrix
\[
     T(t)=V_0+\sum_{\lambda\in\Lambda}\sum_{j\in J_\lambda}
       \mu_{\lambda j r}(t)\,B_\lambda(t)F_{\lambda j},
     \qquad
     \mu_{\lambda j r}(t)=\zeta_j e^{t(\ell_{\lambda,\zeta_j,r}+2\pi i k_j)}.
       \tag{11}
\]
Require that \(T(t)\) is real, nonnegative and has row sums one.

Proof. If \(R^n=P\), on the zero-primary subspace every eigenvalue of \(R\) is zero, so \(R\) restricted there is nilpotent of index at most \(d\). For \(n\ge d\) it follows that \(PE_0=0\), and \(V_0=RE_0\) satisfies (9). On the \(\lambda\)-primary subspace let
\(X=RB_\lambda(-t)\), interpreted there; it commutes with \(Z_\lambda\), and \(X^n=\lambda I\). The polynomial \(x^n-\lambda\) has no repeated root, so \(X\) is diagonalizable. Its eigenvalues equal those of \(R\) on that subspace: \(B_\lambda(-t)\) is a commuting unipotent, and simultaneous triangularization, or restriction to the eigenspaces of \(X\), preserves diagonal eigenvalues. Each such eigenvalue is on the list (7). The spectral projectors of \(X\) give (10); if labels coincide, assign that projector to any one duplicate and zero to the others. Commutation with \(Z_\lambda\) follows because these projectors are polynomials in \(X\). Finally \(R=T(t)\). Conversely (9)–(10) give a direct sum of invariant subspaces; taking the \(n\)-th power of (11) on each one gives zero on the zero-primary space and \(\lambda B_\lambda(1)=P\) on the \(\lambda\)-primary space. Thus \(T(t)^n=P\). Reality and stochasticity are imposed directly. This proves the equivalence without a diagonalizability assumption on \(P\). \(\square\)

In particular the system has finitely many variables and polynomial constraints in the real and imaginary parts of the unknown matrices. The only \(t\)-dependent coefficients are polynomials in \(t\), real and imaginary parts of finitely many functions \(\mu_{\lambda j r}(t)\), and fixed matrix constants. The unknown projectors are not required to be bounded near \(t=0\). Quantifier elimination will handle even degenerating nonprimary eigenspaces; a compactness assumption on these variables would be unjustified.

## 4. Qualitative periodicity and conditional exact computation

### 4.1 Elimination over analytic coefficient curves

For each residue \(r\), replace \(t\) and the real and imaginary parts of scalar functions in (11) by independent parameter variables. Split complex equations into real and imaginary parts. Eliminate the existential matrix variables in (9)–(11) by real closed field quantifier elimination, leaving a Boolean formula in polynomial signs in the parameters, over the real algebraic numbers for algebraic \(P\) and over fixed real constants otherwise. Then substitute the actual functions of \(t\). Each sign atom is an entire exponential polynomial, real on the real line,
\[
           f(t)=\sum_{\nu=1}^a p_\nu(t)e^{b_\nu t},
           \qquad p_\nu\in\mathbb C[t].
           \tag{12}
\]
Indeed the real and imaginary parts of each exponential are linear combinations of it and its conjugate; the exponents are integer combinations of the branch logarithms and their conjugates, and the polynomial coefficients are algebraic for algebraic \(P\). Every atom is identically zero or has constant sign sufficiently close to zero on the positive real line by its first nonzero Taylor coefficient. Thus feasibility is constant on some punctured interval per residue. Lemma 3.1 then gives eventual period \(L\), unconditionally. Section 5.1 gives a separate elementary qualitative proof. Crucially the elimination acts on independent scalar parameters first, not a field with unrestricted variable sine or exponentiation.

### 4.2 Effective signs under Schanuel's conjecture

For algebraic input the exponents in (12) are integer combinations of specified logarithms of nonzero algebraic numbers, including \(2\pi i\) and conjugates. Recall the conditional logarithm-field lemma [S]. Compute the multiplicative-relation lattice among their algebraic exponentials by number-field unit and ideal algorithms. Each basis relation among the logs is an integer multiple of \(2\pi i\); its exact winding integer is certified by approximation to error less than \(1/4\). Rational linear algebra (clearing denominators) computes all rational-linear relations. Choose a rationally independent basis of the logarithms. Schanuel implies that basis is algebraically independent over the algebraic numbers since its exponentials are algebraic. Substitution into this basis thus decides polynomial equality over the algebraic numbers, and for a nonzero real value certified approximation gives its exact sign. Baker alone does not decide general polynomial relations.

For each (12) let
\[
       M_f=\sum_{\nu:p_\nu\ne0}(\deg p_\nu+1).
\]
The constant-coefficient differential operator
\(\prod_{\nu:p_\nu\ne0}(\partial_t-b_\nu)^{\deg p_\nu+1}\)
annihilates \(f\), including repeated exponents if present. It is monic of order \(M_f\). Thus \(f\) is identically zero if its first \(M_f\) derivatives at zero are zero, by uniqueness for this linear differential equation; otherwise at least one of those derivatives is nonzero. The derivatives are explicit polynomial expressions in the exponents with algebraic coefficients, by Leibniz's rule, so the conditional field lemma decides which is the first nonzero derivative and its real sign. Terms with identically zero polynomial coefficients may be omitted algebraically. If no terms remain, the sign is zero.

An explicit rational punctured interval of constant sign follows as well. Suppose \(c_m=f^{(m)}(0)/m!\ne0\). Compute a strictly positive rational lower bound \(b<|c_m|\) by certified approximation. Compute a rational \(M'\) bounding \(|f(z)|\) on \(|z|\le1\), for example from the sum of coefficient norms of each \(p_\nu\) times an upper bound on \(e^{|b_\nu|}\). Cauchy's coefficient estimate gives for \(0<t\le1/2\)
\[
      |f(t)-c_m t^m|\le 2M't^{m+1}
\]
because all earlier coefficients are exactly zero. For \(t\le\min(1/2,b/(4M'))\), the error is at most \(\tfrac12 |c_m|t^m\), proving exact sign constancy on that computable interval. The elementary power-series bounds could be used instead of Cauchy's estimate. Take the minimum of these thresholds and the spectral localization threshold, over all sign atoms and residues. This gives a finite computable integer \(N\), and exact truth values of the eventually accepted residue classes. For every remaining \(1\le n<N\), the system \(R^n=P,\ R\ge0,\ R\mathbf1=\mathbf1\) is directly a real algebraic feasibility problem with algebraic coefficients. It is decidable unconditionally by quantifier elimination. No complexity estimate is asserted: the period, branch counts, elimination and finite cutoff can all be large.

This proves conditional effectivity of the complete spectrum. Even though equality of two exponential exponents in (12) is decidable unconditionally using their algebraic exponentials and integer windings, identifying the first nonzero Taylor coefficient generally involves polynomial expressions in several logarithms. The proof therefore does not erase the Schanuel hypothesis by an unjustified analyticity argument.

### 4.3 Divisor closure upgrades eventual periodicity to an exact core

For any positive integer \(m\mid n\), a stochastic \(n\)-th root \(R\) gives the stochastic \(m\)-th root \(R^{n/m}\). Thus \(\mathcal R(P)\) is a downset under divisibility.

Let \(A\subset\{0,\ldots,L-1\}\) be the eventually accepted residue set. If \(r\in A\), then for any positive integer \(m\) satisfying \(\gcd(m,L)\mid r\), there are arbitrarily large multiples \(k\) of \(m\) with \(k\equiv r\pmod L\) (the elementary solvability condition for the linear congruence). Some such \(k\) belongs to \(\mathcal R(P)\); hence \(m\in\mathcal R(P)\). In particular every integer in the residue \(r\), not just its tail, belongs. More generally every residue \(s\) with \(\gcd(s,L)\mid r\) belongs to \(A\) by applying this conclusion to all its positive representatives. Therefore \(A\) is exactly the union of greatest-common-divisor classes associated with
\[
             D_P=\{\gcd(r,L):r\in A\}.
\]
This \(D_P\) is a downset in the divisor poset of \(L\). The set \(E_P\) of remaining accepted orders is finite by eventual periodicity and disjoint from the core. Conversely the eventual truth pattern uniquely determines \(A,D_P\) (every residue has infinitely many representatives); then the original set determines \(E_P\). The count of residues with \(\gcd(r,L)=a\) equals \(\varphi(L/a)\), also for \(a=L\) with \(\varphi(1)=1\). This proves (2)–(3), and the computed residual finite checks in Section 4.2 give the exact output.

## 5. The nonsingular periodic core: permutation-twisted Markov embeddings

We prove Theorem 2 by a separate elementary limiting argument that also explains the structural meaning of the arithmetic progression condition. Suppose \(n_j\to\infty\) in a fixed residue \(r\pmod L\) and \(R_j\) are stochastic \(n_j\)-th roots of a nonsingular \(P\). Write \(T=-\log|\det P|\ge0\); then \(|\det R_j|=e^{-T/n_j}\). Hadamard's determinant inequality, with each row Euclidean norm at most one by stochasticity, implies that the norm of *every* row \(u\) of \(R_j\) satisfies \(\|u\|_2\ge|\det R_j|\). Since \(\sum_i u_i^2\le (\max_i u_i)\sum_i u_i=\max_i u_i\), each row contains an entry at least \(e^{-2T/n_j}\ge1-2T/n_j\).

For all sufficiently large \(j\), these maximal entries are unique within rows and their column indices are all distinct. To justify the latter statement, if an infinite subsequence had two rows with maxima in the same column, finitely many choices of row-column patterns allow a further subsequence with the same maximal-index map, which is nonbijective. By the displayed estimate the matrices converge to that zero-one row-selection matrix, with determinant zero, contrary to \(|\det R_j|\to1\). Taking a further subsequence, the maximal-index pattern is a fixed permutation matrix \(S\), and
\[
        \|R_j-S\|_\infty\le4T/n_j,
        \tag{13}
\]
where the norm is maximum absolute row sum. If \(T=0\), the matrices are exactly permutation matrices and the proof below gives zero generator. Let \(q\mid L\) be the order of \(S\). Since both matrices are contractions in this norm, telescoping gives \(\|R_j^q-I\|_\infty\le q\|R_j-S\|_\infty\). Put \(G_j=n_j(R_j^q-I)\). This is a generator: \(R_j^q\) is stochastic, so its off-diagonal entries are nonnegative and its row sums one. It is uniformly bounded by \(4qT\). Pass to a subsequence \(G_j\to G\), a generator by closedness of the cone. Since \(R_jG_j=G_jR_j\), taking limits yields \(SG=GS\).

With \(a\in\{0,\ldots,q-1\}\) the residue of \(r\) modulo \(q\), write \(n_j=qk_j+a\). Then
\[
       P=R_j^a(R_j^q)^{k_j}
             =R_j^a(I+G_j/n_j)^{k_j}
             \longrightarrow S^a e^{G/q}=S^r e^{G/q}.
       \tag{14}
\]
For example the uniform small-norm logarithm expansion
\(\log(I+G_j/n_j)=G_j/n_j+O(n_j^{-2})\) proves that limit, since \(k_j/n_j\to1/q\). Taking \(Q=G/q\) establishes (4). Conversely if (4) holds, the permutation \(S\) and \(e^{Q/n}\) are stochastic, the latter by the elementary generator exponential construction (uniformization or its power-series limit), and commute. Hence \(R_n=S e^{Q/n}\) satisfies \(R_n^n=S^n e^Q=S^r e^Q=P\) for every \(n\equiv r\pmod L\). This proves the equivalence. A residue zero gives \(P=e^Q\). More generally a commuting product \(P=U e^Q\) where \(U\) is any permutation provides roots for all \(n\equiv1\pmod L\), by taking \(S=U\). Conversely any nonempty core gives (4), and \(S^r\) itself is such a permutation commuting with \(Q\). The generator commutation is the precise condition here, not just commutation with its exponential.

The direct antecedent [JS25, arXiv Theorems 4.4–4.5 and Prop.4.2] identifies permutation accumulation points for nonsingular irreducible matrices and supplies an AFD+ construction using a permutation and an infinitely divisible factor, including a coprime-order inclusion. Those results and the divisor closure [JS25,Lemma 4.1] are explicitly credited. The new conclusion (4) is the necessary-and-sufficient characterization of each residue's infinite core, including reducible matrices. Our sufficiency proof directly assumes commutation with the generator; we never infer it merely from commutation with an exponential. The same paper's Prop.3.1 gives the zero-primary necessity for infinitely many orders; the finite cutoff here is also an immediate consequence of the nilpotent power argument. This argument only uses nonsingularity for the determinant estimate. Singular matrices may have more complicated accumulation points than permutations (as [JS25,J25] explicitly illustrate); Theorem 1's finite analytic formulation is designed to include those cases, not to silently replace their limit points by permutations.


## 5.1. Singular matrices: exact stochastic primary compression

We prove the stronger Theorem 5 and an independent elementary proof of qualitative Theorem 1, without analytic quantifier elimination.

Let \(E=I-E_0\) be the real primary spectral projector onto the nonzero generalized eigenspaces of \(P\), as in Section 3; this is an algebraic real matrix if \(P\) is algebraic. It commutes with every root \(R\), because \(E\) is a polynomial in \(P\). Its range has dimension \(h'\), the number of nonzero eigenvalues counted with algebraic multiplicity. If \(PE_0\ne0\), the nilpotent argument in Lemma 3.1 shows that every root order is less than \(d\). We therefore assume \(PE_0=0\), so \(PE=EP=P\) and \(h'=\operatorname{rank}P=h\).

**Necessity of a stochastic projector.** Suppose \(R_j^{n_j}=P\) for stochastic \(R_j\) and \(n_j\to\infty\). By compactness of the set of stochastic matrices, pass to \(R_j\to R_\infty\), still stochastic. The limit commutes with \(E\), and thus acts separately on \(\operatorname{im}E\) and \(\ker E\). On \(\operatorname{im}E\), every eigenvalue of \(R_j\) has modulus \(|\lambda|^{1/n_j}\) for some nonzero eigenvalue \(\lambda\) of \(P\); hence all limiting eigenvalues there have modulus one, by continuity of the characteristic polynomial roots. They belong to \(Z_d\) by Lemma 2.1, and are semisimple: powers of a stochastic matrix are bounded in the maximum-row-sum norm, whereas a nontrivial Jordan block at a unit eigenvalue has unbounded powers. On \(\ker E\), the restriction of every \(R_j\) is nilpotent, since its \(n_j\)-th power is zero. The limit is likewise nilpotent, its \(d\)-th power being zero by continuity. As \(L\ge d\) and every element of \(Z_d\) has \(L\)-th power one, it follows that
\[
                      R_\infty^L=E .
                      \tag{17}
\]
Thus \(E\) is stochastic. This uses the usual accumulation point spectral observations of [JS25, Prop.3.1] but gives a new structural consequence by separating the actual primary spaces of \(P\), not merely comparing limiting eigenvalue multisets.

**Exact factorization of stochastic idempotents.** Any stochastic idempotent matrix \(E=E^2\) has the following elementary factorization. Order its states into closed communicating classes \(C_1,\ldots,C_h\) and remaining transient states. Each closed irreducible stochastic diagonal block of \(E\) is idempotent; all its rows are stationary because the block equals its square. The unique stationary law of that irreducible finite chain is a row \(v_i\) with positive entries on \(C_i\), so the block has identical rows \(v_i\). Here uniqueness and positivity are the ordinary finite-state Perron–Frobenius theorem. The transient-to-transient block \(T\) has spectral radius less than one: each transient state has a positive-probability path into some closed class in at most \(d\) steps, and a finite minimum positive probability bound forces \(\|T^d\|_\infty<1\). Idempotence gives \(T^2=T\), thus \(T=0\). As closed states cannot jump outside their classes, all transient columns of \(E\) are zero. For a transient row \(u\), the identity \(uE=u\) implies that its portion in each class \(C_i\) is proportional to \(v_i\); its weights on the classes are nonnegative and sum to one.

Extend each \(v_i\) by zeros outside \(C_i\). Form \(V\) whose rows are the extended stationary rows. Form \(U\) whose row for a closed state in \(C_i\) is the \(i\)-th coordinate row and whose row at a transient state consists of its class weights. Both rectangular matrices have nonnegative entries and row sums one. By construction
\[
                 UV=E,\qquad VU=I_h.
                 \tag{18}
\]
The number of classes is exactly the rank of \(E\) by (18), justifying the symbol \(h\). This is the standard stochastic idempotent block structure, included in full for clarity, not claimed as new. Its factor matrices are computable over real algebraic numbers if \(E\) is algebraic: find positive entries exactly, the closed classes by graph algorithms, and read off class rows and row sums over the classes. If \(E=I\), take \(U=V=I_d\).

**Preservation of every root order.** Now let \(A=VPU\). It is stochastic, and nonsingular since its action is isomorphic to that of \(P\) on \(\operatorname{im}E\) via \(U\), with inverse coordinate map \(V\). If \(R\) is any stochastic root of \(P\) of positive order \(n\), set \(B=VRU\). This is stochastic and, using \(RE=ER\), \(VU=I_h\), \(UV=E\),
\[
         B^n=VR^nU=VPU=A .
\]
Conversely any stochastic \(B^n=A\) gives \(R=UBV\), stochastic with \(R^n=UB^nV=UAV=EPE=P\). The equalities hold at **all** positive orders, not just for large roots. This proves the exact compression in Theorem 5 including potential small exceptional orders.

Apply the elementary argument of Section 5 to \(A\) in size \(h\). For each residue \(r\) modulo \(L_h=\operatorname{lcm}(1,\ldots,h)\), either it has only finitely many accepted orders, or infinitely many; in the latter case Section 5 yields a permutation-generator pair and hence every order of that residue belongs. With finitely many residues this proves eventual periodicity directly. Section 4.3 upgrades the resulting pattern to the downset form (2) with period \(L_h\), and (4) characterizes the entire infinite core. If the root set was finite (including the earlier structural failures), there is no nonempty periodic core. Thus the structural proof alone establishes all qualitative assertions, with the improved rank-dependent period. The angular and analytic steps of Sections 2–4 remain useful for the general exact effective threshold and give another proof of qualitative periodicity independently of compression.

**Unconditional effective finite bound when \(E\) is not stochastic.** Assume algebraic \(P\), \(PE_0=0\), and \(E\) is not stochastic. We need more than qualitative finiteness to enumerate the finite exceptions. Suppose \(R^n=P\) and take \(W=R^L\). It is stochastic, \(W=EWE\) because \(R\) commutes \(E\), and its nilpotent restriction to \(\ker E\) vanishes as \(L\ge d\). For \(n\ge N_0\), every nonzero eigenvalue \(\mu\) of \(R\) has the form (7), so
\(\mu^L=e^{L b t}\) for one of finitely many bounded logarithm constants \(b\) (since \(\zeta^L=1\)). Hence there is an effective rational \(C>0\) such that \(|\mu^L-1|\le C/n\) for every such root. For example use \(|e^z-1|\le |z|e^{|z|}\) and certified upper bounds for the finitely many \(|b|\). The monic characteristic polynomial of \(W\) is \(x^{d-h}\prod_{i=1}^h(x-\mu_i^L)\). Its coefficient difference from \(p_0(x)=x^{d-h}(x-1)^h\) is bounded in maximum norm by \(C'/n\), effectively: expand elementary symmetric polynomials and telescope each product of factors of modulus at most one, giving for each coefficient at most \(\binom{h}{j}j C/n\).

Consider the compact semialgebraic family of stochastic real matrices \(W=EWE\); its characteristic-polynomial coefficient map is continuous. No member has characteristic polynomial \(p_0\): if one did, its restriction to \(\operatorname{im}E\) would have only eigenvalue one and would be the identity there, since stochastic powers are bounded and every unit eigenvalue is semisimple. It is zero on \(\ker E\), hence equals \(E\), contradicting the nonstochasticity of \(E\). Therefore a positive rational separation \(\eta\) in maximum coefficient norm from \(p_0\) is found by a decreasing-rational search with real algebraic quantifier elimination (if the family is empty the search is even immediate). For \(n\ge N_0\) and \(n>C'/\eta\), such a \(W\) cannot arise. We have an explicit unconditional effective order cutoff, so all remaining orders can be enumerated by direct algebraic root feasibility.

This completes Theorem 5, including unconditional effective treatment of the structurally impossible AFD+ cases and extension of Theorem 4 to every algebraic matrix with stochastic primary projector and nonderogatory compression. It also shows that the exact AFD+ decision for singular stochastic matrices can be reduced to nonsingular ones before using any conditional transcendence input. In size two a repeated eigenvalue of a stochastic nonsingular matrix is necessarily one and semisimple by bounded powers, hence the matrix is \(I_2\) and every order is accepted. This gives the unconditional algorithm in rank at most two stated above, generalizing the effective structural picture to reducible rank-two matrices while respecting the exact [JS25, Thm.7.1] irreducible antecedent.

## 6. Unconditional effectivity for nonsingular nonderogatory algebraic matrices

Assume \(P\) nonsingular with one Jordan block per distinct eigenvalue. Then any matrix commuting with its restriction to a primary subspace is a polynomial in that block's nilpotent part. For clarity, in a Jordan basis for a single block the cyclic vector determines the image of every vector generated by its iterates, so every commuting matrix is the polynomial giving that image. The polynomial ring modulo \(x^m\) has no idempotents except zero and one: an idempotent whose constant term is zero is nilpotent hence zero, and otherwise its complement is nilpotent hence zero. Therefore of the mutually orthogonal idempotents in (10), exactly one is \(E_\lambda\) on each primary subspace and all others vanish. The root family (11) is now a **finite list of explicit analytic matrices**, indexed by an independent choice of one branch \((\zeta_\lambda,k_\lambda)\) per distinct eigenvalue. For each residue \(r\) each is of the form
\[
     T(t)=S_0 e^{tQ_0},\qquad
     S_0=\sum_\lambda\zeta_\lambda E_\lambda,\qquad
     Q_0=\sum_\lambda
       \left((\ell_{\lambda,\zeta_\lambda,r}+2\pi i k_\lambda)E_\lambda
                       +\sum_{j=1}^{d-1}(-1)^{j+1}Z_\lambda^j/j\right).
     \tag{15}
\]
The summands commute, so (15) follows directly from (8) and finite nilpotent logarithms. Both \(S_0\) and its inverse are algebraic and \(|\det S_0|=1\).

To test whether this trajectory is eventually stochastic, first test \(S_0\) exactly over the algebraic numbers. If it is not real stochastic, one of its imaginary entries, row-sum equations, or real nonnegativity inequalities fails strictly at \(t=0\). Certified analytic bounds give an interval \(0<t<\epsilon\) on which the failure remains, so this trajectory supplies no sufficiently large roots. If \(S_0\) is stochastic, Hadamard's equality (or the limiting argument of Section 5) proves it is a permutation matrix, as its determinant modulus is one. Then \(T(t)\) is stochastic exactly when \(W(t)=S_0^{-1}T(t)=e^{tQ_0}\) is stochastic, since left multiplication by a permutation permutes rows. The derivative \(W'(0)=Q_0\). If \(Q_0\) is not a real generator, an imaginary entry, a row-sum error, or a negative off-diagonal entry appears already in its derivative. In each case a certified small-\(t\) first-order bound implies failure of the corresponding stochasticity condition. Specifically for any matrix norm,
\[
        \|e^{tQ_0}-I-tQ_0\|
                \le \tfrac12 t^2\|Q_0\|^2 e^{t\|Q_0\|},
        \qquad t\ge0,
        \tag{16}
\]
and row-sum errors are bounded from this by a fixed dimension factor if needed. If \(Q_0\) is a real generator, on the other hand, \(W(t)\) and \(T(t)\) are stochastic for every \(t\ge0\). This also handles a derivative exactly on the generator-cone boundary, without testing any second or higher derivatives. Thus this trajectory is either accepted at all its positive times or effectively rejected for sufficiently small \(t\), provided exact signs of the first-order tests are decidable.

They are decidable **unconditionally** here. Each entry or tested real linear form in \(Q_0\) is a sum of an algebraic constant and an algebraic-linear combination of finitely many logarithms of nonzero algebraic numbers, with specified branches and conjugates, including \(2\pi i\). As in Section 4.2, compute the rational-linear relations using the multiplicative-relation lattice and certified winding integers; choose rationally independent basis logarithms. Baker's theorem [B66,B75] guarantees that rationally independent logarithms of algebraic numbers are linearly independent over the algebraic numbers, and that any nonzero algebraic-linear combination of logarithms of algebraic numbers is transcendental. Consequently a zero test for an algebraic-linear combination is an ordinary algebraic coefficient test after substitution into the basis. Such a nonzero combination cannot cancel a nonzero algebraic constant. If the final expression is real and nonzero, certified approximation gives its sign. Real and imaginary parts are covered because conjugates of the logarithms are again specified logarithms of algebraic numbers. This argument does not demand Schanuel or algebraic independence of several logarithms.

It follows that every trajectory and every residue admits an exact eventual decision and computable cutoff by (15)–(16). Combine the largest cutoff with \(N_0\) and enumerate smaller orders using real algebraic feasibility. The unconditional proof of (2) then computes \(D_P,E_P\), completing Theorem 4. The nonderogatory restriction is not decorative: in the general case continuously varying nonprimary projectors in (10) necessitate an elimination problem whose first nonzero Taylor terms may have higher polynomial dependence on logarithms. We do not assert that the same Baker argument resolves that case.

## 7. Examples, implications, and limitations

**Examples.** A stochastic root of a permutation matrix must be a permutation by Hadamard's determinant equality. For a single \(d\)-cycle \(P\), its commuting permutations are its powers, so \(\mathcal R(P)=\{n:\gcd(n,d)=1\}\), illustrating an infinite nonfull spectrum. For the deterministic five-state chain \(1\to2\to3\to4\to5\to5\), let \(T\) be its transition and \(P=T^2\). The zero-primary space of \(T\) is a length-four nilpotent block (power ranks \(5,4,3,2,1\)); that of \(P\) has dimension four and rank two. Any root of order \(n\ge3\) would have a four-dimensional nilpotent restriction whose \(n\)-th power has rank at most one, impossible. Hence exactly \(\mathcal R(P)=\{1,2\}\), nontrivial finite exceptions. Every rank-one stochastic matrix is idempotent and has all orders. To illustrate a different finite obstruction with **semisimple** zero, set \(v=(1,-1,0)^\top\), \(J=\mathbf1\mathbf1^\top/3\), and \(P=J+(1/8)vv^\top/2\). Its eigenvalues are \(1,1/8,0\), all simple, and its nonzero-primary projector \(E=J+vv^\top/2\) has negative \((1,2)\)-entry \(-1/6\). Every real stochastic root commutes with the three simple eigenspaces and has the form \(J+\mu vv^\top/2\), with \(\mu^n=1/8\) (the eigenvalue on \(\mathbf1\) is one), and stochasticity exactly requires \(|\mu|\le2/3\). Thus a root exists iff \(1/8\le(2/3)^n\), giving precisely \(\mathcal R(P)=\{1,2,3,4,5\}\).

In particular infinite root-order sets have density at least \(\varphi(L_h)/L_h>0\), \(h=\operatorname{rank}P\). We count orders, not distinct roots (which may be infinite in number). No complexity or numerical stability bound is asserted; the universal period need not be minimal, and the entire theorem's effectivity for general algebraic inputs remains conditional as stated.

## References and exact source comparison

[JS25] Priyanka Joshi and Helena Šmigoc, *Arbitrarily finely divisible stochastic matrices*, Linear Algebra and its Applications 722 (2025), 125–153, DOI 10.1016/j.laa.2025.05.010, https://www.sciencedirect.com/science/article/abs/pii/S0024379525002083 . Actual preprint https://arxiv.org/pdf/2409.11125 , pp.4,11–14, Prop.3.1, Lemma 4.1, Thm.4.4, Prop.4.2 and Thm.4.5 directly establish the prior nilpotent necessity, divisibility, permutation limit points and permutation-product construction. The actual publisher abstract and section descriptions introduce AFD+ as infinitely many stochastic root orders and study constructions and special cases, including irreducible rank two. We credit the definition, prior structural constructions and exact special cases, and do not claim the first AFD+ results.

[J25] Priyanka Joshi, *Stochastic Roots of Irreducible Stochastic Matrices*, University College Dublin doctoral thesis, 2025, https://researchrepository.ucd.ie/server/api/core/bitstreams/bd1a9113-3bce-439e-bb7a-ac7cb84c3da7/content . Actual Theorem 1.7 gives the unit-circle Karpelevič characterization; Chapter 2 is devoted to AFD+ (Definition 2.1), its spectral accumulation properties (Theorems 2.4,2.15), constructions from embeddable matrices (Theorem 2.18), three-state circulants (Theorem 2.32, Corollary 2.33), and irreducible rank two (Theorem 2.35). The conclusion pp.109–110 states further classes and spectral conditions as future directions. These are the direct source for the generalization, not claims that the authors explicitly formulated the exact eventual-period conjecture (2).

[K62] J. F. C. Kingman, *The imbedding problem for finite Markov chains*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 1 (1962), 14–24. Ordinary nonsingular embedding equivalent to roots at every positive order; historically fundamental antecedent.

[Kar51] F. I. Karpelevič, *On the characteristic roots of matrices with nonnegative elements*, Izvestiya Akademii Nauk SSSR Ser. Mat. 15 (1951), 361–383. Full stochastic eigenvalue region. The unit-circle boundary is classical; our elementary powering proof (5) requires only that boundary fact.

[HL11] Nicholas J. Higham and Lijing Lin, *On pth roots of stochastic matrices*, Linear Algebra and its Applications 435 (2011), 448–463, https://eprints.maths.manchester.ac.uk/1429/ . Classical all primary/nonprimary root formulas and stochastic root properties, explicitly credited for finite-order matrix root structure. The difference here is the uniform finite branch label set in each arithmetic residue, followed by elimination and analytic signs across infinitely many orders.

[BPR06] Saugata Basu, Richard Pollack, Marie-Françoise Roy, *Algorithms in Real Algebraic Geometry*, 2nd ed., Springer, 2006. Real closed field quantifier elimination and effective algebraic feasibility.

[B66] Alan Baker, *Linear forms in the logarithms of algebraic numbers I*, Mathematika 13 (1966), 204–216. [B75] Alan Baker, *Transcendental Number Theory*, Cambridge University Press, 1975. The classical algebraic-linear independence and transcendence statements for logarithm forms, used only for Theorem 4.

[O] OpenAI, *Schanuel's conjecture*, December 2026 announced preprint, immutable source https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Schanuels-conjecture-December-11-2026/build/main.tex , theorem labelled sc. We use the full complex conjecture as an explicit conditional hypothesis and make no independent claim validating the announced proof.

[S] Blake Stone, *The Markov embedding problem for algebraic matrices: full conditional decidability and an unconditional rank-one regime*, January 1, 2027, companion manuscript https://github.com/blakestone-x/math/blob/0359577a3b38ef2f6807013414430f83bab1bdec/Probability/Elfving-CasanellasBaake-MarkovEmbedding-AlgebraicInputs-FullSchanuelDecision-RankOneUnconditional-20270101/paper.md . Conditional ordered algebraic-logarithm field and classical Baker/Gelfond–Schneider context. The present proof gives the distinct root-order spectrum, including unconditional all-real periodicity and an unconditional generic algorithm; it is not a reformulation of ordinary embedding.

Broad own/current searches and refreshed raw WRS14,045/AIRR5,174 found no matching general spectrum theorem beyond credited antecedents. This is a scoped prior search, not a universal priority claim. Independent mathematical reconstruction of the full final structural compression and preceding proof found no gap. No first finite-order root classification or unconditional general algebraic-input effectivity claim is made.
