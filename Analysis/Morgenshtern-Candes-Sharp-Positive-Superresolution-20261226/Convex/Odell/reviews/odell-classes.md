# Exact subquotient classification for spaces containing no copy of \(c_0\)

Independent proof and literature report, 26 December 2026. Use \(G_\xi=C([0,\omega^{\omega^\xi}])\) for a countable ordinal \(\xi\). A subquotient here means a quotient of a closed subspace by a closed linear subspace. This is equivalently a closed subspace of a quotient, by taking preimages or the same kernel in the full space.

## The classification

For every countable \(\xi\ge1\) and every separable real Banach space \(Y\) containing no isomorphic copy of \(c_0\),
\[
       Y\text{ is an isomorphic subquotient of }G_\xi
       \quad\Longleftrightarrow\quad
       \mathrm{Sz}(Y)\le \omega^\xi.
\]
This includes every separable reflexive space. Sufficiency needs no \(c_0\) hypothesis, by the proof using approximating compacta of countable ordinal height and telescoping. Necessity follows from a localization principle for operators defined on subspaces of \(c_0\)-sums. At \(\xi=0\), \(G_0\) is isomorphic to \(c_0\), and the only \(c_0\)-free subquotients are finite dimensional. For general \(Y\), any \(c_0\)-free subquotient of a subquotient of \(G_\xi\) must satisfy the same bound. The bound on \(Y\) itself fails in general since \(\mathrm{Sz}(G_\xi)=\omega^{\xi+1}\).

### Localization principle

Let \(Z=(\bigoplus Z_n)_{c_0}\) and let \(E\subset Z\) be closed. Suppose \(T:E\to Y\) is bounded and \(Y\) contains no copy of \(c_0\). More generally assume \(T\) fixes no copy of \(c_0\), meaning there is no subspace isomorphic to \(c_0\) on which \(T\) is bounded below. For every \(\delta>0\) there exist \(n\) and \(C<\infty\) such that
\[
       \|Tx\|\le\delta\|x\|+ C\|P_nx\|\qquad (x\in E),
       \tag{1}
\]
where \(P_n\) keeps the first \(n\) coordinates.

Otherwise, for fixed \(\delta>0\), every \(n\) and \(\rho>0\) allow \(x\in S_E\) with \(\|Tx\|>\delta\) and \(\|P_nx\|<\rho\) by taking \(C\) large. Starting with \(n_0=0\), choose such \(x_j\) for \(n_{j-1}\) with \(\rho_j>0\) summable and \(\sum_j 2\rho_j<1/4\), then \(n_j>n_{j-1}\) with \(\|(I-P_{n_j})x_j\|<\rho_j\). The \(x_j\) differ from disjointly supported blocks by total norm below \(1/4\), so for finite coefficients,
\[
       \tfrac12\max|a_j|\le\left\|\sum a_j x_j\right\|
                               \le\tfrac54\max|a_j|.
\]
In particular \(x_j\) is weakly null. The \(Tx_j\) form a seminormalized weakly null sequence, with a basic subsequence by the basic sequence selection principle. Every finite linear combination of that subsequence dominates a constant times the largest coefficient by boundedness of its coordinate projections and \(\inf\|Tx_j\|\ge\delta\). Its upper \(c_0\) bound is inherited from the \(x_j\). This contradicts the hypothesis on \(T\). This use of a basic subsequence can alternatively be replaced by taking summable near-biorthogonality against norming functionals via the standard gliding-hump proof.

Suppose every finite head \(Z^{(n)}\) satisfies \(\mathrm{Sz}(Z^{(n)})\le \lambda\), for a fixed ordinal \(\lambda\). Then
\[
      \mathrm{Sz}(T)\le\lambda.
\]
Indeed, (1) gives, by Hahn–Banach applied on the graph \(x\mapsto(\delta x,CP_n x)\) in \(E\oplus_1 Z^{(n)}\),
\[
     T^* B_{Y^*}\subset K+\delta B_{E^*},
       \qquad K=C(P_n|_E)^*B_{(Z^{(n)})^*}.
\]
Here \(K\) is weak-star compact and \(\mathrm{Sz}(K)\le\lambda\). For clarity the two elementary quantitative facts justifying the deduction are as follows.

* If \(H\) is weak-star compact and \(A\) is weak-star continuous linear with norm \(M>0\), then \(s_\epsilon^\alpha(AH)\subset A s_{\epsilon/(2M)}^\alpha H\). At a successor stage take a net in the current image-derived set converging to the point and staying at distance \(>\epsilon/2\) from it. Lift in the current source-derived set by induction and take a convergent subnet. The norm difference before applying \(A\) exceeds \(\epsilon/(2M)\). Limit stages use compactness of nested fibers. A constant image is harmless.
* For \(\epsilon>4\delta\), one has \(s_\epsilon^\alpha(K+\delta B)\subset s_{\epsilon/2-2\delta}^\alpha K+\delta B\). The same proof uses decompositions of the net and a converging subnet of both components. Distances between the small components are at most \(2\delta\). Limit stages use compactness as before.

Given \(\epsilon\), take e.g. \(\delta=\epsilon/8\). These inclusions give \(s_\epsilon^\lambda(T^*B_{Y^*})=\varnothing\). If \(T\) is onto then \(T^*\) is bounded below, and identifies the dual ball homeomorphically with its weak-star compact image. Hence \(\mathrm{Sz}(Y)\le\mathrm{Sz}(T)\) by comparing norm distances with the lower bound. These arguments also show directly the monotonicity of Szlenk index under passage to subquotients.

### Application to the canonical ordinal space

For \(\xi\ge1\), split the ordinal interval below its endpoint into successive disjoint compact clopen pieces of heights strictly below \(\omega^\xi\), using a cofinal sequence of cuts. Explicitly one can cut at \(\omega^{\beta_n}\) where \(\beta_n\uparrow\omega^\xi\) strictly. Subtract the value at the endpoint. This exhibits \(G_\xi\) as isomorphic to the \(c_0\)-sum of the pieces’ \(C(K_n)\) together with one scalar coordinate. The isomorphism and its inverse both have norm at most two. Every finite head is a space of continuous functions on a finite disjoint union of these compacta. It has Szlenk index at most \(\omega^\xi\), by the standard calculation for \(C(K)\), for example Causey [arXiv:2305.08147](https://arxiv.org/abs/2305.08147), Theorem 1.1. At \(\xi=0\), use the \(c_0\)-sum of scalar coordinates and \(\lambda=1\). This proves the necessity assertion.

### Exact optimality of the universal ordinal bound

The **least ordinal** \(\alpha\) for which \(C([0,\alpha])\) has as subquotients all separable Banach spaces with Szlenk index at most \(\omega^\xi\) is \(\omega^{\omega^\xi}\). This remains true even restricting to reflexive targets. For \(\xi=0\), use finite-dimensional spaces of arbitrarily large dimension. For \(\xi\ge1\), if \(\alpha<\omega^{\omega^\xi}\) is infinite, choose \(\beta<\xi\) with \(\omega^{\omega^\beta}\le\alpha<\omega^{\omega^{\beta+1}}\). By the Bessaga–Pełczyński isomorphic classification \(C([0,\alpha])\cong G_\beta\). The reflexive generalized Baernstein space \(X_\beta^2\) has Szlenk index exactly \(\omega^{\beta+1}\) by Causey [arXiv:1308.5416](https://arxiv.org/abs/1308.5416), reflexivity in §3 and Proposition 4.2. It belongs to the target class and is excluded by the necessity just proved. Finite ordinals are disposed of by dimension. In particular, if a \(c_0\)-free separable space has \(\mathrm{Sz}(Y)=\omega^\xi\), this same ordinal is optimal for that one space (apart from finite-dimensional spaces). The upper result uses a quotient depending on the target, and asserts no common quotient without a separate argument.

### Further necessary condition for general targets

Every subquotient \(Y\) of \(G_\beta\) has \(\beta\)-summable Szlenk index, in the terminology of Causey [arXiv:1801.00033](https://arxiv.org/abs/1801.00033), definition in §3 and Corollary 4.12. Indeed the weak-star compact set of evaluation functionals on the ordinal interval has Cantor–Bendixson height \(\omega^\beta+1\). A first derivation of length \(\omega^\beta\) leaves at most the single endpoint, and a second such derivation is empty, at any positive scales. The sum of scales in a nonempty iterated derivation is bounded by 2. Corollary 4.12 transfers this property to the weak-star closed absolutely convex hull, i.e. the full dual ball. It then passes to subquotients by the quantitative image inclusions above, at a fixed constant factor for the whole iterated derivation, not per step (apply transfinite induction with the variable thresholds). No converse of this last condition is asserted.

## Prior results checked

* E. Odell, [arXiv:math/9201219](https://arxiv.org/abs/math/9201219), §3, Problem 4 on p. 11, asks explicitly about \(C(\omega^\omega)\). The Schlumprecht observation there excludes \(\ell_1\)-spreading sequences spanning a \(c_0\)-free subspace. The localization argument strengthens the exclusion to every \(c_0\)-free subquotient of Szlenk index \(>\omega\).
* Gasparis [arXiv:0809.1808](https://arxiv.org/abs/0809.1808), Theorem 1.1 and pp. 1–2, constructs an isomorphically polyhedral \(E_p\) with unconditional basis and \(\ell_p\) quotient, proving that \(E_p\) does not embed into any countable compact \(C(K)\). His p. 2 explicitly explains why embedding his space would resolve the Odell and Rosenthal questions. The present construction places no unconditional basis requirement on the intermediate subspace.
* Johnson and Zippin, *Every separable predual of an \(L_1\)-space is a quotient of \(C(\Delta)\)*, Israel J. Math. 16 (1973), 198–202, as stated at the start of Alspach [arXiv:math/9204215](https://arxiv.org/abs/math/9204215), concerns the Cantor space \(\Delta\), which is uncountable, and direct quotients only for a much smaller class. Alspach proves the isometric analogue for direct quotients of countable compact \(C(K)\) false for some \(\ell_1\)-preduals. Neither result gives the sought subquotient theorem. The distinction matters even isomorphically since an infinite-dimensional reflexive space cannot itself be a quotient of countable compact \(C(K)\), by the Schur property of the latter’s dual.
* Causey [arXiv:1212.5576](https://arxiv.org/abs/1212.5576) gives a Banach space with basis of index \(\omega^{\alpha+1}\) universal by subspace embedding for the class \(\mathrm{Sz}\le\omega^\alpha\). Causey [arXiv:1308.5416](https://arxiv.org/abs/1308.5416), Theorem 1.3, gives the corresponding reflexive-space universality controlling both primal and dual indices. These yield an upper bound one ordinal exponent higher for a **single common quotient** via the present subquotient theorem applied to the universal space. They do not by themselves give the sharp subquotient result. Dodos [arXiv:1006.2665](https://arxiv.org/abs/1006.2665) treats universality by quotients of spaces not containing \(\ell_1\), which does not fix the source as a countable compact \(C(K)\).
* I searched arXiv title/abstract combinations involving subquotients, separable dual, countable compact, quotient, Szlenk, saturation, Gasparis, Johnson, Zippin, universal spaces and factorization. I also checked Crossref title searches, which were noisy. OpenAlex returned a rate-limit error. I have not found prior subsumption, but the search is not exhaustive. The exact ordinal optimality above follows without requiring any claims of priority for the generalized Baernstein spaces, the classical \(C(K)\) calculation or its summability refinement.
