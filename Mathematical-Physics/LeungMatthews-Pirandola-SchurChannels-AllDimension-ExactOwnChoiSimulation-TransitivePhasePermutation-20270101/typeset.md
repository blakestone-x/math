# Exactly which Schur channels can be simulated by their own Choi states?

## Transitivity of phase-permutation symmetries and a complete arbitrary-dimensional forward-LOCC classification in the nonsingular projector-Gram class

Blake Stone — January 1, 2027

## Abstract

Leung and Matthews asked in 2015 for a characterization of channels that can be implemented exactly from one copy of their own normalized Choi state and forward classical communication. We answer their question in arbitrary finite dimension for Schur multiplier (generalized dephasing) channels whose correlation matrix has nonsingular entrywise squared-modulus Gram matrix. This includes every positive definite correlation matrix, with arbitrary zero pattern and connected or disconnected support graph. Exact forward-LOCC simulation is possible if and only if the permutations preserving the correlation matrix up to diagonal phases act transitively on the basis labels. The proof does not assume a Bell measurement, unitary corrections, or channel covariance: a global equality case of Cauchy–Schwarz recovers componentwise phase-permutation isomorphisms from any successful deterministic protocol. Conversely a finite POVM constructed from a transitive group achieves exact simulation. We also give a four-dimensional positive definite example with equal Choi negativity marginal but no such protocol, exhibiting a strict limitation of the negativity test in higher dimension. Arbitrary two-way or complete-PPT simulation is not classified here.

## 1. Setting and statement

Fix \(d\ge2\). Let \(C\) be a \(d\times d\) Hermitian positive semidefinite matrix with \(C_{ii}=1\). The associated Schur channel is
\[
 {\cal N}_C(X)=C\odot X,\qquad
 J_C=(\operatorname{id}\otimes{\cal N}_C)(\Phi_d)
       =\frac1d\sum_{i,k=1}^d C_{ik}|ii\rangle\langle kk|,
 \quad |\phi_d\rangle=\frac1{\sqrt d}\sum_i|ii\rangle ,
\tag{1}
\]
where \(\Phi_d=|\phi_d\rangle\langle\phi_d|\) and \(\odot\) denotes entrywise matrix product. The Schur product theorem and the diagonal condition make this a completely positive trace-preserving (CPTP) channel. It fixes the computational basis states. Conversely a CPTP map fixing every computational basis pure state has diagonal Kraus operators, hence is of this form: for each \(i\) the positive sum of the Kraus outputs on \(|i\rangle\) is supported on its original one-dimensional line; each Kraus image lies on that line. This is the usual generalized-dephasing class.

Alice holds the actual arbitrary unknown input and the first register of one copy of \(J_C\); Bob holds its second register. They may apply arbitrary local quantum operations and send classical messages only from Alice to Bob. No additional shared entangled resource, invocation of the target channel, or quantum communication is allowed. Exact deterministic simulation means the resulting CPTP map from Alice's input to Bob's output equals \({\cal N}_C\) on all inputs, including all correlations with a reference. Local ancillas and shared classical randomness are permitted. This is the literal single-own-Choi forward simulation question of Leung–Matthews [1], not a simulation using a different program state or a particular restricted Bell correction protocol.

Define the finite phase-permutation symmetry group
\[
 G(C)=\left\{\pi\in{\mathfrak S}_d:
      \exists\,\eta_1,\ldots,\eta_d\in\mathbb C,\ |\eta_i|=1,\
 C_{ik}=\eta_i\overline{\eta_k}\,C_{\pi(i)\pi(k)}
                       \text{ for all }i,k\right\}.
\tag{2}
\]
It is a subgroup because phase relations compose under permutation and invert, and identity plainly belongs. Transitivity means that for each pair \(i,j\) some \(\pi\in G(C)\) satisfies \(\pi(i)=j\). It does not require a cyclic shift, pair-transitivity, or a sharply transitive subset.

Let
\[
 M(C)=(|C_{ik}|^2)_{i,k=1}^d .
\tag{3}
\]
This matrix is positive semidefinite as the Schur product \(C\odot\overline C\). It is the Gram matrix in Hilbert–Schmidt inner product of the rank-one projectors \(|f_i\rangle\langle f_i|\), where \(f_i=C^{1/2} e_i\) and \(e_i\) denotes the \(i\)-th coordinate unit vector. Thus \(M(C)\) is positive definite exactly when those projectors are linearly independent over \(\mathbb C\). In particular \(C\succ0\) implies \(M(C)\succ0\): the vectors \(f_i\) then form a basis, and \(\sum_i a_i|f_i\rangle\langle f_i|=C^{1/2}\operatorname{diag}(a)C^{1/2}=0\) forces every \(a_i=0\). The hypothesis on \(M\) is weaker and allows certain singular correlation matrices.

**Theorem 1.** Suppose \(M(C)\succ0\). Then the following are equivalent:

1. One copy of \(J_C\) permits exact deterministic simulation of \({\cal N}_C\) by arbitrary forward-only LOCC.
2. The group \(G(C)\) defined by (2) is transitive.

When (2) holds, one can use a finite rank-one POVM on Alice's input and Choi register and one message followed by a unitary correction at Bob; in fact the affirmative construction holds for *every* correlation matrix \(C\), independently of (3).

The necessity includes **all positive definite \(C\)**, whether its off-diagonal entries are zero or not. In particular it is not limited to a full support complete graph, or to specially chosen symmetric or real channels. The result says nothing about necessity of transitivity when \(M(C)\) is singular, or about the stronger allowance of arbitrary Bob-to-Alice communication. We also prove a more explicit componentwise consequence in the course of the proof.

**Corollary 2.** Under the hypotheses and operation class of Theorem 1, suppose the nonzero support graph of \(C\) (vertices \(1,\ldots,d\), edges \(i\ne k\) with \(C_{ik}\ne0\)) has more than one connected component. Exact deterministic simulation is possible precisely when all components are phase-permutation isomorphic and the phase-permutation automorphism group of each component is transitive. In particular components of unequal cardinalities immediately obstruct it.

The group property in (2) is an exact finite algebraic test: for a given permutation compare all entry magnitudes and graph zeros. On each connected component, choose a spanning tree to determine phases relative to one free common phase. The remaining edges verify or violate the identity in (2), and phases for separate components may be chosen independently. Thus Theorem 1 is a classification by finite data of \(C\), not merely a proposed optimization over arbitrary LOCC protocols.

## 2. Exact rank-one insertion reduction

Every deterministic forward-only LOCC protocol collapses to Alice's POVM on her input \(S\) and the first Choi register \(A\), followed by a Bob channel depending on her full transcript. Classical randomness can be incorporated into the outcome, and Alice's remaining local registers are discarded. Refine her effects into rank-one matrices, letting Bob retain the same channel on each refinement. With the convention
\[
 |D\rangle\rangle=\sum_{i,j=1}^d D_{ji}|i\rangle_S|j\rangle_A ,
\]
a refined effect \(|m_x\rangle\langle m_x|\) determines an insertion matrix \(A_x\) by
\[
 |m_x\rangle=\sqrt d\,|\overline {A_x}\rangle\rangle,
 \qquad
 (\langle m_x|\otimes I)(z\otimes|\phi_d\rangle)=A_x z .
\tag{4}
\]
The second identity follows by expanding the maximally entangled vector. Since Alice's measurement and \({\cal N}_C\) on the second half act on different registers, the actual branch on input matrix \(X\) before Bob is \({\cal N}_C(A_x X A_x^\ast)\). Deterministic POVM completeness gives
\[
 \sum_x |A_x\rangle\rangle\langle\langle A_x|=I_{d^2}/d.
\tag{5}
\]
In particular, writing \(a^x_{ji}=(A_x)_{ji}\),
\[
 \sum_x |a^x_{ji}|^2=1/d\quad\text{for every }i,j,\qquad
 \sum_x\sum_j|a^x_{ji}|^2=1\quad\text{for every }i .
\tag{6}
\]
This applies to arbitrary rank-one refined measurement effects, not just mutually orthogonal ones or unitary insertions.

Write \({\cal B}_x\) for Bob's trace-preserving CP correction. Exact simulation gives the identity of CP maps
\[
 \sum_x {\cal B}_x\circ{\cal N}_C\circ T_{A_x}={\cal N}_C,
 \qquad T_D(X)=DXD^\ast .
\tag{7}
\]
All sums below can equally be integrals for arbitrary measurable outcome instruments. For completeness a finite positive trace measure dominates Alice's finite-dimensional POVM; positive operator densities give (5), and rank-one refinement can be chosen measurably, for instance by the columns of the positive square root of each density. Bob's finite-dimensional CPTP density is an outcome-dependent channel. All positive sums and equality cases are then almost-everywhere statements of ordinary integrals, since there are only finitely many coordinate pairs. Measurable Stinespring isometries may be chosen by taking the canonical Kraus columns of the positive square root of Bob's Choi matrix, with one common environment dimension. We use sum notation. This removes any artificial finite-alphabet restriction.

## 3. Pure basis outputs and disjoint insertion supports

Fix an outcome \(x\), temporarily suppressing its superscript. Let \(a_i=Ae_i\) be the \(i\)-th insertion column, \(D_i=\operatorname{diag}(a_i)\), and let \(S_i=\{j:a_{ji}\ne0\}\). The unnormalized state before Bob on basis input \(i\) is
\[
 {\cal N}_C(a_i a_i^\ast)=D_i C D_i^\ast.
\tag{8}
\]
Its range \(R_i=\operatorname{Ran}(D_i C^{1/2})\) is contained in the coordinate span of \(S_i\). Indeed \(\operatorname{Ran}(F F^\ast)=\operatorname{Ran}F\) for finite-dimensional \(F\). By exactness (7) on \(|i\rangle\langle i|\), every positive branch output is supported on \(\mathbb C e_i\). If \(a_i\ne0\), its branch trace is \(\|a_i\|^2\) by trace preservation of both \({\cal N}_C\) and \({\cal B}_x\).

Choose a Stinespring isometry \(V\) of \({\cal B}_x\), with Bob's output first and an unobserved environment second. Purity of that branch output implies
\[
 V R_i\subset \mathbb C e_i\otimes E_i
\tag{9}
\]
for an environment subspace \(E_i\), defined as the exact second-factor image of \(R_i\). To see (9), apply the positive matrix (8) and use zero trace on the orthogonal output complement; every vector of its support is mapped into \(e_i\otimes E\). Since \(V\) is an isometry, distinct \(R_i,R_k\) are orthogonal, as their images lie in orthogonal first-factor subspaces.

This implies
\[
 C^{1/2}D_i^\ast D_k C^{1/2}=0\qquad(i\ne k).
\]
Its left side is \(\sum_j \overline{a_{ji}}a_{jk}|f_j\rangle\langle f_j|\), with \(f_j\) as after (3). The Gram condition \(M(C)\succ0\) gives linear independence of the projectors, forcing \(\overline{a_{ji}}a_{jk}=0\) for each \(j\). Thus
\[
 S_i\cap S_k=\varnothing\qquad(i\ne k).
\tag{10}
\]
For positive definite \(C\), (8) already has range exactly the coordinate span of \(S_i\), so (10) also follows immediately from orthogonality. The projector-Gram argument is what permits the additional singular \(C\).

For use in both cases let \(P_i\) be the orthogonal projection onto \(R_i\). Factor the isometry on \(R_i\) as \(V|_{R_i}=|i\rangle\otimes W_i\), where \(W_i:R_i\to E_i\) is an isometry onto \(E_i\). For \(j\in S_i\) put
\[
 u^x_{ij}=W_i P_i e_j .
\]
These are not necessarily unit vectors when \(C\) is singular, but they form a Parseval frame of \(E_i\):
\[
 \sum_{j\in S_i}|u^x_{ij}\rangle\langle u^x_{ij}|=P_{E_i},
                   \qquad \|u^x_{ij}\|\le1 .
\tag{11}
\]
Here \(P_{E_i}\) is the orthogonal projection onto that environment subspace; the formula uses \(R_i\subset\operatorname{span}\{e_j:j\in S_i\}\). When a support is empty its frame is empty. For positive definite \(C\) the frame is already an orthonormal basis; we will show the same for every nonzero support in a valid simulation under (3).

## 4. Global equality of the correlation coefficient estimates

Take an arbitrary pair of input indices \(i,k\) (allowing \(i=k\)). The \(x\)-branch before Bob on \(|i\rangle\langle k|\) is
\[
 D_i C D_k^\ast.
\]
This matrix has range in \(R_i\) and adjoint range in \(R_k\), since it factors through \(C^{1/2}\). Hence we can insert \(P_i,P_k\) on its left and right before applying \(V\), and trace out the environment using (9). The exact coefficient in (7) becomes
\[
 C_{ik}
   =\sum_x\sum_{\substack{j\in S_i^x\\ \ell\in S_k^x}}
       a^x_{ji}\,\overline{a^x_{\ell k}}\,
       C_{j\ell}\,
           \langle u^x_{k\ell},u^x_{ij}\rangle .
\tag{12}
\]
The inner product is conjugate-linear in its first argument.

Use one Cauchy–Schwarz inequality over the full triples of outcome and two support indices, defining
\[
\begin{split}
 U_{ik}&=\sum_x\sum_{j\in S_i^x}|a^x_{ji}|^2
                                \sum_{\ell\in S_k^x}|C_{j\ell}|^2,\\
 V_{ik}&=\sum_x\sum_{\ell\in S_k^x}|a^x_{\ell k}|^2
                 \sum_{j\in S_i^x}
                   |\langle u^x_{k\ell},u^x_{ij}\rangle|^2.
\end{split}
\]
By the frame identity (11), the innermost sum in \(V\) is
\(\|P_{E_i^x}u^x_{k\ell}\|^2\le1\). Therefore (6) gives
\[
 |C_{ik}|^2\le U_{ik} V_{ik}\le U_{ik},\qquad
 V_{ik}\le1 .
\tag{13}
\]
Now sum (13) over all ordered pairs \(i,k\). Disjoint supports (10) and completeness (6) imply
\[
\begin{aligned}
 \sum_{i,k}|C_{ik}|^2
 &\le\sum_{i,k}U_{ik}\\
 &=\sum_{x,i}\sum_{j\in S_i^x}|a^x_{ji}|^2
                      \sum_{\ell\in\bigcup_k S_k^x}|C_{j\ell}|^2\\
 &\le\sum_{i,j}\left(\sum_x|a^x_{ji}|^2\right)
                      \sum_\ell |C_{j\ell}|^2
   =\sum_{j,\ell}|C_{j\ell}|^2 .
\end{aligned}
\tag{14}
\]
The first and last members are identical. The estimates are finite and nonnegative; every pair inequality is therefore an equality, including the one for each zero \(C_{ik}\):
\[
 U_{ik}=|C_{ik}|^2,\qquad
 C_{ik}\ne0\ \Longrightarrow\ V_{ik}=1.
\tag{15}
\]
In particular \(V_{ii}=1\). By (6) and the diagonal case of (11)–(13), for every nonzero \(a^x_{ji}\) this forces
\(\|u^x_{ij}\|=1\): \(V_{ii}=\sum_x\sum_{j\in S_i}|a^x_{ji}|^2\|u^x_{ij}\|^2\), while the same sum without the squared norm is one. Since \(W_i\) is an isometry, each such norm equals \(\|P_i e_j\|\). It follows that \(e_j\in R_i\) on every used coordinate \(j\). Thus \(R_i\) is actually the coordinate span of \(S_i\), and the frame in (11) is an orthonormal basis. This step justifies the subsequent proof equally for all matrices satisfying (3), not only positive definite \(C\).

For every \(i,k\) with \(C_{ik}\ne0\), the equality of \(V_{ik}\) with one and (6) give for all nonzero insertion coordinates \(\ell\in S_k^x\)
\[
 \sum_{j\in S_i^x}
       |\langle u^x_{k\ell},u^x_{ij}\rangle|^2=1.
\tag{16}
\]
The reversed pair \((k,i)\) yields the reversed identity. In particular if \(S_i^x\) is nonempty then so is \(S_k^x\), and the two environment spans \(E_i^x=E_k^x\) coincide since the displayed sums are projection norms equal to one. For the same nonzero pair \(i,k\) the complex Cauchy–Schwarz equality in (12)–(13), with \(V_{ik}=1\), is the pointwise proportionality
\[
 a^x_{ji}\,C_{j\ell}
    = C_{ik}\,a^x_{\ell k}
         \langle u^x_{ij},u^x_{k\ell}\rangle ,
       \qquad j\in S_i^x,\quad \ell\in S_k^x .
\tag{17}
\]
Indeed in (12) take the first array \(a_{ji}C_{j\ell}\) and the conjugate of the second array \(a_{\ell k}\langle u_{ij},u_{k\ell}\rangle\); its squared norm is \(V=1\), so the scalar is exactly the inner product \(C_{ik}\). For \(C_{ik}=0\) we instead use \(U_{ik}=0\), giving the zero-pattern property
\[
 C_{j\ell}=0\qquad (j\in S_i^x,\ \ell\in S_k^x)
       \quad\text{whenever }C_{ik}=0 .
\tag{18}
\]
All these facts hold simultaneously for every coordinate pair at every outcome (up to a single common null set in the integral case).

## 5. Components and recovery of phase-permutation isomorphisms

Form the graph \(\mathcal G\) on the \(d\) coordinate labels, with an undirected edge \(i\text{--}k\) for \(i\ne k\) and \(C_{ik}\ne0\). Its connected components are precisely the diagonal blocks of \(C\) after a simultaneous basis permutation. We use this same graph for input and output coordinate labels.

Fix any outcome \(x\) and any used entry \(a^x_{ji}\ne0\). Let \(\alpha\) be the input component containing \(i\), and \(\beta\) the coordinate component containing \(j\). We claim
\[
 |\beta|\ge|\alpha|.
\tag{19}
\]
For each graph neighbor \(k\) of \(i\), (16) in the reverse order ensures that the unit environment vector \(u^x_{ij}\) has a nonzero inner product with at least one \(u^x_{k\ell}\) for \(\ell\in S_k^x\). Equation (17) then implies \(C_{j\ell}\ne0\), since all three factors \(C_{ik},a^x_{\ell k},\langle u_{ij},u_{k\ell}\rangle\) on the right are nonzero. Thus \(\ell\in\beta\). Repeat the argument along any finite path in the input component \(\alpha\). It shows that for each vertex \(k\in\alpha\), the coordinate support \(S_k^x\) intersects \(\beta\). These supports are pairwise disjoint by (10), implying (19). This works also for isolated vertices, whose cardinality is one.

By (6), for every \(i,j\) there are outcomes with \(a_{ji}^x\ne0\) (a positive-measure set in the integral case). In particular choose \(i\) from a largest component of \(\mathcal G\) and \(j\) from a smallest one, and apply (19) to such an outcome. It follows that all components have the same cardinality \(m\). This conclusion is forced solely by the deterministic requirement and exact completeness; it was not assumed.

Return to an outcome with a used pair \(i,j\), and its two components \(\alpha,\beta\). Now \(|\alpha|=|\beta|=m\). The proof of (19) places at least one element of \(\beta\) in each disjoint support \(S_k^x\) for \(k\in\alpha\). The equal cardinalities show that it places **exactly one in each**, covering \(\beta\). Define the resulting bijection
\[
 \pi_\beta:\alpha\longrightarrow\beta,\qquad
 S_k^x\cap\beta=\{\pi_\beta(k)\}.
\tag{20}
\]
The chosen pair is sent correctly, \(\pi_\beta(i)=j\). No coordinate of \(\beta\) can be used by another input component in this outcome because the supports are disjoint.

Write \(b_k=a^x_{\pi_\beta(k),k}\ne0\) and \(v_k=u^x_{k,\pi_\beta(k)}\) for \(k\in\alpha\). These environment vectors have norm one by §4. For any edge \(k\text{--}h\) in \(\alpha\), (16) in reverse order gives
\[
 \sum_{\ell\in S_h^x}|\langle v_k,u^x_{h\ell}\rangle|^2=1 .
\]
When \(\ell\notin\beta\), \(C_{\pi_\beta(k),\ell}=0\) since different coordinate components have no connecting edges. From (17) and \(C_{kh}\ne0\), \(a^x_{\ell h}\ne0\), the corresponding inner product in this sum vanishes. The only remaining index is \(\ell=\pi_\beta(h)\) by (20). Consequently
\[
 |\langle v_k,v_h\rangle|=1
        \quad\text{on every edge of }\alpha.
\tag{21}
\]
Connectivity shows that all the \(v_k\) lie on one common unit environment line: \(v_k=\nu_k v\) with \(|\nu_k|=1\). This does not require different output components to use the same line.

Apply (17) on the edge \(k,h\) to the unique coordinate pair in \(\beta\):
\[
 b_k C_{\pi_\beta(k)\pi_\beta(h)}
       = C_{kh}\,b_h\,\overline{\nu_k}\nu_h .
\tag{22}
\]
Its absolute value and the reverse edge's identity give
\[
 |b_k|\, |C_{\pi_\beta(k)\pi_\beta(h)}|
    =|C_{kh}|\,|b_h|,\qquad
 |b_h|\, |C_{\pi_\beta(k)\pi_\beta(h)}|
    =|C_{kh}|\,|b_k|.
\]
All factors except phases are strictly positive, by (22). Dividing the relations yields \(|b_k|=|b_h|\) and equality of the two displayed correlation magnitudes. Connectivity implies that the \(|b_k|\) are a single positive constant on \(\alpha\); write \(b_k=b\,\zeta_k\) with \(b>0\) and \(|\zeta_k|=1\). Put \(\eta_k=\zeta_k\nu_k\). Rearranging (22) now yields
\[
 C_{kh}=\eta_k\overline{\eta_h}
                    C_{\pi_\beta(k)\pi_\beta(h)} .
\tag{23}
\]
For pairs \(k,h\) having \(C_{kh}=0\), relation (18) gives the corresponding zero on the right. For \(k=h\) the identity is automatic. Thus (23) holds for *every pair* of coordinates of the component \(\alpha\). The outcome produces a phase-permutation isomorphism, not just a graph homomorphism, from \(\alpha\) to \(\beta\).

For any ordered pair \(i,j\) choose an outcome with \(a^x_{ji}\ne0\) using (6). We have shown that its component isomorphism (20) maps \(i\) to \(j\). If the two components coincide, extend it by identity on all other components. If they are different, use (20) on \(\alpha\), its inverse on \(\beta\), and identity on the remaining components, with the corresponding inverse phases in (23). Because the cross-component correlations all vanish, the extended map is a global phase-permutation symmetry of \(C\), an element of \(G(C)\). Thus every \(i,j\) are connected by some element of \(G(C)\). This proves necessity of transitivity, including the precise disconnected case.

For a connected graph the argument simplifies: every nonzero outcome uses all \(d\) input and all \(d\) coordinate labels, so each accepted insertion is a scalar times a permutation with unit phases, and Bob's correction is unitary. The more general component proof above was needed in order not to assume this property for partially supported outcomes in disconnected graphs.

## 6. Exact finite implementation from transitivity

For any \(C\) and any \(\pi\in G(C)\), let \(\eta_{\pi,i}\) be phases realizing (2). Write \(P_\pi e_i=e_{\pi(i)}\), let \(\omega=e^{2\pi i/d}\), and take
\[
 Z_\ell e_i=\omega^{\ell(i-1)}e_i,
 \qquad \ell=0,\ldots,d-1.
\]
Suppose \(G=G(C)\) is transitive. Define the \(d|G|\) insertion matrices
\[
 A_{\pi,\ell}=\frac{1}{\sqrt{d|G|}}P_\pi Z_\ell ,
 \qquad \pi\in G,\quad \ell=0,\ldots,d-1 .
\tag{24}
\]
They have the exact POVM completeness (5). Indeed summing the vectorized outer products over \(\ell\) kills all terms with distinct input label \(i\) by the discrete Fourier sum, leaving
\[
 \sum_{\pi,\ell}|A_{\pi,\ell}\rangle\rangle
                          \langle\langle A_{\pi,\ell}|
    =\frac1{|G|}\sum_{\pi,i}|i,\pi(i)\rangle
                                      \langle i,\pi(i)|.
\]
For each \(i,j\) the number of group elements sending \(i\) to \(j\) is \(|G|/d\) by transitivity and orbit–stabilizer. Therefore the right side is \(I_{d^2}/d\). By (4) Alice performs a legitimate POVM and announces the outcome. This construction is allowed to have more than \(d^2\) outcomes. The resource is exactly her given Choi state.

On outcome \((\pi,\ell)\) Bob applies the unitary
\[
 U_{\pi,\ell}=\operatorname{diag}(\eta_{\pi,i}\omega^{-\ell(i-1)})_{i=1}^d
                                                 P_\pi^\ast .
\]
A direct calculation on the input matrix unit \(|i\rangle\langle k|\) shows that the effective branch channel is
\[
 U_{\pi,\ell}\,{\cal N}_C(A_{\pi,\ell} X A_{\pi,\ell}^\ast)
                             \,U_{\pi,\ell}^\ast
      ={\cal N}_C(X)/(d|G|).
\]
The phase mask is canceled and the remaining phase relation is precisely (2). There are \(d|G|\) outcomes, so their sum is the target channel exactly. This is ordinary forward-only LOCC with no extra resource. It uses standard covariance/teleportation algebra [1,3], but not the presumption that the usual Weyl shift must be a symmetry of \(C\). Necessity of the transitive symmetry class was derived from unrestricted protocols under (3).

Finally the group \(G(C)\) is transitive exactly when all graph components are phase-permutation isomorphic and each component's symmetry group is transitive: the forward implication follows by sending a vertex to each vertex of its own component or a different component, and restricting the global permutation. Conversely any such within-component symmetry or between-component isomorphism can be extended on disjoint components as in §5; their combination sends any \(i\) to any \(j\). This proves Corollary 2 and Theorem 1.

## 7. Consequences and a genuine higher-dimensional obstruction

If \(C\) is circulant, the cyclic permutation is a symmetry in (2), so the theorem reproduces the known Weyl-covariant sufficient class. If \(C\) is invariant up to phase under a noncyclic transitive permutation group, the possibly overcomplete POVM (24) still gives an exact deterministic simulator. If \(\mathcal G\) consists of components of different cardinality, no exact forward simulator is possible when (3) holds, even though a channel of the form (1) is always unital.

For an explicit obstruction which is not detected by the negativity-marginal condition, consider the \(4\times4\) correlation matrix defined by
\[
 C_{ii}=1,\qquad C_{1j}=r\quad(j=2,3,4),
 \quad C_{23}=r e^{\mathrm i/10},\
 C_{24}=r e^{2\mathrm i/10},\
 C_{34}=r e^{4\mathrm i/10},
 \qquad r=\frac1{10},
\tag{25}
\]
with lower-triangular entries filled by Hermitian conjugation. It is positive definite: the Hermitian off-diagonal part has operator norm at most \(3r<1\) by the row-sum bound. Its entire support graph is complete and every off-diagonal entry has absolute value \(r\).

Under a phase-permutation relation (2), the complex product \(C_{ij}C_{jk}C_{ki}\) around an oriented triangle is invariant under the induced relabeling; the diagonal phases cancel. Its real part is also invariant under orientation reversal, hence is an invariant of the unordered triple. For (25), the four unordered three-element sets have these real parts equal to \(r^3\) times
\[
 \cos(1/10),\quad \cos(2/10),\quad
 \cos(4/10),\quad \cos(3/10).
\]
They are pairwise distinct because cosine is strictly decreasing on \((0,\pi)\). The last angle is \(1/10+4/10-2/10=3/10\). A permutation preserving these real parts fixes every three-element subset of the four labels, and hence fixes their singleton complements. Thus \(G(C)\) is trivial, not transitive. By Theorem 1 this unital channel does **not** have deterministic exact forward-only own-Choi simulation.

For a Schur channel, the partial transpose of (1) has one positive eigenvalue \(1/d\) on \(|ii\rangle\) for each \(i\), and on the two-dimensional pair space \(\operatorname{span}\{|ik\rangle,|ki\rangle\}\) it has eigenvalues \(\pm|C_{ik}|/d\) for \(i\ne k\). In the nonzero case the negative eigenvector has equal Schmidt probabilities on those two labels. If \(K=J_C^{\Gamma}\), its negative-part first marginal is diagonal with entries
\[
 \left(\operatorname{tr}_B K_-\right)_{ii}
                =\frac1{2d}\sum_{k\ne i}|C_{ik}|.
\tag{26}
\]
This is a scalar multiple of the identity for (25), so the general necessary negative-part marginal condition from the companion [2] (valid for every deterministic complete-PPT own-Choi simulation) is satisfied. Nevertheless exact forward simulation is ruled out by the full phase symmetry obstruction. We do **not** infer from (25) that an unrestricted two-way or complete-PPT simulation is impossible; the example distinguishes the tests only for exact forward simulation.

By contrast a generic positive definite correlation matrix has no nontrivial modulus-preserving permutation already. For example, if all its real off-diagonal magnitudes are independent continuously sampled in a sufficiently small interval, the magnitudes of different unordered edges are all distinct almost surely; for \(d\ge3\) fixing every edge fixes every vertex. Theorem 1 gives an exact deterministic no-go for that generic full-rank generalized-dephasing family. Condition (25) shows that obstructions remain even when this simple magnitude test has maximum symmetry.

## 8. Sources, prior scope, and limitations

[1] D. Leung, W. Matthews, *On the power of PPT-preserving and non-signalling codes*, IEEE Trans. Inf. Theory 61 (2015), 4486–4499, https://arxiv.org/abs/1406.7142v2. Actual arXiv v2 pp. 10 and 13 explicitly request the full exact channel characterization using one own Choi state and forward classical communication; Eqs. (54)–(56) show ordinary teleportation covariance sufficient. We answer this question for the class (1),(3), outside the equal-input-output-dimension-two restriction of [2], and do not assert an unrestricted-dimensional arbitrary-channel classification.

[2] B. Stone, *Exact simulation of a qubit channel from one copy of its own Choi state: a complete two-dimensional answer to Leung–Matthews, and a quantitative negativity obstruction*, January 1, 2027, https://github.com/blakestone-x/math/blob/966979f58f12da35eff93bc8905f63f44a0963a0/Mathematical-Physics/LeungMatthews-Pirandola-QubitChannels-ExactOwnChoiSimulationClassification-QuantitativeNegativityObstruction-20270101/paper.md . The companion establishes the deterministic unital-or-entanglement-breaking classification for all qubit-to-qubit channels, plus a general negativity-marginal necessary condition. Equation (26) compares the present stronger forward-Schur test to that antecedent, not a claim to rediscover the negativity condition.

[3] S. Pirandola, R. Laurenza, C. Ottaviani and L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nat. Commun. 8 (2017), 15043, https://arxiv.org/abs/1510.08863. Actual Eq. (8) defines Choi-stretchability and Proposition 2 proves teleportation covariance sufficient; its Weyl-covariance and channel-simulation discussion is antecedent to the explicit covariance construction in §6, but not an arbitrary forward-LOCC necessity result for Schur multipliers.

[4] T. P. W. Cope, L. Hetzel, L. Banchi and S. Pirandola, *Simulation of non-Pauli channels*, Phys. Rev. A 96 (2017), 022323, https://arxiv.org/abs/1706.05384. Actual Definitions 3–5 distinguish Choi-stretchability and teleportation covariance, and their later theorem characterizes a specified noisy-teleportation model with an amplitude-damping Choi resource. That is not the unrestricted operation class in Theorem 1.

[5] S. Singh and N. Datta, *Detecting positive quantum capacities of quantum channels*, npj Quantum Inf. 8 (2022), 50, https://doi.org/10.1038/s41534-022-00550-2, arXiv:2105.06327v2. The generalized-dephasing (Hadamard/Schur multiplier) definition and channel capacity properties are classical; we do not claim their introduction, mixed-unitary classification, or a capacity formula here.

[6] K. Fang, *Entanglement cost of simulating qubit channels*, arXiv:2612.03467v1, December 2, 2026, https://arxiv.org/abs/2612.03467. Optimal pure-resource simulation and qubit entanglement cost are distinct from the exact own-Choi task. V. Singh and M. M. Wilde, *Two-way assisted quantum and secret-key capacities from bipartite state distillation*, arXiv:2612.25102v1, December 15, 2026, https://arxiv.org/abs/2612.25102, uses approximate marginal outputs across many independent runs with an input-dependent resource, also a different task.

Current primary-source queries for Schur, Hadamard and generalized-dephasing channels, Choi-stretchability, permutation covariance and phase-permutation automorphisms located the classical covariance conditions, capacity theory, different-resource constructions and unrelated mixed-unitary rank results, not a matching necessity theorem for arbitrary exact forward LOCC from one own-Choi state. Broad own-repository search and the raw WRS/AIRR semantic index checks were likewise screened. Adjacent WRS-P006293 concerns magic-resource CPWP simulation rather than LOCC, and AIRR's recent icosahedral Schur-channel result ARR-2026-3ZE93S0JK7811980 concerns mixed-unitary decomposition length, not own-Choi simulation. Our classification uses neither a restriction to Weyl covariance nor an assumption that Bob's correction is unitary. It remains expressly restricted to the projector-Gram nonsingularity condition for the necessity direction and the specified forward-only LOCC task.

Independent cold mathematical audit: four separate full reconstructions passed the projector-Gram support argument, projected frame and its diagonal equality upgrade, global all-pair Cauchy–Schwarz saturation, pathwise component cardinality and exact phase isomorphism, the finite POVM construction and the four-dimensional triangle invariant. The reproducible diagnostic `diagnostic.py` and its recorded `diagnostic.txt` test the dense phase-obstructed four-label matrix, a transitive four-label Klein-group matrix with noncyclic group, and a three-label rank-two correlation matrix whose projector Gram has rank three. The automorphism counts are respectively 1, 4 and 3; the largest POVM and Choi reconstruction residual in the affirmative cases is approximately 1.06 times 10^-16. These are numerical falsification checks, not substitutes for the proof.
