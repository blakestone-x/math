# The remaining twisted clique-cycle circulants: full equality via symmetric transfer factorizations and complete Remark 4.9 classification

2 January 2027. Independently reconstructed and source-checked.

## Abstract

Duong, Kroschel, Riddell, Vander Meulen and Van Tuyl (2020), Remark 4.9, ask whether the maximum nullity and the zero forcing number coincide on the circulant family
\[
               C_{mn}(1,m,2m,\ldots,\lfloor n/2\rfloor m).
\]
They determine the zero forcing number for all parameters and establish equality when the number of clique layers \(m\) is four or six. In a separate manuscript we determine the complete three-layer formula, which gives strict inequality for every \(n\ge5\) and a 15-vertex counterexample. In this manuscript we settle all other layer counts: equality holds for \(m=2\) and every \(m\ge4\). The new large-layer constructions use exact symplectic transfer products with symmetric full-off-diagonal potentials, including five- and seven-layer factorizations and an identity insertion of length four. Combined with the separate three-layer result, this gives a full classification for every \(n\ge3,m\ge2\): equality holds outside the three-layer family with \(n\ge5\). All nullity bounds allow arbitrary signature, and the result concerns ordinary zero forcing, not PSD forcing.

## 1. Source, graph and theorem

The primary source is Linh Duong, Brenda K. Kroschel, Michael Riddell, Kevin N. Vander Meulen and Adam Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106, author PDF https://arxiv.org/pdf/1906.03079 . Their Theorem 4.3 (actual author PDF p.8) computes \(Z\) on this family, Theorems 4.5 and 4.7 (PDF pp.9–10) establish \(M=Z\) for four and six layers, and Remark 4.9 (PDF p.10) asks the general equality question for the same family. Their §6 general concluding question is whether equality holds for all circulants. Our separate result gives a negative answer already at order fifteen; the new other-layer equality theorem here completes the specific Remark 4.9 classification when combined with it. The distinct cycle-on-cycle torus problem in the paragraph after Remark 4.9 is not addressed here.

For integers \(n\ge3,\ m\ge2\), write
\[
          G_{m,n}=C_{mn}(1,m,2m,\ldots,\lfloor n/2\rfloor m).
\tag{1}
\]
As usual \(C_N(S)\) has vertex set \(\mathbb Z_N\) and an edge between distinct vertices exactly when their difference belongs to \(\{\pm s:s\in S\}\). The graph is connected because difference one is an edge. Divide its vertices into \(m\) groups by their residue modulo \(m\), writing a vertex as \(j+mi\) with \(0\le j<m,\ i\in\mathbb Z_n\). Every group is a clique of size \(n\) because all nonzero differences divisible by \(m\) are allowed. For \(m\ge3\), the only edges between groups are the perfect matchings between consecutive groups, pairing equal \(i\), and the wrap-around matching between the last and first groups, which cyclically shifts \(i\) by one because adding one to \(m-1+mi\) gives \(0+m(i+1)\). Denote by \(P\) the real cyclic permutation matrix with \(P_{i,i-1}=1\) (indices modulo \(n\)). With appropriate orientation of the cyclic layer ordering, the cross-blocks of a symmetric matrix are identity-pattern between consecutive layers and \(P\)-pattern in the bottom-left wrap block, transposed in the top-right. Reversing the internal cyclic indices if necessary exchanges \(P,P^{\mathsf T}\); the graph and claimed values are unchanged. For \(m=2\), the two matching patterns are distinct and both are present between the two clique groups; the off-diagonal block pattern is \(I+P\) (or its transpose after the same harmless relabeling). This exactly matches the torus product convention in the source, and the cyclic adjacency argument also covers the three-layer case where every pair of groups is consecutive but has only one of the indicated matchings.

Write \(M(G)\) for the maximum nullity of a real symmetric matrix whose off-diagonal entries are nonzero exactly at graph edges, with diagonal entries unrestricted. Write \(Z(G)\) for the ordinary zero forcing number, the smallest initial blue count allowing the rule that each blue vertex with exactly one white neighbor forces it blue. Recall the classical inequality \(M(G)\le Z(G)\), as used in the source: a kernel vector vanishing on the initial blue set must vanish on each forced vertex by the corresponding row equation, so kernel restriction to the forcing set is injective. The same upper bound holds for complex Hermitian maximum nullity if desired.

**Theorem 1.** For all stated parameters,
\[
       M(G_{m,n})=
       \begin{cases}
          n+1,&m=2,\\
          2n-\lfloor(n-1)/2\rfloor,&m=3,\\
          2n,&m\ge4 .
       \end{cases}
\tag{2}
\]
The source's Theorem 4.3 gives
\[
       Z(G_{m,n})=
       \begin{cases}
          n+1,&m=2,\\
          2n-1,&m=3,\\
          2n,&m\ge4 .
       \end{cases}
\tag{3}
\]
Thus the failure of equality occurs exactly when \(m=3,n\ge5\); the gap there is \(\lfloor(n-1)/2\rfloor-1\). All minimum ranks underlying (2) are also the same over unrestricted complex Hermitian matrices; the real symmetric constructions already attain them, and the lower bounds below remain valid for complex Hermitian matrices. No assertion of minimal counterexample order or of a universal characterization beyond (1) is made.

We prove the two-layer and every layer count at least four cases, using (3) as a prior theorem and the middle line of (2) from [T], not as a new zero forcing calculation. In particular the prior equality cases \(m=4,6\) are credited and our factor arguments include them only for a uniform construction. The exact \(m=3,n=3\) case is not a first equality claim where it follows from existing small-graph results.

## 2. The two-layer case

Choose the nonzero off-diagonal block \(E=I-P\), which has exactly the required two-matching support (the nonzero entries of \(I\) and \(P\) are disjoint since \(n\ge3\)). Its rank is \(n-1\) since the kernel of \(I-P\) consists of constant vectors. Factor
\[
                              E=U^{\mathsf T}V
\]
with \(U,V\in\mathbb R^{(n-1)\times n}\) of full row rank, by an ordinary full-rank factorization. Each column of \(U,V\) is nonzero, since \(E\) has no zero row or column. Choose a positive definite symmetric \((n-1)\times(n-1)\) matrix \(H\) for which every off-diagonal entry of \(U^{\mathsf T}HU\) and \(V^{\mathsf T}H^{-1}V\) is nonzero. Such a choice exists: for any two fixed nonzero vectors \(x,y\), the linear form on symmetric matrices \(H\mapsto x^{\mathsf T}Hy\) is not identically zero, because \(H=ww^{\mathsf T}\) with \(w\) having nonzero dot product with both makes it nonzero. Its zero set thus has empty interior in the open positive definite cone. The inversion map is a homeomorphism of that cone, so the same applies to each constraint with \(H^{-1}\). A finite union of these closed relative zero sets cannot fill the open cone. Then the block matrix
\[
                \begin{pmatrix}U^{\mathsf T}HU&E\\E^{\mathsf T}&
                        V^{\mathsf T}H^{-1}V\end{pmatrix}
\]
is the real PSD Gram matrix of columns \(H^{1/2}U,H^{-1/2}V\), with exactly graph \(G_{2,n}\), rank \(n-1\). Hence \(M\ge n+1\); (3) and \(M\le Z\) give equality also in the unrestricted Hermitian class.

## 3. The separately established three-layer case

Our independent companion [T] proves \(M(G_{3,n})=2n-\lfloor(n-1)/2\rfloor\) exactly: its lower rank bound uses an off-diagonal identity pivot to recover a weighted skew cycle and its upper bound uses the rotation-plane factorization of the cyclic shift, including an explicit integer rank-seven witness at fifteen vertices. We use that fully proved formula as a separate dependency only for the middle line of (2). The proof in the present manuscript for all the other layer counts is independent of its necessity or sufficiency construction.

## 4. At least four layers: transfer factorization

We construct a symmetric matrix of rank \(mn-2n\) for every \(m\ge4\). Write an \(n\)-component unknown vector \(x_j\) in each layer \(j\), and use off-diagonal matching blocks \(I_n\) between the consecutive layers and \(P\) in the wrap block in row last, column first, transposed in row first, column last. Choose arbitrary symmetric clique blocks \(-D_j\) with all their off-diagonals nonzero. The kernel equations are
\[
                        x_{j+1}=D_jx_j-x_{j-1},\qquad
                   x_{-1}=P^{\mathsf T}x_{m-1},\quad x_m=Px_0 .
\tag{16}
\]
This is exactly the block equation at every layer (including the two wrap equations, obtained by the given boundary convention). Define
\[
                         \mathcal T(D)=
                          \begin{pmatrix}D&-I\\I&0\end{pmatrix}.
\tag{17}
\]
It maps \((x_j,x_{j-1})\) to \((x_{j+1},x_j)\). The wrap conditions in (16) are equivalent to
\[
                    \mathcal T(D_{m-1})\cdots\mathcal T(D_0)
                                        =\operatorname{diag}(P,P)
\tag{18}
\]
as a sufficient identity for **every** initial pair \((x_0,x_{-1})\) to yield a kernel vector. Indeed if (18) holds, forward recursion gives \(x_m=Px_0,\ x_{m-1}=Px_{-1}\), satisfying both wrap equations, and all remaining equations hold by construction. The map from initial pairs to layer vectors is injective, since it includes \(x_0\) and \(x_{m-1}=Px_{-1}\). Thus the kernel has dimension at least \(2n\), and because (3) gives \(Z=2n\) for \(m\ge4\), exactly that dimension. It remains to produce (18) with all \(D_j\) symmetric and full off-diagonal support. When displaying products from left to right below, simply take their factors in reverse chronological order as \(D_{m-1},\ldots,D_0\).

We use the following exact prior from Duong et al. Lemma 4.4. For every \(n\ge3\) there is a real symmetric orthogonal circulant Hankel matrix \(A_0\) such that both \(A_0\) and \(A_0-PA_0\) have all entries nonzero. They give an explicit construction and check its row orthogonality. We import this precise lemma. A circulant Hankel matrix is characterized by cyclic reverse diagonals, equivalently its entries depend on the sum of the two indices modulo \(n\). Multiplying one by \(P\) or \(P^{\mathsf T}\) shifts this sum, hence still gives a symmetric circulant Hankel. For such a matrix \(D\), \(PD=DP^{\mathsf T}\), also verified entrywise or in the source. In addition, every symmetric ordinary circulant \(b\) commutes with every circulant Hankel: write the ordinary circulant as a polynomial in \(P\); its symmetry means this polynomial evaluated at \(P\) and at \(P^{-1}\) agrees, while the Hankel relation interchanges \(P,P^{-1}\), giving the commutation. A product of an ordinary circulant with a circulant Hankel is again a circulant Hankel (linearity and cyclic shifting suffice).

### 4.1 A general four-step factorization (including the prior four-layer case)

Suppose \(W\) is orthogonal, \(A\) is symmetric orthogonal, and \(WA=AW^{\mathsf T}\). Set
\[
              a=A,\quad b=A(I-W),\quad c=-W^{\mathsf T}A,
                                  \quad d=-W^{\mathsf T}b .
\tag{19}
\]
Direct multiplication gives
\[
                      \mathcal T(a)\mathcal T(b)
                               \mathcal T(c)\mathcal T(d)
                                     =\operatorname{diag}(W,W).
\tag{20}
\]
For clarity \(ab=I-W,\ bc=I-W\), \(a=W(-c)\) and \(b=-Wd\); insert these in the transfer product. More explicitly the first three transfer factors have blocks \((ab-I)c-a=0,\ I-ab=W,\ bc-I=-W,\ -b\); multiply by \(\mathcal T(d)\) and get exactly (20).

With \(W=P\), \(A=A_0\) from the source lemma, the matrices in (19) are symmetric, since they are circulant Hankel or scalar linear combinations and shifts of such matrices. They all have nonzero off-diagonals, indeed all entries are nonzero: \(A_0\), its shift \(-P^{\mathsf T}A_0\), \(b=A_0-P^{\mathsf T}A_0=-P^{\mathsf T}(A_0-PA_0)\) using \(A_0 P=P^{\mathsf T}A_0\), and its shift \(d\). This supplies (18) for \(m=4\), in agreement with the earlier theorem of Duong et al. The generalized form (20) will also handle a seven-layer construction.

### 4.2 Five layers

Fix \(d=A_0\) as above. Let \(b=\epsilon B_0\) where \(B_0=I+\beta\mathbf1\mathbf1^{\mathsf T}\) is symmetric ordinary circulant, \(\beta>0\) is chosen sufficiently small, and \(\epsilon>0\) is then chosen sufficiently small. It is invertible and has nonzero off-diagonals. Define
\[
           e=(I-P^{\mathsf T}b)d,\qquad
           c=b^{-1}(I-Pe),\qquad a=b^{-1}(I-Pd).
\tag{21}
\]
The matrices \(d,e,Pd,Pe\) are symmetric circulant Hankel, and they commute with \(b,b^{-1}\) where required because \(b\) is symmetric ordinary circulant. Hence \(a,b,c,d,e\) are all real symmetric. Their off-diagonals are all nonzero for the following sequential choices. \(d\) already has all entries nonzero. At \(\beta=0\), \(B_0^{-1}(I-Pd)=I-Pd\) has every off-diagonal nonzero since \(Pd\) has all entries nonzero. Choose small \(\beta>0\) preserving the finitely many strict off-diagonal conditions; then \(a=\epsilon^{-1}B_0^{-1}(I-Pd)\) has these nonzero entries for all \(\epsilon>0\). As \(\epsilon\to0\), \(e\to d\), and \(\epsilon c=B_0^{-1}(I-Pe)\to B_0^{-1}(I-Pd)\). Thus small positive \(\epsilon\) makes all off-diagonals of \(e,c\) nonzero as well, while \(b\) has off-diagonals \(\epsilon\beta\ne0\).

We check the exact product, not only its zero/nonzero pattern. From (21) and \(d^2=I\),
\[
 \begin{gathered}
       ab=I-Pd,\quad bc=I-Pe,\quad
       ed=I-P^{\mathsf T}b,\quad de=I-bP,\quad b=P(I-ed).
 \end{gathered}
\tag{22}
\]
The transposed identity uses symmetry of \(b,d,e\). Also
\[
 \begin{split}
       Pdc&=P b^{-1}d(I-Pe)\\
           &=b^{-1}Pd-b^{-1}de
            =b^{-1}Pd-b^{-1}+P ,
 \end{split}
\]
since \(dP=P^{\mathsf T}d\) and \(b\) commutes with \(P,d\). Therefore \(a=P(I-dc)\). The first three transfer factors consequently have blocks
\[
           (ab-I)c-a=-P,\quad I-ab=Pd,\quad
                                  bc-I=-Pe,\quad -b.
\]
Multiply by \(\mathcal T(d)\mathcal T(e)=\begin{pmatrix}de-I&-d\\e&-I\end{pmatrix}\). The top-left block is \(P\), top-right zero, bottom-right \(Ped+b=P\), and bottom-left \((-Ped+P-b)e=0\) by (22). Thus 
\[
                   \mathcal T(a)\mathcal T(b)\mathcal T(c)
                          \mathcal T(d)\mathcal T(e)
                                      =\operatorname{diag}(P,P).
\tag{23}
\]
This proves the five-layer case.

### 4.3 Six layers (a short alternative to the prior case)

If \(D\) is a symmetric involution (\(D^2=I\)), direct multiplication gives
\[
                         \mathcal T(-D)^3=\operatorname{diag}(D,D).
\tag{24}
\]
Choose a symmetric orthogonal circulant Hankel \(B=A_0\), and \(C=PB\). Both are symmetric orthogonal (hence involutions), with all entries nonzero (cyclic shifting preserves nonzero entries). Since \(CB=P\), using (24) gives \(\mathcal T(-C)^3\mathcal T(-B)^3=\operatorname{diag}(P,P)\). This is a six-step solution, compatible with the source's prior six-layer result.

### 4.4 Seven layers

Retain \(B\) as a symmetric orthogonal circulant Hankel with all entries nonzero, replacing it by \(-B\) if necessary, so that its \(+1\) eigenspace has dimension at least two. This is possible because \(n\ge3\) and the two eigenspace dimensions sum to \(n\). Put \(C=PB\), which is again symmetric orthogonal with all entries nonzero.

Choose a unit vector \(u\) in the \(+1\) eigenspace of \(B\), with every coordinate nonzero, and such that \(BA\) has nonzero off-diagonals for \(A=I-2uu^{\mathsf T}\). Such a choice exists by the following elementary sphere argument. Every coordinate functional on the plus eigenspace is nonzero because its orthogonal projector is \((I+B)/2\), whose off-diagonal entries are nonzero; a coordinate vanishing on that space would make the corresponding projector row zero. Thus one can avoid the finitely many coordinate hyperplanes. For \(i\ne j\), the entry \((BA)_{ij}=B_{ij}-2u_i u_j\) is not identically zero on the unit sphere of the eigenspace: in a space of dimension at least two there is a unit vector with \(i\)-th coordinate zero, and then this entry is \(B_{ij}\ne0\). The zero set of this quadratic expression on the sphere has empty relative interior (its restriction is real analytic on a connected sphere of positive dimension); avoid their finite union as well. This yields the stated \(u\). The matrix \(A=I-2uu^{\mathsf T}\) is a symmetric orthogonal involution commuting with \(B\), and its off-diagonals \(-2u_i u_j\) are nonzero. Moreover \(A(I-B)=I-B\) because \(u\) lies in the plus eigenspace, and this has all nonzero off-diagonals \( -B_{ij}\).

Apply the general four-step factorization (19)–(20) with \(W=B\) and this \(A\). Its four symmetric factors are \(A\), \(I-B\), \(-BA\), and \(I-B\) (since \(-B(I-B)=I-B\)); all have every off-diagonal nonzero. Their transfer product is \(\operatorname{diag}(B,B)\). Prepend the three factors \(\mathcal T(-C)^3=\operatorname{diag}(C,C)\). Because \(CB=P\), this gives a seven-step product with graph-compatible blocks and target \(\operatorname{diag}(P,P)\).

### 4.5 All larger layer counts by a four-step identity insertion

Choose real vectors \(x=(1,\ldots,1)^{\mathsf T}\), \(y=(1,\ldots,1,-(n-1))^{\mathsf T}\); they are orthogonal and every coordinate is nonzero. Put \(a=xx^{\mathsf T}, b=yy^{\mathsf T}\). Both are real symmetric with all off-diagonals nonzero, and \(ab=ba=0\). Direct multiplication yields
\[
                     \mathcal T(a)\mathcal T(b)
                              \mathcal T(-a)\mathcal T(-b)=I_{2n}.
\tag{25}
\]
For example the first three factors give blocks \((0,I;-I,-b)\) and multiplication by \(\mathcal T(-b)\) gives the identity. Thus one can insert these four factors into any existing solution of (18), retaining the exact same transfer product and adding four graph-compatible clique layers. The four bases \(m=4,5,6,7\) just established meet every residue modulo four. Induction by adding four proves (18) for every \(m\ge4\), and hence \(M(G_{m,n})=2n\) by (16)–(18) and the known \(Z=2n\). These real symmetric constructions also prove the same maximal nullity over complex Hermitian matrices via the general zero-forcing upper bound. Together with the three-layer theorem [T] this completes Theorem 1.

## 5. Exact source and scope

[D20] L. Duong, B. K. Kroschel, M. Riddell, K. N. Vander Meulen, A. Van Tuyl, *Maximum nullity and zero forcing of circulant graphs*, Special Matrices 8 (2020), 221–234, DOI 10.1515/spma-2020-0106. Actual author PDF https://arxiv.org/pdf/1906.03079, Theorem 4.3 (known \(Z\) formula), Lemma 4.4 (orthogonal circulant Hankel), Theorems 4.5 and 4.7 (known equality for four and six layers), Remark 4.9 (question about this full family), and §6 (general equality question). These exact prior results are credited and imported where used. The new equality constructions for every other layer count (including those unresolved in [D20]) and the separate [T] three-layer formula give the complete answer to the named family question.

[T] *Exact maximum nullity of the three-layer twisted clique circulants, and a 15-vertex counterexample*, same date, independent completed proof; immutable main proof https://github.com/blakestone-x/math/blob/0ec37aba90740dc4db5b54a00a25cbcb7e0ec1f8/Graph-Theory/DuongKroschelRiddellVanderMeulenVanTuyl-ThreeLayerCliqueCycle-ExactMaximumNullity-15VertexCounterexample-20270102/proof.md . Only its statement is imported here.

Our separate circulant lexicographic counterexample theorem addresses the general equality question by another mechanism; none of it is needed here. We do not assert the separate torus products of two cycles in the source have equality or fail it, nor claim the smallest circulant counterexample has order fifteen. The transfer constructions are for unrestricted symmetric matrices, not required to be circulant. No external review or exhaustive priority claim is made.

The portable exact rational companion diagnostic `DuongCliqueCycle-ExactRationalTransferFactorizationsDiagnostic.js` passed the four-, five-, six-, seven-step factorizations and the four-step identity insertion for every integer n from 3 through 8 (30 products), verifying symmetry, all required nonzero off-diagonals, the exact target monodromies and the source Hankel construction in each finite case. This supplements the full symbolic proofs. Independent cold mathematical reconstruction by root, comb, and prior reported HARD for the full proof, including the five- and seven-step density arguments, identity insertion, and exact transfer boundary. A scoped dual claim-only current screen at 14:23 UTC over native AIRR 5,394 and WRS 14,045 plus direct source current searches identified no exact full remaining-layer theorem; actual nearest WRS-P013411 treats clique/cycle blocks with articulation, not this twisted cyclic family, and native AIRR twisted torus records concern distance spectra and Smith form. The actual source Lemma 4.4 and Theorems 4.5/4.7 are explicitly credited; no priority claim for those four- and six-layer cases is made. This is not an exhaustive priority claim or external peer review.
