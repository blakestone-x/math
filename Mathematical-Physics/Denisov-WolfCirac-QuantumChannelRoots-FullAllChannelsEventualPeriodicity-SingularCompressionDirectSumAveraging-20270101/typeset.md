# The full eventual-periodicity theorem for all finite-dimensional quantum channels, including singular channels

Blake Stone — 1 January 2027

## Abstract

We prove that the set of positive integers \(n\) for which a finite-dimensional quantum channel admits a completely positive trace-preserving \(n\)-th root is always eventually periodic, for every channel, including singular ones and arbitrary Jordan multiplicities. A universal period depends only on the physical dimension, and each residue class containing arbitrarily large root orders consists entirely of root orders. The proof extends the rotating-frame method for invertible matrix-algebra channels to arbitrary finite direct sums of full matrix algebras. A determinant-purity deficit gives linear distance to a block-permuting unitary automorphism, and diagonalizing its cycle holonomies reduces the averaging problem to finitely many integral resonance characters of one compact abelian group. For a singular channel with unbounded root orders, powers of a subsequential limiting root force its nonzero spectral projector to be CPTP; the standard fixed-space structure then compresses its entire order set to an invertible channel on a finite direct sum. We also characterize unbounded root orders by a commuting automorphism-times-Markovian factorization on that canonical reduced algebra. The theorem is unconditional and qualitative; no effective algorithm for the general derogatory domain is asserted.

## 1. Statement and relationship to earlier work

For a CPTP map \(\Phi:M_d(\mathbb C)\to M_d(\mathbb C)\), set
\[
 \mathcal R(\Phi)=\{n\ge1:\exists R\text{ CPTP on }M_d(\mathbb C),\ R^n=\Phi\}.
 \tag{1}
\]
The same notation will be used for channels on a finite direct sum of matrix algebras, with their ordinary sum trace. All powers are composition powers, and roots are on the same algebra as the target. Arbitrary matrix entries are allowed, not just algebraic entries. Define the finite integers
\[
 \ell_d=\operatorname{lcm}(1,\ldots,d),\quad
 B_d=(\ell_d+4)^{d+1},\quad
 P_d^*=\operatorname{lcm}(1,\ldots,B_d).
 \tag{2}
\]

**Theorem 1 (full order-set theorem).** For every finite-dimensional CPTP map \(\Phi\) on \(M_d(\mathbb C)\), there is a divisor-closed union \(\mathcal P\) of residue classes modulo \(P_d^*\) such that
\[
       \mathcal P\subseteq\mathcal R(\Phi),\qquad
       \mathcal R(\Phi)\setminus \mathcal P\text{ is finite}.
       \tag{3}
\]
In particular \(\mathcal R(\Phi)\) is eventually periodic. For every residue class \(r\bmod P_d^*\), if it contains arbitrarily large root orders then it consists entirely of root orders. The periodic core depends only on \(\gcd(n,P_d^*)\); if it is nonempty, it contains every positive integer coprime to \(P_d^*\).

This is a qualitative theorem for the complete finite-dimensional domain. It does not give an algorithm to identify the periodic core or the largest finite exception for general algebraic derogatory channels. The earlier effective nonderogatory paper [S27N] has those additional computation statements in its restricted domain; here no simple-spectrum hypothesis is imposed. The period (2) is a universal bound and not asserted minimal. This theorem gives a stronger domain and a different structural proof than the earlier fixed-order hardness results [BC16,S26].

The full characterization of the unbounded case is as follows. Let \(E\) denote the primary projection of \(\Phi\) onto the direct sum of its generalized eigenspaces of nonzero eigenvalues. If \(\Phi\) is singular, the zero primary space may carry a nilpotent part. When zero is semisimple, \(\Phi E=E\Phi=\Phi\).

**Theorem 2 (canonical reduction and fine-root factorization).** The root-order set \(\mathcal R(\Phi)\) is unbounded if and only if all the following hold:
1. The zero primary part is identically zero (if \(\Phi\) is invertible this is vacuous).
2. The nonzero primary projection \(E\) is CPTP (for invertible \(\Phi\), \(E=I\)).
3. With CPTP encoding and decoding maps \(U:\mathcal A\to M_d\) and \(V:M_d\to\mathcal A\), \(VU=I_{\mathcal A}\), \(UV=E\), obtained from the standard fixed-space decomposition of the idempotent E, the invertible reduced channel \(\Psi=V\Phi U\) on \(\mathcal A=\bigoplus_j M_{a_j}(\mathbb C)\) factors as
\[
                       \Psi=K e^L,
                       \tag{4}
\]
where K is a trace-preserving *-automorphism of \(\mathcal A\) and L generates a norm-continuous semigroup of CPTP maps on \(\mathcal A\), with \(KL=LK\).

Whenever 1–2 hold, the encoding and decoding satisfy
\[
                        \mathcal R(\Phi)=\mathcal R(\Psi)
                        \tag{5}
\]
at **every** positive integer order, not just in the tail. If condition 1 fails, \(\mathcal R(\Phi)\) is finite with a cutoff at the dimension of the zero primary space. If condition 2 fails, it is finite. If 1–2 hold but condition 3 fails, it is also finite. The statement applies to the nonsingular case by \(U=V=I\), \(\mathcal A=M_d\).

**Prior distinctions.** Denisov [Den88] concerns infinite divisibility, in which every positive integer order occurs. Its projector-times-Lindblad factorization is explicitly stated as applying to **all** orders in Wolf–Cirac [WC08, §V]. That theorem is prior; arbitrarily large orders alone do not imply every order (the odd-only Pauli example in [S27I]). Davalos–Ziman [DZ23] discuss unequal-factor divisibility, and Bausch–Cubitt [BC16] give hardness at specified finite orders. Our two earlier papers independently established effective nonderogatory order spectra [S27N] and the qualitative arbitrary invertible spectrum on \(M_d\) by rotating-frame resonance averaging [S27I]. This proof directly gives the corresponding theorem on finite direct sums and the canonical exact reduction for singular channels. The new result is for **all** finite-dimensional CPTP inputs; it is not a first theorem for the previously solved invertible domain or a first structure theorem for CPTP fixed spaces.

The proof is divided into the following steps. Sections 2–4 establish the complete qualitative theorem and factorization on arbitrary finite direct sums. Section 5 performs the singular compression using the standard fixed-space theorem [BNPV10].

## 2. Invertible channels on a finite direct sum: quantitative rigidity

Let
\[
      \mathcal A=\bigoplus_{i=1}^s M_{d_i}(\mathbb C),
      \qquad d_*=\sum_i d_i,\qquad D=\sum_i d_i^2,
\]
with the direct-sum Hilbert–Schmidt norm and sum of ordinary traces. A linear map \(R:\mathcal A\to\mathcal A\) consists of component maps \(R_{ji}:M_{d_i}\to M_{d_j}\), such that its j-th output is the sum of the component outputs from all input blocks. Complete positivity is equivalent to each \(R_{ji}\) being completely positive: direct-sum inclusions and projections are CP, and conversely matrix amplifications preserve the componentwise positive cone and its sums. Trace preservation means the sum of the output traces equals the input sum trace; testing inputs in just block i gives the input-wise trace-preservation constraint. In Kraus form it reads
\[
          \sum_{j,\alpha} A_{ji,\alpha}^*A_{ji,\alpha}=I_{d_i}.
          \tag{6}
\]
All Kraus matrices here may be rectangular, mapping \(\mathbb C^{d_i}\) to \(\mathbb C^{d_j}\). Denote their unnormalized Choi matrices by \(J_{ji}\succeq0\). Equation (6) in particular gives \(\sum_j\operatorname{tr} J_{ji}=d_i\). We use Frobenius norm on the \(D\times D\) matrix of R in a Hilbert–Schmidt orthonormal operator basis, so reshuffling entries in each component gives
\[
             \|R\|_F^2=\sum_{i,j}\operatorname{tr}J_{ji}^2
                       \le\sum_i d_i^2=D.
             \tag{7}
\]
The inequality is the sum of the purity inequalities for the block-diagonal positive matrix with blocks \(J_{ji}\) for fixed i. By AM–GM over all D squared singular values,
\[
             \|R\|_F^2\ge D|\det R|^{2/D}.
             \tag{8}
\]
This in particular proves \(|\det R|\le1\).

**Lemma 2.1.** Let \(\Psi\) be an invertible CPTP map on \(\mathcal A\). For every CPTP root \(R_n^n=\Psi\) and all sufficiently large n, there is a trace-preserving *-automorphism \(K_n\) of \(\mathcal A\) satisfying
\[
                             \|R_n-K_n\|_F\le C_\Psi/n.
                             \tag{9}
\]

*Proof.* Put \(c=-\log|\det\Psi|\ge0\). Equations (7)–(8) give the total nonnegative deficit
\[
 \Delta_n=D-\|R_n\|_F^2
        \le D(1-e^{-2c/(Dn)})\le2c/n .
\]
For each input block i let \(\Delta_{n,i}=d_i^2-\sum_j\operatorname{tr}J_{ji}^2\). These are nonnegative and sum to \(\Delta_n\). The positive block-diagonal matrix \(\bigoplus_j J_{ji}\) has trace \(d_i\) and maximal eigenvalue at least \(\sum_j\operatorname{tr}J_{ji}^2/d_i=d_i-\Delta_{n,i}/d_i\). Choose an eigenvector for that eigenvalue in one of the output blocks \(j(i)\); even if maximal eigenvalues tie, a block eigenvector can be chosen. The corresponding leading Kraus operator \(A_i:\mathbb C^{d_i}\to\mathbb C^{d_{j(i)}}\) accounts for all but mass \(\epsilon_i\le\Delta_{n,i}/d_i=O(1/n)\) in that input column of Choi matrices. In terms of the remaining Kraus operators, (6) gives
\[
          A_i^*A_i=I-C_i,\quad C_i\succeq0,\quad
          \|C_i\|_{op}\le\epsilon_i .
\]
When n is sufficiently large, \(\epsilon_i<1\) for all i, so \(A_i\) has full column rank and its polar isometry \(V_i\) exists with \(V_i^*V_i=I\). Necessarily \(d_{j(i)}\ge d_i\). The inequality \(1-\sqrt{1-x}\le x\) for \(0\le x\le1\) gives \(\|A_i-V_i\|_F\le\sqrt{d_i}\epsilon_i\). The leading rectangular Kraus superoperator difference between \(X\mapsto A_i X A_i^*\) and \(X\mapsto V_i X V_i^*\) has Frobenius norm at most \(2d_i\epsilon_i\), by the tensor-product Frobenius norm and \(\|A_i\|_F,\|V_i\|_F\le\sqrt{d_i}\). The sum of remaining Kraus superoperator norms in that entire input column is at most \(\epsilon_i\).

Form \(S_n\) that sends each input block i only into its assigned output block \(j(i)\) by the isometric conjugation \(V_i\); sums of several inputs at that output are allowed in this intermediate construction. It is a CPTP map by (6). The estimates give
\[
          \|R_n-S_n\|_F\le\sum_i(2d_i+1)\epsilon_i=O(1/n).
\]
The matrices \(R_n,S_n\) are uniformly bounded by (7). The determinant is a polynomial Lipschitz on bounded matrix sets; since \(|\det R_n|=e^{-c/n}\to1\), the determinants of \(S_n\) also tend to absolute value 1. Thus all sufficiently large n have \(S_n\) invertible as superoperators. If an output block were never assigned, the entire corresponding output coordinate subspace would be missing from the range and \(S_n\) singular. The assignment i↦j(i) must therefore be a permutation of the s input/output labels. Around each cycle \(d_{j(i)}\ge d_i\) forces equality of all those dimensions. Thus every \(V_i\) is square unitary, and \(S_n\) is now exactly a trace-preserving *-automorphism (unitary conjugations of blocks combined with an equal-dimension block permutation). Set \(K_n=S_n\). This proves (9). \(\square\)

This extends the linear determinant-deficit argument for a full matrix algebra in [S27I]; the new feature is that the Choi mass must concentrate in a single output block per input, which forces a permutation by invertibility. Direct sum CPTP maps need not be unital, and no preliminary unitality assumption was made.

## 3. Cycle holonomy normal form and its exact resonance group

We prove eventual periodicity for an invertible channel \(\Psi\) on \(\mathcal A\), with the universal period \(P_d^*\) for any \(d\ge d_*\). Fix one residue class \(r\bmod P_d^*\) containing infinitely many root orders. Choose an increasing sequence n in this class and corresponding roots \(R_n\). Lemma 2.1 supplies automorphisms \(K_n\) satisfying (9). Extract a subsequence such that their underlying equal-dimension block permutation \(\sigma\) is fixed, possible since there are only finitely many permutations. All further extractions preserve the chosen residue class.

On a cycle \(c\) of \(\sigma\), let its length be \(\ell_c\) and common block dimension \(q_c\). Number positions \(v=0,\ldots,\ell_c-1\) cyclically so \(K_n\) sends block v to v+1 by physical unitary \(U_{n,c,v}\). Choose \(V_{n,c,0}\) diagonalizing the cycle holonomy
\[
               U_{n,c,\ell_c-1}\cdots U_{n,c,0}
\]
and a diagonal \(\ell_c\)-th root \(D_{n,c}=\operatorname{diag}(e^{i\theta_{n,c,1}},\ldots,e^{i\theta_{n,c,q_c}})\) of its conjugate by \(V_{n,c,0}\). Choose all angles in a bounded interval such as \([-\pi,\pi]\), e.g. by taking principal holonomy arguments divided by \(\ell_c\). Set recursively
\[
                   V_{n,c,v+1}=U_{n,c,v} V_{n,c,v}D_{n,c}^{-1}.
                   \tag{10}
\]
After a full cycle this returns \(V_{n,c,0}\) because \(D_{n,c}^{\ell_c}\) is exactly the chosen diagonalized holonomy. Therefore the same block-unitary change of basis, namely the gauge automorphism \(W_n\) that conjugates each block c,v by \(V_{n,c,v}\), transforms every edge around this cycle into the **same** diagonal unitary conjugation by \(D_{n,c}\). This is the reason one can simultaneously diagonalize the resulting automorphism in a fixed operator basis despite a nontrivial permutation. All \(W_n\) lie in a compact unitary automorphism group, and the angles are bounded; extract so \(W_n\to W\) and the vector of angles \(\theta_n\) converges. Replace \(R_n,K_n\) by their conjugates under \(W_n\) as in [S27I], so
\[
       R_n^n=\Psi_n:=W_n^{-1}\Psi W_n
                  \longrightarrow \Psi_*:=W^{-1}\Psi W.
       \tag{11}
\]
We retain the same notation for the conjugated roots/automorphisms.

In these coordinates
\[
                  K_n=\mathcal P_\sigma\, \mathcal D(e^{i\theta_n}),
                  \tag{12}
\]
where \(\mathcal P_\sigma\) cyclically permutes equal blocks, and \(\mathcal D(x)\) conjugates every block in cycle c by the same diagonal physical unitary with entries \(x_{c,a}\). The two factors commute. The vector of continuous phases has
\[
                 p=\sum_c q_c\le \sum_i d_i=d_*\le d
\]
coordinates. Write \(\ell=\operatorname{lcm}_c \ell_c\), the exact order of \(\sigma\) (the identity case gives \(\ell=1\)), and \(\zeta=e^{2\pi i/\ell}\). Since \(\ell_c\le s\le d_*\le d\), \(\ell\) divides \(\ell_d\). The compact abelian parameter group
\[
          G=\{(z,x)\in(S^1)^{p+1}:z^\ell=1\}
\]
maps to automorphisms by \(T(\zeta^m,x)=\mathcal P_\sigma^m \mathcal D(x)\). This is a group homomorphism; injectivity is unnecessary, as common scalar physical phases may act trivially by conjugation. Equation (12) is \(K_n=T(\zeta,e^{i\theta_n})\).

Fix the following Hilbert–Schmidt orthonormal basis of the complexified algebra, independent of n. In cycle c take Fourier sums of its matrix units over its block positions:
\[
 F_{c,h,a,b}=\ell_c^{-1/2}
       \sum_{v=0}^{\ell_c-1} e^{-2\pi i hv/\ell_c} E^{(c,v)}_{ab},
 \quad 0\le h<\ell_c,\quad 1\le a,b\le q_c .
 \tag{13}
\]
Here \(E^{(c,v)}_{ab}\) has support only in the specified block. Distinct block labels and matrix units are orthonormal, so (13) is an orthonormal basis. Cyclic shift changes the coefficient by \(e^{2\pi ih/\ell_c}\), and the common diagonal conjugation changes \(E_{ab}\) by \(x_{c,a}\overline{x}_{c,b}\). Thus every \(T(z,x)\) acts diagonally on this basis with the character at index \(\alpha=(c,h,a,b)\)
\[
    \chi_\alpha(z,x)=z^{h\ell/\ell_c}\,x_{c,a}x_{c,b}^{-1}.
    \tag{14}
\]
For every pair \(\alpha,\beta=(c',h',a',b')\), the phase-difference character \(\chi_\alpha/\chi_\beta\) corresponds to the integer row
\[
  m_{\alpha\beta}=
 \big(h\ell/\ell_c-h'\ell/\ell_{c'},\,
        e_{c,a}-e_{c,b}-e_{c',a'}+e_{c',b'}\big)
 \in\mathbb Z^{p+1}.
 \tag{15}
\]
Its first coordinate is denoted \(m_z\), the other coordinates \(m_x\). The first has absolute value \(<\ell\), and the remaining Euclidean norm is at most 4.

Now classify all the finitely many rows (15) along a subsequence into slow and fast according to whether
\[
      n\operatorname{dist}(m_z\,2\pi/\ell+m_x\cdot\theta_n,\,
                            2\pi\mathbb Z)
      \quad\text{is bounded or tends to infinity}.
      \tag{16}
\]
As before this is possible by finite successive extraction. For the slow rows choose nearest winding integers, which belong to a finite set because the angles and integer rows are bounded. Extract once more so the windings are constant \(k_m\) for every slow row. With A the real matrix of their continuous parts and \(b_m=2\pi k_m-m_z\,2\pi/\ell\), the residual is
\[
                         A\theta_n-b=O(1/n).
\]
The limiting angle vector satisfies \(A\theta_*=b\), giving exact consistency even when slow rows have zero continuous parts or many dependencies. If no nonzero continuous rows exist no correction is needed. Otherwise set \(v_n=A^+(A\theta_n-b)\) on the column space of A, and \(\theta'_n=\theta_n-v_n\). Then \(v_n=O(1/n)\) and all slow equations are satisfied exactly; all fast rows retain their diverging property in (16) because their change is only \(O(1/n)\).

Set
\[
     y_n=(\zeta,e^{i\theta'_n}),\qquad K'_n=T(y_n),\qquad
     H=\{(z,x)\in(S^1)^{p+1}:z^\ell=1,\ (z,x)^m=1
                                     \ \forall\text{ slow }m\}.
     \tag{17}
\]
We have \(y_n\in H\) exactly, and \(\|K'_n-K_n\|_F=O(1/n)\), since its physical phases changed by that size and all other factors are fixed. Combine with (9) to get \(\|R_n-K'_n\|_F=O(1/n)\). The slow relations are now precisely the equal eigenphase pairs of \(K'_n\) for all large n, so they give a fixed equivalence relation among the basis indices (13). All elements \(T(y)\) for \(y\in H\) have equal characters within these classes.

The finite component group of H has exponent at most \(B_d\) from (2). Indeed H is the monomial subgroup defined by the integer rows \((\ell,0)\) and the slow rows (15), with row norms at most \(\ell+4\le\ell_d+4\), and rank at most \(p+1\le d+1\). Smith normal form identifies the group with a torus times a finite abelian group, the product of the nonzero Smith invariants dividing any nonzero maximal-rank minor. Hadamard bounds such a minor by \((\ell_d+4)^{d+1}\). Hence the exponent divides \(P_d^*\), and the closed subgroup \(H^n=\{y^n:y\in H\}\) depends only on n modulo \(P_d^*\), indeed only on its greatest common divisor with \(P_d^*\). This step is entirely valid when the parameter homomorphism T has a kernel: it is the actual parameter subgroup H whose elements we power, and the constructed automorphism is their image; no injectivity is needed.

## 4. Averaging and the residue-specific factorization

We give the rotating-frame product argument in full, because it works here despite arbitrary block permutations and direct-sum algebras. As in [S27I], define
\[
                            B_n=n((K'_n)^{-1}R_n-I).
                            \tag{18}
\]
These superoperators are uniformly bounded. Since \(Q_n=(K'_n)^{-1}R_n\) is CPTP, each \(B_n=n(Q_n-I)\) generates a norm-continuous semigroup of CPTP maps on \(\mathcal A\). Indeed
\[
                    e^{tB_n}=e^{-tn}\sum_{a\ge0}(tn)^a Q_n^a/a!
\]
is an absolutely convergent convex combination of CPTP maps for every \(t\ge0\). More generally the set of generators of norm-continuous CPTP semigroups is a closed convex cone on this finite-dimensional algebra: closure follows from continuity of the exponential and closedness of the channel set, addition from the matrix Trotter product formula
\(e^{t(A+B)}=\lim_{m\to\infty}(e^{tA/m}e^{tB/m})^m\), and positive scalar multiplication from rescaling t. Conjugation of a generator by any CPTP automorphism again preserves this cone. Thus no extra structure theorem for GKSL matrices on a direct sum is needed.

Extract a convergent subsequence \(B_n\to B\). Define \(\overline B_n\) from \(B_n\) by keeping entries within each slow equivalence class in (13) and zeroing all other entries. This is precisely the Cesàro limit, for fixed sufficiently large n, of
\[
     \frac1M\sum_{j=0}^{M-1}(K'_n)^{-j}B_n(K'_n)^j
                 \quad(M\to\infty)
\]
because the action is diagonal in (13), and unequal phases average to zero exactly. Therefore \(\overline B_n\) is a generator of CPTP semigroups by the preceding convexity and closure. Its limit \(\overline B\), obtained by applying the same fixed block mask to B, is also such a generator. Every retained matrix entry connects two characters equal on **all of H**, so
\[
                         \overline B T(y)=T(y)\overline B
                         \qquad(y\in H).
                         \tag{19}
\]

From \(R_n=K'_n(I+B_n/n)\) we have the exact product
\[
  R_n^n=(K'_n)^n P_{n,n},\qquad
  P_{n,j}=\prod_{l=j-1}^{0}(I+C_{n,l}/n),\qquad
  C_{n,l}=(K'_n)^{-l}B_n(K'_n)^l .
 \tag{20}
\]
The products are ordered from left to right in descending index and \(P_{n,0}=I\). Set \(D_{n,l}=C_{n,l}-\overline B_n\). On slow entries it is zero. On each fast entry it equals the fixed bounded matrix coefficient of \(B_n\) times a unit phase to the l-th power; the phase ratio \(z_n\) satisfies \(n|1-z_n|\to\infty\) by (16)–(17). Its geometric partial sums are bounded by \(2/|1-z_n|=o(n)\), uniformly in the length. There are finitely many matrix entries. Thus for any fixed matrix norm
\[
                    \max_{0\le j<n}\left\|\sum_{l=0}^jD_{n,l}\right\|=o(n).
                    \tag{21}
\]

We explicitly verify the effect of (21) on the noncommuting product. In operator norm all factors have bounded coefficients \(C_{n,l},\overline B_n\), since all \(K'_n\) are Hilbert–Schmidt isometries. Put \(Q_{n,j}=(I+\overline B_n/n)^j\) and \(A_{n,j}=(I+\overline B_n/n)^{n-1-j}\). Iterating the product difference recursion gives
\[
               P_{n,n}-Q_{n,n}
                  =\frac1n\sum_{j=0}^{n-1}A_{n,j}D_{n,j}P_{n,j}.
                  \tag{22}
\]
The left and right multipliers \(A_{n,j},P_{n,j}\) have uniformly bounded norms (at most an exponential in the coefficient bound) and consecutive differences \(O(1/n)\). If \(S_{n,j}=\sum_{l=0}^jD_{n,l}\) with \(S_{n,-1}=0\), summation by parts in precisely the displayed multiplication order expands the numerator of (22) as
\[
 A_{n,n-1}S_{n,n-1}P_{n,n-1}
 +\sum_{j=0}^{n-2}
    (A_{n,j}S_{n,j}P_{n,j}-A_{n,j+1}S_{n,j}P_{n,j+1}).
\]
The first term is \(O(\max_j\|S_{n,j}\|)\), and each difference is \(O(1/n)\max_j\|S_{n,j}\|\) by inserting the mixed left/right multiplier. Equation (21) makes the sum \(o(n)\). Divide by n, and use \(Q_{n,n}\to e^{\overline B}\) by the bounded matrix exponential limit, to conclude
\[
                            P_{n,n}\longrightarrow e^{\overline B}.
                            \tag{23}
\]

Since \(y_n\in H\) and all n in our sequence have residue r modulo \(P_d^*\), compactness and the component exponent property give a subsequential limit
\[
                       y_n^n\longrightarrow y_*\in H^r .
                       \tag{24}
\]
Here \(H^r\) means the common image of the n-power map for this residue, including residue zero where any positive multiple of \(P_d^*\) can be used. By continuity of the homomorphism T, \((K'_n)^n\to T(y_*)\). Combining (20), (23), (24) with the convergence (11) gives
\[
                        \Psi_*=T(y_*)e^{\overline B}.
                        \tag{25}
\]
This is the commuting factorization because of (19). Undoing the fixed limiting gauge \(W\) gives (4).

The stronger residue conclusion follows from the same exact limit: for every positive integer m in residue \(r\bmod P_d^*\), \(H^m=H^r\), so there exists \(y\in H\) with \(y^m=y_*\). By (19) the channel
\[
                            T(y)e^{\overline B/m}
\]
has commuting CPTP factors and its m-th power is (25). Undo the fixed gauge. Thus every m in this residue is a root order of the original \(\Psi\), including any small m. A residue class with infinitely many root orders consequently contains all of its positive integers, and every other class has only finitely many root orders. There are only finitely many classes modulo \(P_d^*\). This proves (3) for every invertible channel on \(\mathcal A\). The same component-group argument shows the core depends only on gcd, is closed under divisors and, when nonempty, contains every n coprime to \(P_d^*\): for a witnessing factorization (25), the group power images depend only on gcd, and \(H^n\subseteq H^m\) when m divides n, while \(H^n=H\) for n coprime to \(P_d^*\).

In particular unbounded root orders imply (4), by choosing any infinite residue. Conversely suppose (4) holds for an invertible map on \(\mathcal A\), with K a trace-preserving *-automorphism commuting with L. The closure of integer powers of K in the compact automorphism group is a compact abelian Lie group (closed subgroup theorem). Such a group is a torus times a finite abelian group; one can also see this directly by diagonalizing the orthogonal/unitary matrix of K on the complex Hilbert–Schmidt space and taking the closed subgroup generated by its phase tuple. Every automorphism in that compact closure commutes with L. For each n coprime to its finite component exponent the power map is surjective, so there exists an automorphism \(K_n\) in this closure with \(K_n^n=K\). The commuting CPTP product \(K_ne^{L/n}\) gives an n-th root of \(\Psi\), proving unboundedness. This argument does not assert that every automorphism is a single Hamiltonian exponential; a block permutation need not lie in the connected automorphism component. It is exactly the finite component exponent that permits roots of sufficiently many orders without all orders.

This finishes the invertible direct-sum theorem and its exact factorization criterion.

## 5. All singular channels: spectral projection and exact root compression

Let now \(\Phi:M_d(\mathbb C)\to M_d(\mathbb C)\) be arbitrary, possibly singular and derogatory. Denote by \(X_0\) its generalized eigenspace for zero and by X the direct sum of all generalized eigenspaces of nonzero eigenvalues. Let E be the projection onto X along \(X_0\); it is a polynomial primary projection of \(\Phi\), and hence commutes with any matrix commuting with \(\Phi\), in particular every root R. (If there is no zero eigenvalue, E=I.)

If the nilpotent target \(\Phi|_{X_0}\) is not identically zero, every root \(R\) preserves \(X_0\) and \(R|_{X_0}\) is nilpotent: its n-th power equals a nilpotent matrix, so all its eigenvalues are zero. In dimension \(m_0=\dim_{\mathbb C} X_0\), a nilpotent operator has \(m_0\)-th power zero. Thus no root of order \(n\ge m_0\) can give this nonzero target nilpotent part. This establishes the finite-order conclusion whenever condition 1 of Theorem 2 fails. Henceforth assume the zero primary part is zero.

### 5.1. Unbounded roots force the primary projection to be a channel

Suppose there is an unbounded sequence of root orders n. The corresponding roots \(R_n\) lie in the compact set of CPTP maps, by the positive Choi trace condition. Along a subsequence \(R_n\to R_\infty\), also CPTP. Because all \(R_n\) commute with E, the limit preserves both X and \(X_0\). On X, the eigenvalues of \(R_n|_X\) have n-th powers among the nonzero eigenvalues of \(\Phi|_X\) (with multiplicities permitted), hence their moduli all tend to one. In particular characteristic-polynomial convergence shows every eigenvalue of \(R_\infty|_X\) has modulus one. On \(X_0\), every \(R_n|_{X_0}\) is nilpotent, so each characteristic polynomial is a pure power of t; the limit is nilpotent there.

A CPTP map on the full matrix algebra is uniformly power-bounded. One elementary justification is that all its powers are CPTP and that set is compact; alternatively trace-norm contraction on Hermitians yields the bound. Thus the unit-modulus part of \(R_\infty\) is semisimple, since any nontrivial Jordan block at modulus one would give polynomial growth in the powers. Restricted to X, \(R_\infty\) is diagonalizable with eigenvalues on the unit circle. Choose a sequence of positive integers \(l\to\infty\) along which every one of these finitely many eigenvalues raised to l tends to one; this is simultaneous recurrence on a compact torus, following from a pigeonhole comparison of powers in arbitrarily small boxes (if a fixed positive difference yields exact identity, take its multiples). Then
\[
                              R_\infty^l\longrightarrow E:
\]
on X the powers tend to identity, and on \(X_0\) the nilpotent restriction vanishes for all sufficiently large l. All these powers are CPTP, so E is CPTP by closedness. Thus condition 2 of Theorem 2 is necessary for unbounded roots. If E is not CPTP the order set must be finite. No condition on its Choi rank, the eigenvalue multiplicities of \(\Phi\), or the isotypic decomposition of the roots was used.

### 5.2. The exact canonical encoding and decoding of a CPTP projection

Suppose E is CPTP and idempotent. Its fixed space \(\operatorname{Fix}(E)=\operatorname{im}E=X\) is given by the standard fixed-point structure theorem of Blume-Kohout–Ng–Poulin–Viola [BNPV10], actual Theorem 5 and Appendix Lemmas 5.4–5.5. Precisely, there is an orthogonal Hilbert-space decomposition of the support of the fixed points, with possible remaining transient support, of the form
\[
          \mathbb C^d=
             \left(\bigoplus_{j=1}^s
                 \mathbb C^{a_j}\otimes\mathbb C^{b_j}\right)\oplus\mathcal H_{\rm tr},
          \quad a_j,b_j\ge1 ,
\]
in a unitary-identified basis, and trace-one positive fixed density matrices \(\tau_j\) on the \(b_j\) factors, such that the full complex fixed matrix space is exactly
\[
 X=\left\{\left(\bigoplus_j X_j\otimes\tau_j\right)\oplus0:
                    X_j\in M_{a_j}(\mathbb C)\right\}.
 \tag{26}
\]
This includes arbitrary nonfaithful channels and their transient support; no faithfulness or unitality is assumed. Allowing additional support zeros does not affect the formula. In particular \(\sum_j a_j\le\sum_j a_jb_j\le d\).

Let \(\mathcal A=\bigoplus_j M_{a_j}(\mathbb C)\) with sum trace. Define the encoding
\[
          U(X_1,\ldots,X_s)=
           \left(\bigoplus_j X_j\otimes\tau_j\right)\oplus0
\]
in the identified physical basis. This is CPTP: direct sums, tensoring a fixed density matrix and embedding as orthogonal diagonal blocks are CP, and \(\operatorname{tr}\tau_j=1\) verifies trace preservation. Define the decoding V on all of \(M_d\) by first applying the CPTP idempotent E, then taking each supported diagonal block and tracing out its second tensor factor. These are CP component maps, and because \(E\) has image exactly (26) with zero transient part, the sum of decoded block traces equals \(\operatorname{tr}(E(Y))=\operatorname{tr}Y\). Thus V is CPTP into the direct-sum algebra. On encoded data, E acts as identity and tracing out \(\tau_j\) gives the original \(X_j\), so
\[
                           VU=I_{\mathcal A},\qquad UV=E .
                           \tag{27}
\]
This is the precise CPTP reduction; simply identifying the vector space X with a direct sum without the encoding and decoding would not suffice for root existence.

### 5.3. Equality of all order sets and the full conclusion

Assume zero is semisimple and E CPTP. Then \(\Phi E=E\Phi=\Phi\). Set
\[
                              \Psi=V\Phi U .
\]
This is an invertible CPTP map of \(\mathcal A\): it is similar through the isomorphism U from \(\mathcal A\) to X to the invertible restriction \(\Phi|_X\), since \(UV=E\) and \(\Phi\) preserves X. For any CPTP root \(R^n=\Phi\), R commutes with E. Then \(V R U\) is CPTP, and
\[
                  (VRU)^n=V R^n U=V\Phi U=\Psi .
\]
The equality follows by inserting \(UV=E\) at each factor junction, using commutation of R with E and \(EU=U\), \(VE=V\). Conversely for any CPTP root \(B^n=\Psi\) on \(\mathcal A\), the map \(UBV\) is CPTP on \(M_d\), and
\[
                  (UBV)^n=U B^n V=U(V\Phi U)V=E\Phi E=\Phi ,
\]
using \(VU=I_{\mathcal A}\). These identities prove the exact order-by-order equivalence (5). In particular we did not assume that a root itself vanishes on the zero primary space; it can have a nilpotent restriction there, and the compression still works at every order.

By §4 the invertible channel \(\Psi\) has eventual period \(P_d^*\) since its total physical block dimension is at most d. Equivalence (5) transfers every statement about the order set back to \(\Phi\). If either of the first two prerequisites fails, we showed directly that the order set is finite, which is also eventually periodic with empty core for the period (2). Thus Theorem 1 is proved for every finite-dimensional quantum channel. Under 1–2, §4 says the reduced order set is unbounded exactly when \(\Psi\) factors as (4), proving Theorem 2. This establishes a qualitative classification without a Jordan restriction and with the canonical singular reduction. It preserves the finite exception possibility and makes no general algorithmic claim.

For context if **every** positive order occurs, the residue-zero specialization in §4 forces the limiting automorphism phase \(y_*\) to lie in \(H^\circ\), the connected torus; its generator may be absorbed into \(\overline B\) by a commuting automorphism one-parameter group giving a generator of CPTP semigroups on the reduced algebra. Thus \(\Psi\) is an ordinary semigroup exponential on \(\mathcal A\), and \(\Phi=Ue^L V\). This is consistent with the older all-order Denisov theorem and not asserted as a new all-order existence theorem. Our new result gives the exact structure of the order set up to finite exceptions and the unitary/block-automorphism twist needed when orders are merely unbounded.

## 6. Uniform absence of exceptional large orders on compact invertible families

There is a useful qualitative stability consequence of the proof. Fix a physical dimension d and a residue r modulo \(P_d^*\). Let \(\mathcal C_r\) be the set of channels having roots of **every** order in that residue. It is closed even in the full singular-inclusive channel space: for a fixed order n the map \(R\mapsto R^n\) on the compact CPTP set is continuous, so its image is compact; intersect these closed images over all positive n in the residue.

**Corollary.** On any compact family \(\mathcal K\) of invertible channels disjoint from \(\mathcal C_r\), the root orders belonging to residue r are bounded uniformly in \(\Phi\in\mathcal K\), although we do not give an effective bound.

If this failed, choose \(\Phi_n\in\mathcal K\) with roots \(R_n\) at orders \(n\to\infty\) in that residue. By compactness \(\Phi_n\to\Phi_\infty\in\mathcal K\) along a subsequence, and the limit remains invertible. Since \(|\det\Phi_n|\) is bounded below by a positive constant on \(\mathcal K\), the constants in the determinant-deficit estimate (9) are uniformly bounded. The proof in §§3–4 works unchanged with these varying targets: the conjugated target in (11) tends to \(W^{-1}\Phi_\infty W\) instead of the conjugate of a fixed target. All subsequent extractions, phase corrections, averaging and residue group arguments depend only on the fixed algebra and the uniform \(O(1/n)\) bound, and produce (25) for that limiting target. Consequently \(\Phi_\infty\in\mathcal C_r\), contradiction. This strengthens the individual finite-exception conclusion in (3), without asserting uniformity across rank-degenerating families or an effective cutoff.

## References

[Den88] L. V. Denisov, *Infinitely Divisible Markov Mappings in Quantum Theory of Probability*, Theory of Probability and its Applications 33(2) (1988), 392–395, DOI 10.1137/1133064, https://www.mathnet.ru/eng/tvp3613 . All-order factorization prior.

[WC08] M. M. Wolf and J. I. Cirac, *Dividing Quantum Channels*, Communications in Mathematical Physics 279 (2008), 147–168, DOI 10.1007/s00220-008-0411-y, https://arxiv.org/pdf/math-ph/0611057 . Theorem 7 determinant/Choi rigidity, §V all-order Denisov quote and distinct infinitesimal factorization theory.

[BC16] J. Bausch and T. S. Cubitt, *The complexity of divisibility*, Linear Algebra and its Applications 504 (2016), 64–107, https://pmc.ncbi.nlm.nih.gov/articles/PMC5465997/ . Finite-order decision antecedent.

[DZ23] D. Davalos and M. Ziman, *Quantum Dynamics is Not Strictly Bidivisible*, Physical Review Letters 130 (2023), 080801, DOI 10.1103/PhysRevLett.130.080801. Distinct unequal-factor question.

[BNPV10] R. Blume-Kohout, H. K. Ng, D. Poulin and L. Viola, *Information-preserving structures: A general framework for quantum zero-error information*, Physical Review A 82 (2010), 062306, DOI 10.1103/PhysRevA.82.062306, actual full PDF https://bpfoundations.org/qw2/2010_Blume-Kohout_Information_Preserving_Structures.pdf . Theorem 5, including the support-of-fixed-points restriction, and Appendix Lemmas 5.4–5.5 explicitly identify the fixed space with the distorted direct sum, giving (26). Its matrix-algebra dimension and state-distortion characterization are prior; (27)–(5) use that structure for the exact order-set compression.

[S27N] Blake Stone, *Exact eventual periodicity of quantum-channel root orders: a finite phase-character model for every nonderogatory channel*, January 1, 2027; earlier exact arithmetic and period theorem, https://github.com/blakestone-x/math/blob/8c3aed9fe04a8eae80195dfbe6aa291f5d32a1bb/Mathematical-Physics/WolfCirac-BauschCubitt-QuantumChannelRoots-NonderogatoryExactEventuallyPeriodicOrders-PhaseCharacterLattice-20270101/paper.md .

[S27I] Blake Stone, *The complete eventual-periodicity theorem for root orders of arbitrary invertible quantum channels*, January 1, 2027; prior arbitrary invertible \(M_d\) rotating-frame averaging proof, https://github.com/blakestone-x/math/blob/b297ea3fdfd1a5ad95f07e3a4268c315cf37837e/Mathematical-Physics/Denisov-WolfCirac-QuantumChannelRoots-ArbitraryInvertibleEventualPeriodicity-ResonantFrameAveraging-20270101/paper.md . The present proof extends it to finite direct sums, with a new block-normal form and exact singular compression.

[S26] Blake Stone, *Exact unital quantum channel divisibility is complete for the existential theory of the reals, even for entanglement-breaking inputs with positive definite Choi matrix*, Dec.25, 2026, https://github.com/blakestone-x/math/blob/main/Computer-Science/Bausch-Cubitt-All-Order-Doubly-Stochastic-Unital-Quantum-Divisibility-20261225/unital.md . Earlier exact fixed-order complexity on derogatory singular inputs, not an order-set result.

Direct current primary and broad own searches, including fresh raw WRS (14,045 entries) and AIRR (5,183 entries), found no matching full order-set or commuting-automorphism unbounded-order theorem. Prior all-order factorization, fixed-order complexity, fixed-space structure and earlier restricted theorems are explicitly credited. Independent cold reconstruction of the full theorem passed. All algebraic effective claims remain restricted to the separate nonderogatory paper.