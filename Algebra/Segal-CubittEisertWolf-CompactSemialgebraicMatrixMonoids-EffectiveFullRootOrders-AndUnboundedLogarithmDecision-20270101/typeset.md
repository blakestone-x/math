# Effective exact root orders and unrestricted logarithm decision for compact semialgebraic matrix semigroups

Blake Stone — 1 January 2027

## Abstract

Conditional on the logarithmic algebraic-independence consequence of Schanuel's conjecture, we compute the complete root-order set of any algebraic matrix in any compact algebraic-data semialgebraic matrix semigroup, including singular and arbitrarily derogatory inputs. In particular exact homogeneous Lindblad embeddability becomes decidable for every finite algebraic quantum channel, without an a priori generator-norm bound. The period and negative residue cutoff certificates are unconditional. Effective finite-resolution rotating-frame approximation and compact separation provide finite cutoffs for nonpersistent residues; a separate bounded-logarithm QE search recognizes persistent residues. The resolution-dependent logarithm bounds need not be uniformly bounded.

## 1. Scope and main result

Let \(\mathbb A=\mathbb R\cap\overline{\mathbb Q}\), with its usual effective real-algebraic representation. An algebraic complex matrix means its real and imaginary entries lie in \(\mathbb A\). The input consists of a first-order semialgebraic description over \(\mathbb A\) of a nonempty compact multiplicatively closed set \(S\subseteq M_d(\mathbb F)\), where \(\mathbb F=\mathbb R\) or \(\mathbb C\), and an algebraic target \(A\in S\). We may adjoin \(I\), since this does not alter any root of a target already in S unless \(A=I\), in which case \(I\) is already present.  A genuine compact-semigroup promise suffices, but it could also be checked by real quantifier elimination (closedness, boundedness, nonemptiness, and multiplication closure).

Define
\[
 {\cal R}_S(A)=\{n\in\mathbb Z_{\ge1}:\exists R\in S,\ R^n=A\},
 \qquad {\cal L}(S)=\{L:e^{tL}\in S\text{ for every }t\ge0\}.
 \tag{1}
\]


Our explicit arithmetic assumption is the following standard consequence of Schanuel:

**(LS)** If finitely many complex logarithms of nonzero algebraic numbers are linearly independent over \(\mathbb Q\), then they are algebraically independent over \(\overline{\mathbb Q}\).

We count \(2\pi i\) as a logarithm of 1. We need no decision procedure for a general ordered exponential-trigonometric field; only this finite-log consequence. The real and imaginary parts of the logarithms, and \(\pi\), have their standard computable numerical approximations.

**Theorem 1.** There is an effective procedure that, on the above input and assuming (LS), returns an integer \(p\ge1\), a set \(J\subseteq\mathbb Z/p\mathbb Z\), and a finite set \(F\subseteq\mathbb Z_{\ge1}\) such that
\[
 {\cal R}_S(A)=F\ \cup\ \{n\ge1:n\bmod p\in J\},
 \qquad F\bmod p\ \cap J=\varnothing.
 \tag{2}
\]
In particular the infinite root-order question, all-order divisibility and each residue's exact spectrum are decidable. For invertible A, the period p can be computed unconditionally from S alone. For singular A, one first makes an unconditional exact reduction to a smaller semialgebraic compact corner or certifies an effective finite cutoff, as detailed in §7.

**Theorem 2.** For invertible A the question \(A=e^L\) for some \(L\in{\cal L}(S)\) is decidable under (LS), with no a priori bound on \(\|L\|\). Moreover, failure of this property, and more generally failure of a residue to contain arbitrarily large root orders, is semidecidable unconditionally with an explicit finite root-order cutoff on that residue. This semidecision is independent of the logarithm equality problem.

**Corollary 3.** For algebraic finite stochastic matrices and quantum channels, exact Markov/Lindblad embeddability and complete root-order spectra are decidable under (LS), without a generator bound or simple-spectrum restriction. Singular targets cannot be exponentials on the full space. The compact-semigroup theorem [S27A] is qualitative; classical all-order/p-power embedding [Y76], fixed-order complexity [BC16,CEW12], and our earlier restricted arithmetic [S27E] are credited. No polynomial-time claim.

## 2. Unconditional effective geometry of the compact semigroup

We give all effective searches explicitly. “QE” means a terminating exact real-closed-field quantifier-elimination procedure, with algebraic coefficients unless otherwise specified.

### 2.1 Unit normalization and the generator cone

After adjoining I, the unit group is
\[
 K=\{V\in S:|\det V|=1\}.
 \tag{3}
\]
Indeed boundedness of powers in S implies every eigenvalue has modulus at most 1, with each unit-circle eigenvalue semisimple. Equality in determinant modulus therefore implies all eigenvalues have modulus 1, and simultaneous recurrence of their phases gives a sequence of positive powers converging to I; the inverse is then the limit of the preceding powers and lies in S. Conversely any unit has determinant modulus 1 by applying the same upper bound to it and its inverse. Thus K is a compact matrix group, semialgebraic by (3).

Averaging the Euclidean positive definite form over K gives an invariant positive definite real symmetric (or complex Hermitian) form H. The existence of H can be expressed by \(H=H^*>0\) and \(\forall V\in K,\ V^*HV=H\); QE gives a sample with algebraic entries, since the system is over \(\mathbb A\). An algebraic change of basis by its positive square root converts K into a subgroup of the orthogonal or unitary group. Replace S and A by their conjugates under that basis for the rest of the computation; recover the original matrix coordinates if desired. Algebraic semialgebraicity and compactness are preserved. Use the Frobenius norm \(\|X\|_F\), written \(\|X\|\) below. It is invariant under unitary left and right multiplication and satisfies \(\|XY\|\le\|X\|\|Y\|\). For products of near-identity factors we also use the operator norm, bounded above by the Frobenius norm.

The generator cone has the exact semialgebraic description
\[
 L\in{\cal L}(S)\ \Longleftrightarrow\
 \forall\epsilon>0\ \forall\delta>0\ \exists t\ (0<t<\delta)\
 \exists X\in S:\ \|X-I-tL\|<\epsilon t.
 \tag{4}
\]
In one direction take \(X=e^{tL}\). In the other choose \(t_j\to0\) and \(X_j=I+t_j(L+o(1))\) in S. Then \(X_j^{\lfloor u/t_j\rfloor}\to e^{uL}\) for every fixed \(u\ge0\) by the ordinary matrix Euler limit, and compact closedness puts the limit in S. Norm conditions are polynomial after squaring. Consequently the whole cone, not merely a subset of known generators, is effectively semialgebraic. It is closed, closed under positive scaling and addition by the Lie–Trotter product formula, and invariant under K-conjugation. In particular the real-linear Lie algebra of K is contained in the cone in both signs. These facts require multiplication closure but not convexity of S.

### 2.2 Effective linear determinant-distance estimate

There exists a finite \(C>0\) depending only on S such that
\[
 \operatorname{dist}(X,K)\le C(1-|\det X|),\qquad X\in S.
 \tag{5}
\]
Here is a short proof, included since its linear rather than qualitative form is essential. If no such C exists, choose \(X_j\) with positive distances \(\epsilon_j\) and \((1-|\det X_j|)/\epsilon_j\to0\). Compactness and (3) force \(\epsilon_j\to0\). Let \(V_j\in K\) be a nearest group point, and put \(Q_j=V_j^{-1}X_j=I+\epsilon_j B_j\). Then \(Q_j\in S\), \(\|B_j\|=1\), and \(\operatorname{dist}(Q_j,K)=\epsilon_j\), by unitary invariance. Along a subsequence \(B_j\to B\). Expanding determinant at I gives \(\operatorname{Re}\operatorname{tr} B=0\). As in (4), \(e^{uB}\in S\) for \(u\ge0\). Its determinant modulus is 1, so \(e^{uB}\in K\) by (3). But \(\|Q_j-e^{\epsilon_j B}\|=o(\epsilon_j)\), contradicting exact distance. This proves (5).

In real coordinates (5) is a first-order statement with the determinant modulus expressed by a nonnegative square root, norm/distance comparisons by quantified points of K, and algebraic coefficients. Search integers C=1,2,... and use QE to test it. The proof of existence guarantees termination. In particular, for a fixed invertible A and any \(R^n=A\), take a rational \(a>-\log|\det A|\) with \(a>0\); then
\[
 1-|\det R|=1-|\det A|^{1/n}\le a/n.
\]
A nearest \(V\in K\) satisfies
\[
 \|R-V\|\le D/n,\qquad D=Ca .
 \tag{6}
\]
The rational constant D is effectively obtained by elementary approximation of the positive algebraic determinant modulus.

### 2.3 Effective compact Cartan covering, no recognition problem

We need a finite list of diagonal torus subgroups whose K-conjugates cover K. Instead of computing a canonical Cartan classification, we use a terminating exact search for any such list.

A closed subgroup of the standard diagonal unitary torus \((S^1)^d\) is given by finitely many integer character relations
\[
 T_M=\{ \operatorname{diag}(z_1,\ldots,z_d): |z_i|=1,\ 
       z_1^{M_{u1}}\cdots z_d^{M_{ud}}=1\ \text{for each row }u\},
 \tag{7}
\]
where \(M\) is an integer matrix, possibly with no rows. Negative exponents are conjugates on the unit circle, so (7) is an explicit semialgebraic group. Conversely every closed subgroup of the standard torus has this form, by its annihilating character lattice (equivalently the elementary structure theorem for closed subgroups of a torus). The identity component is the image under coordinatewise \(e^{i\theta}\) of \(\ker_{\mathbb R}M\). Smith normal form describes the finite quotient by that component.

Enumerate all finite lists \(M_1,\ldots,M_v\) of such integer matrices. For each list test by QE whether there exist unitary matrices \(W_1,\ldots,W_v\) with
\[
 \begin{split}
 W_j T_{M_j} W_j^*&\subseteq K \quad(1\le j\le v),\\
 \forall V\in K\ \exists j\ \exists Q\in K\ \exists Z\in T_{M_j}:\
 V&=QW_jZW_j^*Q^{-1}.
 \end{split}
 \tag{8}
\]
The finite disjunction in j is a first-order formula over \(\mathbb A\). Even for real S, the matrices W_j may be complex; the inclusion explicitly requires their entire subgroup image to lie in the real K. The requirement \(Q\in K\) retains real conjugation in that case. Thus no reality issue arises from using complex diagonal coordinates.

This search terminates. The matrix closed subgroup theorem makes K a compact Lie group. Segal [Seg68, Proposition 1.2] puts every element in a compact Cartan subgroup, i.e. a topologically cyclic compact abelian Lie subgroup of finite index in its normalizer (in his terminology). Proposition 1.5 provides finitely many conjugacy classes of such subgroups in a compact possibly disconnected Lie group. Every one is simultaneously unitarily diagonalizable in the given matrix representation, and its diagonal image is a closed torus subgroup of the form (7). Thus (8) has a finite-list witness. A successful QE test gives algebraic W_j by semialgebraic sampling; any covering list (8) suffices.

For each j and each subset E of the set of pairs \(\{(a,b):1\le a<b\le d\}\), let \(M_{j,E}\) append to \(M_j\) the rows \(e_a-e_b\) for \((a,b)\in E\). Here \(e_a\) denotes a standard integer row vector. Write \(H_{j,E}=T_{M_{j,E}}\). Compute by Smith normal form the exponent \(p_{j,E}\) of the finite abelian group \(H_{j,E}/H_{j,E}^0\), with exponent 1 for a trivial group. Set
\[
 p=\operatorname{lcm}_{j,E} p_{j,E}.
 \tag{9}
\]
This computable positive integer depends on S only. We retain the actual integer matrices, not only their component counts. They will also provide computable linear phase corrections. It is not asserted that this p is the least period.

We record two further finite constants for this list. First, there is a rational \(C_0\ge1\) bounding the operator norms of the Euclidean least-norm right inverses of all \(M_{j,E}\) on their images, enlarged if necessary to handle all Frobenius/coordinate norm conversions. These are pseudoinverses of fixed integer matrices and are computable exactly or by rational enclosure. Second, for each \(H_{j,E}^0\) there is a computable rational \(C_1\) such that every element of that connected torus has a logarithm of norm at most \(C_1\) in its Lie algebra. Indeed a rational nullspace basis of \(M_{j,E}\) can be scaled to integer vectors \(b_1,\ldots,b_k\) spanning its real kernel. The map
\((\theta_1,\ldots,\theta_k)\mapsto\operatorname{diag}\exp(i\sum_\ell b_\ell\theta_\ell)\)
is onto \(H_{j,E}^0\), and every \(\theta_\ell\) may be reduced into \([-\pi,\pi]\) since the vectors are integral. Bound the Frobenius norm of its diagonal logarithm using \(\pi<4\) and the finite sum of lengths. If this diagonal subgroup is conjugated back into real K, the Lie logarithm is automatically real: the entire path in the subgroup is real and its derivative at zero is real. Enlarge \(C_1\) over the finite list.

For every \(Z\in H=H_{j,E}\), there is a \(U\in H\) with \(U^p=I\) and \(Z=U Z_0\), \(Z_0\in H^0\). This follows from the finite-component splitting of a compact abelian subgroup of a torus, or directly in Smith coordinates: the component factors consist of roots of unity of orders dividing \(p_{j,E}\), and the connected factors are free circles. In particular for \(n\bmod p=r\),
\[
 Z^n=U^r e^Y,\qquad Y\in\operatorname{Lie}(H^0),\quad \|Y\|\le C_1.
 \tag{10}
\]
All of these constants and the torus description are unconditional.

## 3. Uniform finite-resolution approximation of large roots

For a residue \(r\in\{0,\ldots,p-1\}\) and a positive rational bound B define the compact witness set
\[
 {\cal W}_{r,B}=
 \{U^r e^L: U\in K,\ U^p=I,\ L\in{\cal L}(S),\
                [U,L]=0,\ \|L\|\le B\}.
 \tag{11}
\]
The parameter set is compact and semialgebraic by (4); the image is compact by continuity. Every witness has an nth root \(U e^{L/n}\in S\) for every positive \(n\equiv r\bmod p\), whether or not the witness is the original target A. In particular define
\[
 {\cal C}_r=\bigcap_{\substack{n\ge1\\n\equiv r\bmod p}}\{R^n:R\in S\};
 \tag{12}
\]
this is compact and \({\cal W}_{r,B}\subseteq{\cal C}_r\).

**Lemma 4 (effective finite-resolution approximation).** For each rational \(\epsilon>0\), an unconditional algorithm computes rational B and integer \(N\) such that for every \(n\ge N\) with \(R^n=A\) for some \(R\in S\),
\[
       \operatorname{dist}(A,{\cal W}_{n\bmod p,B})<\epsilon.
 \tag{13}
\]
The constants are allowed to depend on S, A and \(\epsilon\). There is no assertion that B remains bounded as \(\epsilon\downarrow0\).

### 3.1 Vacant gap in the scaled phase differences

Fix a root R and n, and choose V as in (6). Conjugate by \(QW_j\) using (8) so the unit V is diagonal with phases \(z_a=e^{i\theta_a}\), \(\theta_a\in[-\pi,\pi]\), \(Z\in T_{M_j}\). These coordinates are used only in the proof; no algorithm has to compute an actual unknown root. The conjugations are unitary, so norms remain unchanged. The transformed S may depend on the chosen Q, but its generator cone is the conjugate of (4). In §3.3 we formulate all effective tangent estimates in the original S, so there is no issue of uniformity over Q.

Put \(m=d(d-1)/2\). Choose positive rational numbers
\[
 1=M_0<M_1<\cdots<M_{m+1},
 \tag{14}
\]
recursively large as specified below, depending on an error budget but not on n or R. For each pair define
\[
 x_{ab}=n\,\operatorname{dist}(\theta_a-\theta_b,2\pi\mathbb Z).
\]
There are only m numbers. Among the \(m+1\) disjoint open intervals \((M_j,M_{j+1})\) some interval is empty of all x-values. Select its index j_0, let E be the pairs with \(x_{ab}\le M_{j_0}\), call them slow, and the others fast. Every fast pair has \(x_{ab}\ge M_{j_0+1}\), including boundary cases. Denote the two thresholds by M and M'.

Write \(D_*=M_{j,E}\), using j for the original covering-list index and j_0 for the gap index. The rows from \(M_j\) satisfy their integer winding equations \(M_j\theta=2\pi w\) exactly. For each appended difference row choose the nearest integer winding, so its discrepancy is at most M/n. Thus the stacked equations \(D_*\theta=2\pi b\) have residual vector of Euclidean norm at most \(\sqrt m M/n\), for some integer vector b. We claim that for all sufficiently large n, depending only on the finite list and M, this system is consistent over \(\mathbb R\).

To see it, let P be the orthogonal projection in the equation-coordinate space onto the complement of \(\operatorname{im}D_*\). It is a rational matrix. If \(Pb\ne0\), a common integer denominator \(q_P\) of P gives \(\|2\pi Pb\|\ge 2\pi/q_P>1/q_P\). On the other hand \(2\pi Pb=P(2\pi b-D_*\theta)\), of norm at most \(\sqrt m M/n\). An explicit threshold \(n>q_P dM\) rules out the nonzero case. Use the maximum of the finitely many such denominators. No bound on the windings b themselves is necessary.

Correct \(\theta\) by the least-norm solution of the residual to obtain a real vector \(\theta'\) with all these equations exact and
\[
       \|\theta'-\theta\|_2\le C_2 M/n .
 \tag{15}
\]
Here \(C_2\ge1\) is a computable rational multiple of \(C_0d\), uniform over the finite list. Let \(Z'=\operatorname{diag}(e^{i\theta'_a})\in H_{j,E}\) and revert to original coordinates \(V'=QW_jZ'W_j^*Q^{-1}\in K\). Frobenius distance between the diagonal units is at most the Euclidean angle distance, so (6),(15) yield
\[
 \|R-V'\|\le (D+C_2M)/n .
 \tag{16}
\]
For every fast pair the circular angle distance of \(\theta'_a-\theta'_b\) to \(2\pi\mathbb Z\) is at least \((M'-2C_2 M)/n\), by the triangle inequality for circle distance. Choose \(M'\ge4C_2 M\). Thus no fast pair is made equal, whereas all slow pairs are exactly equal. Moreover
\[
  |1-z'_a\overline{z'_b}|\ge M'/(4n)
       \quad\text{for every fast pair}.
 \tag{17}
\]
Indeed for an angle difference with circular distance \(\varphi\in[0,\pi]\) the chord is \(2\sin(\varphi/2)\ge 2\varphi/\pi\ge\varphi/2\); combine with the lower bound \(M'/(2n)\). A slow pair is equal exactly, not approximately. The actual equality blocks of \(Z'\) therefore equal the classes prescribed by E (and E is automatically transitive after correction). Every matrix supported in those equality blocks commutes with every element of \(H_{j,E}\), because the corresponding character equality is one of its defining relations.

### 3.2 A quantitative oscillatory product estimate

In the original coordinates set
\[
      B_n=n((V')^{-1}R-I),\qquad \|B_n\|\le b_M:=D+C_2M.
 \tag{18}
\]
The matrix \(I+B_n/n\) belongs to S, because \((V')^{-1}\in K\). We do not infer that \(B_n\) is a generator. The norm bound follows by left unitary invariance from (16).

For a diagonal unit Z', the conjugation \(\operatorname{Ad}(Z')\) on matrices multiplies each entry by a unimodular character ratio. Let \(\mathbb P\) be the Frobenius-orthogonal projection onto its fixed block subspace, i.e. erase all entries in fast pairs along with their transposes. It is equivalently the Cesàro-limit average of powers of \(\operatorname{Ad}(Z')\). In original coordinates apply the conjugate projection \(\mathbb P_{V'}\). Its norm is at most one; it preserves the real matrix space when V' is real. Put \(\bar B_n=\mathbb P_{V'} B_n\).

Here is an explicit estimate sufficient for our use. For \(n\ge2\), \(\|B_n\|\le b_M\), and (17),
\[
  \|R^n-(V')^n e^{\bar B_n}\|
     \le \frac{C_d b_M(1+b_M)e^{4b_M}}{M'}
             +\frac{C_d(1+b_M)^2 e^{4b_M}}{n}.
 \tag{19}
\]
We may take \(C_d=100d^2\); loose constants are intentional. To prove it, factor
\(R^n=(V')^n P_n\) with \(P_n\) the ordered product of the factors \(I+D_k/n\), \(k=0,\ldots,n-1\), where \(D_k\) is \(\operatorname{Ad}(V')^{-k}B_n\); reversing the product convention or replacing k by \(n-1-k\) gives the same estimate. This identity follows by moving each successive \(V'\) to the left. In any convention \(\|D_k\|\le b_M\), and all products of at most n factors have operator norm at most \((1+b_M/n)^n\le e^{b_M}\).

In the diagonal coordinates the partial sums of \(D_k-\bar B_n\) have each fast entry bounded by \(2|(B_n)_{ab}|/|1-z'_a\bar z'_b|\), by the finite geometric sum. All slow entries vanish. Hence their Frobenius norms, for every initial partial sum, are at most \(8nb_M/M'\) (or the weaker \(8dnb_M/M'\)), by (17). The same bound holds in the reversed ordering, or for arbitrary consecutive partial sums. Put \(G=I+\bar B_n/n\). Telescoping the product difference \(P_n-G^n\) writes it as a sum of terms
\[
       n^{-1} X_k(D_k-\bar B_n)Y_k ,
\]
where the left/right matrices are partial products of the \(I+D_\ell/n\) and G in the appropriate order. Their operator norms are at most \(e^{b_M}\), and each adjacent difference has operator norm at most \(b_Me^{b_M}/n\) (because one factor is added or removed, without using an inverse). Abel summation with \(S_k=\sum_{\ell\le k}(D_\ell-\bar B_n)\) replaces the sum above by the final boundary term \(X_{n-1} S_{n-1}Y_{n-1}/n\) and a sum of terms proportional to \((X_k-X_{k+1})S_kY_k/n\) and \(X_{k+1} S_k (Y_k-Y_{k+1})/n\). Bounding the Frobenius norm of each term by the product of outside operator norms and the inside Frobenius norm gives
\[
 \|P_n-G^n\|\le(8db_M/M') e^{2b_M}(1+2b_M).
\]
Finally \(\|G^n-e^{\bar B_n}\|\le (b_M^2/2n)e^{2b_M}\), by telescoping the elementary exponential one-step error
\(\|e^{\bar B_n/n}-G\|\le (b_M/n)^2 e^{b_M/n}/2\).
These bounds imply (19) with the displayed enlarged constant. They are valid in both real and complex matrix spaces. No assumption that the factors commute or that S is convex was used.

### 3.3 Effective approximation by actual tangent generators

Fix a rational bound b and rational tolerance \(\eta>0\). There is a computable rational \(t_0>0\) such that
\[
 \|D\|\le b,\quad 0<t<t_0,\quad I+tD\in S
 \quad\Longrightarrow\quad
 \exists L\in{\cal L}(S):\ \|D-L\|<\eta .
 \tag{20}
\]
This is a uniform compactness fact and an effective QE search. If it failed, a sequence \(t_j\to0\) and bounded D_j with no such close L would have a limiting \(D\); by (4), \(D\in{\cal L}(S)\), contradiction to distance \(\ge\eta\). Thus some positive threshold exists. Use QE with (4) to test the displayed first-order implication for \(t_0=1,1/2,1/3,\ldots\) until success. This is in original coordinates, independent of all Cartan conjugations. The proof does not require a power-law Łojasiewicz rate.

For n so large that \(1/n<t_0\), apply (20) to (18), obtaining \(L_n\in{\cal L}(S)\) with \(\|L_n-B_n\|<\eta\). Its Cesàro conjugation average
\[
       \bar L_n=\mathbb P_{V'}L_n
       =\lim_{q\to\infty}q^{-1}\sum_{k=0}^{q-1}
                     (V')^{-k}L_n(V')^k
 \tag{21}
\]
lies in the closed convex generator cone by its invariance and Trotter property established in §2.1. It commutes with the full conjugate group \(QW_jH_{j,E}W_j^*Q^{-1}\), by the exact slow/fast block statement. It has norm at most \(b_M+\eta\), and \(\|\bar L_n-\bar B_n\|<\eta\). The standard matrix exponential difference estimate from the integral
\(e^X-e^Y=\int_0^1 e^{(1-s)X}(X-Y)e^{sY}\,ds\)
(which follows by differentiating \(e^{(1-s)X}e^{sY}\), with no commutation assumption) gives
\[
 \|e^{\bar L_n}-e^{\bar B_n}\|
      \le \eta e^{b_M+\eta}.
 \tag{22}
\]
The operator norm bounds on exponentials justify using Frobenius norm as shown. Multiplication by the unit \((V')^n\) preserves it.

By (10) write \((V')^n=U^r e^Y\), where \(U\) is a unit of order dividing p in the same conjugate H and \(Y\in\operatorname{Lie}(H^0)\) in original coordinates, with \(\|Y\|\le C_1\). Both commute with \(\bar L_n\). The matrix \(Z=\bar L_n+Y\) belongs to \({\cal L}(S)\) because Y is a unit-group generator and the cone is closed under addition. Consequently
\[
    (V')^n e^{\bar L_n}=U^r e^Z\in
           {\cal W}_{r,b_M+\eta+C_1}.
 \tag{23}
\]
This is a genuine exact unit-twisted exponential witness, not a formal approximation outside S.

### 3.4 Choosing computable constants

For given \(\epsilon>0\), choose each successive \(M'\) in (14) as an integer larger than \(4C_2 M\) and so large that the first term on the right of (19) is \(<\epsilon/3\). The finite expression in b_M may be enclosed by rational numbers using the elementary computability of the exponential. This recursion is finite with exactly \(m+1\) gaps. Take rational \(b_{\max}\) exceeding all \(b_M\) for the lower thresholds M of those gaps. Choose rational \(0<\eta\le1\) with \(\eta e^{b_{\max}+1}<\epsilon/3\) (use an upper rational bound on the exponential). Run the single QE search (20) for \(b=b_{\max}\) and this \(\eta\). Choose integer \(N\ge2\) so large that all consistency thresholds after (15), the bound \(1/n<t_0\), and the second term of (19) \(<\epsilon/3\) hold for all n≥N and every possible gap index. Finally put \(B=b_{\max}+1+C_1\). Equations (19),(22),(23) establish (13) for every root of order n≥N. This completes Lemma 4.

## 4. Exact characterization of the infinite residue classes

We need precise existence of a finite-bound exact witness for every residue containing arbitrarily large roots. Lemma 4 alone gives approximate witnesses whose bounds could tend to infinity, so an additional argument is needed. It is the compact-subsequence refinement of the phase averaging above; we provide it rather than assuming that the approximate bounds converge.

**Lemma 5.** For each fixed invertible A and residue r,
\[
 \begin{split}
  &\exists n_j\to\infty,\ n_j\equiv r\bmod p,\ 
       R_j\in S,\ R_j^{\,n_j}=A\\
  &\quad\Longleftrightarrow\quad
       A=U^r e^L\ \text{for some }U\in K,\ U^p=I,\ 
                L\in{\cal L}(S),\ [U,L]=0\\
  &\quad\Longleftrightarrow\quad A\in{\cal C}_r .
 \end{split}
 \tag{24}
\]
The forward implication is precisely the qualitative mechanism from [S27A], here with the effective covering p from (9).

For a brief reconstruction choose near units from (6) along the given root sequence, pass to a fixed covering subgroup in (8) and a convergent subsequence of \(Q\in K\). For every finite pair of diagonal entries, pass to a further subsequence on which the n-scaled circular gap is either bounded or tends to infinity. The set E of bounded pairs is then fixed, with a finite bound M independent of the subsequence index. For each n solve the simultaneous phase correction (15), using that fixed M and n large; consistency follows by the rational-image argument as before. The corrected units \(V'_n\) have exactly the slow equality blocks after deleting finitely many n, because every fast scaled gap still tends to infinity. The differences \(B_n\) in (18) have bounded norm. Pass to a convergent subsequence in original coordinates, or in the fixed diagonal coordinates and then back through \(Q_n\to Q_\infty\). By (4) the original-coordinate limit is an actual generator. The exact block projection in the diagonal coordinates is now fixed, so \(\mathbb P_{V'_n}B_n\) has a limit \(\bar B\) in original coordinates. To see that \(\bar B\in{\cal L}(S)\), either apply (20) with tolerances tending to zero to get actual generators and their projections, or conjugate the limiting generator to the fixed frame and average it against one sufficiently late diagonal unit whose equality pattern is exactly E, then conjugate back by \(Q_\infty\in K\). Closedness and invariance yield the assertion. The limit \(\bar B\) commutes with \(Q_\infty W_jH_{j,E}W_j^*Q_\infty^{-1}\).

The first term in (19) now tends to zero with the minimum fast scaled gap; its derivation applies without a fixed threshold M' because the geometric bound divided by n tends to zero. The second term tends to zero. Passing to another subsequence, \(Z_n'{}^{\,n}\to V\) in the compact set of unit products \(U_0^r Z_0\) with \(U_0^p=I,\ U_0\in H_{j,E}, Z_0\in H_{j,E}^0\), by (10). Therefore
\[
        A=V_\infty e^{\bar B},\qquad
 V_\infty=Q_\infty W_j V W_j^* Q_\infty^{-1}.
\]
Write \(V=U_0^r e^Y\) with \(Y\in\operatorname{Lie}(H_{j,E}^0)\) by (10)'s connected-torus logarithm. This includes r=0 without interpreting the literal zeroth-power map as a torus. Conjugate the torsion unit and Y back into original coordinates. The commuting sum \(L=\bar B+Y\) lies in the generator cone, giving the middle property of (24). Its norm is finite for this subsequence, not claimed uniform over all A.

As already observed before (12), an exact witness gives roots \(Ue^{L/n}\) at every positive order n in the residue. That proves the remaining implications of (24); the last property trivially implies unbounded roots. 

## 5. Arithmetic decision for bounded witnesses

The only conditional step is deciding, for an integer B≥1, the exact predicate
\[
      A\in {\cal W}_{r,B}.
 \tag{25}
\]
We reduce it to QE over an effectively ordered field of finitely many logarithms of algebraic numbers, under (LS). This section allows arbitrary repeated eigenvalues and arbitrary Jordan blocks.

### 5.1 A finite spectrum for all possible unit-twisted targets

For a candidate \(U\in K\), \(U^p=I\), \([U,L]=0\), and \(A=U^r e^L\), all of U,L,A commute. Thus we may impose \([U,A]=0\) in the witness predicate without changing its solution set. Define \(M=U^{-r} A\) (equivalently \(U^p=I\) gives a polynomial power, or impose \(U^rM=A\)). It is invertible and has eigenvalues in the finite algebraic list
\[
        \Lambda=\{\lambda\zeta:\lambda\in\sigma(A),\ \zeta^p=1\}.
 \tag{26}
\]
Indeed \(U\) is diagonalizable, as its minimal polynomial divides \(X^p-1\), and commutes with A, so on each U-eigenspace the eigenvalues of \(U^{-r}A\) are the corresponding eigenvalues of A times a pth root of unity. We use the entire list, even if some products never occur. Distinct values can be identified algorithmically over \(\mathbb A(i)\). A polynomial identity
\(\prod_{\mu\in\Lambda}(M-\mu I)^d=0\)
holds for every such M, and can also be imposed explicitly. 

For each \(\mu\in\Lambda\), construct by polynomial Chinese remainder over \(\overline{\mathbb Q}\) a polynomial \(P_\mu(X)\) equal to 1 modulo \((X-\mu)^d\) and 0 modulo all other primary factors. Put \(P_\mu=P_\mu(M)\). These are the primary spectral idempotents (zero if \(\mu\) is absent), polynomial in the unknown M, mutually annihilating and summing to I. Choose a fixed complex logarithm \(\ell_\mu\) of each algebraic \(\mu\), with imaginary part in \((-\pi,\pi]\). Define the reference logarithm
\[
 L_0(M)=\sum_{\mu\in\Lambda}
 \left[\ell_\mu P_\mu+
     \sum_{j=1}^{d-1}\frac{(-1)^{j+1}}{j}
          \big((M-\mu I)P_\mu/\mu\big)^j\right].
 \tag{27}
\]
The nilpotent series is truncated at degree d−1. On the primary block \(\mu I+N\), it is precisely the standard polynomial logarithm of \(I+N/\mu\). Thus \(e^{L_0(M)}=M\), without a diagonalizability assumption.

Every logarithm L of M commutes with M, hence with \(L_0(M)\). Therefore \(D=L-L_0(M)\) satisfies \(e^D=I\). The Jordan form of D shows it is diagonalizable with eigenvalues \(2\pi i k\), \(k\in\mathbb Z\), because \(\exp\) of a nonzero nilpotent Jordan part cannot be identity: the polynomial \(\exp N-I=N(I+N/2+\cdots)\) has invertible second factor. Conversely such a diagonalizable D commuting M yields a logarithm. Since D commutes M it preserves every primary subspace, and splitting each into D-eigenspaces gives mutually annihilating projectors \(Q_{\mu,k}\) summing over k to \(P_\mu\), with \([Q_{\mu,k},M]=0\). The eigenvalues of L on the corresponding subspaces are \(\ell_\mu+2\pi i k\) (the remaining part in (27) is nilpotent), so a norm bound \(\|L\|\le B\) implies
\[
       |\ell_\mu+2\pi i k|\le B,\qquad
       |k|\le (B+\pi)/(2\pi).
 \tag{28}
\]
It is safe to keep all integers \(|k|\le B+2\), including possibilities violating the tighter bound, then test the matrix norm itself. Every real L is handled by imposing reality in real coordinates; a real branch is not required to choose conjugate primary projectors in advance.

Thus all bounded logarithms of M, and only those meeting the original norm bound and real/complex type, are described by the finite polynomial equations
\[
 \begin{gathered}
 Q_{\mu,k}^2=Q_{\mu,k},\quad
 Q_{\mu,k}Q_{\nu,l}=0\quad((\mu,k)\ne(\nu,l)),\\
 [Q_{\mu,k},M]=0,\qquad
 \sum_k Q_{\mu,k}=P_\mu,\\
 L=L_0(M)+2\pi i\sum_{\mu,k} kQ_{\mu,k},\qquad \|L\|\le B .
 \end{gathered}
 \tag{29}
\]
The product-zero conditions are imposed for every ordered distinct pair, both directions. No orthogonality or self-adjointness of the projectors is assumed. Nilpotent Jordan blocks can split across logarithm branches only if the corresponding commuting projectors exist; (29) captures exactly that possibility, including all continuous choices. Conversely any such system yields a genuine logarithm by commuting exponentials. 

Adjoin the original polynomial/semialgebraic requirements \(U\in K,U^p=I,[U,A]=[U,L]=0,MU^r=A,L\in{\cal L}(S)\) and (29). They give precisely (25), with coefficients in the real field generated by real algebraic numbers, the real and imaginary parts of finitely many \(\ell_\mu\), and \(\pi\).

### 5.2 Effective signs under (LS)

We recall the exact finite-log field argument, since an approximate logarithm cannot be used to decide an equality constraint. Given a finite list \(\ell_1,\ldots,\ell_m,2\pi i\) of fixed logarithms of nonzero algebraic numbers, compute the lattice of multiplicative relations among their exponentials using the standard effective multiplicative-relation algorithm for algebraic numbers (e.g. Ge [Ge93]). For any integer relation its linear combination of the chosen logarithms is \(2\pi i k\); the integer k is determined exactly by approximating the imaginary part to error \(<\pi\) and rounding to the unique multiple of \(2\pi\). Including \(2\pi i\) as an additional logarithm captures the winding. Clearing denominators shows these are all rational linear relations of the logarithms themselves. Equivalently one computes a rational basis \(\beta_1,\ldots,\beta_h\) of their linear span and the exact rational coordinate expression for each original logarithm. Every basis element may be chosen from the list, hence has algebraic exponential. Under (LS) the \(\beta_i\) are algebraically independent over \(\overline{\mathbb Q}\).

To handle real/imaginary parts include also conjugate logarithms in the list. Their exponentials are algebraic and their windings are fixed by that chosen branch, exactly as above. Now every real coefficient in (29) is the real value of an explicitly given polynomial or rational function in the independent complex \(\beta_i\) with algebraic complex coefficients; for example \(\operatorname{Re}\ell=(\ell+\bar\ell)/2\) and \(\operatorname{Im}\ell=(\ell-\bar\ell)/(2i)\). Equality of two such expressions is decided by clearing denominators and exact algebraic-coefficient polynomial identity, by (LS). Every nonzero real expression has computable approximations whose certified interval eventually excludes zero, determining its sign. Denominators known nonzero are treated in the same fashion. Exact real-closed-field QE uses only these effective ordered-field operations and signs. Thus (25) is decidable under (LS). 

No decision oracle for variable exponentials is needed.

## 6. Dovetailing exact positive witnesses with finite-cutoff certificates

We now assemble the decision algorithm for an invertible A.

A fixed r is called persistent if it contains arbitrarily large root orders. By (24), this is equivalent to A lying in at least one of the sets \({\cal W}_{r,B}\) with B a positive integer. Conditional on (LS), test (25) for B=1,2,... using §5. If persistent, this search eventually certifies it and all positive n in the residue are genuine roots.

If r is not persistent, (24) gives \(A\notin{\cal C}_r\), where \({\cal C}_r\) is compact by (12). Thus
\[
       d_r=\operatorname{dist}(A,{\cal C}_r)>0.
 \tag{30}
\]
This fact is crucial: we do not need an effective description of the full \({\cal C}_r\), or a uniform bound on exact witness logarithms, in order to exploit its positive separation. For \(\epsilon=2^{-1},2^{-2},\ldots\), compute \(B(\epsilon),N(\epsilon)\) by Lemma 4. Test unconditionally whether
\[
      \operatorname{dist}(A,{\cal W}_{r,B(\epsilon)})>\epsilon .
 \tag{31}
\]
It suffices to have a sound strict certificate under this inequality; exact equality need not be decided. Here is a concrete finite test. Let \(P_j(L)=\sum_{k=0}^j L^k/k!\). On \(\|L\|\le B(\epsilon)\), its exponential tail in Frobenius norm is bounded by \(\sum_{k>j}B(\epsilon)^k/k!\) (the constant term cancels, and \(\|L^k\|\le\|L\|^k\)); this has effective rational upper bounds tending to zero. Choose j so the error is \(<\epsilon/4\). On the compact parameter set in (11), use ordinary algebraic QE to test
\[
   \forall U,L\text{ satisfying (11)'s parameter constraints}:
            \ \|A-U^rP_j(L)\|>5\epsilon/4 .
 \tag{32}
\]
Since \(U^r\) is unitary, a positive test guarantees (31). Conversely if \(d_r>2\epsilon\), then every actual witness lies in \({\cal C}_r\) and has distance at least \(d_r\), whence the polynomial approximant distance is \(>7\epsilon/4\); the test passes. Thus for a nonpersistent residue the resolution search eventually yields a positive certificate, unconditional even if (LS) is false. Lemma 4 then proves no root of that residue is possible at any \(n\ge N(\epsilon)\). Note that even as B grows with the resolution, all its witness sets lie in the same compact \({\cal C}_r\); this is why the separation argument works. If persistent, no negative certificate can pass because it would contradict the unbounded roots in that residue by (13).

Dovetail the two searches for each r under (LS), or alternate one bounded-witness decision with one resolution test (each iteration terminates). Exactly one answer eventually arrives. The finite number of residues gives the effective persistent set J, plus a cutoff for every other residue. For each such residue test every positive order below its cutoff by ordinary algebraic QE:
\[
              \exists R\in S:\ R^n=A.
\]
For fixed integer n this is polynomial, using repeated squaring or direct multiplication. The resulting finite list F gives (2). The procedure may take arbitrarily large time and has no useful complexity guarantee, but every step is a finite exact algorithm or an explicitly terminating dovetail.

For r=0, the middle statement of (24) is exactly \(A=e^L\) with \(L\in{\cal L}(S)\), since \(U^0=I\); every such generator gives an infinite residue and all orders. Therefore Theorem 2 follows without an a priori generator bound. The unconditional semidecision of nonembeddability is the r=0 negative procedure. When positive, the bounded-witness search supplies an integer bound for at least one generator, not a priori. The distinction resolves the apparent danger of unbounded logarithm branches in a general compact semialgebraic semigroup.

## 7. Effective singular reduction

Let A be singular. Algebraic Jordan data determine whether its zero primary part is nonsemisimple, and the primary projection E onto its nonzero generalized eigenspaces, where E is a polynomial in A with algebraic coefficients. These computations can be done over \(\overline{\mathbb Q}\) using CRT; E is real if A is real.

Every root R commutes with A and E. On the zero primary subspace, if \(R^n=A\), then the eigenvalues of R are zero there, so its restriction is nilpotent. For \(n\ge d\) its nth power vanishes on that subspace. Therefore if the zero restriction of A is nonzero, all n≥d are impossible, a direct finite cutoff. On the other hand if A=0, every order has the root 0 already in S.

Assume henceforth that A has a nonzero primary subspace and is zero on the zero primary subspace. Test \(E\in S\) by QE. If yes, define the compressed semigroup
\[
       \widehat S=\{(EXE)|_{\operatorname{im}E}:X\in S\}
       \subseteq \operatorname{End}(\operatorname{im}E).
 \tag{33}
\]
It is compact, contains its identity, and is multiplication-closed: the product is the compression of \(EXEYE\in S\), since E∈S. It is effectively semialgebraic by quantified linear/algebraic equations and an algebraic choice of basis of \(\operatorname{im}E\). The compressed target \(\widehat A\) is invertible. For every positive n, a root R in S compresses to a root of \(\widehat A\) because it commutes E. Conversely a compressed root represented by \(EXE\) lifts to that very matrix in S, with zero action on \(\ker E\), so its nth power equals A on the full space. Thus
\[
                      {\cal R}_S(A)={\cal R}_{\widehat S}(\widehat A)
 \tag{34}
\]
exactly, including small orders. Apply the invertible algorithm.

If \(E\notin S\), there is an effective finite cutoff, not merely a qualitative contradiction to infinitely many roots. Consider for rational \(\delta>0\) the following compact semialgebraic feasibility problem in R:
\[
  R\in S,\ [R,E]=0,\quad (R|_{\ker E})^d=0,\quad
      |\nu|\ge1-\delta
       \text{ for every eigenvalue }\nu\text{ of }R|_{\operatorname{im}E}.
 \tag{35}
\]
The characteristic-polynomial root quantifier is semialgebraic in real and imaginary coordinates. For \(\delta=0\) it is infeasible. Otherwise a feasible R would have all nonzero-block eigenvalues of modulus one (bounded powers impose the upper bound), semisimple there by bounded powers, and nilpotent zero block. Simultaneous recurrence of the phases supplies positive powers \(R^{k_j}\to E\), putting E in closed S, contradiction. By compactness there is a positive rational \(\delta\in(0,1)\) for which (35) is infeasible: if feasible for every \(\delta\downarrow0\), a convergent subsequence of R yields feasibility at zero; continuity of characteristic roots, or compactness of their unordered multisets, justifies the limit. Search \(\delta=1/2,1/3,\ldots\) using QE until infeasibility is certified. Every actual root \(R^n=A\) satisfies all other constraints, and each eigenvalue \(\nu\) on \(\operatorname{im}E\) has \(|\nu|=|\lambda|^{1/n}\) for some nonzero \(\lambda\in\sigma(A)\). Choose integer N so large that \(|\lambda|^{1/n}\ge1-\delta\) for all those \(\lambda\) and n≥N, using elementary logarithm estimates or algebraic comparisons of \((1-\delta)^N\) with their moduli. Such an N exists, and a finite exact loop will find it. Then (35) excludes every root of order n≥N. Test the remaining finite orders by QE and use J empty in (2). This entire reduction is unconditional.

The period is therefore effective even in the singular case where a compressed problem is needed, though its value may depend on E (and hence A). We do not claim a uniform period over singular matrices with varying rank in a fixed S.

## 8. An unconditional semisimple arithmetic class

Suppose A is invertible semisimple and every eigenvalue has the form \(a^{q}\zeta\) for one algebraic \(0<a<1\), \(q\in\mathbb Q\), and a root of unity \(\zeta\). This hypothesis is effectively recognizable by multiplicative relations among the algebraic positive moduli and root-of-unity tests on the phases (or supply a and the relations). For every commuting torsion U, \(M=U^{-r}A\) is semisimple by simultaneous diagonalizability. Thus (27) has no nilpotent part and each chosen logarithm is \(q\log a+i\pi v\) with rational v. In the positive search of §5, replace L by \((- \log a) L'\), use the norm bound \(\|L'\|\le B\) in place of \(\|L\|\le B\), and impose the cone condition on L' by its positive homogeneity. To keep a finite branch list, for each B compute an integer \(B_0>B(-\log a)+2\) by rational enclosure and use (28) with \(B_0\). The scaled formula for L' has coefficients in \(\mathbb A(\pi/\log a)\) in real coordinates. This field has unconditional exact signs: Gelfond–Schneider implies \(\pi/\log a\) is transcendental, since otherwise the algebraic irrational exponent \(i\pi/\log a\) of algebraic \(a\ne0,1\) would have the algebraic value \(-1\). Polynomial identity and interval approximation therefore suffice without (LS). The positive witness search with scaled bounds still recognizes every genuine witness; the unconditional negative search is unchanged. If all eigenvalues are of modulus one, A itself is in K and the root spectrum can alternatively be computed by a compact group power-image test from the covering list (8), using Smith components. Thus in the stated semisimple single-modulus class, including arbitrary repeated eigenspaces, Theorems 1–2 are unconditional; singular semisimple zero blocks reduce by §7.

Stochastic matrices and finite-dimensional CPTP maps satisfy the compact semialgebraic hypotheses; the latter's cone is precisely the GKSL/Lindblad generator cone. Prior Markov-specific decision and quantum restricted arithmetic are credited. No claim for nonspecified/unbounded semigroups, arbitrary real oracles, approximate embedding or infinite-dimensional operators. Outside the stated unconditional class, complete output uses (LS), not any announced proof thereof.

## References and source scope

[Seg68] G. Segal, *The representation-ring of a compact Lie group*, Publications Mathématiques de l'IHÉS 34 (1968), 113–128, DOI 10.1007/BF02684592, actual primary https://www.numdam.org/article/PMIHES_1968__34__113_0.pdf . Definition 1.1 and Propositions 1.2,1.5, printed pp.115–116, are the exact finite compact-Cartan covering source, including disconnected groups. The finite algebraic search (8) does not assert a first Cartan theorem.

[Y76] John Yuan, *On the construction of one-parameter semigroups in topological semigroups*, Pacific Journal of Mathematics 65(1) (1976), 285–292, actual primary https://msp.org/pjm/1976/65-1/pjm-v65-n1-p27-s.pdf . Proposition 2.1 and Embedding and Density Theorem 3.2/Corollary 3.3, and the p-power version Theorem 3.4, are classical existence antecedents under all orders or all powers of a fixed prime, not effective arbitrary-order spectrum classifications.

[Den88] L. V. Denisov, *Infinitely Divisible Markov Mappings in Quantum Theory of Probability*, Theory of Probability and its Applications 33(2) (1988), 392–395, DOI 10.1137/1133064, https://www.mathnet.ru/eng/tvp3613 . Quantum all-order factorization antecedent.

[CEW12] T. S. Cubitt, J. Eisert and M. M. Wolf, *The complexity of relating quantum channels to master equations*, Communications in Mathematical Physics 310 (2012), 383–418, https://arxiv.org/abs/0908.2128 . Problem 5 (printed pp.13–14) is explicitly precision weak membership; p.31 notes extra branches at degeneracies, Algorithm 26 and Theorem 29 address precision complexity. These log-branch and hardness antecedents are distinct from the present exact algebraic decision.

[BC16] J. Bausch and T. S. Cubitt, *The complexity of divisibility*, Linear Algebra and its Applications 504 (2016),64–107, https://pmc.ncbi.nlm.nih.gov/articles/PMC5465997/ . Fixed-order exact divisibility complexity antecedent.

[Ge93] G. Ge, *Algorithms related to multiplicative representations of algebraic numbers*, PhD thesis, University of California, Berkeley (1993). Effective multiplicative relation lattice; Berkeley thesis record https://math.berkeley.edu/publications/algorithms-related-multiplicative-representations-algebraic-numbers . Other standard exact multiplicative-relation algorithms can be substituted.

[S27A] Blake Stone, *Exact root-order spectra of arbitrary compact matrix semigroups: eventual periodicity and unit-twisted exponentials*, 1 January 2027. Qualitative arbitrary compact semigroup theory and linear determinant rigidity, https://github.com/blakestone-x/math/blob/6e8705e2b6e13c9d8e59401966964634f7077304/Algebra/Segal-Kingman-Denisov-CompactMatrixSemigroups-ExactEventuallyPeriodicRootOrders-UnitTwistedExponentialClassification-20270101/paper.md .

[S27E] Blake Stone, *Exact nonderogatory quantum embedding: convex integer feasibility over algebraic logarithms*, 1 January 2027, https://github.com/blakestone-x/math/blob/d9b519ba3ac7b6bffb05876e46ce959a5db8dab2/Mathematical-Physics/CubittEisertWolf-ExactNonderogatoryQuantumEmbedding-ConvexIntegerFeasibilityOverAlgebraicLogarithms-20270101/paper.md . Earlier restricted exact arithmetic, bounded-generator arbitrary-Jordan case, and explicit Schanuel-conditional log-field mechanism.

[S27StE] Blake Stone, *Exact Markov embedding for algebraic inputs*, 1 January 2027, https://github.com/blakestone-x/math/blob/0359577a3b38ef2f6807013414430f83bab1bdec/Probability/Elfving-CasanellasBaake-MarkovEmbedding-AlgebraicInputs-FullSchanuelDecision-RankOneUnconditional-20270101/paper.md . Earlier Markov-specific Schanuel decision; stochastic logarithms have extra bounded-rate structure.

[S27N] Blake Stone, *Exact eventual periodicity of quantum-channel root orders: a finite phase-character model for every nonderogatory channel*, 1 January 2027, https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Mathematical-Physics/WolfCirac-BauschCubitt-QuantumChannelRoots-NonderogatoryExactEventuallyPeriodicOrders-PhaseCharacterLattice-20270101/paper.md . Earlier nonderogatory exact arithmetic, not the arbitrary-Jordan effective theorem.

[S27St] Blake Stone, *Exact root-order spectra of finite stochastic matrices*, 1 January 2027, https://github.com/blakestone-x/math/blob/5d607c0293ad08f1de13ffcd887dfefa5a499b51/Probability/JoshiSmigoc-StochasticMatrixRoots-ExactEventuallyPeriodicRootOrders-ArbitraryRank-20270101/paper.md . Prior stochastic exact root-order structure and effective arithmetic.

Broad own GitHub searches returned only the credited narrower root-order and embedding work and unrelated entries. Raw WRS (14,045) and AIRR (5,183) title/semantic scans for semialgebraic semigroups/root orders/embedding and Schanuel matrix/quantum embedding gave no exact match. Current targeted primary searches found classical quantum logarithm branches and compact-semialgebraic group/automata results, not this effective full-order/unbounded-Jordan decision. Scoped searches, not exhaustive priority. Independent cold reconstruction passed.