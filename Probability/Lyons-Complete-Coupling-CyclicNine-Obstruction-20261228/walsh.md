# Complete coupling on elementary abelian binary groups: exact dimension dichotomy and quotient obstructions

Two independent mathematical/source audits passed, including the strengthened pair-law editorial; priority remains provisional.

Companion to the separate analytic cyclic-nine disproof of Lyons's 2003 §11 finite-group complete-coupling proposal. Source: Russell Lyons, *Determinantal probability measures*, Publ. Math. IHÉS 98 (2003), pp.167–212, §11, published PDF pp.39–40 (printed pp.205–206), https://numdam.org/item/10.1007/s10240-003-0016-0.pdf#page=39 ; author copy https://rdlyons.pages.iu.edu/pdf/bases.pdf printed pp.41–42. The source's definition requires correct projection determinantal law for every union of the invariant irreducible-isotypic components, not merely monotone nesting. The general noninvariant four-subspace example in that source and the separate Question 10.1 are not addressed.

**Theorem.** For \(V=\mathbb F_2^d\) with integer \(d\ge0\), the Fourier-mode projection measures have a complete coupling if and only if \(d\le2\). For \(d=3\), all pair marginal laws can be realized simultaneously, but their support constraints rule out a particular positive-probability rank-four event. For \(d\ge4\), the pair support constraints alone are impossible. In particular, every finite group with a quotient \((\mathbb Z/2)^3\) lacks a complete invariant-isotypic coupling. This gives a noncyclic group of order eight as an obstruction, and is consistent with the separate sharp minimum cyclic order nine theorem.

## 1. Determinantal pair support and a binary bilinear identity

Use the real orthogonal normalized Fourier matrix \(F_{y,i}=2^{-d/2}(-1)^{i\cdot y}\), with the usual dot product over \(\mathbb F_2\). Write \(M=2^d\). As in the cyclic theorem, any complete coupling of rank-one measures is a random permutation \(\pi\) of \(V\), and for each distinct \(i,j\) and distinct \(y,z\),
\[
 \Pr(\{\pi(i),\pi(j)\}=\{y,z\})
 =\begin{cases}
 4/M^2,&(i+j)\cdot(y+z)=1,\\
 0,&(i+j)\cdot(y+z)=0.
 \end{cases}
\]
This follows by taking the squared two-by-two determinant of \(F\). In particular the finite collection of pair marginal zero probabilities requires almost surely
\[
 (i+j)\cdot(\pi(i)+\pi(j))=1\quad\text{for all }i\ne j. \tag{1}
\]
Fix a deterministic permutation satisfying (1). Translate its output by \(\pi(0)\) to obtain a permutation \(\rho\) with \(\rho(0)=0\) and still satisfying (1). Put \(v_i=(i,\rho(i))\in V\oplus V\), \(Q(a,b)=a\cdot b\), and let
\[
 B((a,b),(c,e))=a\cdot e+c\cdot b
\]
be the polar bilinear form of \(Q\). From (1) for \(0,i\), \(Q(v_i)=1\) for every nonzero \(i\). From (1) for nonzero distinct \(i,j\), \(Q(v_i+v_j)=1\). Over \(\mathbb F_2\) their polar product therefore obeys
\[
 B(v_i,v_j)=1+1+1=1\quad(i,j\ne0,\ i\ne j). \tag{2}
\]
The diagonal polar products vanish because \(B\) is alternating.

For \(d\ge4\), the \(m=2^d-1\) by \(m\) Gram matrix of these vectors is \(I_m+J_m\) with \(J_m\) the all-ones matrix. Its kernel is the span of the all-ones vector: the equation \((I+J)u=0\) forces every coordinate to equal the sum of all coordinates, and conversely constants solve it because \(m\) is odd. Its rank is thus \(2^d-2>2d\). But the vectors lie in dimension \(2d\), so their Gram matrix has rank at most \(2d\). Contradiction.

This rank argument is the standard affine-polar clique obstruction; it is not claimed novel. More precisely, Kai Zhou and Hongfeng Wu, arXiv:2609.26240v1, §9 Lemma 9.1(i), Theorem 9.2, https://arxiv.org/html/2609.26240v1, directly give this Gram framework and the stronger exact binary clique numbers, and §8 Corollary 8.4 credits prior ovoid and p-rank results including Blokhuis–Moorhouse (1995). The DPP pair-support-to-clique connection is the application here.

## 2. Strictly stronger rank-four obstruction in dimension three

Let \(d=3\) and \(H=\operatorname{span}(e_1,e_2)\subset V\). We claim no permutation satisfying (1) can have \(\pi(H)=H\). If it did, \(\pi(0)\in H\), so the translated permutation \(\rho\) also maps \(H\) onto itself. Therefore
\[
 v_{e_1}+v_{e_2}+v_{e_1+e_2}=0:
\]
the first coordinates sum to zero, and the three second coordinates are precisely the three nonzero elements of \(H\), which also sum to zero. Pick any \(j\notin H\). Applying \(B(v_j,\cdot)\) to this equality gives \(0=1+1+1=1\) by (2), a contradiction. More generally a pair-admissible permutation cannot map any affine plane to an affine plane, by translating both the source and target coordinates; the coordinate example alone suffices.

On the other hand the four-by-four submatrix \(F[H,H]\) is the unnormalized binary order-four Fourier matrix divided by \(\sqrt8\). Its unnormalized rows are four orthogonal vectors of squared norm four, hence its squared determinant is \(4^4=256\). The required rank-four law therefore gives
\[
 \Pr(\pi(H)=H)=256/8^4=1/16>0.
\]
This contradicts the deterministic consequence of the pair support restrictions, proving complete coupling impossible at \(d=3\). This is an obstruction using pairs plus one four-mode event, not the binary Gram clique obstruction alone.

For clarity, pair constraints alone really are satisfiable at \(d=3\). Label \(0,\ldots,7\) by their three binary coordinates and use the permutation \(p=(0,1,3,6,7,4,5,2)\), which meets (1). One may verify its 28 unordered pairs by the table of polar products or direct dot products. The existential fact is not needed for the negative result; it is a distinction from the higher-rank pair-only impossibility.


In fact the required pair marginals themselves can all be realized simultaneously at \(d=3\), though there is no complete coupling. Choose uniformly from the nonempty finite set of all permutations satisfying (1). This set is preserved under independent input/output translations and under \(\pi'(i)=A^T\pi(Ai+t)+s\) for each invertible binary matrix \(A\), since the transformed dot product equals the original one. Given a fixed input pair of difference \(a\ne0\), take \(A a=a\) and choose \(t\) so the two input points are individually fixed. The stabilizer of \(a\) acts contragrediently (equivalently by the collection of transposes) transitively on the linear forms \(b\) with \(a\cdot b=1\): any two such covectors split \(V\) into \(\langle a\rangle\) and a complementary kernel, and an isomorphism of their kernels extends while fixing \(a\). Thus the output difference is uniform over the \(M/2\) allowed vectors \(b\). Independent output-translation invariance makes every one of the \(M/2\) unordered target pairs of each allowed difference equally likely. The resulting prescribed pair probability is \(4/M^2\). Singletons are also uniform. Hence the distinction at dimension three is genuinely between simultaneous correct pair laws and complete coupling, not merely between their support constraints.

## 3. Explicit positive cases

For \(d=0\), the sole permutation is enough. For \(d=1\), the two-point Fourier matrix has uniform rank-one laws, realized by a uniform permutation; the remaining ranks are trivial.

For \(d=2\), let
\[
 A=\begin{pmatrix}1&1\\0&1\end{pmatrix}.
\]
Choose \(L=A\) or its transpose with probabilities \(1/2\) each, independently choose \(T\) uniformly in \(V\), and set \(\pi(i)=Li+T\). These are permutations. For each nonzero \(a\), \(a\cdot Aa=a\cdot A^Ta=1\), since the form \(a_1+a_2+a_1a_2\) is one on every nonzero binary vector. Moreover \(Aa\ne A^Ta\), since \(A+A^T\) is invertible. Thus the two possible output differences are precisely the two \(b\in V\) for which \(a\cdot b=1\). For each such nonzero \(b\), uniform translation produces each of the two distinct unordered pairs of difference \(b\) equally often (each has two preimage translations among four). Combining the independent choices gives probability \(1/4=4/M^2\) for every allowed target pair, zero elsewhere. This verifies every rank-two law. Each rank-one law is uniform, and every rank-three law follows by complementing singleton index and image sets, because complementary minors of a unitary matrix have equal modulus (Jacobi's identity); ranks zero and four are automatic. Hence this is an actual full complete coupling.

## 4. Quotient inheritance at all ranks

Let \(G\) admit a surjective homomorphism \(q:G\to V\); put \(N=|G|\). For each \(i\in V\), the character \((-1)^{i\cdot q(g)}\) is a distinct one-dimensional irreducible-isotypic component in the regular representation, with norm \(\sqrt N\). A complete coupling restricted to these characters gives singleton points \(g_i\). Distinct projected points \(q(g_i)\) are forced by the rank-two support restriction (two projected rows equal gives zero determinant), so the projected singleton assignment is a permutation of \(V\). For any \(k\) chosen modes, the rank \(k\) ground set likewise cannot have repeated projected points, since repeated rows make its Fourier determinant vanish. For a set \(X\) of \(k\) distinct quotient points there are exactly \((N/M)^k\) ground sets projecting onto it, choosing one representative from each equal-sized fiber. Their determinant masses are identical, each \(N^{-k}\) times the squared determinant of the unnormalized quotient Fourier minor. Summing gives \(M^{-k}\) times that squared determinant, exactly the quotient projection law. Thus a complete coupling of \(G\) would induce a complete coupling of \(V\). In particular it is impossible whenever \(G\) has an elementary abelian binary quotient of dimension at least three (by taking a further quotient if necessary).

The argument uses only the one-dimensional characters coming from the quotient and works without imposing that the random coupling itself be group-invariant.

## 5. Additional elementary p-group necessary rank bound (not sharp)

For a prime \(p\) and \(V=\mathbb F_p^d\), pair DPP zero constraints require \((i-j)\cdot(\pi(i)-\pi(j))\ne0\) for all distinct inputs. The same quotient inheritance applies using the primitive \(p\)th roots, with complex Fourier minors. More generally, for a deterministic set of \(m\) vectors \(v_i\in\mathbb F_p^{2d}\) satisfying \(Q(v_i-v_j)\ne0\) for \(i\ne j\), the matrix
\[
 K_{ij}=1-Q(v_i-v_j)^{p-1}
\]
is the identity over \(\mathbb F_p\) by Fermat's little theorem. Its entries are evaluations of a polynomial of total degree at most \(2(p-1)\) in the two vector variables. Every monomial has degree at most \(p-1\) in the first or second variable (or both). Partition the monomials by assigning all those with first degree at most \(p-1\) to one class and the remainder to the second; the second class has second degree at most \(p-1\). Grouping first-class terms by first-variable monomial writes its evaluation matrix as a sum of at most \(\binom{2d+p-1}{p-1}\) rank-one matrices. Grouping the second class by second-variable monomial yields the same bound. Therefore
\[
 m=\operatorname{rank}K\le 2\binom{2d+p-1}{p-1}.
\]
Applying to \(v_i=(i,\pi(i))\) and \(m=p^d\), complete coupling is impossible already from pair zero probabilities whenever \(p^d>2\binom{2d+p-1}{p-1}\), for every finite group with such an elementary abelian quotient. For every fixed prime, this eventually holds for all sufficiently large d. The estimate is elementary polynomial-method rank counting, not claimed sharp or a new finite-geometric clique theorem; it is an optional consequence of the same DPP support reduction. It does not settle the small-rank odd-prime cases.

## 6. Priority gate and scope

The 2003 finite-group coupling source is direct; current focused searches on its complete-coupling problem with Walsh, Hadamard, elementary abelian groups and symplectic Gram terms did not reveal an exact statement of the DPP binary classification or the dimension-three four-mode obstruction. The related binary affine-polar Gram method and exact clique theorem in Zhou–Wu 2026 are direct material prior and are credited above. No settled originality claim is made. Current main/source program was separately checked for the cyclic counterexample; these binary statements are extensions of the same source question, not independent named solves. Independent mathematical and prior review is required before any publication. The result excludes several infinite group families via finite quotients but concerns complete couplings on finite regular representations only; no claim on the infinite-group questions elsewhere in §11.

