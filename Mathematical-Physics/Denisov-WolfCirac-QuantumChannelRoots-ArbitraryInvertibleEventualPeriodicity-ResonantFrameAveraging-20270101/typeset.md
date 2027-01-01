# The complete eventual-periodicity theorem for root orders of arbitrary invertible quantum channels

Blake Stone — 1 January 2027

## Abstract

A finite-dimensional invertible quantum channel can have infinitely many completely positive trace-preserving roots of distinct orders without admitting roots of all orders. We prove an exact structural theorem for every such channel, with no simple-spectrum or Jordan restriction: its set of root orders is eventually periodic, with a universal dimension-dependent period. More strongly, every residue class containing arbitrarily large root orders consists entirely of root orders. A commuting unitary-times-Lindblad factorization is necessary and sufficient for unbounded root orders. The proof uses linear determinant-deficit rigidity toward a unitary conjugation, finitely many resonant phase characters of the physical unitary, an exact (1/n)-scale resonance correction, and a discrete rotating-frame averaging argument with uniform geometric-sum cancellation. The finite component group of the corrected resonance torus controls the possible residue classes. We distinguish this qualitative theorem from the previously established effective nonderogatory algorithm and from Denisov's classical characterization of channels possessing roots of every order.

## 1. Main result and prior scope

A quantum channel on \(M_d(\mathbb C)\) is a complex-linear completely positive trace-preserving (CPTP) map. For one fixed channel \(\Phi\), write
\[
  \mathcal R(\Phi)=\{n\ge1:\exists R\text{ CPTP on }M_d(\mathbb C),\ R^n=\Phi\}.
  \tag{1}
\]
All products are compositions. We are interested here in invertible superoperators \(\Phi\), with completely arbitrary Jordan form and arbitrary (not necessarily algebraic) complex matrix entries consistent with complete positivity and trace preservation. Exact single-order root questions for algebraic entries are polynomial real feasibility problems; that elementary observation does not classify the set (1) as the order varies.

Put
\[
                      P_d=\operatorname{lcm}(1,2,\ldots,4^d).
                      \tag{2}
\]
This is a uniform bound, not asserted to be the minimal period. For d=1 the identity channel has all orders and the conclusions are trivial, but the proof works uniformly.

**Theorem 1.** For every invertible finite-dimensional quantum channel, there is a set of residue classes \(C\subseteq\mathbb Z/P_d\mathbb Z\) such that
\[
    \{n\ge1:n\bmod P_d\in C\}\subseteq\mathcal R(\Phi),\qquad
    \mathcal R(\Phi)\setminus\{n\ge1:n\bmod P_d\in C\}
         \text{ is finite}.
    \tag{3}
\]
Equivalently, each residue class modulo the single number \(P_d\) either has finitely many root orders or consists entirely of root orders. The periodic core in (3) is divisor-closed and depends only on \(\gcd(n,P_d)\). If nonempty, it contains every positive n coprime to \(P_d\).

**Theorem 2.** For an invertible CPTP map \(\Phi\), the following are equivalent:
1. Its set of root orders is unbounded.
2. It has a factorization \(\Phi=\mathcal U e^L\) in which \(\mathcal U(X)=U X U^*\) for a unitary matrix U and L is a GKSL generator commuting with \(\mathcal U\).

This is a qualitative theorem. In particular (2) is an explicit uniform period, but we do not claim any algorithm to determine which residue classes are infinite or to compute the largest finite exception for arbitrary derogatory algebraic inputs. Our earlier exact effective nonderogatory theorem [S27N] gives those algorithms in its separate restricted domain and the sharper phase-character index depending on the primary decomposition. We make no new effective decision claim here. Singularity is not treated in this paper.

**Prior scope.** Denisov's classical theorem [Den88] characterizes infinite divisibility, meaning roots at **every** positive integer order. In an invertible finite-dimensional quantum channel it implies existence of a time-homogeneous Markovian embedding. Wolf–Cirac [WC08, §V, printed p.12 of arXiv:math-ph/0611057] state the theorem precisely in that all-order form; their determinant/purity estimates (Theorem 7) are also a direct antecedent of our rigidity lemma. Infinite divisibility and the broader notion of infinitesimal factorization into unequal small channels are both studied in [WC08]. Neither says that having arbitrarily large **equal-factor root orders** forces an ordinary Lindblad exponential; the latter assertion would be false, as the odd-only example in §6 illustrates. Davalos–Ziman [DZ23] study the separate strict divisibility into not necessarily equal nonunitary factors. Bausch–Cubitt [BC16] study the complexity of finite-order equal-factor roots. Our theorem classifies the full order spectrum up to finite exceptions, and gives precisely the commuting unitary twist needed when orders are unbounded but not all present. The earlier nonderogatory result [S27N] uses exact primary-block roots; here root eigenspaces can vary arbitrarily and no primary-block classification is used.

## 2. Quantitative near-unitarity of fine roots

We use an orthonormal basis of the Hilbert–Schmidt space \(M_d(\mathbb C)\) with the usual (unnormalized) matrix trace. The Hilbert–Schmidt/Frobenius norm \(\|T\|_F\) of a superoperator equals the Frobenius norm of its unnormalized Choi matrix (J(T)), because the change between their matrix entries in the matrix-unit basis is a permutation:
\[
                   J(T)=\sum_{a,b} E_{ab}\otimes T(E_{ab}).
\]
For CPTP T, \(J(T)\succeq0\) and \(\operatorname{tr}J(T)=d\). Set \(D=d^2\). AM–GM applied to the squared singular values of T gives
\[
             \|J(T)\|_F^2\ge d^2 |\det T|^{2/d^2}.
             \tag{4}
\]
Since J has nonnegative eigenvalues summing to d, its largest eigenvalue is at least \(\operatorname{tr}(J(T)^2)/d\). Hence the total mass ε of all other eigenvalues satisfies
\[
                       \epsilon\le d(1-|\det T|^{2/d^2}).
                       \tag{5}
\]
In particular \( |\det T|\le1\), since \(\|J(T)\|_F^2\le d^2\).

Choose leading Kraus operator A from the largest Choi eigenvector and Kraus operators \(B_j\) from the remaining Choi mass. Then
\[
 T(X)=AXA^*+\sum_j B_jXB_j^*,\qquad
 A^*A=I-\sum_j B_j^*B_j,\qquad
 \sum_j\|B_j\|_F^2=\epsilon.
\]
For ε<1 the polar factor V of A is unitary, and
\[
                   \|A-V\|_F\le\sqrt d\,\epsilon
\]
by \(1-\sqrt{1-x}\le x\) on ([0,1]) and the bound \(\|\sum B_j^*B_j\|_{op}\le\epsilon\). The difference in Frobenius norm between the superoperators of \(A\) and V is at most \(\|A-V\|_F(\|A\|_F+\|V\|_F)\le2d\epsilon\); the remaining Kraus superoperators have total norm at most ε. Thus
\[
        \|T-\operatorname{Ad}_V\|_F
             \le (2d+1)d(1-|\det T|^{2/d^2}).
             \tag{6}
\]
This is the same linear Choi-gap rigidity from [S27N], included here for completeness. Wolf–Cirac [WC08, Theorem 7 (17)] already establish the determinant–purity relation and their Eq. (18) gives a square-root near-unitarity bound. The simple leading Kraus polar estimate gives the needed linear deficit. It applies to general nonunital channels.

Let \(R_n\) be an n-th CPTP root of fixed invertible \(\Phi\). Write \(c=-\log|\det\Phi|\ge0\). By \(|\det R_n|=e^{-c/n}\) and \(1-e^{-x}\le x\), (5)–(6) imply that there is a unitary conjugation \(K_n\) such that
\[
                         \|R_n-K_n\|_F\le C_\Phi/n
                         \tag{7}
\]
for all sufficiently large n. No commutation between \(K_n\) and \(R_n\) or \(\Phi\) is assumed.

## 3. The exact resonant correction

Fix a residue class r modulo \(P_d\) containing infinitely many members of \(\mathcal R(\Phi)\). Choose an increasing sequence of such orders n with chosen CPTP roots \(R_n\), and corresponding unitary conjugations \(K_n=\operatorname{Ad}_{U_n}\) from (7). All subsequences below retain the same residue class.

Diagonalize the physical unitary as \(U_n=V_n\operatorname{diag}(e^{i\theta_{n,1}},\ldots,e^{i\theta_{n,d}})V_n^*\), choosing \(\theta_{n,j}\in[-\pi,\pi]\). By compactness take a subsequence with \(V_n\to V\) and \(\theta_n\to\theta_*\). Simultaneously conjugate the superoperators by \(W_n=\operatorname{Ad}_{V_n}\), that is, replace
\[
       R_n\mapsto W_n^{-1}R_nW_n,\qquad
       \Phi_n=W_n^{-1}\Phi W_n,\qquad
       K_n\mapsto W_n^{-1}K_nW_n .
\]
We keep the notation \(R_n,K_n\) for the conjugated root and unitary. Then \(R_n^n=\Phi_n\to\Phi_*:=W^{-1}\Phi W\) with \(W=\operatorname{Ad}_V\). Norms, complete positivity and trace preservation are unchanged, and (7) still holds. In these fixed coordinates \(K_n\) is diagonal on the matrix units indexed by \(\alpha=(a,b)\), with phases \(\kappa_{n,\alpha}=e^{i(\theta_{n,a}-\theta_{n,b})}\).

For every pair of matrix-unit indices \(\alpha=(a,b),\beta=(c,d')\), set the integer row
\[
                  m_{\alpha\beta}=e_a-e_b-e_c+e_{d'}\in\mathbb Z^d .
                  \tag{8}
\]
The notation d' is an index, not the ambient dimension. These finitely many rows describe every difference of superoperator phases. Pass to a further subsequence on which, for each row m in (8),
\[
 n\operatorname{dist}(m\cdot\theta_n,2\pi\mathbb Z)
       \text{ is bounded, or tends to infinity}.
       \tag{9}
\]
This is possible by a finite successive extraction, taking a bounded subsequence whenever one exists and otherwise the diverging sequence. Call the first rows slow, including every zero row; let A be the real matrix of these rows. For each slow row choose a nearest integer multiple \(2\pi k_{m,n}\). The winding integers lie in a finite set as all angles are bounded. Extract again so all are constant \(k_m\). Then
\[
                        A\theta_n-2\pi k=O(1/n),
                        \quad A\theta_*=2\pi k.
                        \tag{10}
\]
This proves consistency of the exact linear system, including dependent rows. If A has no nonzero rows there is no correction. Otherwise take any fixed Euclidean right inverse of A on its column space, e.g. its Moore–Penrose pseudoinverse, and let
\[
                  b_n=A^+(A\theta_n-2\pi k),\qquad
                  \theta'_n=\theta_n-b_n .
                  \tag{11}
\]
Because the residual lies in the column space by (10), \(A\theta'_n=2\pi k\) exactly and \(b_n=O(1/n)\). For every fast row, its distance to \(2\pi\mathbb Z\) changes by at most \(|m\cdot b_n|=O(1/n)\), so the diverging property in (9) is retained. Let \(K'_n=\operatorname{Ad}_{\operatorname{diag}(e^{i\theta'_{n,j}})}\). The ordinary exponential Lipschitz inequality on angles gives \(\|K'_n-K_n\|_F=O(1/n)\); combining (7) yields the same bound with \(K'_n\) in place of \(K_n\).

Define a closed phase subgroup
\[
    H=\{x\in(S^1)^d:x^m=1\text{ for every slow row }m\},
    \qquad x^m=\prod_j x_j^{m_j}.
    \tag{12}
\]
This is a monomial subgroup, and the corrected tuple \(x_n=e^{i\theta'_n}\) belongs to it. For each slow row the corresponding superoperator phases of \(K'_n\) coincide identically, not merely asymptotically; for each fast row they are distinct for all sufficiently large n. The slow relation on pairs α,β is therefore an equivalence relation after restricting to that tail, since equality of phases is an equivalence relation. Every element of H has equal superoperator phases on each of those equivalence classes (though it may merge additional classes).

The finite component group of H has exponent at most \(4^d\). This is immediate from Smith normal form of the integer row lattice generated by the slow rows (do not saturate it). If its rank is m, the largest nonzero elementary divisor is at most the product of all nonzero divisors, which is the greatest common divisor of maximal-rank minors of A. Each original row (8) has Euclidean norm at most 4, so every such minor has absolute value at most \(4^m\le4^d\) by Hadamard. In rank zero, H is the full connected torus, with trivial component exponent 1. Thus its finite component exponent divides \(P_d\). In particular for all n in the selected residue class, the subgroup \(H^n=\{x^n:x\in H\}\) is the same closed subgroup, denoted \(H^r\): via the Smith decomposition, the n-th power map is surjective on the connected torus factor, and on the finite group depends only on the residue modulo its exponent. This also applies to residue zero (take \(r=P_d\) as a positive representative).

## 4. Rotating-frame averaging with exact finite-dimensional cancellation

Define bounded matrices
\[
                     B_n=n((K'_n)^{-1}R_n-I).
                     \tag{13}
\]
They are bounded by (7), (11) and the fact that unitary conjugations are Hilbert–Schmidt isometries. In fact each \(B_n\) is already a GKSL generator, not just an asymptotic candidate: \(Q_n=(K'_n)^{-1}R_n\) is a CPTP channel since \(K'_n\) is a unitary conjugation. Thus \(B_n=n(Q_n-I)\) is Hermiticity-preserving and trace-annihilating, and its compressed Choi form satisfies
\[
 \Pi J(B_n)\Pi=n\Pi J(Q_n)\Pi\succeq0,
 \qquad \Pi=I-\frac{|\Omega\rangle\langle\Omega|}{d},quad
 |\Omega\rangle=\sum_j e_j\otimes e_j ,
\]
because \(J(I)=|\Omega\rangle\langle\Omega|\). The GKSL criterion [GKS76,L76,CEW12] gives the claim. Equivalently \(e^{t n(Q_n-I)}=e^{-tn}\sum_{l\ge0}(tn)^lQ_n^l/l!\) is a norm-convergent convex sum of channels for each \(t\ge0\).

For n large enough that all fast rows are nonresonant, let \(\overline B_n\) be the block matrix obtained from \(B_n\) by retaining entries between matrix-unit indices in the same slow equivalence class and setting every other entry to zero. It is the Cesàro limit
\[
       \overline B_n=\lim_{M\to\infty}\frac1M
             \sum_{j=0}^{M-1}(K'_n)^{-j} B_n (K'_n)^j .
             \tag{14}
\]
Indeed each diagonal conjugation on matrix-unit indices contributes the corresponding phase ratio to the j-th power, and its Cesàro average is one if equal and zero otherwise. Each term of (14) is obtained by conjugating a generator with a unitary channel, hence GKSL; the cone is convex and closed. Thus \(\overline B_n\) is GKSL. Extract a further subsequence with \(B_n\to B\); since the retained index blocks are fixed, \(\overline B_n\to\overline B\), with bounded norm and GKSL by closedness. Furthermore \(\overline B_n\) and \(\overline B\) commute with \(\operatorname{Ad}_{\operatorname{diag}(x)}\) for **every** \(x\in H\), since the retained entries connect only indices with equal characters on H. This stronger commutation, not just commutation with the sequence \(K'_n\), will be used for all root orders in the residue class.

From (13) we have exactly \(R_n=K'_n(I+B_n/n)\). Multiplying out the n-th power gives
\[
  R_n^n=(K'_n)^n P_{n,n},qquad
  P_{n,j}=\prod_{l=j-1}^{0}(I+C_{n,l}/n),quad
  C_{n,l}=(K'_n)^{-l}B_n(K'_n)^l ,
  \tag{15}
\]
where the product is in displayed descending index order, \(P_{n,0}=I\). This is the ordinary interaction picture, with no commuting assumption on the different factors.

We prove
\[
                             P_{n,n}\longrightarrow e^{\overline B}.
                             \tag{16}
\]
Define \(D_{n,l}=C_{n,l}-\overline B_n\). It vanishes on the slow matrix entries. For a fast row m the corresponding entry of \(D_{n,l}\) is a bounded entry of \(B_n\) multiplied by \(z_{n,m}^l\), where \(z_{n,m}=e^{\pm i m\cdot\theta'_n}\) (the choice of sign does not affect the bound). For all fast rows
\[
                        n|1-z_{n,m}|\longrightarrow\infty
\]
by (9)–(11) and \(|1-e^{it}|=2|\sin(t/2)|\), comparable to the circular distance to \(2\pi\mathbb Z\) on a period. The elementary geometric sum yields
\[
  \sup_{0\le j<n}\left\|\sum_{l=0}^j D_{n,l}\right\|=o(n).
  \tag{17}
\]
Indeed each fast entry is bounded in absolute value by a constant times \(2/|1-z_{n,m}|=o(n)\), uniformly in the partial-sum length, and there are finitely many entries. Any fixed finite-dimensional matrix norm gives the same conclusion. If there are no fast entries the partial sums are zero. This is deterministic oscillatory cancellation, not a probabilistic independence argument.

For completeness the product averaging step follows by a direct summation by parts respecting noncommutative order. Work in operator norm; all factors \(C_{n,l},\overline B_n\) have uniformly bounded norm, since \(K'_n\) is a Hilbert–Schmidt isometry. Set \(Q_{n,j}=(I+\overline B_n/n)^j\). The recursion \(P_{n,j+1}=(I+C_{n,j}/n)P_{n,j}\) gives
\[
 P_{n,n}-Q_{n,n}
  =\frac1n\sum_{j=0}^{n-1} A_{n,j}D_{n,j}P_{n,j},
 \qquad A_{n,j}=(I+\overline B_n/n)^{n-1-j}.
 \tag{18}
\]
This follows by iterating the difference recursion with zero initial difference. All \(A_{n,j},P_{n,j}\) are uniformly bounded by an exponential of the uniform norm bound, and adjacent differences of each of these sequences are \(O(1/n)\) uniformly (for A use \(A_{n,j}=A_{n,j+1}(I+\overline B_n/n)\); for P use its recursion). Put \(S_{n,j}=\sum_{l=0}^jD_{n,l}\), with \(S_{n,-1}=0\). Then the numerator sum in (18) equals
\[
 A_{n,n-1}S_{n,n-1}P_{n,n-1}
 +\sum_{j=0}^{n-2}
 \bigl(A_{n,j}S_{n,j}P_{n,j}
       -A_{n,j+1}S_{n,j}P_{n,j+1}\bigr).
 \tag{19}
\]
Each difference is bounded by \(O(1/n)\max_j\|S_{n,j}\|\) by adding and subtracting \(A_{n,j+1}S_{n,j}P_{n,j}\). The first term is \(O(\max\|S\|)\). Summing gives \(O(\max\|S\|)\), which is \(o(n)\) by (17); division by n in (18) gives convergence to zero. Finally \(Q_{n,n}=(I+\overline B_n/n)^n\to e^{\overline B}\), by boundedness, \(\overline B_n\to\overline B\) and the ordinary matrix exponential limit. For instance compare to \(e^{\overline B_n}\) by the uniform \(O(1/n^2)\) one-step error between \(I+\overline B_n/n\) and \(e^{\overline B_n/n}\) and a telescoping product. This proves (16).

## 5. The limit factorization and the exact residue conclusion

Recall \(x_n=e^{i\theta'_n}\in H\) and all n in the chosen sequence share residue r modulo \(P_d\). Therefore \(x_n^n\in H^n=H^r\). By compactness extract a subsequence
\[
                             x_n^n\to x_*\in H^r .
                             \tag{20}
\]
Since \(K'_n\) is conjugation by the diagonal unitary with phases \(x_n\), its n-th power converges to \(\mathcal U_*:=\operatorname{Ad}_{\operatorname{diag}(x_*)}\). Combining (15), (16), and \(R_n^n=\Phi_n\to\Phi_*\) gives
\[
                 \Phi_*=\mathcal U_* e^{\overline B}.
                 \tag{21}
\]
As checked following (14), the good generator \(\overline B\) commutes with every unitary conjugation from H, hence with \(\mathcal U_*\). Undoing the limiting unitary basis change \(W\) yields the commuting unitary-times-GKSL factorization of the original \(\Phi\). No logarithm branch or eigenbasis of \(\Phi\) was selected and no uniformity of the \(R_n\) eigenvectors was needed; the only eigenbases diagonalized were physical unitaries, whose basis changes have compactness.

For any positive integer m in the same residue r, \(H^m=H^r\) by the component exponent bound in §3. Choose \(x\in H\) with \(x^m=x_*\). The channel
\[
                   \operatorname{Ad}_{\operatorname{diag}(x)}
                               e^{\overline B/m}
                   \tag{22}
\]
is CPTP, its factors commute, and its m-th power equals (21). Undo the fixed limiting conjugation \(W\) to get a CPTP m-th root of \(\Phi\). This produces a root for **every positive m** in the residue class, without any largeness restriction. Thus the arbitrarily large roots hypothesis for this residue proves that the entire residue class consists of root orders. There are only \(P_d\) classes. Each class that has finitely many positive root orders contributes only finitely many exceptions. Taking \(C\) to be the infinite classes proves (3).

We record why the periodic core depends only on the greatest common divisor with \(P_d\), and is divisor-closed; this is slightly stronger than just eventual periodicity. For any two positive integers m and n with the same greatest common divisor with \(P_d\), one has \(H^m=H^n\) for every group H occurring in (12), because its finite component exponent divides \(P_d\) and its connected torus power map is surjective. Thus every positive integer with the same gcd as an included infinite class receives the construction (22); in particular all classes of that gcd are infinite. If m divides some included n, then \(H^n\subseteq H^m\) and (22) gives roots for m and indeed every integer with the same gcd as m. Therefore the core is divisor-closed. Once a single class is infinite, every n coprime to \(P_d\) has \(H^n=H\), so \(x_*\in H^n\), giving a root and putting the entire coprime set in the core.

This proves the forward direction of Theorem 2 as well: an unbounded set of orders has at least one infinite residue class, and (21) is the stated commuting factorization. Conversely suppose \(\Phi=\mathcal U e^L\) with \(\mathcal U=\operatorname{Ad}_U\) and GKSL L commuting with this conjugation. Let G be the compact closure of the integer powers of U in the physical unitary group. Diagonalizing U shows G is a compact closed subgroup of a finite torus, hence its connected component is a torus and its component group is finite (the standard compact Lie subgroup fact, or the character-lattice description of closed subgroups of a torus). Every \(\operatorname{Ad}_g\) with \(g\in G\) commutes with L by continuity. For any positive n coprime to the exponent of that finite component group, the n-th power map on G is surjective, by its torus-times-finite-group structure or by choosing the component first and then a connected-torus root. Choose \(g\in G\) with \(g^n=U\). The CPTP commuting product \(\operatorname{Ad}_g e^{L/n}\) is then a genuine n-th root of \(\Phi\). Such n are unbounded, proving equivalence. No effectivity claim is made for finding the factorization from an arbitrary input, and the universal coprime bound in Theorem 1 comes from the finite-row construction rather than from bounding the component order of the cyclic closure of an arbitrary U.

In particular if all positive n are root orders, apply the necessity proof in residue zero modulo \(P_d\). Then \(x_*\) from (20) belongs to \(H^{P_d}=H^\circ\). The connected subgroup is a torus, so \(x_*\) is the exponential of a Lie algebra element of \(H\), a real physical phase vector. The associated Hamiltonian generator commutes with \(\overline B\) since all conjugations from H do. Absorb that generator into \(\overline B\) in (21), using the convex cone of GKSL generators and their commutation, to obtain \(\Phi=e^{L'}\) with L' GKSL. This is precisely the invertible part of Denisov's all-order theorem and is **credited as a recovered prior conclusion**, not claimed as the new theorem. The new statements are (3) and the arbitrary unbounded-order factorization.

## 6. Sharp distinction from ordinary Markovianity

An example with infinitely many but not all root orders is the qubit Pauli channel whose eigenvalues in the Pauli basis are
\[
                            (1,1/2,-1/4,-1/8).
\]
The positive multipliers \(1/2,1/4,1/8\) are achieved by a Pauli Lindblad generator with nonnegative rates \((\log 2,(\log 2)/2,0)\), since rates \(\gamma_i\) yield log multipliers \(-2(\gamma_j+\gamma_k)\). Compose its time-one map with conjugation by \(\sigma_1\), which commutes in the Pauli basis and changes the last two signs. This gives a CPTP invertible channel and a commuting factorization of the form in Theorem 2. Every odd positive n has a root, namely conjugation by \(\sigma_1\) times the semigroup n-th root. There are no even-order roots, because R commutes with \(R^n=\Phi\) and each distinct negative real eigenvalue has a one-dimensional real eigenspace in Hermitian coordinates; its scalar restriction would have even power negative, impossible. Thus the exact root-order set is the odd integers, although no ordinary GKSL logarithm exists. This confirms why the all-order Denisov conclusion cannot replace the unbounded-order factorization. The example is a check of the structure, not a claim of a new qubit classification.

The root-order theorem gives a universal qualitative obstruction to irregular infinite root-order patterns. It does not assert a polynomial bound on the universal period, and it does not prove effective discovery of the asymptotic regime in the general derogatory case. The determinant gap controls the small rotating-frame step, but extraction of the slow/fast resonance pattern and the limit unitary can be non-effective for arbitrary input. The separate earlier nonderogatory theorem [S27N] computes finite candidates from the fixed primary phase group and obtains the exact conditional and partially unconditional algorithms there.

## References

[Den88] L. V. Denisov, *Infinitely Divisible Markov Mappings in Quantum Theory of Probability*, Theory of Probability and its Applications 33(2) (1988), 392–395, DOI 10.1137/1133064, original MathNet record https://www.mathnet.ru/eng/tvp3613 . The prior theorem is directly quoted in [WC08, §V]: all positive integer root orders imply a projector-times-Lindblad form (invertible means the projector is identity).

[WC08] M. M. Wolf and J. I. Cirac, *Dividing Quantum Channels*, Communications in Mathematical Physics 279 (2008), 147–168, DOI 10.1007/s00220-008-0411-y, actual arXiv preprint https://arxiv.org/pdf/math-ph/0611057 . Theorem 7 (17)–(18) determinant–purity and square-root near-unitarity; §V defines infinite divisibility using all n and separately treats infinitesimal unequal factorization. These are direct antecedents.

[BC16] J. Bausch and T. S. Cubitt, *The complexity of divisibility*, Linear Algebra and its Applications 504 (2016), 64–107, https://pmc.ncbi.nlm.nih.gov/articles/PMC5465997/ . Prior fixed-order decision and complexity.

[DZ23] D. Davalos and M. Ziman, *Quantum Dynamics is Not Strictly Bidivisible*, Physical Review Letters 130 (2023), 080801, DOI 10.1103/PhysRevLett.130.080801. Actual PDF https://quantum.physics.sk/rcqi/research/publications/2023/rcqi2023davalos_PhysRevLett.130.080801.pdf . Strict divisibility into nonunitary and not necessarily equal factors, a different question.

[GKS76] V. Gorini, A. Kossakowski and E. C. G. Sudarshan, *Completely positive dynamical semigroups of N-level systems*, Journal of Mathematical Physics 17 (1976), 821–825.

[L76] G. Lindblad, *On the generators of quantum dynamical semigroups*, Communications in Mathematical Physics 48 (1976), 119–130.

[CEW12] T. S. Cubitt, J. Eisert and M. M. Wolf, *The Complexity of Relating Quantum Channels to Master Equations*, Communications in Mathematical Physics 310 (2012), 383–418, arXiv:0908.2128, https://arxiv.org/pdf/0908.2128 . Standard conditional-complete-positivity formulation and precise finite-order logarithm decision background.

[S27N] Blake Stone, *Exact eventual periodicity of quantum-channel root orders: a finite phase-character model for every nonderogatory channel*, January 1, 2027. Independent primary-phase method, sharper period and exact conditional/unconditional computation in that domain; linear Choi rigidity of §2 reproduced from its Lemma 4.1. Immutable primary https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Mathematical-Physics/WolfCirac-BauschCubitt-QuantumChannelRoots-NonderogatoryExactEventuallyPeriodicOrders-PhaseCharacterLattice-20270101/paper.md .

Direct current primary, broad own and fresh raw WRS (14,045 entries) and AIRR (5,183 entries) searches found no exact arbitrary invertible order-set or commuting-unitary unbounded-order theorem; exact prior all-order and finite-order results are credited. Independent cold audit requested before release. The precise prior all-order/infinite-factorization scopes above have been checked directly. The qualitative arbitrary invertible theorem is separate from the effective nonderogatory result and depends on the rotating-frame averaging and residue-specific limit factorization, not on a diagonalizability assumption.