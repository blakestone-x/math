# Universal vector stabilizers in exterior squares of augmentation modules

## The other quadratic Specht family, all characteristics and exact primitive congruences

January 1, 2027. Research manuscript for independent review.

**Abstract.** Cameron's historical Problem 80 asks which natural affine module families realize all finite groups as two-point stabilizers. The binary exterior square of the full permutation module already has this property by Frucht's theorem. Here we prove it for the exterior square of the **augmentation submodule** in every characteristic, namely the hook Specht module \(S^{(n-2,1,1)}\). For any finite group \(H\) and all sufficiently large \(n\), one integral skew tensor gives a nonzero vector with stabilizer \(H\) in this smaller module, simultaneously after reduction over every finite field. A directed incidence graph with asymmetric path lengths imposes the augmentation constraint and recovers all automorphisms even when signs become identical in characteristic two. We also give a direct proof of the exact irreducibility criterion for this hook: in odd characteristic \(p\) it is irreducible precisely when \(p\nmid n\); in characteristic two it is reducible for all \(n\ge6\). Consequently for every fixed odd prime the specified hook affine subfamily of primitive permutation groups is universal, with every finite group occurring at all sufficiently large admissible \(n\). This complements our separate two-row quadratic Specht universality theorem, which supplies primitive examples also at characteristic two. The known original graph-module and Kantor universality results, classical hook identification, and modular representation theory are credited.

## 1. Source and statements

Kantor [K] defines a finite permutation group family to be universal if every finite group occurs as a pointwise stabilizer of two points in one of its members. Cameron [C, historical Problem 80] asks, among other things, which natural module families \(V_n\rtimes S_n\) are universal. His motivating example is the exterior square of the full permutation module \(\mathbb F_2^n\), identified with the binary graph-edge space; Frucht's theorem realizes every finite group as a graph automorphism group. Kantor's own universal coset families are prior. The present result concerns the smaller augmentation exterior square, not a first solution for the full module.

Let \(M=F^n\) be the permutation representation of \(S_n\) over a field \(F\), with basis \(e_1,\ldots,e_n\), and let
\[
    U=U_n(F)=\ker\left(\epsilon:M\to F,\quad\epsilon(e_i)=1\right),
    \qquad V=\Lambda^2 U\subseteq\Lambda^2 M.                 \tag{1}
\]
This is the usual hook Specht module \(S^{(n-2,1,1)}(F)\), over every characteristic; we give a direct verification below. Its dimension is \((n-1)(n-2)/2\). Define \(G_{n,F}=V\rtimes S_n\) acting affinely on the additive space \(V\).

**Theorem 1 (simultaneous all-field universality).** For every finite group \(H\), for all integers \(n\ge N(H)\) there exists an integral alternating edge tensor \(z\in\Lambda^2\mathbb Z^n\), with coefficients in \(\{0,\pm1\}\) in the standard wedge basis, such that for **every** finite field \(F\) its reduction is nonzero, belongs to \(\Lambda^2 U_n(F)\), and has
\[
                           (S_n)_{z_F}\cong H.                \tag{2}
\]
In particular the affine family \(G_{n,F}\) is universal for every fixed finite field \(F\).

**Theorem 2 (irreducibility and primitive family).** For every \(n\ge6\) the action of \(S_n\) on \(\Lambda^2 U_n(F)\) is faithful, and in positive characteristic \(p\),
\[
  \Lambda^2 U_n(F)\text{ irreducible}\quad\Longleftrightarrow\quad
                      p\text{ odd and }p\nmid n .             \tag{3}
\]
For a prime field \(F=\mathbb F_p\), the affine permutation action is primitive precisely under (3). Consequently for each fixed odd prime \(p\), the family
\[
 \left\{\, \Lambda^2 U_n(\mathbb F_p)\rtimes S_n:
                  n\ge6,\ p\nmid n\,\right\}
\]
of primitive affine permutation groups is universal, and each \(H\) is realized as a two-point stabilizer for all sufficiently large admissible \(n\). For \(p=2\) this hook family is universal but reducible; our independent two-row family [TR] yields universal primitive examples in that characteristic and also in every odd characteristic.

We emphasize that irreducibility over \(F\) in (3) does not imply ordinary affine primitivity if \(F\) is a proper extension of \(\mathbb F_p\). The affine permutation group acts on the additive prime-field space; the representation in (1) is defined over the prime field, and its extended space then has a proper invariant prime-field subspace. Our primitive-family claim concerns prime fields exactly.

The exact modular hook criterion itself is part of classical modular representation theory. We reconstruct it directly to make the congruences and primitives verifiable without relying on a general theorem whose hypotheses vary with characteristic. The new result is realization of all prescribed finite stabilizers in this smaller module, uniformly across characteristics and all sufficiently large orders.

## 2. Exact augmentation constraint and hook identification

The exterior-square contraction induced by \(\epsilon\) is the linear map
\[
        \partial:\Lambda^2 M\longrightarrow U,\qquad
        \partial(e_i\wedge e_j)=e_j-e_i.                       \tag{4}
\]
It is well-defined in every characteristic because on arbitrary vectors it is \(\epsilon(v)w-\epsilon(w)v\), an alternating bilinear expression. The image lies in \(U\), and the kernel is exactly \(\Lambda^2 U\). Indeed write \(M=U\oplus F e_n\) using \(\epsilon(e_n)=1\). The exterior square decomposes as the direct sum \(\Lambda^2 U\oplus(U\wedge e_n)\); the map vanishes on the first term and maps \(u\wedge e_n\) to \(-u\) on the second. This argument is also valid in characteristic two with minus signs becoming plus.

For a finite directed simple graph with no opposite arc pair, the tensor
\[
                       z=\sum_{i\to j}e_i\wedge e_j           \tag{5}
\]
has coefficients \(0,\pm1\) in the standard ordered wedge basis. If the graph has indegree equal to outdegree at every vertex (Eulerian balance), then (4) gives \(\partial z=0\) integrally, hence \(z_F\in\Lambda^2 U\) after every field reduction. In odd characteristic, stabilization of (5) by permutations is exactly preservation of the directed arc set: the coefficients record both support and orientation, with \(+1\) and \(-1\) distinct. In characteristic two the stabilization records only the support graph, so any construction relying solely on distinguishing opposite directions would fail. Our construction below avoids that problem by making the orientation uniquely recoverable from the support and the old vertex types.

For completeness, identify (1) with the Specht module in its actual row-polytabloid realization, including characteristic two. The Young permutation module of shape \((n-2,1,1)\) has basis \(m_{ij}\) indexed by distinct ordered pairs \(i,j\), their labels occupying the second and third rows. The map
\[
       e_i\wedge e_j\longmapsto m_{ij}-m_{ji}                  \tag{6}
\]
is well-defined, \(S_n\)-equivariant and injective in every characteristic: the two ordered coordinates corresponding to any unordered pair are disjoint from all others, so the image of a wedge basis is independent, including when \(-1=1\). For distinct labels \(a,b,c\), the wedge
\[
                   (e_b-e_a)\wedge(e_c-e_a)
\]
maps to
\[
              m_{bc}-m_{cb}-m_{ba}+m_{ab}-m_{ac}+m_{ca}.
\]
This is exactly the column-antisymmetrized polytabloid of the hook tableau with \(a,b,c\) in its three-cell first column and \(b,c\) in the bottom singleton rows (expand the six permutations of the first column with their signs). These triangle wedges span \(\Lambda^2 U\): use \(a=n\) and the basis \(e_i-e_n\) for \(U\). All hook polytabloids arise this way, so the map identifies \(\Lambda^2 U\) with their span, which by definition is \(S^{(n-2,1,1)}(F)\). In particular no division by two is used in (6); that would be invalid in characteristic two.

## 3. A directed path construction whose support already has the exact group

Use the following strengthened version of the signed network idea. Begin with a finite simple connected graph \(Y\) of minimum degree at least three. It will be chosen later to have the desired automorphism group and a fixed marker edge.

Let \(Y'\) be its incidence subdivision: retain each original vertex of \(Y\), introduce a distinct new vertex for each original edge, and join that edge-vertex to its two endpoints. This is a simple connected bipartite graph. Its original vertices have degree at least three, and its edge-vertices have degree exactly two; hence these types are invariant under the full graph automorphism group. Every automorphism of \(Y'\) induces an automorphism of \(Y\) by restriction to the original vertices (the edge-vertices reconstruct its edges), and this restriction determines it uniquely because each edge-vertex is the unique one corresponding to its endpoint pair. Conversely every automorphism of \(Y\) induces one on \(Y'\). Therefore
\[
                         \operatorname{Aut}(Y')
                              \cong\operatorname{Aut}(Y).      \tag{7}
\]
Each incidence edge of \(Y'\) joins one original vertex and one edge-vertex, and we label its direction intrinsically as from the original vertex \(u\) to the edge-vertex \(v\).

Remove every incidence edge \(uv\) of \(Y'\) and replace it by two internally vertex-disjoint **directed** paths. One goes from \(u\) to \(v\) and has length two, the other goes from \(v\) to \(u\) and has length four (lengths are numbers of edges). Distinct incidence networks have disjoint private internal vertices and share only endpoints already in \(Y'\). The resulting directed graph \(D\) has no opposite arc pairs: its paths are internally disjoint and both have length at least two. Every private vertex has one incoming and one outgoing edge, and each incidence network contributes at each of its two endpoints precisely one incoming and one outgoing edge. Thus \(D\) is Eulerian in the balance sense and its integral tensor (5) belongs to the contraction kernel (4).

We may also choose a distinguished incidence edge \(u_*v_*\) with both endpoints fixed by the full automorphism group of \(Y'\), and replace its length-two path by a path of length \(2+h\) for any integer \(h\ge3\); the other path there still has length four. These two lengths remain distinct. Eulerian balance is unchanged.

Let \(D_{\mathrm{und}}\) denote the ordinary undirected support graph. We now prove the exact assertion
\[
            \operatorname{Aut}(D)=\operatorname{Aut}(D_{\mathrm{und}})
                       \cong\operatorname{Aut}(Y).             \tag{8}
\]
Every endpoint from \(Y'\) has support degree twice its old incidence degree, so the original \(Y\)-vertices have degree at least six, the edge-vertices of \(Y'\) have degree four, and every new private vertex has degree two. Hence any support-graph automorphism preserves these three types. Recover \(Y'\) by following every maximal path of private degree-two vertices between endpoint vertices of degree at least four; each old incidence edge gives exactly two such paths and nonadjacent incidence endpoints give none. Each of these path pairs has two distinct lengths, so given the induced map of its endpoints, the map on the private vertices is uniquely determined: paths must map to the ones of the same length, with interior positions ordered from the corresponding endpoint. Thus restriction to \(Y'\) is an injective homomorphism from \(\operatorname{Aut}(D_{\mathrm{und}})\) to \(\operatorname{Aut}(Y')\).

Conversely any automorphism of \(Y'\) preserves the original versus edge-vertex types, so it matches every incidence edge's two intrinsically labeled endpoints. It extends uniquely to the two paths by matching lengths. The distinguished incidence edge, if used, is fixed pointwise, so its modified path length causes no restriction on the extension. Moreover the extension always preserves the **directions** of the paths: the path of length two (or the distinguished larger length) is directed from the original type to the edge-vertex type, whereas the length-four path is directed the other way. This proves (8), including the crucial fact that every support automorphism already preserves orientation. Therefore after reduction of (5), odd-characteristic stabilizers equal the directed graph automorphism group, and characteristic-two stabilizers equal the undirected support group; by (8) both give exactly \(\operatorname{Aut}(Y)\). The tensor is nonzero in every positive characteristic since the graph has arcs with coefficients \(\pm1\), not cancellations from opposite arc pairs.

This is not a generic-asymmetry argument. The degree separation, path reconstruction and length distinction prove exact absence of extra automorphisms, including over characteristic two.

## 4. Every finite group and all sufficiently large numbers of vertices

We recall the finite rigid marker construction from the companion two-row paper [TR], and include its proof so the hook argument does not depend on any unstated graph-size refinement of Frucht's theorem.

By the classical Frucht cubic graph theorem [F] choose a finite connected simple 3-regular graph \(X\) with \(\operatorname{Aut}(X)\cong H\), also for the trivial group. Add one isolated vertex to \(X\) to form \(X'\); its unique isolated vertex is fixed, the automorphism group is unchanged, and its complement is connected because this isolated vertex is universal in the complement. For an integer \(m\ge7\), let \(A_m\) be the tree consisting of three internally disjoint paths of lengths \(1,2,m-4\) having one common endpoint and otherwise disjoint vertices. It has exactly \(m\) vertices. It is asymmetric: the unique degree-three center is fixed, each distinct-length arm is fixed, and hence every vertex is fixed. Its complement is connected because the complement of a tree can be disconnected only for a star: a partition exhibiting disconnected complement supplies all cross edges of a complete bipartite graph in the original tree, forcing one side to be a singleton (otherwise there is a 4-cycle), and then any additional edge among the other vertices would make a triangle. Our \(A_m\) is not a star.

For one fixed \(m>|V(X')|\), put \(Y=X'\vee A_m\), the join. The complement is exactly two connected components of different sizes, so they are setwise fixed by every automorphism. Thus
\(\operatorname{Aut}(Y)\cong\operatorname{Aut}(X')\times\operatorname{Aut}(A_m)\cong H\).
Every marker vertex of \(A_m\) is fixed pointwise and the join has minimum degree at least three. Choose the original edge of the length-one arm in \(A_m\), whose endpoints are fixed. Its edge-vertex in the incidence graph \(Y'\) is also fixed (its endpoints determine it), so the incidence edge from the center to that edge-vertex is fixed pointwise by every automorphism. This supplies the distinguished incidence edge required in Section 3.

Write \(v=|V(Y)|,\ e=|E(Y)|\). The incidence graph \(Y'\) has \(v+e\) vertices and \(2e\) edges. Replacing each edge by the two paths of lengths two and four contributes \(1+3=4\) private vertices, so the ordinary directed network has
\[
                             n_0=v+9e
\]
vertices. Lengthening the fixed distinguished path from length two to length \(2+h\) contributes exactly \(h\) additional vertices, for **every** integer \(h\ge3\). Thus each \(n\ge n_0+3\) is obtained on setting \(h=n-n_0\), with no parity restriction and with the same prescribed automorphism group. For each such \(n\) label the constructed vertices \(1,\ldots,n\) and use (5). Equation (4) gives integral augmentation balance, and (8) gives (2) in every finite field simultaneously. This proves Theorem 1 without making any prescribed-size assumption on the initial Frucht graph.

## 5. The exact irreducibility criterion by direct operators

We prove (3) elementary in both characteristics. Endow \(M\) with the invariant bilinear form in which the \(e_i\) are orthonormal, and its exterior square with the induced form, characterized by
\[
 \langle x\wedge y,u\wedge v\rangle
          =\langle x,u\rangle\langle y,v\rangle
             -\langle x,v\rangle\langle y,u\rangle.             \tag{9}
\]
Its standard wedge basis is orthonormal. Let \(\mathbf1=\sum_i e_i\). The orthogonal complement of \(U\) in \(M\) is \(F\mathbf1\), because \(\epsilon(x)=\langle x,\mathbf1\rangle\). Consequently when \(p\nmid n\), the form on \(U\) is nondegenerate. Its induced exterior-square form on \(V=\Lambda^2 U\) is then nondegenerate as well: an isomorphism \(U\to U^*\) defined by the form induces an isomorphism \(\Lambda^2 U\to\Lambda^2 U^*\cong (\Lambda^2 U)^*\), precisely the form (9).

Suppose now \(p\) is odd. We claim that \(V\) is spanned by the vectors
\[
         P(a,b;c,d)=(e_a-e_b)\wedge(e_c-e_d)
           \quad (a,b,c,d\text{ pairwise distinct}).            \tag{10}
\]
All these belong to \(V\). Conversely a spanning triangle wedge for \(V\) has the form \((e_a-e_c)\wedge(e_b-e_c)\). Choose a fourth distinct index \(d\). Put \(A=e_a-e_d,\ B=e_b-e_d,\ C=e_c-e_d\), and expand:
\[
 \begin{split}
 P(a,b;c,d)&=A\wedge C-B\wedge C,\\
 P(a,c;b,d)&=A\wedge B+B\wedge C,\\
 P(a,d;b,c)&=A\wedge B-A\wedge C.
 \end{split}
\]
Thus
\[
 \tfrac12\big(P(a,c;b,d)+P(a,d;b,c)-P(a,b;c,d)\big)
      =(A-C)\wedge(B-C)=(e_a-e_c)\wedge(e_b-e_c).
\]
Because two is invertible, (10) spans \(V\). This is the one point where characteristic two requires a different argument.

If \(p\) is odd and \(p\nmid n\), consider any nonzero invariant subspace \(W\subseteq V\). Choose \(0\ne w\in W\). By nondegeneracy and the spanning property, \(\langle w,P\rangle\ne0\) for a vector \(P=P(a,b;c,d)\) in (10). Use the operator
\[
                        T=(1-(a\,b))(1-(c\,d))
\]
on \(\Lambda^2 M\). Exactly as for the symmetric pair module, it annihilates every wedge basis vector except those with one index in \(\{a,b\}\) and one in \(\{c,d\}\): any other basis vector is fixed by at least one of the two commuting transpositions (if its two indices are in one pair, the other transposition fixes it). On the four cross wedges, expanding the two differences gives \(P,-P,-P,P\) in the oriented order \(e_a\wedge e_c,e_a\wedge e_d,e_b\wedge e_c,e_b\wedge e_d\). If a basis wedge instead has the reverse canonical index order, the sign changes on both sides consistently. Thus for all \(w\)
\[
                              Tw=\langle w,P\rangle P.         \tag{11}
\]
Closure of \(W\) under the group algebra operator \(T\) yields \(P\in W\). All vectors in (10) form a single orbit up to signs and span \(V\), so \(W=V\). This proves irreducibility in the stated odd-characteristic congruences.

If \(p\mid n\), then \(\mathbf1\in U\), and the invariant subspace \(\mathbf1\wedge U\) of \(V\) is nonzero of dimension \(n-2\). It is proper since \(\dim V=(n-1)(n-2)/2>n-2\) for \(n\ge4\). Thus \(V\) is reducible. This covers the excluded odd congruences (and some even-characteristic ones).

Finally in characteristic two, identify \(\Lambda^2 M\) with the ordinary unordered-pair permutation module by \(e_i\wedge e_j\leftrightarrow e_{ij}\), since reversing the wedge no longer changes its sign. Under this identification the contraction kernel \(V=\Lambda^2 U\) is exactly the subspace of edge arrays with all vertex row sums zero. It always contains the proper invariant subspace with the additional total-edge-sum constraint zero. To check this without dimension formulas, this additional constraint is not identically zero on the row-sum kernel: the three edges of a triangle have even degree at each vertex, but their total sum is one in characteristic two. The constrained subspace is nonzero because a four-cycle has even degrees and total sum four, zero in characteristic two. Hence the invariant subspace is nonzero proper for \(n\ge4\), proving reducibility in every even-characteristic congruence. By [TR, elementary constraint characterization], this codimension-one subspace is exactly \(S^{(n-2,2)}\). This is the structural reason the smaller two-row module, rather than the whole augmentation exterior square, supplies primitive characteristic-two examples.

For faithfulness for all \(n\ge6\), the kernel is normal in \(S_n\). By the classical normal subgroup structure of \(S_n\) for \(n\ge5\), a nontrivial normal subgroup contains \(A_n\). But any triangle wedge \((e_a-e_c)\wedge(e_b-e_c)\) is moved by a 3-cycle \((a\,i\,j)\) with \(i,j\) outside its original support, since the resulting tensor has nonzero coefficients involving \(i\) absent before, regardless of the characteristic. Such a 3-cycle belongs to \(A_n\). Hence the kernel is trivial. This completes the module part of Theorem 2.

## 6. Affine and primitive consequences

In the affine action of \(\Lambda^2 U_n(F)\rtimes S_n\), the pointwise stabilizer of zero and a vector \(z_F\ne0\) consists of the pairs \((0,\pi)\) such that \(\pi z_F=z_F\). By (2) it is therefore isomorphic to the prescribed finite group \(H\). This is exactly the standard correspondence of the original universal affine-module question, now for the deleted hook module.

For \(F=\mathbb F_p\), the affine action is primitive if and only if the linear zero stabilizer is irreducible over the prime field. In detail, the block containing zero in any invariant block system is an additive subgroup because translations by its elements send it to an intersecting block, hence to itself. It is invariant under the zero stabilizer and thus an invariant prime-field subspace. Conversely the translates of any invariant subspace form an invariant block system. Consequently the precise criterion is (3) by Section 5. For every fixed odd prime \(p\) there are arbitrarily large integers \(n\) not divisible by \(p\), and indeed for **all sufficiently large** such integers the construction of Section 4 supplies every \(H\). This proves the primitive-family universality claimed in Theorem 2.

For a proper extension \(F/\mathbb F_p\) the hook representation is defined over \(\mathbb F_p\): the basis \((e_i-e_n)\wedge(e_j-e_n)\), \(1\le i<j<n\), has prime-field action matrices. Its prime-field linear span inside \(V_n(F)\) is a nonzero proper additive invariant subspace. Thus ordinary permutation primitivity does not follow from \(F\)-linear irreducibility and is not asserted. The stabilizer theorem (2), however, remains valid because it is realized by one integral tensor and its exact support graph.

This completes the complementary result for the second natural quadratic Specht family. Together with [TR], there are explicit universal primitive affine families in every prime characteristic from the two-row module, and a separate universal primitive family in each odd prime characteristic from the hook module. We do not claim that all other natural Specht families are universal, or that the hook's modular irreducibility result itself is new.

## References and precise scope

[C] P. J. Cameron, *Problems*, historical Problem 80, https://cameroncounts.github.io/web/QM/oldprob.html . The full binary exterior square and general module-family question are credited.

[K] W. M. Kantor, *Universal families of permutation groups*, J. Algebraic Combinatorics **28** (2008), 351–363, DOI 10.1007/s10801-007-0105-0, actual author PDF https://pages.uoregon.edu/kantor/PAPERS/universal.pdf . Introduction and Theorem 1.1 supply the historical framework and the earlier universal coset families.

[F] R. Frucht, *Graphs of degree three with a given abstract group*, Canad. J. Math. **1** (1949), 365–378. The classical connected cubic graph realization is invoked; no new general Frucht theorem without constraints is asserted.

[J] G. D. James, *The Representation Theory of the Symmetric Groups*, Lecture Notes in Mathematics 682, Springer (1978). Hook Specht representations and modular representation theory are classical. Section 2 proves the identification and Section 5 proves the exact congruences directly to avoid depending on a general modular theorem not stated here.

[TR] Companion, *Universal vector stabilizers in quadratic Specht modules, and a universal family of primitive affine permutation groups in every characteristic*. https://github.com/blakestone-x/math/blob/c6529acdf12259dc089299d4e6238ddfcb440174/Group-Theory/CameronKantor-UniversalPrimitiveAffineGroups-IrreducibleQuadraticSpechtFamily-AllCharacteristics-H80-20270101/paper.md . The two-row \(S^{(n-2,2)}\) realization and its exact primitive residues form a distinct, already proved packet; we use its marker graph idea and elementary identification of the extra-total-sum submodule in characteristic two. The present directed incidence-path construction and hook projection proof are new arguments for the other quadratic module.

Current exact searches for universal affine families, prescribed vector stabilizers, quadratic hook Specht modules and deleted exterior squares retrieved Kantor's original coset universality, the classical binary graph-edge module, and standard representations/regular-orbit literature rather than this all-characteristic and all-large-order prescribed-stabilizer construction. Final independent proof and scoped raw/own prior audits requested. No general first-priority or complete solution of the open-ended module-family classification is claimed.


## Scope and independent review

The frozen 25,417-byte mathematical version was independently reconstructed in full by both prior and discovery reviewers (HARD), including integral directed incidence-path encoding in characteristic two, arbitrary size adjustment, direct hook Specht identification and all congruence and primitivity cases. The independent current prior screen found the classical hook representation theory and Kantor–Frucht family, but no matching all-characteristic prescribed vector-stabilizer theorem. Earlier stage-zero searches of WRS (14,045 records), AIRR (5,212 records) and the own repository's full tree at 1756 (87,505 paths) found no matching scoped result. The already established two-row companion is linked above at its immutable commit. No universal priority or all-module classification is claimed.
