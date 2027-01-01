# Universal vector stabilizers in quadratic Specht modules, and a universal family of primitive affine permutation groups in every characteristic

January 1, 2027. Independently checked research manuscript.

## Abstract

Bill Kantor's 2008 notion of a universal family of permutation groups asks that every finite group occur as a two-point stabilizer. Peter Cameron's historical Problem 80 explicitly asks which natural module families \(V_n\rtimes S_n\) are universal, the motivator being the graph-edge permutation module over \(\mathbb F_2\) and Frucht's theorem. We prove universality in a proper natural quadratic submodule: the two-row quadratic Specht module \(S^{(n-2,2)}\), in **every** prime characteristic. For every finite group \(H\), every sufficiently large integer \(n\), and every prime \(p\), we construct a nonzero vector in \(S^{(n-2,2)}(\mathbb F_p)\) whose stabilizer in \(S_n\) is isomorphic to \(H\). In fact one integral edge tensor for each \(H,n\) works simultaneously in every characteristic. We give an elementary proof of the exact irreducible congruence classes of this quadratic family: for odd \(p\), the module is irreducible exactly when \(n\not\equiv1,2\pmod p\); for \(p=2\), exactly when \(n\equiv3\pmod4\), for \(n\ge6\). Consequently for each fixed prime \(p\), the corresponding explicitly specified family of **primitive affine permutation groups** is itself universal, with each finite group occurring for all sufficiently large admissible \(n\), not merely an infinite unspecified collection. The rigidity construction replaces each original graph edge by an alternating signed pair of paths of distinct odd lengths, enforcing the Specht linear constraints without introducing additional symmetries even in characteristic two. The modular calculation is proved directly by elementary pair-space linear algebra. The classical Frucht graph-module realization, Kantor's universal families, and the existing Specht representation theory are credited. We do not assert a full criterion for every possible natural module family in the open-ended source question.

## 1. Source and statements

Kantor [K, Introduction and Theorem 1.1] calls a family of finite transitive permutation groups universal if every finite group is isomorphic to the pointwise stabilizer of two points in some member of the family. He establishes universality for several families, including large symmetric groups on cosets of naturally embedded smaller groups. Cameron's author-maintained historical list [C, Problem 80] asks in particular which natural families
\[
                        V_n\rtimes S_n
\]
are universal, acting affinely on \(V_n\), with the motivating example \(V_n=\Lambda^2(\mathbb F_2^n)\) for the permutation module of \(S_n\). In characteristic two this exterior square is the ordinary edge-space of graphs, and Frucht's theorem says every finite group is the full automorphism group of some graph. The exact two-point-stabilizer interpretation of the graph-module realization is also recalled in Cameron–del Valle–Roney-Dougal [CDR, p.2]. We use that classical idea but impose all the additional constraints of the smaller quadratic Specht module.

Fix \(n\ge6\) and any field \(F\), and write \(M_n(F)\) for the permutation module with basis symbols \(e_{ij}=e_{ji}\) indexed by unordered pairs \(1\le i<j\le n\). Endow it with the standard symmetric bilinear form in which these symbols are an orthonormal basis, so that
\[
 \langle x,y\rangle=\sum_{i<j}x_{ij}y_{ij}.
\]
The \(S_n\) action is by relabeling indices. Define
\[
 P(a,b;c,d)=e_{ac}-e_{ad}-e_{bc}+e_{bd}\quad
     (a,b,c,d\text{ pairwise distinct}),\qquad
 V_n(F)=\operatorname{span}_F\{P(a,b;c,d)\}.                     \tag{1}
\]
This is the ordinary row-polytabloid realization of the Specht module \(S^{(n-2,2)}(F)\) inside the Young permutation module on two-subsets: the tabloid is specified by its two bottom-row entries, and its two columns of height two independently exchange the top and bottom entry, giving exactly the displayed alternating four-term sum. All tableaux of that shape generate precisely the span in (1). This identification and the polytabloid construction are classical [J], and no general irreducibility theory is invoked in the proofs below.

**Theorem 1 (simultaneous universal vector stabilizers).** For every finite group \(H\) there exists \(N(H)\) such that for every integer \(n\ge N(H)\) there exists an integral vector \(w\in M_n(\mathbb Z)\), with coefficients in \(\{0,1,-1\}\), having the following property. For every prime \(p\) and every finite extension field \(F\) of \(\mathbb F_p\), its reduction \(w_F\) is a nonzero vector of \(V_n(F)\) and
\[
                          (S_n)_{w_F}\cong H.                 \tag{2}
\]
Thus the affine module family \(V_n(\mathbb F_p)\rtimes S_n\) is universal for every fixed \(p\), and the same is true of the action on \(V_n(F)\) for every fixed finite extension field \(F\). The construction is integral and uniform across characteristics; no generic-field exception is needed for the stabilizer result.

**Theorem 2 (exact primitive congruence classes).** For \(n\ge6\) and any field of positive characteristic \(p\), the module \(V_n(F)\) has dimension \(n(n-3)/2\) and is irreducible if and only if
\[
 \boxed{\quad
 \begin{cases}
          n\not\equiv1,2\pmod p,&p\text{ odd},\\
          n\equiv3\pmod4,&p=2 .
 \end{cases}\quad}                                             \tag{3}
\]
Its \(S_n\)-representation is faithful for every such \(n\), regardless of these congruences. In particular for every fixed prime \(p\), the affine permutation group \(V_n(\mathbb F_p)\rtimes S_n\) on its vector space is primitive precisely for the congruences (3). It follows from Theorem 1 that the primitive subfamily obtained by restricting to these \(n\) is universal, and every \(H\) occurs as a pointwise stabilizer of two distinct points for every sufficiently large admissible \(n\). For a proper extension field \(F/\mathbb F_p\), the module may be irreducible as an \(F\)-linear representation in (3) but, considered as an additive prime-field vector space, it has proper invariant prime-field subspaces. We do not claim ordinary affine primitivity over a proper extension field.

The residue conditions in Theorem 2 are part of classical modular Specht theory; our proof reconstructs this case to verify the exact primitive family independently of any tabulated general criterion. The new universality result applies even outside these residues (where the affine action is not primitive).

## 2. Exact linear constraints defining the Specht submodule

For \(x\in M_n(F)\), use the notation
\[
 d_i(x)=\sum_{j\ne i}x_{ij},\qquad
 t(x)=\sum_{i<j}x_{ij}.                                        \tag{4}
\]
We prove the following characterization, valid for every \(n\ge4\):
\[
 V_n(F)=
 \begin{cases}
  \{x:d_i(x)=0\ (1\le i\le n)\},&\operatorname{char}F\ne2,\\
  \{x:d_i(x)=0\ (1\le i\le n),\ t(x)=0\},&\operatorname{char}F=2 .
 \end{cases}                                                  \tag{5}
\]
Each spanning four-term vector in (1) has these properties, but the converse (and the extra constraint in characteristic two) requires some care.

For an array \(z\in M_n(F)\), orthogonality to all vectors in (1) is exactly
\[
 z_{ac}-z_{ad}-z_{bc}+z_{bd}=0
        \quad(a,b,c,d\text{ pairwise distinct}).               \tag{6}
\]
We claim that every such array has the form
\[
                         z_{ij}=u_i+u_j+\eta                  \tag{7}
\]
for some \(u_1,\ldots,u_n,\eta\in F\). Clearly such arrays satisfy (6). For the reverse, reserve vertices \(1,2\). For distinct \(i,j\ge3\), apply (6) with row indices \(i,1\) and column indices \(j,2\). This gives
\[
 z_{ij}=z_{1j}+z_{i2}-z_{12}.
\]
By symmetry \(z_{i2}-z_{1i}=z_{j2}-z_{1j}\) for all distinct \(i,j\ge3\); there are at least two such indices. Denote the common value by \(c\), and put \(\eta=c-z_{12}\), \(u_i=z_{1i}\) for \(i\ge3\), \(u_1=-\eta\), and \(u_2=c-\eta\). The displayed formula yields (7) for all \(i,j\ge3\); for pairs containing 1 or 2 it follows by direct substitution, including \(u_1+u_2+\eta=c-\eta=z_{12}\). This proves the claim in every characteristic.

Write \(s_i=\sum_{j\ne i}e_{ij}\) for the star vector at vertex \(i\), and \(\mathbf e=\sum_{i<j}e_{ij}\) for the all-edges vector. By (7),
\[
                 V_n(F)^\perp=\operatorname{span}_F(s_1,\ldots,s_n,\mathbf e).
                                                               \tag{8}
\]
If the characteristic is not two then \(\mathbf e=\frac12\sum_i s_i\), and the stars are independent: \(\sum_i u_i s_i=0\) says \(u_i+u_j=0\) for every pair, and a triple forces all \(u_i=0\) since 2 is invertible. If the characteristic is two then the only dependencies among the stars are constant coefficient vectors, since \(u_i+u_j=0\) says all \(u_i\) equal; \(\mathbf e\) is not in their span because \(u_i+u_j=1\) for all pairs is impossible on a triple. Thus in every characteristic the space in (8) has dimension \(n\). Its orthogonal complement is exactly (5); this uses the nondegeneracy of the standard bilinear form on the full pair module, not any nondegeneracy on \(V_n\). Consequently
\[
                \dim_F V_n(F)=\binom n2-n=\frac{n(n-3)}2.     \tag{9}
\]
Over \(\mathbb Z\) we will enforce both conditions in (5), so that reduction gives membership in \(V_n(F)\) without analyzing an integral Specht lattice.

## 3. An elementary proof of the modular irreducibility residues

Let \(V=V_n(F)\) and \(R=V\cap V^\perp\) be the radical of the restricted symmetric form. It is \(S_n\)-invariant. If it is nonzero, for \(n\ge6\) it is proper because \(\dim V=n(n-3)/2>n=\dim V^\perp\). In that case \(V\) is reducible.

Conversely suppose \(R=0\), and let \(W\) be a nonzero \(S_n\)-invariant subspace of \(V\). Choose nonzero \(w\in W\). As \(w\notin V^\perp\), by (1) some four-term vector \(P=P(a,b;c,d)\) has \(\langle w,P\rangle\ne0\). Consider the operator on the pair module
\[
                 T=(1-(a\,b))(1-(c\,d)).                      \tag{10}
\]
The two disjoint transpositions commute. Acting on a pair basis vector, \(T\) is zero except on the four cross edges between \(\{a,b\}\) and \(\{c,d\}\): if the edge is not a cross edge, it is fixed by at least one of the two transpositions, which then annihilates it. On the four cross edges, direct expansion of (10) gives \(P,-P,-P,P\), respectively. Thus
\[
                         Tw=\langle w,P\rangle P,             \tag{11}
\]
also in characteristic two where the minus signs become plus. Since \(W\) is invariant, its closure under (10) implies \(P\in W\). All the vectors in (1) are \(S_n\)-translates of this one (up to harmless signs), because any two ordered quadruples of distinct vertices can be matched by a permutation. They span \(V\), so \(W=V\). Hence \(V\) is irreducible exactly when \(R=0\) for \(n\ge6\). This is a direct two-column instance of the classical Specht submodule argument, but no prior abstract irreducibility criterion is needed here.

Suppose first the characteristic is odd. By (8), \(V^\perp\) has independent basis \(s_i\). Its Gram matrix is
\[
                 \bigl(\langle s_i,s_j\rangle\bigr)_{ij}
                      =(n-2)I+\mathbf1\mathbf1^T,              \tag{12}
\]
with diagonal entries \(n-1\) and off-diagonal entries one. If \(n-2=0\) in the field, this matrix has rank one and a nonzero kernel. If \(n-2\ne0\), any vector \(u\) in its kernel satisfies \((n-2)u_i=-\sum_j u_j\) for all \(i\), so all its entries are equal, say \(u_i=c\). The condition then reduces to \(2(n-1)c=0\). Thus (12) is nondegenerate precisely if \(n\ne1,2\) in \(F\). Since \(R=V^\perp\cap(V^\perp)^\perp\) is also the radical of \(V^\perp\), this proves the odd-characteristic part of (3), including failure for every excluded residue and also \(p=3\) (where the admissible residue is zero).

In characteristic two, by (7) any candidate in \(R\) is an array \(z_{ij}=u_i+u_j+\eta\). Let \(\sigma=\sum_i u_i\). The row sums and total sum in (4) become
\[
        d_i(z)=(n-2)u_i+\sigma+(n-1)\eta,\qquad
        t(z)=(n-1)\sigma+\binom n2\eta .                       \tag{13}
\]
If \(n\) is odd, the row equations imply \(u_i=\sigma\) for every \(i\), so the star part disappears and \(z=\eta\mathbf e\). Its total sum vanishes only if \(\binom n2\eta=0\). For \(n\equiv3\pmod4\) the binomial coefficient is odd, and this forces \(\eta=0\), so \(R=0\). For \(n\equiv1\pmod4\), the all-edges vector itself is a nonzero member of \(R\). If \(n\) is even, choose \(u=(1,1,0,\ldots,0)\) and \(\eta=0\), so \(\sigma=0\). Both equations in (13) vanish while \(z\ne0\) (for instance \(z_{13}=1\)). Thus \(R\ne0\) for every even \(n\). Combining with (11) proves exactly the second line of (3). The proof uses no restriction on the size of the extension field.

For completeness the representation of \(S_n\) on \(V\) is faithful for every \(n\ge6\). Its kernel is normal in \(S_n\); the classical simplicity of \(A_n\) and normal subgroup classification of \(S_n\) for \(n\ge5\) imply that a nontrivial normal subgroup contains \(A_n\). A 3-cycle \((a\,i\,j)\) involving one of the four labels \(a\) in a polytabloid \(P(a,b;c,d)\) and two distinct labels \(i,j\) outside its support acts nontrivially: it moves that support to one containing \(i\), and its nonzero coefficients remain nonzero in any characteristic. Such labels exist because \(n\ge6\). Hence \(A_n\) is not contained in the kernel, which is therefore trivial. This finishes Theorem 2's module assertions.

## 4. A rigid signed edge network preserving every graph automorphism

Let \(Y\) be any finite simple connected graph of minimum degree at least three. We describe an integral weighted graph \(Z(Y)\) whose edge coefficient array satisfies both constraints in (5) and whose full weighted automorphism group is isomorphic to \(\operatorname{Aut}(Y)\). More generally one edge fixed pointwise by \(\operatorname{Aut}(Y)\) may receive a length parameter that changes the size of \(Z(Y)\) without affecting its symmetries.

Keep the original vertices of \(Y\), but remove each original edge \(uv\). Replace it by two internally vertex-disjoint paths between \(u\) and \(v\) of lengths three and five (numbers of edges). All internal vertices are new, and those belonging to different edge networks are disjoint. Along the path of length three put the alternating weights
\[
                         (+1,-1,+1);
\]
along the path of length five put
\[
                         (-1,+1,-1,+1,-1).
\]
These lists are defined intrinsically without orienting the endpoints: each has odd length and is a palindrome, so reversal does not change the weighted path. All other unordered pair coefficients are zero. Optionally on one distinguished edge whose endpoints are fixed by every automorphism of \(Y\), replace the length-three path by a path of any odd length \(3+2h\ge7\), with alternating weights beginning and ending \(+1\). The distinct path lengths remain distinguishable. The other path still has length five and begins and ends \(-1\).

At every interior path vertex the two incident weights sum to zero, and at each original edge endpoint the two incident weights from that edge network sum to \(+1-1=0\). Therefore all vertex row sums (4) vanish as integers. Each plus-starting odd path has total edge weight \(+1\), and each minus-starting odd path has total edge weight \(-1\), so the total weight of every network and hence the graph is zero as an integer. Thus the integral array \(w_Z\) reduces into \(V_n(F)\) for every field \(F\) of positive characteristic by (5). It is nonzero because it has actual edges of weights \(1,-1\), neither of which vanishes modulo any prime. In characteristic two the two signs coincide but the support stays **exactly** the same simple graph.

We verify the full automorphism group, not merely that a desired subgroup acts. Every original vertex has support degree \(2\deg_Y(v)\ge6\), whereas all internal private vertices have support degree precisely two. Thus any permutation preserving the coefficient array after reduction in any characteristic must preserve the original vertex set. The support graph reconstructs \(Y\): follow each maximal path whose internal vertices have degree two and whose endpoints are original vertices. For each original edge there are precisely two such paths between the corresponding endpoints, and no such path between a nonadjacent pair in \(Y\). The two lengths are distinct, so with their endpoints identified by an automorphism their internal vertices are matched uniquely in their successive order (or the reverse order if the endpoints are interchanged). In particular no independent swapping of the two paths is possible, even in characteristic two when one cannot distinguish their signs. Every coefficient-preserving permutation therefore induces an automorphism of \(Y\), and its restriction to \(Y\) determines it uniquely.

Conversely every automorphism of \(Y\) extends uniquely to a coefficient-preserving permutation of the replacement graph: map each original edge network to the corresponding one by matching its two lengths, reversing the path when appropriate. Both plus-starting and minus-starting odd alternating paths have reversal-invariant weights. The optional distinguished network with the length parameter maps to itself because its old endpoints are fixed by all automorphisms of \(Y\). Thus all these extensions preserve the arrays over the integers and after every reduction. We obtain the exact stabilizer identity
\[
                     (S_{|V(Z)|})_{w_{Z,F}}
                                  \cong \operatorname{Aut}(Y). \tag{14}
\]
There are \(3-1+5-1=6\) private vertices per ordinary replaced edge, so the unmodified network has \(|V(Y)|+6|E(Y)|\) vertices. Using the distinguished edge increases this by \(2h\) for any integer \(h\ge2\).

## 5. All finite groups and all sufficiently large orders

We now select \(Y\) with the desired group and one fixed distinguished edge while ensuring that both parities of the final number of vertices are possible.

By Frucht's classical cubic graph realization [F], choose a connected simple 3-regular graph \(X\) with \(\operatorname{Aut}(X)\cong H\), for the given finite group \(H\). This theorem includes the trivial group. Only existence of one such finite graph is needed; no controlled order from Frucht's construction is assumed. Add one isolated vertex to \(X\) to form \(X'\). The isolated vertex is unique, since \(X\) is 3-regular, so \(\operatorname{Aut}(X')\cong H\). The complement of \(X'\) is connected (it has a universal vertex, namely the formerly isolated one). Write \(v=|V(X')|\).

For every \(m\ge7\), let \(A_m\) be the tree obtained by joining three simple paths of lengths \(1,2,m-4\) at their common initial vertex, their other vertices disjoint. It has exactly \(m\) vertices. Its single vertex of degree three determines the center; all three arms have distinct lengths, so every automorphism fixes every vertex. Its complement is connected: if the complement of a tree were disconnected, the tree would contain every edge between two nonempty complementary parts. If both parts had size at least two this would give a 4-cycle, and if one part were a singleton that vertex would be adjacent to every other vertex, making the tree a star (any further edge would create a triangle). Our tree is not a star because the longer arms have length at least two. Hence its complement is indeed connected.

Choose \(m>v\) with \(m\ge7\), and put \(Y_m=X'\vee A_m\), the join formed by adding every edge between the two pieces. The complement is a disjoint union of exactly two connected components of different sizes, so every automorphism of \(Y_m\) preserves \(X'\) and \(A_m\) separately. Conversely any pair of automorphisms of these pieces extends over the join. Thus \(\operatorname{Aut}(Y_m)\cong H\) and every vertex of \(A_m\) is fixed by it. Since \(\min(v,m)\ge3\), \(Y_m\) meets the connectivity and minimum-degree assumptions of Section 4. Fix, for example, the edge of the arm of length one in \(A_m\); both its endpoints are fixed by the full automorphism group.

Choose once and for all two such values \(m_0,m_1\) of opposite parities. Their ordinary replacement graph orders are
\[
           n_i=|V(Y_{m_i})|+6|E(Y_{m_i})|,\qquad i=0,1 .
\]
These also have opposite parities because \(6|E(Y_{m_i})|\) is even and \(|V(Y_{m_i})|=v+m_i\). On each graph we may lengthen the plus-starting path at the distinguished edge by \(2h\) for any \(h\ge2\), by Section 4, preserving all stabilizer properties. For every integer \(n\ge\max(n_0,n_1)+4\), select the base order \(n_i\) of the same parity; then \(h=(n-n_i)/2\) is an integer at least two, and the resulting replacement graph has exactly \(n\) vertices. Its integral tensor is independent of the characteristic. Equation (14) and the integer row-sum and total-sum properties prove (2) for every such \(n\) and every \(F\). This is Theorem 1.

This padding uses a fixed marker edge and no variable symmetric group factor: in particular adding many indistinguishable isolated vertices, which would introduce extra automorphisms, is not used to tune the final order.

## 6. Passing from vector stabilizers to primitive affine two-point stabilizers

For a field \(\mathbb F_p\), let \(G_{n,p}=V_n(\mathbb F_p)\rtimes S_n\) act on the additive vector space by affine transformations \((v,\pi)x=v+\pi x\). Its action is faithful by the faithfulness of the module proved above. It is transitive because of the regular translation subgroup. The stabilizer of zero consists precisely of the elements with translation component zero, so for any nonzero vector \(a\) the pointwise stabilizer of \(0,a\) is
\[
                (G_{n,p})_{0,a}=\{(0,\pi):\pi a=a\}
                                   \cong(S_n)_a.              \tag{15}
\]
The vectors from Theorem 1 are nonzero and therefore give two **distinct** points; (2) and (15) realize every prescribed finite group \(H\) for all sufficiently large \(n\). This is the standard graph-module to affine stabilizer mechanism of the historical problem, now applied to the smaller module.

An affine group with regular elementary abelian translation subgroup \(V\) is primitive if and only if the linear point stabilizer is irreducible on the prime-field vector space \(V\). Here is the direct argument. In any invariant block system, the block \(B\) containing zero is closed under addition and negatives: for \(b\in B\), the translate \(b+B\) intersects \(B\) at \(b\), so equals \(B\), and the same holds for inverses. Thus \(B\) is an additive subgroup, hence an \(\mathbb F_p\)-subspace. It is invariant under the linear zero stabilizer (which fixes zero). Conversely any such invariant subspace has its translates as an invariant block system. Therefore only trivial blocks exist precisely when the linear action is irreducible.

Theorem 2 now gives exact primitivity when (3) holds. For every prime \(p\), these congruence classes contain arbitrarily large orders (for \(p=3\) take multiples of three; for \(p=2\) take \(n\equiv3\bmod4\); for larger odd \(p\) any residue except one and two works). By Theorem 1 the family restricted to these orders is universal, and the stronger all-large-admissible-orders assertion follows directly rather than just an infinite subsequence.

The same vector stabilizer identity applies over a fixed finite field \(F/\mathbb F_p\), since (14) is characteristic-uniform. For \(F\ne\mathbb F_p\), however, the polytabloid span is defined by matrices over the prime field and has a proper invariant prime-field subspace spanned over \(\mathbb F_p\) by the same polytabloids. Thus the affine group with full additive \(V_n(F)\) does not act primitively in the ordinary finite permutation sense, even when its \(F\)-linear module is irreducible. Our primitive-family claim is exactly for each prime field, as stated.

## 7. References and scope

[C] P. J. Cameron, *Problems*, historical Problem 80, actual author source https://cameroncounts.github.io/web/QM/oldprob.html . Explicitly asks for universal natural module families; uses the binary graph-edge exterior-square module as motivation.

[K] W. M. Kantor, *Universal families of permutation groups*, J. Algebraic Combinatorics **28** (2008), 351–363, DOI 10.1007/s10801-007-0105-0. Actual author PDF https://pages.uoregon.edu/kantor/PAPERS/universal.pdf . The original definition and universal families in Theorem 1.1 are credited.

[CDR] P. J. Cameron, C. del Valle and C. M. Roney-Dougal, *Regular bipartite multigraphs have many (but not too many) symmetries*, actual author's archival article https://research-repository.st-andrews.ac.uk/bitstream/handle/10023/32884/Cameron_2025_DA_Regular-bipartite-multigraphs-symmetries_CC.pdf?isAllowed=y&sequence=1 , p.2. Explicitly describes the original binary graph-edge module universality and exact affine stabilizer correspondence.

[F] R. Frucht, *Graphs of degree three with a given abstract group*, Canad. J. Math. **1** (1949), 365–378. The classical existence of a connected cubic graph with arbitrary prescribed finite automorphism group, including the trivial group. We invoke it fully; the new work is the constrained tensor construction, size adjustment, and primitive-family transfer.

[J] G. D. James, *The Representation Theory of the Symmetric Groups*, Lecture Notes in Mathematics 682, Springer (1978). Standard Young permutation modules, row polytabloids and Specht submodules. Our explicit elementary calculations (5), (8)–(13) give the modular irreducibility residues here; no novelty is claimed for the classical general representation theory.

Current targeted searches on Cameron–Kantor universality, affine module families, Specht and vector stabilizers retrieved the known universal coset families, ordinary graph module and separate regular-orbit/base-size results, not this all-large-order, all-characteristic prescribed-stabilizer construction in the smaller quadratic Specht family. This is a scoped result, not a guarantee of first priority. We do not classify every possible natural module family, every primitive affine group, or positive proportions of regular vectors. The independent scoped raw/own gate and mathematical review have been completed (receipt below).

## Final audit and prior receipt (1 January 2027)

The exact 26,410-byte mathematical proof was independently cold-reconstructed by two reviewers, including the pair-space rectangle annihilator, all characteristic-two row/total constraints, rank-one group-algebra projector, odd and even radical residues, faithfulness, alternating signed odd path rigidity in characteristic two, fixed marker edge modification at all sufficiently large orders, and prime-field affine primitivity. Both passed. The root independently cold-reviewed the same complete proof and passed. This final edit changes only editorial description and source/audit documentation; the mathematics is unchanged.

The current targeted primary-source gate directly distinguished Cameron's Problem 80, Kantor's 2008 universal coset families, and the 2025 ordinary graph module antecedent from the precise quadratic Specht-vector and primitive-affine result here. Raw WRS 14,045/AIRR 5,212 whole-record searches gave no matching exact construction; the fresh own-tree snapshot 17:56 UTC, 87,505 paths, had no matching Specht-stabilizer universality aliases. Ordinary modular irreducibility theory and the initial Frucht cubic graph are credited in their proper scope. The new result is exact realization of every finite group as vector stabilizer in the proper quadratic Specht submodule, at every sufficiently large order simultaneously across all characteristics, and hence universality of the specified primitive affine subfamilies.
