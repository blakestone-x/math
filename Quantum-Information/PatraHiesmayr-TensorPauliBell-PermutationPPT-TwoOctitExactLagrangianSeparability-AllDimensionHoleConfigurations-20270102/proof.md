# Permutation-PPT lattice Bell states on two octits are separable

**Verified theorem and exact finite certificate, 2027-01-02.** This extends the Patra–Hiesmayr two-ququart theorem to local dimension eight and isolates two all-dimensional classes of the finite-extreme-generator problem. The all-dimensional equivalence is not claimed.

## 1. Main statements and source

Let \(d=2^n\), \(V=\mathbb F_2^{2n}\) with its standard nondegenerate alternating form, and let \(P_v\) be the Hermitian tensor Pauli basis. On \(\mathbb C^d\otimes\mathbb C^d\), write
\[
 |\Phi\rangle=d^{-1/2}\sum_{j=1}^d |j,j\rangle,\quad
 B_v=(I\otimes P_v)|\Phi\rangle\langle\Phi|(I\otimes P_v),\quad
 \rho_p=\sum_{v\in V}p_v B_v.
\]
Here \(p\) is a nonnegative probability vector. A law is permutation-PPT if every permutation of its Bell coefficients gives a positive partial transpose. This is weaker than absolute PPT under all global unitaries. Let \(\mathcal S_n\) be the convex hull of all uniform laws on affine Lagrangian \(n\)-flats of \(V\). Every element of \(\mathcal S_n\) is a separable Bell-diagonal state.

**Theorem A (exact two-octit permutation rigidity).** For \(n=3\), every permutation-PPT tensor-Pauli Bell law belongs to \(\mathcal S_3\). Equivalently, for the eight-dimensional Pauli lattice basis on each party,
\[
 p_{(1)}+\cdots+p_{(28)}\le\tfrac12\quad\Longrightarrow\quad
 \rho_p\text{ is separable}
 \tag{1}
\]
where the entries are decreasingly ordered. The inequality is exactly equivalent to permutation-PPT. Consequently no absolutely PPT state diagonal in this particular Bell basis is entangled. No claim is made for arbitrary global-unitary conjugates, other Bell bases, or all bipartite density matrices.

**Theorem B (all-dimensional special configurations).** In every \(n\ge1\), the permutation-PPT polytope is the convex hull of normalized laws
\[
 q_{x,F}(x)=d+1-|F|,\qquad
 q_{x,F}(v)=
 \begin{cases}0&v\in F,\\1&v\notin F\cup\{x\},\end{cases}
 \qquad x\notin F,\quad |F|\le d,
 \tag{2}
\]
where the normalization is \(d^2+d-2|F|\). Every law (2) belongs to \(\mathcal S_n\) if the translated hole set \(F-x\) is pairwise symplectically orthogonal, or if every two distinct elements of \(F-x\) have symplectic pairing one. In particular every such law with at most two holes belongs to \(\mathcal S_n\). For arbitrary \(F\) and \(n\ge4\), membership remains open here.

**Exact antecedent.** A. Patra and B. C. Hiesmayr, *On the separability of Bell-diagonal states with absolutely positive partial transposition*, arXiv:2610.12000v1 (8 October 2026), https://arxiv.org/html/2610.12000v1. Their §IV proves the two-ququart permutation-PPT inequality (six largest coefficients), the five spectral vertex profiles in Lemma 5 (the dimension-four specialization of (2)), and a rational separable decomposition via thirteen affine-symplectic orbits. Their concluding §V explicitly proposes extending such criteria to other Bell families and higher dimensions. Theorem A extends the local dimension from four to eight, with 6031 stabilizer-of-origin hole-set orbits plus the zero-hole case. Their §III uses a different Weyl qutrit basis; we do not extend that part. The unconditional basis-specific results are distinct from arbitrary-dimensional absolute separability.

The previously published tensor-Pauli PPT composition theorem, https://github.com/blakestone-x/math/blob/838c640362ae34346015d73d03dd8e3d634675b1/Quantum-Information/Park-MullerHermes-TensorPauliPPTChannels-LogarithmicEntanglementBreakingIndex-ExactSchmidtNumberHalving-20270102/proof.md, develops the same affine-Lagrangian hull for a different task. We do not use its iterative channel composition result here.

## 2. Exact all-dimensional spectral reduction

Write \(v=(x,z)\in\mathbb F_2^n\times\mathbb F_2^n\), and \(e_v=(-1)^{x\cdot z}\). Then \(P_v^T=e_vP_v\) and \(P_vP_w=(-1)^{[v,w]}P_wP_v\), with \(e_{v+w}=e_ve_w(-1)^{[v,w]}\). Taking the partial transpose on the first system and writing \(S\) for the swap,
\[
 B_v^\Gamma=d^{-1}(P_v\otimes P_v)S.
\]
Indeed the maximally entangled projector has partial transpose \(S/d\), and conjugation by the Hermitian second-party unitary turns \(S\) into \((P_v\otimes P_v)S\). The Bell vector indexed by \(w\) is an eigenvector of \(S\) with eigenvalue \(e_w\), because \(S(I\otimes P_w)|\Phi\rangle=(I\otimes P_w^T)|\Phi\rangle\). It is also an eigenvector of \(P_v\otimes P_v\) with eigenvalue \(e_v(-1)^{[v,w]}\), by the maximally entangled transpose identity. Consequently
\[
 \rho_p^\Gamma|\Phi_w\rangle
  = d^{-1}\sum_v e_{v+w}p_v\,|\Phi_w\rangle .
 \tag{3}
\]
The number of minus signs in each row is
\[
 M=\#\{(x,z):x\cdot z=1\}= (d-1)d/2 .
\]
All rows have that same number of minus signs, and arbitrary coefficient permutations allow any \(M\) coefficients to occupy them, even in a single fixed row. Therefore permutation-PPT is exactly \(\sum_{i\le M}p_{(i)}\le1/2\).

For completeness the affine Lagrangian supports give separable laws directly. A linear Lagrangian \(L\) has \(d\) mutually commuting Hermitian Paulis. The unitarity and Hilbert–Schmidt orthogonality of these Paulis show that their complex linear span is a \(d\)-dimensional maximal abelian matrix algebra. Its simultaneous eigenspaces are one-dimensional, so there is an orthonormal eigenbasis \(\{u_j\}\). The Bell states supported by \(L\) span the same \(d\)-dimensional subspace as \(\{\bar u_j\otimes u_j\}\), because vectorization maps the abelian algebra to exactly that latter subspace. The sum of projectors in either orthonormal basis is the same orthogonal projection. Thus the uniform law on \(L\) is \(d^{-1}\sum_j|\bar u_j\otimes u_j\rangle\langle\bar u_j\otimes u_j|\). A translate of \(L\) is obtained by applying a single second-party Pauli unitary, so also separable. Convex combinations remain separable.

## 3. Complete convex reduction to one spike and a small forbidden set

Set \(N=d^2\) and \(M=d(d-1)/2\), so \(N-2M=d\). Let \(u_j\) denote the sorted probability vector uniform on its first \(j\) entries, zero on the remainder. These \(N\) vectors are the vertices of the ordered probability simplex: explicitly \(p=\sum_{j=1}^N j(p_j-p_{j+1})u_j\) with \(p_{N+1}=0\). The coefficients are nonnegative and sum to one. In these simplex coordinates the permutation-PPT halfspace is linear, with value \(s_j=\sum_{i=1}^M (u_j)_i =1\) if \(j\le M\), and \(M/j\) otherwise. Thus its ordered-polytope vertices are among the simplex vertices \(u_j\), \(j\ge2M\), and the unique intersections of the boundary with simplex edges \(u_i,u_j\) for \(i<2M<j\). This elementary fact follows from a basic feasible solution of two linear equalities in nonnegative simplex coordinates (at an active halfspace vertex at most two coordinates can be nonzero).

If the low support endpoint of the edge satisfies \(i\ge M\), the intersection has constant first \(i\) coordinates equal to \(1/(2M)\), since its first \(M\) coordinates are all equal and sum to \(1/2\). Such a vector belongs to the capped simplex \(p_v\le1/(2M)\), whose vertices are the uniform laws on arbitrary \(2M\)-element subsets: every vertex must have at most one coordinate strictly between zero and the cap, and the integral mass forces it to have none. These are (2) with \(|F|=d\) (spike weight one).

For an edge with \(i\le M\), \(j>2M\), denote the support of size \(j\) by \(A\), its top subset of size \(i\) by \(I\), and \(F=V\setminus A\), \(t=N-j<d\). Its coordinates outside \(A\) are zero, on \(A\setminus I\) they equal \(c\), and on \(I\) they equal \(c+b/i\), where \(b\ge0\) is the total extra top mass. The total probability and the halfspace equality give
\[
 jc+b=1,\qquad Mc+b=\frac12,
 \quad c=\frac1{2(j-M)}=\frac1{N+d-2t},\quad b=\frac{d-t}{N+d-2t}.
\]
Hence it is the equal mixture over \(x\in I\) of the normalized laws (2). For a simplex vertex \(u_j\) with \(j\ge2M\), its uniform law on \(A\) is likewise the average of the normalized (2) over all \(x\in A\); each summand has the same normalization and its extra weight is averaged uniformly. Thus the permutation-PPT polytope in the full labelled probability space is contained in the convex hull asserted. Conversely every (2) is itself permutation-PPT, since its largest \(M\) coefficients have unnormalized sum \(d+1-t+M-1=M+d-t=(N+d-2t)/2\). This establishes equality exactly in every \(n\). For \(d\ge4\) these are in fact exactly the vertices, generalizing Patra–Hiesmayr Lemma 5: if \(t<d\), all constraints given by an \(M\)-subset of the positive support containing the unique spike are active. In any convex decomposition of this law, these constraints and the prescribed zeros must remain equalities in each summand. Exchanging two nonspike positive coordinates in two such subsets forces their entries to be equal in each summand (here \(M-1\ge1\), and the support has at least \(2M\) points). The active halfspace constraint and total mass then determine the spike and the common low value uniquely. If \(t=d\), all \(M\)-subsets of the \(2M\)-point support are active, and swapping any two coordinates likewise determines the uniform law. Thus there are exactly \(N\sum_{t=0}^{d-1}\binom{N-1}{t}+\binom{N}{d}\) distinct vertices for \(d\ge4\), with the \(t=d\) spike choice immaterial. In dimension two the capped-simplex vertices suffice; the additional generators (2) need not be vertices.

Translation lets us take \(x=0\) in (2), henceforth writing \(q_F\) for the unnormalized law. It suffices to realize \(q_F\) as a positive linear combination of affine Lagrangian **indicators** (each has coordinate sum \(d\)); division by the total coordinate sum then yields a convex combination of their uniform laws. Symplectic linear transformations and affine translations preserve these flats, so membership may be checked on symplectic group orbit representatives of the nonzero hole sets when \(x=0\). The reduction does not require that every permutation preserve the family, and does not confuse permutation-PPT with absolute PPT.

## 4. Two exact arbitrary-dimensional constructions

### 4.1 Pairwise orthogonal holes

Let all pairs in \(F\) have zero symplectic pairing. Their span is isotropic, hence contained in some linear Lagrangian \(L_0\). Fix a complementary Lagrangian basis so \(V=L_0\oplus L_1\). Let \(I_0\) be the average of the indicators of all linear Lagrangians transverse to \(L_0\), and for \(y\in L_0\setminus\{0\}\), let \(I_y\) be the average of the indicators of all linear Lagrangians with intersection with \(L_0\) exactly the line \(\langle y\rangle=\{0,y\}\).

These averages exist. More specifically in \(L_0\oplus L_1\), every transverse linear Lagrangian is a graph \(u=A v\) of a symmetric \(n\times n\) binary matrix \(A\). For \(v\ne0\), \(A v\) is uniform in \(\mathbb F_2^n\) when \(A\) is uniformly symmetric: by a suitable basis transformation it suffices to put \(v=e_1\), in which case the first column of a uniformly symmetric matrix is uniform, with all other entries independent. This gives
\[
 I_0(0)=1,\quad I_0|_{L_0\setminus0}=0,\quad I_0(z)=1/d\quad(z\notin L_0).
\]
For \(I_y\), take the nondegenerate symplectic quotient \(y^\perp/\langle y\rangle\) and the descended Lagrangian \(L_0/\langle y\rangle\). The specified Lagrangians are exactly the lifts of transverse Lagrangians there, so the same counting in dimension \(2(n-1)\) gives
\[
 I_y|_{L_0}=1_{\{0,y\}},\qquad
 I_y(z)=\frac{2}{d}1_{\{[z,y]=0\}}\quad(z\notin L_0).
\]
The formula is valid also in the dimension-zero quotient (then no outside \(z\) can satisfy the condition).

Form the nonnegative Lagrangian incidence mixture
\[
 b=2I_0+\sum_{y\in L_0\setminus(F\cup\{0\})} I_y .
\]
On \(L_0\) this equals precisely \(q_F\): origin weight \(2+(d-1-|F|)=d+1-|F|\), allowed nonorigin points weight one, holes weight zero. For \(z\notin L_0\), the linear form \(y\mapsto [z,y]\) on \(L_0\) is nonzero because \(L_0^\perp=L_0\). Its kernel has \(d/2\) points, one of which is zero. Therefore
\[
 b(z)=\frac{2}{d}\left(1+\#\{y\in L_0\setminus(F\cup0):[z,y]=0\}\right)\le1.
\]
Moreover this is constant on each nonzero coset \(z+L_0\). The residual \(q_F-b\) on each such coset equals a nonnegative constant, and is zero on \(L_0\). Hence it is itself a nonnegative mixture of the parallel affine Lagrangian indicators \(1_{z+L_0}\). This proves the assertion.

### 4.2 Pairwise pairing-one holes

Let \(R\) be the number of linear Lagrangians, and sum all their indicators with common weight \((d+1)/R\). The origin receives \(d+1\), and each nonzero point receives one: the symplectic group is transitive on nonzero vectors, and the fraction of linear Lagrangians containing any such point is \((d-1)/(d^2-1)=1/(d+1)\) by double counting. This is \(q_{\emptyset}\).

For \(f\ne0\), delete all the linear Lagrangian terms containing \(f\). Their total weight is one, so the origin and \(f\) each lose one. On the remaining points \(y\in f^\perp\setminus\{0,f\}\), the deletion lowers the coefficient by \(1/(d/2+1)\), because quotienting by \(\langle f\rangle\) reduces the conditional incidence to the same fraction in symplectic dimension \(2(n-1)\). Outside \(f^\perp\) no coefficient is changed. Restore this last deficit on \(f^\perp\setminus\{0,f\}\) by adding the following positive mixture: take all affine cosets within \(f^\perp\) of all linear Lagrangians that contain \(f\), except the zero coset for each. Their support omits exactly the forbidden pair \(\{0,f\}\); the incidence sum is uniform on every other point of \(f^\perp\), either by the same quotient double count or by symplectic transitivity fixing \(f\). Normalize the mixture so the common restored value is \(1/(d/2+1)\). For \(d=2\) the remaining set is empty and nothing needs adding. The net operation therefore subtracts just \(\delta_0+\delta_f\).

If \(F\) has pairing one between every distinct pair, no linear Lagrangian contains two of its elements. Thus the deleted term families for each \(f\in F\) are disjoint, and the original linear Lagrangian coefficients remain nonnegative. The restored terms have support in \(f^\perp\setminus\{0,f\}\), which contains no other member of \(F\). Summing these independent operations subtracts \(|F|\delta_0+\sum_{f\in F}\delta_f\) from \(q_\emptyset\), exactly giving \(q_F\) as a nonnegative affine Lagrangian mixture. This proves the second all-dimensional assertion. With zero or one hole both constructions apply (in the zero case the original \(q_\emptyset\) average already suffices); with two holes the pairing is either zero or one, so the two classes cover it.

## 5. Complete exact two-octit orbit computation

We now describe a small finite enumeration with no numerical uncertainty in its checking. Work in \(V=\mathbb F_2^6\), identifying each vector with a six-bit unsigned integer in the natural symplectic split. For a finite ordered list \(f=(f_1,\dots,f_t)\) of distinct nonzero vectors define its Gram matrix \(G_{ij}=[f_i,f_j]\) and its entire binary relation space
\[
 K_f=\{a\in\mathbb F_2^t:\sum_i a_i f_i=0\}.
\]
The pair \((G_f,K_f)\), up to permutation of the \(t\) indices, classifies the symplectic linear orbit of the unordered hole set exactly. Indeed symplectic linear transformations preserve both data. Conversely, if a permutation of the list makes the data identical, then mapping the \(f_i\) to their corresponding vectors defines a well-defined linear isomorphism of their spans by equality of the relation kernels. Equality of Gram matrices makes this isomorphism preserve the restricted alternating forms (even if the span is degenerate). The symplectic Witt extension lemma extends it to an automorphism of the entire nondegenerate alternating space. For reference, this standard lemma can be seen by splitting off a nondegenerate paired subspace of the span, pairing the remaining radical basis with additional vectors in its nondegenerate complement, orthogonalizing those new pairs, and extending both resulting partial symplectic bases to full ones. It applies over \(\mathbb F_2\), with no quadratic refinement assumption.

A canonical byte string is computed by the accompanying C++ program as follows. For each vertex \(i\) first form its Gram graph degree and the count of relation masks of each Hamming weight that contain \(i\). Sort the resulting distinct signatures to give an invariant color of the vertices. Repeatedly refine by the previous color and the number of Gram-neighbors in every color class, stopping when the number of classes stabilizes (this is an invariant refining partition, so stabilization is exact). Enumerate all permutations respecting the final canonically ordered colors, encode the lower-triangular Gram bits in fixed-length groups, and then the entire sorted list of nonzero relation bit masks written in the same permutation. Take the minimum byte string. The initial and refined colors are invariant under all label permutations; any isomorphism respecting \(G,K\) maps each canonically ordered color class to itself. Therefore the computed string is a complete invariant: equal strings give an actual permutation matching both the Gram matrix and the relation kernel, and every symplectic equivalence gives equal strings. Permutations within classes are exhaustively enumerated, not sampled. There is no reliance on hash collision absence: an associative hash map is keyed by the complete strings and tests literal equality.

Start with the empty representative. For each size \(t-1\) representative, append every nonzero vector not already in it, compute the above invariant, and retain one representative per string. The representative lists are sorted to make the certificate deterministic. By induction this enumerates all orbits: every \(t\)-element set has a \((t-1)\)-element subset; an actual symplectic automorphism sends that subset to one of the previous representatives, and the remaining point is among the extensions tested. The canonical invariant then merges precisely the equivalent hole sets. The actual enumeration yields

| holes \(t\) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| linear symplectic orbits | 1 | 1 | 2 | 6 | 17 | 58 | 232 | 1005 | 4710 |

Thus 6031 nonempty-set orbits have to be checked. Notice that these are **origin-fixed** hole-set orbits after the spike has been translated to zero, not orbits under arbitrary coefficient permutations or under arbitrary affine transformations retaining no distinguished point.

Build all 135 linear Lagrangians by extending the zero subspace by one orthogonal vector at each of three steps, deduplicating the resulting subspaces by literal equality; translate each by every vector and deduplicate to obtain exactly 1080 affine Lagrangians. Order the resulting flats lexicographically by their ascending lists of labels. Every flat is checked independently in the rational verifier to be an affine isotropic subspace of cardinality eight.

For each representative \(F\) of size \(1\le t\le8\), the certificate is a finite list of triples \((j,a,b)\) with positive integers \(a,b\) and \(0\le j<1080\), asserting
\[
 q_F=\sum_{(j,a,b)}(a/b)\,1_{A_j},
 \tag{4}
\]
where \(A_j\) is the corresponding affine flat in the fixed ordering. The verifier tests all 64 coordinate equalities in exact rational arithmetic, and checks positivity of every coefficient, uniqueness of each representative, completeness against the independent orbit enumeration, and validity of every flat. It does not run an optimizer and does not use any floating point.

An ordinary floating linear solver was used solely to locate candidate sparse rational mixtures (rational recovery followed by exact equalities, with exact linear algebra available if needed); no solver feasibility status is taken as evidence. The full immutable static gzip certificate is 2,154,541 bytes, SHA256
`71073fdcbfb0b772a98908fb0dcbb82e5fd5fd4be714e757ff2d75ad2e39e21e`.
Exact rational checking for all 6031 representatives succeeds. The largest reduced denominator among the displayed positive weights is 15,937,536, and the largest number of terms in a certificate is 61. The exact source SHA256 digests are `b20001596b4b3c4609d50883f51e6977260bc83f4f5a8806f16d15a706d1d124` (`enumerate_orbits.cpp`) and `9a16fdd57e7a2d22698e09f68224b274d74f5b0832c58cda90c4e341161a64ba` (`verify_certificates.py`). A fresh compilation and orbit re-enumeration gave identical eight sorted representative files, and the independent pure verifier accepted every certificate. The separate zero-hole distribution was already explicitly decomposed by the uniform linear Lagrangian incidence in §4.2.

To reproduce independently, generate the eight sorted orbit files and verify the static rational certificate:
```sh
g++ -O3 -std=c++20 enumerate_orbits.cpp -o enumerate_orbits
mkdir -p orbits
./enumerate_orbits orbits
python verify_certificates.py orbits certificates.jsonl.gz
```
The latter uses only the standard library and performs exact Fraction arithmetic. The certificate can alternatively be regenerated by the optional floating search followed exclusively by exact rational checks; the deposited static certificates are the input to the pure verifier.

It follows from (4) and symplectic invariance that every \(q_F\) in local dimension eight has an exact positive affine Lagrangian decomposition. Section 3 extends this to every permutation-PPT law, and §2 proves separability of the corresponding states. This proves Theorem A.

## 6. Scope and prior gate

This is a basis-specific separability theorem, not a claimed resolution of general absolute-PPT versus absolute-separability or of absolute Schmidt number. The all-d spectral polytope reduction and the two all-d hole configurations are included as structural mechanisms, not as an unsupported general-n conclusion.

Current independent direct source, WRS/AIRR native dual statement-only search, and own-tree checks: prior peer 17:14 UTC actual arXiv2610.12000v1 two-ququart §IV exact proof, WRS-P004323 actual unrelated nonstabilizer outputs of Pauli entanglement-breaking channels on 15 qubits (not a Bell-coefficient permutation property), P004422 unrelated two-qutrit distillation; AIRR 5408 and WRS 14045 cached then confirmed live index; no matching dimension-eight or general-n permutation-PPT Lagrangian theorem. Own actual immutable tree 475db1f complete Quantum, Mathematical-Physics, Linear-Algebra, Operator, Analysis aliases no matching theorem. Exact prior Patra–Hiesmayr and classical Pauli/finite symplectic facts are credited explicitly. Independent audits completed: root and both prior/discovery peers reconstructed all mathematical sections, HARD. Discovery independently reimplemented the canonical orbit algorithm with a different V8 representation and reproduced the eight counts and 6031 total. Prior and root independently replayed the static pure rational verifier, PASS. Root also freshly compiled the C++ orbit enumerator and checked that all eight generated orbit files were byte-identical, and verified all source and certificate hashes. No gap found.