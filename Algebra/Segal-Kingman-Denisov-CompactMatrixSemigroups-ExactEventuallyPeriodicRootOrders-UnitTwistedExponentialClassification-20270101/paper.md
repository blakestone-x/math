# Exact root-order spectra of arbitrary compact matrix semigroups: eventual periodicity and unit-twisted exponentials

Blake Stone — 1 January 2027

## Abstract

We prove an exact eventual-periodicity theorem for root orders in every compact multiplicative semigroup of finite square real or complex matrices, without convexity, semialgebraicity, stochasticity, positivity, or a spectral multiplicity assumption. For an invertible target, one period depends only on the compact ambient semigroup. Every residue class containing arbitrarily large root orders consists entirely of root orders. Unbounded root orders are equivalent to a factorization into a semigroup unit and a commuting one-parameter-semigroup endpoint. Singular targets reduce exactly, order by order, to a smaller compact corner semigroup at their nonzero primary idempotent whenever arbitrarily fine divisibility is possible. The first ingredient is a universal linear determinant-distance theorem: a matrix in a compact semigroup is within distance at most a constant times its determinant deficit from its compact unit group. This follows by a tangent blow-up and a recurrent-power argument, with no boundary regularity. The second ingredient is Segal's finite Cartan-subgroup theorem for possibly disconnected compact Lie groups, followed by a resonance-corrected noncommutative averaging argument. The result simultaneously explains the earlier stochastic and quantum root-order phenomena and applies, for example, to arbitrary compact contraction and cone-preserving matrix semigroups. It is qualitative and makes no general algorithmic claim.

## 1. Statement

Let \(S\subseteq M_d(\mathbb F)\), \(\mathbb F=\mathbb R\) or \(\mathbb C\), be a nonempty compact set closed under ordinary matrix multiplication. Define for \(A\in S\)
\[
                   \mathcal R_S(A)=\{n\ge1:\exists R\in S,\ R^n=A\}.
                   \tag{1}
\]
We may adjoin the identity I to S without changing this set for any \(A\in S\): the only new potential root is I itself and can be a root only of I, already present if it is the target. Thus assume S is a compact matrix monoid (compactness is ordinary finite-dimensional norm compactness).

Let \(K\) be its group of units, equivalently the matrices \(V\in S\) whose ordinary matrix inverse belongs to S. Define its one-parameter generator cone
\[
             \mathfrak L(S)=\{X\in M_d(\mathbb F):e^{tX}\in S
                                      \text{ for every }t\ge0\}.
             \tag{2}
\]
We shall verify the properties of these sets needed in the proof, not assume convexity of S.

**Theorem 1 (compact matrix semigroup root spectra).** Every \(\mathcal R_S(A)\) is eventually periodic. If \(A\) is invertible as a matrix (not necessarily a semigroup unit), there is one positive integer \(p_S\), depending only on S and not on A, such that
\[
    \mathcal R_S(A)=\mathcal P_S(A)\ \cup\ F_A,
    \tag{3}
\]
where \(F_A\) is a finite set and \(\mathcal P_S(A)\) is a union of residue classes modulo \(p_S\), included exactly at *all* their positive integers. More precisely, every residue class modulo \(p_S\) containing arbitrarily large elements of \(\mathcal R_S(A)\) consists entirely of elements of \(\mathcal R_S(A)\). The periodic core \(\mathcal P_S(A)\) is divisor-closed and depends only on \(\gcd(n,p_S)\). If nonempty it includes every positive n coprime to \(p_S\).

For singular targets, the period can be taken as the corresponding \(p_{S_E}\) for the smaller compact corner semigroup on the nonzero spectral subspace, as detailed in §6; if unbounded roots are impossible there are only finitely many orders. There is no claim of one uniform period over all singular corners of an arbitrary non-semialgebraic S.

**Theorem 2 (unbounded-order factorization).** If \(A\in S\) is invertible, then \(\mathcal R_S(A)\) is unbounded if and only if
\[
                  A=V e^X,\qquad V\in K,\quad
                  X\in\mathfrak L(S),\quad VX=XV.
                  \tag{4}
\]
In particular roots of every positive order characterize precisely the endpoints \(A=e^X\) with \(X\in\mathfrak L(S)\) in the invertible domain. The latter all-order embedding conclusion is consistent with the classical embedding theory and is not our principal novelty claim.

For singular A, let E be the nonzero primary projection, i.e. projection onto the generalized eigenspaces of nonzero eigenvalues along the generalized-zero primary space. Unbounded orders necessitate \(A\) having zero primary part identically zero and \(E\in S\). Conversely these conditions reduce the entire root-order set exactly to the invertible target \(A|_{\operatorname{im}E}\) in the compact corner monoid
\[
                       S_E=(E S E)|_{\operatorname{im}E},
                       \tag{5}
\]
with identity \(E|_{\operatorname{im}E}\). Apply (4) in that corner for the remaining criterion.

**Theorem 3 (uniformity on compact invertible target families).** For a fixed residue class \(r\bmod p_S\), let \(\mathcal C_r\) be the set of targets in S having roots in *every* positive order of that residue. It is closed in S. On a compact family of invertible targets \(\mathcal K\subset S\setminus\mathcal C_r\), the possible root orders in that residue are bounded uniformly over all \(A\in\mathcal K\). This is a non-effective qualitative bound.

The period \(p_S\) is structurally specified in §3 using finitely many compact Lie character subgroups. For arbitrary S it cannot be bounded by d alone: a finite cyclic group of rotations in \(M_2(\mathbb R)\) of prime order q is a compact matrix semigroup, and its generator has root orders precisely the n not divisible by q. Those q are arbitrarily large already at dimension two. Special semigroups such as stochastic matrices and quantum channels admit dimension-dependent periods using their more structured unit groups.

### Prior scope

The classical study of roots in semigroups, including roots of **all** orders (often called infinite divisibility) and embedding in one-parameter semigroups, is extensive. We distinguish our order-spectrum question from these established themes. For example Kingman's stochastic matrix embedding line, Denisov's all-order quantum-channel embedding theorem [Den88], and root-compact measure embedding [McC06] concern all orders or specified forms of divisibility, not the residue-by-residue spectrum for arbitrary compact matrix semigroups. We credit those all-order antecedents and make no first general claim about one-parameter semigroup embedding. In particular the theorem of Denisov is stated in exact all-order form in the independently inspected Wolf–Cirac [WC08, §V] primary discussion. Our earlier exact stochastic root-spectrum and all-channel quantum root-spectrum proofs [S27St,S27Q] gave stronger domain-specific period/effectivity information. This theorem generalizes their qualitative mechanisms to all compact matrix semigroups, using a new compactness-based determinant gap and the general compact Lie Cartan theorem. The Cartan theorem itself is classical and explicitly credited to Segal [Seg68]. No claim is made for arbitrary infinite-dimensional bounded operator semigroups or merely closed unbounded matrix semigroups.

## 2. Compact unit groups and a universal linear determinant gap

Every matrix \(T\in S\) has bounded positive powers because S is compact. Consequently every eigenvalue of T in its complexification has modulus at most 1, and each eigenvalue of modulus one is semisimple (a nontrivial Jordan block on the unit circle would give unbounded powers). In particular \(|\det T|\le1\).

**Lemma 2.1.** The unit group is exactly
\[
                              K=\{T\in S:|\det T|=1\}.
                              \tag{6}
\]
It is a compact Lie group of matrices.

**Proof.** If \(T,T^{-1}\in S\), both determinants have absolute value at most one, and their product has absolute value one, forcing equality. Conversely if \(|\det T|=1\), every eigenvalue has modulus one and is semisimple by power boundedness. T is diagonalizable over \(\mathbb C\), and simultaneous recurrence of the finitely many unit-modulus eigenvalues gives positive integers \(l\to\infty\) with \(T^l\to I\). This follows, for example, by comparing finitely many cyclic powers falling in the same small box in a product of circles; if a fixed positive power gives exact phases one, take its multiples. Then \(T^{l-1}\to T^{-1}\) and closedness gives \(T^{-1}\in S\). Thus (6). It is a closed subset of S, hence compact; it is a group by the unit property and a closed subgroup of the real or complex general linear group, hence a Lie group by the classical matrix closed subgroup theorem. \(\square\)

We may choose a positive-definite invariant inner product under K by averaging any inner product with its Haar probability measure. In such coordinates K is a subgroup of the orthogonal or unitary group, respectively. In the real case we can complexify this orthogonal action for simultaneous spectral diagonalizations while keeping the original real matrices and semigroup. All norms are equivalent in finite dimensions, and we can use Frobenius norm in these chosen coordinates; left and right multiplication by K are then norm isometries. Conjugation by any \(V\in K\) maps S to itself because V and \(V^{-1}\) lie in S.

**Theorem 4 (linear determinant-deficit rigidity).** There is a finite constant \(C_S\) such that
\[
                        \operatorname{dist}(T,K)
                           \le C_S(1-|\det T|)
                           \qquad(T\in S).                 \tag{7}
\]
This holds for every compact matrix monoid, with no semialgebraicity, convexity or differentiability hypothesis on S.

**Proof.** Suppose instead the ratio of distance to determinant deficit were unbounded on \(S\setminus K\). Choose \(T_j\in S\setminus K\) with
\[
                  (1-|\det T_j|)/\operatorname{dist}(T_j,K)\to0.
                  \tag{8}
\]
The distance is bounded by compactness. Hence \(1-|\det T_j|\to0\); compactness and (6) then imply the distance tends to zero. Choose a nearest \(V_j\in K\) in invariant Frobenius norm (exists since K compact), and set \(Q_j=V_j^{-1}T_j\in S\). By the left isometry and \(V_j^{-1}K=K\),
\[
          \epsilon_j:=\|Q_j-I\|_F=\operatorname{dist}(Q_j,K)
                       =\operatorname{dist}(T_j,K)>0,
           \quad \epsilon_j\to0.
\]
Also \(|\det Q_j|=|\det T_j|\). Normalize
\[
                  X_j=(Q_j-I)/\epsilon_j,
                  \qquad \|X_j\|_F=1 .
\]
Pass to a subsequence \(X_j\to X\) with \(\|X\|_F=1\). The determinant expansion near identity,
\[
       \det(I+\epsilon_j X_j)=1+\epsilon_j\operatorname{tr}X_j
                                      +O(\epsilon_j^2),
\]
is uniform for bounded \(X_j\) by the determinant polynomial. Consequently
\[
       |\det Q_j|
         =1+\epsilon_j\operatorname{Re}\operatorname{tr}X_j
                                        +O(\epsilon_j^2),
\]
where in the real case the real part is redundant, and in the complex case this follows by expanding modulus near 1. Equation (8) implies \(\operatorname{Re}\operatorname{tr}X=0\).

For each \(t\ge0\), the matrix limit
\[
                Q_j^{\lfloor t/\epsilon_j\rfloor}
                             \longrightarrow e^{tX}
\]
holds because \(Q_j=I+\epsilon_j X_j\), \(X_j\to X\), and the bounded-matrix power/exponential approximation near identity is uniform for bounded t. For example the convergent logarithm series for \(I+\epsilon_j X_j\) gives \(\log Q_j=\epsilon_j X_j+O(\epsilon_j^2)\), so multiplication by \(\lfloor t/\epsilon_j\rfloor\) gives \(tX+o(1)\). The powers lie in S and S is closed, so \(e^{tX}\in S\). Its determinant has modulus \(\exp(t\operatorname{Re}\operatorname{tr}X)=1\); by Lemma 2.1 \(e^{tX}\in K\) for every t≥0. In particular \(e^{\epsilon_j X}\in K\) for all j. But
\[
       \|Q_j-e^{\epsilon_j X}\|_F
         \le \epsilon_j\|X_j-X\|_F+O(\epsilon_j^2)=o(\epsilon_j),
\]
contradicting exactly \(\operatorname{dist}(Q_j,K)=\epsilon_j\). This contradiction gives a finite bound (7). Equivalence of invariant and original norms proves the assertion in any chosen norm with a changed constant. \(\square\)

The proof is a compact tangent blow-up exploiting the matrix semigroup law. It does not assume S equals the convex hull of its units, and would not be justified by determinant differentiation alone without the power limit. The estimate encompasses the earlier Choi-purity rigidity for quantum channels but is qualitative (no explicit dimension-only \(C_S\) is asserted).

For an invertible fixed \(A\in S\), any root \(R^n=A\) satisfies
\[
         1-|\det R|=1-e^{-c/n}\le c/n,\quad
                      c=-\log|\det A|\ge0.
\]
Theorem 4 consequently gives a unit \(K_n\in K\) with
\[
                         \|R_n-K_n\|_F=O_A(1/n).
                         \tag{9}
\]
On a compact family of invertible targets the determinant absolute values are bounded away from zero, so the constant in (9) is uniform. This is the only initial quantitative estimate needed for the averaging proof.

## 3. A finite set of phase groups from compact Cartan subgroups

We now use Segal's compact Lie group theorem [Seg68, actual §1, Definition 1.1, Propositions 1.2 and 1.5]. It is specifically for possibly disconnected compact Lie groups. In his terminology a Cartan subgroup is a compact topologically cyclic subgroup (the product of a finite cyclic group and a torus) of finite index in its normalizer. Proposition 1.2 says every element belongs to one; Proposition 1.5 identifies their conjugacy classes with the conjugacy classes of cyclic subgroups of the finite component group, so there are finitely many. This precise Cartan terminology differs from the general noncompact nilpotent Cartan subgroup convention; we use only Segal's stated compact result.

Choose representatives \(C_1,\ldots,C_m\) of the finite collection of K-conjugacy classes of Segal Cartan subgroups. Every element of K is conjugate by an element of K into at least one \(C_j\). Each \(C_j\cong\mu_{\ell_j}\times(S^1)^{p_j}\) via a compact-group isomorphism, where \(\mu_{\ell_j}\) denotes the group of \(\ell_j\)-th roots of unity. Its action on the matrix underlying space, complexified if necessary, is simultaneously diagonalizable in some fixed orthonormal basis by commuting unitary matrices. Write its D=d diagonal characters as \(\chi_a\), \(1\le a\le d\), counted with multiplicities. Under the above parameterization each is
\[
               \chi_a(z,x)=z^{h_a}x^{m_a},
   \quad z\in\mu_{\ell_j},\ x\in(S^1)^{p_j},\
           h_a\in\mathbb Z,\ m_a\in\mathbb Z^{p_j}.
           \tag{10}
\]
This is the elementary character description of a product of a finite cyclic group and a torus. Integer representatives for \(h_a\bmod\ell_j\) are fixed. Even for a real representation these complex diagonal coordinates are valid because its complexification is unitary relative to the invariant metric.

For each representative \(C_j\) and each subset I of its finite difference-character list \(\{\chi_a\chi_b^{-1}:1\le a,b\le d\}\), form the compact subgroup
\[
                        H_{j,I}=\bigcap_{\chi\in I}\ker\chi
                          \ \subseteq C_j .
                        \tag{11}
\]
There are only finitely many such groups, including the empty intersection \(C_j\). Each is a closed subgroup of a finite product of circles with the finite-coordinate equation \(z^{\ell_j}=1\). Explicitly it is a monomial kernel: the rows are \((\ell_j,0)\) and the difference rows \((h_a-h_b,m_a-m_b)\) in I. The integer row lattice and its Smith normal form give a decomposition of H as a torus times a finite abelian group. In particular \(H/H^\circ\) has a finite exponent, which we denote \(p(H)\ge1\). One can use exactly the largest nonzero Smith invariant, with the empty case interpreted as 1. No saturation of the character lattice is taken, since saturation would discard the finite component information.

Define the single integer
\[
                    p_S=\operatorname{lcm}_{j,I} p(H_{j,I}).
                    \tag{12}
\]
This construction depends only on the fixed compact unit group K and its given finite-dimensional representation. We do not assert an effective algorithm for computing Cartan representatives or character data from an arbitrary black-box compact set S. Existence of the finite list suffices for structural classification. If a finite Cartan/weight presentation is already supplied, the integer step in (12) is ordinary Smith normal form; the proof of root-order membership remains qualitative in general.

For any H in this list, the power image \(H^n=\{h^n:h\in H\}\) is closed by compactness and depends only on \(n\bmod p_S\), indeed only on \(\gcd(n,p_S)\). This follows from the torus-times-finite-abelian-group description: powers are surjective on the torus and on the finite factor depend on the residue modulo its exponent. This is exactly the periodicity mechanism used below.

## 4. From fine roots to an exact resonant Cartan correction

Fix an invertible target \(A\in S\), and fix a residue class r modulo \(p_S\) containing infinitely many orders in \(\mathcal R_S(A)\). Select increasing orders n in that class, with roots \(R_n\in S\). By (9) choose \(K_n\in K\) within \(O(1/n)\). By Segal's theorem and the finite Cartan representative list, after extracting a subsequence there are \(Q_n\in K\) such that
\[
                          Q_n^{-1}K_nQ_n\in C
\]
for the same representative Cartan C throughout. By compactness extract \(Q_n\to Q\in K\). Conjugate the target and roots by \(Q_n\), preserving S as well as the norm estimates, and for the moment use the fixed diagonal coordinate basis of C. Such a fixed coordinate change need not belong to S or K, since it merely changes the representation of all matrices, not the set of permitted operations; in the real case it is a complex coordinate basis of the complexification. In these coordinates the diagonal entries of the conjugated units are described by (10). Retain notation \(K_n,R_n\) for the conjugated objects, and \(A_n=Q_n^{-1} A Q_n\) (in the chosen coordinates). Then
\[
            R_n^n=A_n\to A_*:=Q^{-1}AQ,\qquad
            \|R_n-K_n\|_F=O(1/n).                         \tag{13}
\]
All conclusions will be conjugated back to the fixed original basis at the end.

Because the finite coordinate z of C takes finitely many values, extract a subsequence on which it is the same \(z_0=e^{i\phi_0}\). Write the torus phases as \(x_n=(e^{i\theta_{n,k}})_k\) with angles in \([-\pi,\pi]\). Extract \(\theta_n\to\theta_*\). If there are no torus coordinates, the following continuous correction is simply zero.

For each difference character \(\chi_a/\chi_b\), put \(h=h_a-h_b\), \(m=m_a-m_b\). Along a further subsequence, the quantity
\[
              n\operatorname{dist}(h\phi_0+m\cdot\theta_n,
                                                   2\pi\mathbb Z)
\]
is either bounded or tends to infinity. This finite successive extraction is always possible. Call the first characters slow and the others fast, including every trivial character in the slow list. For slow characters choose nearest winding integers, which are bounded because the angle vector is bounded and the list is finite. Extract again so those integers \(k_{h,m}\) are constant. Let M be the real matrix whose rows are the continuous rows m of the slow characters, and let \(b_{h,m}=2\pi k_{h,m}-h\phi_0\). Then
\[
                         M\theta_n-b=O(1/n),\qquad M\theta_*=b .
                         \tag{14}
\]
The latter identity proves exact consistency, including dependent rows or rows with zero continuous part.

Let \(v_n=M^+(M\theta_n-b)\), where \(M^+\) denotes its Moore–Penrose inverse (or any fixed right inverse on the column space); take zero correction if M is zero (then consistency gives zero residual). By (14) the residual is in its column space, so \(v_n=O(1/n)\) and \(M(\theta_n-v_n)=b\) exactly. Define the corrected angles \(\theta'_n=\theta_n-v_n\) and parameter \(y_n=(z_0,e^{i\theta'_n})\) of C. It lies in the subgroup H of (11) corresponding to the slow list; every one of those characters now equals one **exactly**. For every fast character, its circular angle distance changes by only \(O(1/n)\), so
\[
          n|\chi_a(y_n)/\chi_b(y_n)-1|\longrightarrow\infty
                            \quad\hbox{on all fast pairs}. \tag{15}
\]
Here circular distance is comparable to \(|1-e^{it}|\). Let \(K'_n\) denote the unit of K with parameter \(y_n\) under the Cartan-group identification. Its diagonal entries differ from those of \(K_n\) by \(O(1/n)\), since the finitely many integer characters have fixed weights. In particular
\[
                  K'_n\in K,\qquad \|R_n-K'_n\|_F=O(1/n).
                  \tag{16}
\]
All equal phase entries of \(K'_n\) for sufficiently large n are precisely the slow pairs (fast ones are separated by (15)). The slow pairs form a fixed equivalence relation since equality of phases does; and for every element of H all characters within one such equivalence class are equal. This exact correction preserves membership in the unit group, avoiding any uncontrolled perturbation of a general compact semigroup.

## 5. Noncommutative averaging, residue-specific roots, and the unit twist

Define bounded matrices
\[
                            B_n=n((K'_n)^{-1}R_n-I).
                            \tag{17}
\]
After a subsequence \(B_n\to B\). Here \(I+B_n/n\in S\), since both factors in \((K'_n)^{-1}R_n\) lie in S. In a nonconvex semigroup it need **not** follow that each \(B_n\) is a generator; we use only the limit. For each \(t\ge0\),
\[
                    (I+B_n/n)^{\lfloor tn\rfloor}\to e^{tB},
\]
by the near-identity power limit. Thus \(B\in\mathfrak L(S)\). This is valid in the real case as well because the matrices in (17) are real in original coordinates and their limits remain so.

The cone \(\mathfrak L(S)\) is closed by continuity of exponentials and closedness of S. Positive scalar multiplication follows from rescaling t, and addition follows from the finite-dimensional Lie–Trotter product formula
\[
       e^{t(X+Y)}=\lim_{m\to\infty}(e^{tX/m}e^{tY/m})^m
\]
with every approximant in S if \(X,Y\in\mathfrak L(S)\). Thus it is a closed convex cone, regardless of S itself. It is invariant under conjugation by K because such conjugation preserves S.

For large n, let \(\overline B_n\) be \(B_n\) with only entries within a slow equivalence class retained. This fixed block operation gives \(\overline B_n\to\overline B\), the corresponding block part of B. Although \(\overline B_n\) need not lie in the generator cone, \(\overline B\) does: choose any sufficiently late index n with the exact slow/fast pattern, and average the **limit** B under the powers of \(K'_n\):
\[
                    \overline B=\lim_{M\to\infty}\frac1M
                           \sum_{j=0}^{M-1}(K'_n)^{-j}B(K'_n)^j.
                           \tag{18}
\]
On each matrix entry this average is one if the phase ratio is one and zero otherwise. Every term of (18) belongs to the cone by conjugation with a unit, so the limit belongs to the cone by its closed convex nature. Also \(\overline B\) commutes with every element of H, not only with \(K'_n\), since retained entries connect only characters equal on all H. This is essential for the residue-specific roots below.

The exact interaction decomposition is
\[
  R_n^n=(K'_n)^n P_{n,n},\qquad
  P_{n,j}=\prod_{l=j-1}^0(I+C_{n,l}/n),\qquad
  C_{n,l}=(K'_n)^{-l}B_n(K'_n)^l.
  \tag{19}
\]
Products have descending index order; \(P_{n,0}=I\). Define \(D_{n,l}=C_{n,l}-\overline B_n\). Slow entries vanish, and the phase ratio on each fast entry satisfies (15). Thus the finite geometric sum bound implies
\[
       \max_{0\le j<n}\left\|\sum_{l=0}^jD_{n,l}\right\|=o(n).
       \tag{20}
\]
This is because each fast entry is its bounded \(B_n\) coefficient times a unit phase to the l-th power, so a geometric partial sum has magnitude at most \(2/|1-z_n|=o(n)\) uniformly in j. There are only finitely many entries. All coefficient norms are uniformly bounded because each \(K'_n\) is unitary in the complex spectral coordinates.

We include the product averaging estimate to ensure that (20) is used despite the factors not commuting. Put \(Z_{n,j}=(I+\overline B_n/n)^j\) and \(L_{n,j}=(I+\overline B_n/n)^{n-1-j}\). The exact difference recursion gives
\[
       P_{n,n}-Z_{n,n}
          =\frac1n\sum_{j=0}^{n-1}L_{n,j}D_{n,j}P_{n,j}.
          \tag{21}
\]
Both sequences of left and right multipliers are uniformly bounded, by the exponential bound on products of matrices \(I+O(1/n)\), and their adjacent differences are \(O(1/n)\) by their defining recursions. Let \(T_{n,j}=\sum_{l=0}^jD_{n,l}\), with \(T_{n,-1}=0\). Summation by parts in matrix order expands the numerator of (21) as
\[
  L_{n,n-1}T_{n,n-1}P_{n,n-1}
   +\sum_{j=0}^{n-2}
       (L_{n,j}T_{n,j}P_{n,j}-L_{n,j+1}T_{n,j}P_{n,j+1}).
\]
The first term is \(O(\max\|T\|)\); each difference is
\(O(1/n)\max\|T\|\) by adding and subtracting the mixed multiplier \(L_{n,j+1}T_{n,j}P_{n,j}\). By (20) the numerator is \(o(n)\). Thus the difference in (21) tends to zero. Since \(\overline B_n\to\overline B\), the ordinary bounded-matrix exponential approximation gives \(Z_{n,n}\to e^{\overline B}\). This proves
\[
                            P_{n,n}\longrightarrow e^{\overline B}.
                            \tag{22}
\]

All \(y_n\) lie in H, and n stays in residue r modulo \(p_S\), so \(y_n^n\in H^n=H^r\). The notation on the right denotes the common power image for representatives of the residue, including residue zero. It is closed. Extract a subsequence \(y_n^n\to v\in H^r\) by compactness. In matrix coordinates \((K'_n)^n\to V\in K\), the element corresponding to v in the Cartan group. Equations (13), (19), (22) give
\[
                         A_*=V e^{\overline B},
                    \qquad V\overline B=\overline B V,
                    \qquad \overline B\in\mathfrak L(S).
                    \tag{23}
\]
The cone and unit group in this display are in the temporarily chosen coordinates; undo the fixed diagonal coordinate change and the limiting conjugation by Q to obtain a factorization (4) in the original S.

For any positive integer n' in the same residue r, \(H^{n'}=H^r\), so there is \(w\in H\) with \(w^{n'}=v\). Let \(U\in K\) be the corresponding unit. Since \(\overline B\) commutes with the entire H-representation, \(U e^{\overline B/n'}\) belongs to S and its n'-th power is (23). Undo the limiting conjugation and the coordinate change to get a root of A at the original target. This holds at every positive n' in the residue, not just sufficiently large ones. Therefore each residue class containing arbitrarily large root orders is full. Finite other classes contribute only finitely many exceptions, proving the invertible case of Theorem 1. The same construction establishes divisor closure and gcd dependence of the core: power images in H depend on gcd, and \(H^n\subseteq H^m\) if m divides n. For n coprime to \(p_S\), \(H^n=H\) and every obtained v can be realized, giving all coprime orders as soon as any infinite class exists.

For the necessity of Theorem 2, an unbounded root sequence has an infinite residue class modulo \(p_S\); the preceding proof yields (4). Conversely suppose \(A=V e^X\) as in (4). The closure G of the cyclic subgroup generated by V in K is compact abelian, hence a finite abelian group times a torus, and every element commutes with X by continuity. For any positive n coprime to the exponent of its finite component group, the n-th power map on G is surjective. Choose \(U^n=V\) there. Then \(U e^{X/n}\in S\) and its nth power is A. This gives unbounded orders. If every positive integer is an order, apply the forward construction to residue zero modulo \(p_S\), obtaining \(v\in H^{p_S}=H^\circ\). Hence its matrix unit \(V\) belongs to a one-parameter subgroup of H, say \(V=e^Y\) with \(e^{tY}\in K\) for all real t. Since \(\overline B\) commutes with H, it commutes with Y. Then \(A_*=e^{Y+\overline B}\) and \(Y+\overline B\in\mathfrak L(S)\) by the cone property. Undo the conjugation. Conversely an exponential endpoint in the cone has all positive orders. This recovers the all-order embedding conclusion in the invertible case; the new content is the explicit unit twist and complete residue-set structure.

## 6. Singular targets: the exact compact corner reduction

Let now \(A\in S\) be singular. In its primary decomposition over \(\mathbb C\), let \(X_0\) be its zero generalized eigenspace and \(X\) the direct sum of the other primary spaces. Both are defined over the real field when A is real (the nonzero conjugate eigenvalues are taken together), and their projection E onto X along \(X_0\) is a polynomial in A with coefficients in the underlying field. Thus every root R, which commutes with A, preserves these subspaces and commutes with E. No assumption that E initially lies in S is made.

If the restriction \(A|_{X_0}\) is nonzero nilpotent, then the restriction of every root to \(X_0\) is nilpotent, since its nth power is nilpotent. Its power of order at least \(\dim X_0\) must vanish. Hence no roots at orders \(n\ge\dim X_0\) exist in this case, so the order set is finite.

Assume now \(A|_{X_0}=0\), and suppose there are arbitrarily large root orders. By compactness take an increasing root order sequence and \(R_n\to R_\infty\in S\) along a subsequence. The limit commutes with E. On X every eigenvalue of \(R_n|_X\) has nth power among the nonzero eigenvalues of \(A|_X\), so their moduli converge uniformly to one. The characteristic polynomials converge, hence all eigenvalues of \(R_\infty|_X\) have modulus one. On \(X_0\), every root restriction is nilpotent, and the limit is also nilpotent by characteristic-polynomial continuity. The powers of \(R_\infty\) are bounded because they lie in compact S, so all its unit-circle eigenvalues are semisimple. Thus \(R_\infty|_X\) is diagonalizable with unit-circle spectrum. Simultaneous recurrence of these finitely many phases supplies integers \(l\to\infty\) with \(R_\infty^l\to E\) (on X the powers tend to identity, on \(X_0\) the nilpotent powers vanish). Closedness of S gives \(E\in S\). This proves that if E does not belong to S, there are only finitely many orders.

If \(A=0\in S\), every positive order is present, choosing R=0; the corner dimension zero can either be treated as the trivial monoid or simply bypassed. Otherwise suppose \(A|_{X_0}=0\), \(E\in S\), and X has positive dimension. The set \(ESE=\{ETE:T\in S\}\) is a compact semigroup with identity E, since E is idempotent and multiplication is closed. Each of its elements maps X into X and vanishes on \(X_0\); restriction to X is injective on \(ESE\), and the image \(S_E\) of (5) is a compact matrix monoid with identity \(I_X\). The invertible target \(A|_X\) belongs to it, because \(EAE=A\).

We assert the exact equality
\[
                         \mathcal R_S(A)=\mathcal R_{S_E}(A|_X).
                         \tag{24}
\]
For a root \(R\in S\), \(R\) commutes with E, so \(ERE\in ESE\) and
\((ERE)^n=ER^nE=EAE=A\); its restriction to X is a root in \(S_E\). Conversely if \(\widetilde R\in S_E\) is a root of \(A|_X\), lift it to the unique corresponding \(R\in ESE\). The lift vanishes on \(X_0\) and has \(R^n|_X=A|_X\); because \(A|_{X_0}=0\), this means \(R^n=A\) on the entire space, with \(R\in S\). This proves (24) at every order, without requiring the original root to vanish on \(X_0\).

Apply §§2–5 to the compact matrix monoid \(S_E\) and its invertible target. The resulting eventually periodic spectrum transfers by (24), and the factorization criterion transfers exactly. In the all-orders case this corner factorization can be lifted to a continuous semigroup curve with initial value E (not necessarily I), by extending its matrices as zero on \(X_0\); these lifted semigroup elements remain in \(ESE\subseteq S\). If either preliminary singular condition fails the order set is finite, which is trivially eventually periodic with empty core. This completes Theorems 1 and 2 for compact matrix semigroups of all ranks.

## 7. Uniformity for compact invertible families

Fix a residue r modulo \(p_S\), and let
\[
    \mathcal C_r=\bigcap_{\substack{n\ge1\\n\equiv r\bmod p_S}}
                          \{R^n:R\in S\}.
\]
Each set in the intersection is compact as the continuous image of S. Thus \(\mathcal C_r\) is closed in S. If a compact family \(\mathcal K\subset S\setminus\mathcal C_r\) of invertible targets had unbounded root orders in residue r, we could select \(A_n\in\mathcal K\) and roots \(R_n^n=A_n\) with \(n\to\infty\) in that residue. Along a subsequence \(A_n\to A_\infty\in\mathcal K\), whose determinant is nonzero by assumption on the family. The bound (9) is uniform over \(\mathcal K\). Hence the entire extraction and averaging proof of §§4–5 applies without change except that the conjugated target now tends to \(Q^{-1}A_\infty Q\) rather than the conjugate of a single original A. It proves a genuine root for every positive order in residue r of \(A_\infty\), making \(A_\infty\in\mathcal C_r\), contradiction. This proves Theorem 3. The compact invertibility condition is important: no uniform determinant deficit bound is asserted across degenerating ranks.

## 8. Examples, scope, and earlier specialized results

1. For the compact semigroup of stochastic matrices (of a fixed size and chosen row/column convention), Theorems 1–2 give qualitative eventual periodicity for invertible targets and exact spectral-projection compression for singular targets. Our earlier stochastic paper [S27St] gives a sharper dimension-dependent period and exact arithmetic procedures under additional premises. Those results are not newly claimed here.

2. For the compact semigroup of quantum channels in fixed physical dimension, Lemma 2.1 identifies the unit group: its elements and inverses are channels, hence the known reversible maps, unitary conjugations. Theorem 1 therefore gives the qualitative root-order spectrum. Our full quantum proof [S27Q] supplied an explicit universal physical-dimension period and a completely positive encoding/decoding for singular fixed spaces, while [S27N] supplied effective nonderogatory arithmetic. The abstract corner \(ESE\) here requires no fixed-point structure theorem. Conversely specializing (24) to quantum channels and identifying the corner via the standard CPTP fixed-space structure yields precisely their reduced direct-sum channel domain. The larger abstract class does not automatically inherit those sharper effective bounds.

3. The theorem also applies to compact monoids of positive (not necessarily completely positive) trace-preserving maps, contractions in any fixed norm, or maps preserving a given compact convex body with interior, when the corresponding map set is compact. In the last case, if all linear maps satisfy \(T(B)\subseteq B\) and B contains a neighborhood of a fixed origin, boundedness follows from the inner and outer radii; closedness and multiplication closure are immediate. No positivity or geometry of B was used in our proof.

4. The general period cannot depend solely on the ambient matrix dimension. Take \(S\) to be the finite cyclic group generated by planar rotation by \(2\pi/q\) for an arbitrary prime q. Its generator has an nth root in S precisely when the congruence \(nk\equiv1\bmod q\) is soluble, i.e. when \(q\nmid n\). The order set has minimal period q: any candidate eventual period not divisible by q shifts some arbitrarily large multiple of q to a nonmultiple and violates eventual periodicity. In particular the uniform period in (12) properly depends on the compact semigroup (through its unit group representation), beyond d. The example also exhibits the distinction between unbounded orders and all orders in a group with finite components.

5. The theorem is not true for arbitrary compact **topological** semigroups if no finite-dimensional matrix structure is assumed. This is already suggested by compact profinite cyclic products: for the compact group \(\prod_{q\text{ prime}}\mathbb Z/q\mathbb Z\), the element with coordinate one at every prime has roots exactly at n=1; more generally choose it to have coordinate one on an infinite set P of primes and zero elsewhere. It has roots at all n with prime factors disjoint from P, and when P and its complement are both infinite this infinite order set is not eventually periodic. To prove that, suppose eventual period p; choose a forbidden prime \(q\in P\) not dividing p and an allowed prime \(r\notin P\) not dividing p. Since r has finite multiplicative order modulo p, some arbitrarily large powers \(r^k\) are congruent to 1 modulo p and are allowed. By CRT there are arbitrarily large multiples of q congruent to 1 modulo p, which are forbidden. Thus no eventual period exists. This compact group is not a finite-dimensional compact Lie group. The counterexample shows why the finite Cartan/character structure in our proof is substantive rather than a consequence of compactness alone.

No complexity or effective-algebraic claim is made for these examples or for arbitrary compact S. The theorem uses finite dimension and matrix multiplication; it does not assert a comparable result for infinite-dimensional operator topologies. The new mechanisms are the determinant-deficit rigidity (7) for general compact monoids, the Cartan-resonance correction, and the exact residue-specific limit factorization. The all-order embedding special case and the classical compact Lie theory are distinguished from the order-set classification.

## References

[Seg68] Graeme Segal, *The representation-ring of a compact Lie group*, Publications Mathématiques de l'IHÉS 34 (1968), 113–128, DOI 10.1007/BF02684592, actual full PDF https://www.numdam.org/article/PMIHES_1968__34__113_0.pdf . Actual §1 (printed pp.115–116), Definition 1.1 (Cartan subgroup cyclic torus-times-finite-cyclic), Proposition 1.2 (every group element contained in one), Proposition 1.5 (conjugacy classes correspond to cyclic subgroups of the finite component group). These apply to compact possibly disconnected Lie groups and are precisely the finite-class result required in §3.

[Den88] L. V. Denisov, *Infinitely Divisible Markov Mappings in Quantum Theory of Probability*, Theory of Probability and its Applications 33(2) (1988), 392–395, DOI 10.1137/1133064, https://www.mathnet.ru/eng/tvp3613 . All-order quantum embedding prior, cited as such.

[WC08] M. M. Wolf and J. I. Cirac, *Dividing Quantum Channels*, Communications in Mathematical Physics 279 (2008), 147–168, DOI 10.1007/s00220-008-0411-y, actual preprint https://arxiv.org/pdf/math-ph/0611057 . Theorem 7 on determinant/purity and unitary distance for CPTP maps is an important specialized antecedent; §V states the prior all-order Denisov factorization and the distinct unequal-factor infinitesimal divisibility problem.

[Y76] John Yuan, *On the construction of one-parameter semigroups in topological semigroups*, Pacific Journal of Mathematics 65(1) (1976), 285–292, actual full PDF https://msp.org/pjm/1976/65-1/pjm-v65-n1-p27-s.pdf . Proposition 2.1 constructs compatible rational or p-adic-power rational roots for strongly root-compact elements; Embedding and Density Theorem 3.2 and Corollary 3.3 give exact all-order embedding when the limiting unit group is Lie. Theorem 3.4 treats the special case of roots at every power of a fixed prime, producing a one-parameter semigroup commuting with a compact p-divisible abelian unit subgroup and agreeing up to that subgroup. Consequently the all-order conclusion below is classical, and the unit-twist mechanism has a clear p-power antecedent. An arbitrary unbounded set of orders need not contain all powers of any fixed prime (e.g. orders restricted to squarefree integers), so those hypotheses do not supply the general arbitrary-order residue classification. Our direct argument needs no coherent divisible family and identifies each infinite residue, including an exact finite period uniformly over invertible targets.

[HR91] K. H. Hofmann and W. A. F. Ruppert, *The Divisibility Problem for subsemigroups of Lie groups*, Seminar Sophus Lie 1 (1991), 205–213, author-uploaded full text https://www.researchgate.net/publication/2290585_The_Divisibility_Problem_for_subsemigroups_of_Lie_groups . Their opening definition is divisibility at every positive integer order, and §1 reviews tangent wedges as closed convex cones and distinguishes local from global divisibility. The generator-cone facts in our §2 are standard Lie-semigroup theory; the present determinant-distance and residue statements address arbitrary unbounded orders in compact matrix semigroups instead of that local/global all-order question.

[McC06] Mick McCrudden, *The Embedding Problem for Probabilities on Locally Compact Groups*, in S. G. Dani and P. Graczyk (eds.), Probability Measures on Groups: Recent Directions and Trends, Narosa (2006), actual manuscript https://eprints.maths.manchester.ac.uk/576/1/The_Embedding.pdf . §3, Theorem 3.2 and surrounding definitions discuss roots at all orders and root-compact measure embedding. These are antecedents in a distinct probability-semigroup setting.

[S27St] Blake Stone, *Exact root-order spectra of finite stochastic matrices: eventual periodicity, permutation-twisted generators, and effective decisions*, January 1, 2027, https://github.com/blakestone-x/math/blob/5d607c0293ad08f1de13ffcd887dfefa5a499b51/Probability/JoshiSmigoc-StochasticMatrixRoots-ExactEventuallyPeriodicRootOrders-ArbitraryRank-20270101/paper.md . Prior stochastic specialization with effective arithmetic.

[S27N] Blake Stone, *Exact eventual periodicity of quantum-channel root orders: a finite phase-character model for every nonderogatory channel*, January 1, 2027, https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Mathematical-Physics/WolfCirac-BauschCubitt-QuantumChannelRoots-NonderogatoryExactEventuallyPeriodicOrders-PhaseCharacterLattice-20270101/paper.md . Prior effective nonderogatory specialization.

[S27Q] Blake Stone, *The full eventual-periodicity theorem for all finite-dimensional quantum channels, including singular channels*, January 1, 2027. Prior full quantum specialization by block-Choi determinant rigidity and direct-sum averaging, https://github.com/blakestone-x/math/blob/2cc299a7f04573b5a7253f3fef2fb38e5a3fe8d5/Mathematical-Physics/Denisov-WolfCirac-QuantumChannelRoots-FullAllChannelsEventualPeriodicity-SingularCompressionDirectSumAveraging-20270101/paper.md .

Classical finite-dimensional linear algebra, compact matrix group Haar averaging, the matrix closed subgroup theorem, and Lie–Trotter product formula are used in their standard forms. Broad current and own searches on compact matrix-semigroup root spectra and divisibility found adjacent classical embedding literature and the distinct specialized results above, not the full arbitrary order-set result. A direct raw WRS (14,045 entries) and AIRR (5,183 entries) search for compact matrix semigroup root orders, divisibility spectra, Segal Cartan and Kingman embedding returned no matching record (the two AIRR regex hits concerned unrelated branching and rooted graph paths). The actual Yuan and Hofmann–Ruppert antecedents above were checked, with their all-order and p-power scope explicitly distinguished. Independent cold reconstruction passed.