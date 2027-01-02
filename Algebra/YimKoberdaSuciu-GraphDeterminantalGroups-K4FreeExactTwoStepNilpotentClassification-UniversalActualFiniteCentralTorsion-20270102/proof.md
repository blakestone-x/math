# Exact two-step group classification and universal finite torsion for K4-free graph-determinantal complements

January 2, 2027. Mathematical manuscript independently audited; see final verification record.

## 1. Result and precise dependencies

Let \(G\) be a finite simple graph, and put
\[
 U_G=\{(v_i)_{i\in V(G)}\in(\mathbb C^2)^{V(G)}:
                       \det(v_i,v_j)\ne0\text{ for every }ij\in E(G)\},
        \qquad \Pi_G=\pi_1(U_G).
\]
Our companion [P] solves the fundamental-group question in Yim [Y], Remark 4.5, for arbitrary graphs: discarding isolated vertices, it identifies \(\Pi_G\) with the quotient of the ordinary graphic hyperplane arrangement group \(P_G=\pi_1\{z_i\ne z_j\text{ on edges}\}\) obtained by centralizing the total strand windings \(L_i\) (the based loop moving strand \(i\) once positively around all the other strands). It also proves for all graphs
\[
           \gamma_2(\Pi_G)/\gamma_3(\Pi_G)
                          \cong H^2(K(G)^{(2)};\mathbb Z),         \tag{1}
\]
where \(K(G)\) is the clique complex and \(\gamma_j\) is the lower central series. In that companion the distinction between graded torsion and actual group torsion is explicitly maintained. Here we prove much more for precisely the \(K_4\)-free class.

**Theorem 1.** If \(G\) has no four-vertex clique, \(\Pi_G\) is nilpotent of class at most two, and
\[
     \gamma_3(\Pi_G)=1,\qquad
     [\Pi_G,\Pi_G]\cong H^2(K(G);\mathbb Z),\qquad
     \Pi_G^{\rm ab}\cong\mathbb Z^{E(G)}.                          \tag{2}
\]
The abelianization uses the edge meridian classes. Its torsion elements form precisely the central finite subgroup
\[
             \operatorname{Tor}(\Pi_G)
                        \cong \operatorname{Tor} H^2(K(G);\mathbb Z).
 \tag{3}
\]
In particular for every finite abelian group \(T\), there exists a finite \(K_4\)-free graph whose graph-determinantal complement group has torsion subgroup isomorphic to \(T\). This is actual torsion in the fundamental group, not merely in a graded quotient. For the barycentric subdivision of a triangulated real projective plane the torsion subgroup is exactly \(\mathbb Z/2\).

**Theorem 2 (full arithmetic group description).** For a \(K_4\)-free graph, define the finitely generated abelian group
\[
   A_G=\mathbb Z^{\{\text{triangles of }G\}}/
                       \operatorname{im}\partial_2^{\mathsf T},
 \tag{4}
\]
where \(\partial_2\) is the integral triangle-to-edge incidence matrix with increasing orientations. Choose any total ordering of the edges. Let \(\omega(e,f)\in A_G\) be antisymmetric in the two edges, zero when they do not lie in a common triangle, and on a triangle \(i<j<k\) with class \(c_{ijk}\in A_G\) set
\[
 \omega(ij,jk)=c_{ijk},\quad
 \omega(ij,ik)=-c_{ijk},\quad
 \omega(ik,jk)=-c_{ijk}.
 \tag{5}
\]
Then \(\Pi_G\) is isomorphic to the set \(\mathbb Z^{E(G)}\times A_G\) with multiplication
\[
      (p,u)(q,v)=
       \left(p+q,\ u+v+
                 \sum_{e>f}p_e q_f\,\omega(e,f)\right).
 \tag{6}
\]
This is an explicit finite arithmetic description of the complete group. For example it is abelian if and only if \(H^2(K(G);\mathbb Z)=0\). Its torsion subgroup and its word problem can be computed by integral Smith normal form of the finite incidence matrix and ordinary integer arithmetic. Our theorem does not classify determinant groups when a \(K_4\) is present.

The new main ingredient is an actual supported-commutator argument, not an inference that a class-two graded quotient determines the nilpotency class. It uses as an exact prior input Koberda–Suciu [KS], arXiv:2612.21043v1 (December 13, 2026), Theorem 1.1(ii), the injective deletion map of ordinary graphic hyperplane groups into their maximal-clique pure braid factors. Their group \(P_G\) is torsion-free and its integral graded pieces are torsion-free. We analyze the different quotient from filling homogeneous determinant coordinate divisors, for which both actual torsion and class two can occur. For \(K_4\)-free graphic groups the older Cohen–Falk [CF] already establishes the requisite product embedding (their Theorem 5.5); we acknowledge this antecedent too. The new assertion is about \(\Pi_G\), not \(P_G\).

## 2. Exact graph braid subgroup and its supported triangles

We work with a graph after removing isolated vertices (which does not change the fundamental group and does not change \(H^2\) of the clique complex). Let \(A_{ij}\) denote the usual positively oriented pure meridian generator when \(ij\) is an edge, represented by the motion of one strand once around the other with its access path and reverse. These elements generate \(P_G\), by the standard quotient of the full pure braid group killing nonedge meridians. Forgetting any one of the two labels sends \(A_{ij}\) to the identity: the meridian then bounds a small disk around an absent puncture, or the moving strand itself disappears. If both endpoints are retained in a clique, restriction sends it to the standard retained pure meridian. For definiteness choose all base positions distinct and in their label order on the real axis, and the usual ordered access arcs for \(A_{ij}\); deleting other labels shortens these same access arcs and gives the corresponding standard generators on the retained labels. One can use the braid form \(A_{ij}=\sigma_{j-1}\cdots\sigma_{i+1}\sigma_i^2\sigma_{i+1}^{-1}\cdots\sigma_{j-1}^{-1}\).

By the actual [KS] Theorem 1.1(ii), each graph admits an injective homomorphism
\[
       \rho_G:P_G\hookrightarrow
                  \prod_{C\in\operatorname{MaxCl}(G)}P_C,\qquad
       g\longmapsto (d_C(g))_C,                                  \tag{7}
\]
where \(d_C\) is restriction to the clique's retained coordinates, and \(P_C\) is its ordinary pure braid group. This is the exact map, not just some unspecified embedding. Restriction to an individual clique is surjective: on the clique its pure meridians generating \(P_C\) are restrictions of the global edge meridians, or equivalently use the usual pure braid forgetting epimorphism and the quotient map to \(P_G\). All spaces can be based using the restrictions of the same initial pairwise distinct configuration.

Under our \(K_4\)-free hypothesis every maximal clique has size at most three, and every triangle is maximal. The factors for edges and vertices are abelian (\(P_2\cong\mathbb Z\), \(P_1=1\)); for a triangle \(T=\{i,j,k\}\), \(i<j<k\), the factor \(P_T\) is the three-strand pure braid group. We use its usual structure
\[
 P_T\cong \mathbb Z\times F_2,\qquad
 Z_T=A_{ij}A_{ik}A_{jk}\ \text{central}.
 \tag{8}
\]
The product is the standard full twist with the access-arc convention above. This presentation follows, for example, by the classical pure braid relations on three strands, or by the coordinates expressing the configuration as a translation, a nonzero scale, and a point of \(\mathbb C\setminus\{0,1\}\). In particular any two of the three elementary meridians give a free basis modulo the central full twist, and their commutator normally generates \(P_T'\). The same is true if one of the two generators is inverted. These assertions follow directly by eliminating the third meridian using the central product in the three-strand presentation; equivalently imposing precisely that commutator relation leaves a free abelian quotient of rank two in the free factor.

We say a tuple in the right side of (7) is **supported on a triangle** \(T\) if it is the identity in every other maximal-clique factor. For any distinct triangle \(T=\{i,j,k\}\), \(i<j<k\), the element \([A_{ij},A_{jk}]\) in \(P_G\) maps to the tuple supported on \(T\), with its \(T\)-coordinate the displayed ordinary three-strand commutator. Indeed, nontrivial restriction of both generators requires the retained clique to contain all \(i,j,k\), and by \(K_4\)-freeness the only such maximal clique is \(T\). All conjugates of this element remain supported on \(T\). Surjectivity of \(d_T\) gives conjugates with every conjugating element of \(P_T\) on its coordinate. Hence, since this commutator normally generates \(P_T'\), the entire supported copy of \(P_T'\) is contained in the image of \(P_G'\) under (7).

Conversely an element of \(P_G'\) restricts to the commutator subgroup of every clique factor, which is trivial for size at most two. Multiplying the independently supported triangle subgroups just constructed supplies every tuple supported on those commutator factors. Injectivity of (7) therefore gives the exact identity
\[
            \rho_G(P_G')=
                 \prod_{\text{triangles }T} P_T'
       \quad\text{as the independently supported subgroups
                          of the maximal-clique product}.         \tag{9}
\]
There is no gluing constraint left on these commutator coordinates, since the supported copies were constructed in the actual group. In particular every element of a chosen \(P_T'\) has a unique lift supported on \(T\) in \(P_G'\).

This argument for the special commutator decomposition is elementary once the prior injectivity is available; it can also be viewed as the \(K_4\)-free case of the graphic clique inverse-limit description of [KS]. We explicitly credit those ordinary graphic arrangement results rather than claiming a first proof for \(P_G\).

## 3. The determinant relations force each supported commutator subgroup to be central

Let \(Q:P_G\to\Pi_G\) be the quotient map of [P], obtained by imposing centrality of all total windings \(L_i\). Denote its kernel by \(N\). In particular for all \(x,g\in P_G\),
\[
                  [g L_i g^{-1},x]\in N                         \tag{10}
\]
because \(L_i\) and hence all its conjugates are central after applying \(Q\). We show that every supported triangle commutator subgroup in (9) has central image.

Fix \(T=\{i,j,k\}\), \(i<j<k\). We first specify the restriction of the total outer loop \(L_i\) to \(T\). When a clique does not contain \(i\), \(d_C(L_i)=1\) because its only moving strand was \(i\). For a clique containing \(i\), retaining its other labels leaves precisely the positive total winding of \(i\) about all the remaining points (same outer loop up to based conjugacy). In the three-strand group on \(T\), this is conjugate to
\[
                           Z_T A_{jk}^{-1}.                      \tag{11}
\]
To justify the exact three-strand statement, for the last strand in the standard ordered convention the outer loop is \(A_{13}A_{23}=Z A_{12}^{-1}\), by the full-twist identity. Relabeling to make any designated strand last sends this word by the automorphism of pure braids given by conjugation with a permutation braid and basepoint transport. The full twist \(Z\) is preserved, and the positive pair meridian in the other two labels is sent to a conjugate by a pure braid of their standard positive pair meridian. The latter assertion also follows directly by transporting the small transverse meridian along a path on the corresponding connected complex diagonal off the remaining collision diagonals, as in [P]'s meridian argument. Thus the total winding for the designated strand is conjugate in its ordinary pure braid group to (11). The same holds for its retained access path; changes of such paths conjugate the based meridian. This proves the required statement including orientation. Inverting a commutator in the sequel would not change its normal generation, but we keep the positive winding convention throughout.

By the surjectivity of \(d_T:P_G\to P_T\), choose \(g\in P_G\) such that
\[
                d_T(gL_i g^{-1})=Z_T A_{jk}^{-1}.
\]
Let
\[
                   R=[g L_i g^{-1},A_{ij}]\in N .
\]
Its \(T\)-coordinate is
\[
                    r_T=[A_{jk}^{-1},A_{ij}]\in P_T',
 \tag{12}
\]
because \(Z_T\) is central. This is a normal generator of \(P_T'\) by (8): modulo its normal closure, the two free-factor generators commute, so the quotient free factor is abelian. Let \(r\in P_G'\) be the unique supported lift of \(r_T\), provided by (9).

The full support of \(\rho_G(R)\) is contained in the triangles containing the edge \(ij\). Indeed for any clique not containing \(i\) the first argument of the commutator is trivial on restriction, even after conjugation. For any clique not containing both \(i,j\), the second argument restricts trivially. And size-two factors have trivial commutators. Thus only those triangles may contribute.

Now commute \(R\) separately with \(A_{ik}\) and \(A_{jk}\). Each such commutator is in \(N\), which is a normal subgroup. Its support in (7) is contained in the intersection of the triangles containing \(ij\) and the cliques containing the new edge. Since a clique with both edges must contain \(i,j,k\), and \(G\) is \(K_4\)-free, that intersection is the single triangle \(T\). Its \(T\)-coordinate is exactly \([r_T,A_{ik}]\) or \([r_T,A_{jk}]\). But these are also the coordinates of \([r,A_{ik}]\) and \([r,A_{jk}]\), respectively, because \(r\) is supported on \(T\). Thus injectivity of (7) yields equalities in the original \(P_G\),
\[
             [R,A_{ik}]=[r,A_{ik}],\qquad
             [R,A_{jk}]=[r,A_{jk}],
\]
and hence \(Q(r)\) commutes with both \(Q(A_{ik})\) and \(Q(A_{jk})\).

It also commutes with \(Q(A_{ij})\). Indeed already in \(P_G\), the supported element \(r\) commutes with the product \(A_{ij}A_{ik}A_{jk}\): in the factor \(T\) this product is the central full twist (8), and in every other clique factor \(r\) is the identity, so the commutator has every coordinate equal to the identity and is trivial by (7). After applying \(Q\), commutativity with that product and with its latter two factors gives commutativity with its first factor. Finally \(r\) commutes already in \(P_G\) with every edge generator not contained in \(T\) by supported restriction and (7). All edge meridians generate \(P_G\); their images generate \(\Pi_G\). This proves that \(Q(r)\) is central in \(\Pi_G\).

Every element of the supported copy of \(P_T'\) is a product of conjugates of \(r\) and its inverse by elements of \(P_G\), since (12) is a normal generator of \(P_T'\) and \(d_T\) is surjective. The image of every such conjugate is just \(Q(r)\) or its inverse, which are central. Thus the image of this supported subgroup is central, indeed cyclic. This holds for every triangle independently. By (9) their product is \(P_G'\). Finally surjectivity of \(Q\) gives \(Q(P_G')=\Pi_G'\). Its image is central, proving
\[
                              \gamma_3(\Pi_G)=1.                 \tag{13}
\]
This is an exact group-theoretic conclusion. In particular it does not require the determinant quotient to be residually nilpotent, nor attempt to deduce class two solely from the second graded quotient.

## 4. Exact actual torsion and finite group description

All quotient relations imposed on \(P_G\) in [P] are commutators. Therefore its abelianization is unchanged and is free abelian on the edge meridian classes. The latter standard hyperplane-arrangement abelianization also follows by killing nonedge meridians in the free-abelian meridian abelianization of \(P_N\). By (13) and the independently established exact integral degree-two result (1) of [P], the actual commutator subgroup is
\[
             \Pi_G'=\gamma_2(\Pi_G)/\gamma_3(\Pi_G)
                            \cong H^2(K(G)^{(2)};\mathbb Z).
\]
Since \(G\) is \(K_4\)-free, \(K(G)\) has dimension at most two; thus it equals its two-skeleton. This proves all of (2).

If \(x\in\Pi_G\) has finite order, its image in the free abelian abelianization must be zero, so \(x\in\Pi_G'\). Conversely any torsion element of the latter subgroup is a torsion element of \(\Pi_G\) itself. Since \(\Pi_G'\) is central and finitely generated abelian, its torsion elements form its finite central torsion subgroup and (3) follows. In particular these are finite-order group elements, not merely torsion classes in a quotient.

We recall the explicit realization from §8.3 of [P], now with actual torsion because of (13). For a given finite abelian group \(T=\bigoplus_j\mathbb Z/m_j\), choose a finite triangulated two-complex homotopy equivalent to a wedge of mapping cones of degree-\(m_j\) circle maps; their degree-two integral cohomology is exactly \(T\). A direct finite simplicial construction is given in [P] by a three-cycle target, a \(3m_j\)-cycle domain, the triangulated mapping cylinder strips and a cone off its domain. Wedge the resulting finite complexes along a vertex and barycentrically subdivide. The subdivision is flag since pairwise comparable faces form a chain, and is still two-dimensional. Its graph \(G\) (the one-skeleton) is therefore \(K_4\)-free with clique complex precisely the subdivided two-complex. This produces \(H^2(K(G);\mathbb Z)=T\), so (3) realizes \(T\) as the actual torsion subgroup. For \(\mathbb Z/2\) one can instead choose the barycentric subdivision of any finite triangulation of \(\mathbb{RP}^2\). The explicit degree-m mapping-cone diagnostics in [P] independently checked the cases \(m=2,3,4,5,7,9,12\); the general cohomology and (13) supply the proof.

For the full arithmetic group description, use the exact identification of \(\Pi_G'\) with the group \(A_G\) in (4), inherited from (1). Under that identification the commutator of the edge generators is exactly \(\omega(e,f)\) given by (5), by the oriented triangle calculation of [P]; all pairs outside a triangle give trivial commutator. Since \(\Pi_G'\) is central, we may write its law additively. Order the edge generators \(x_e=Q(A_e)\) by the chosen total order and define
\[
          s(p)=\prod_{e\text{ increasingly}} x_e^{p_e}
                   \quad(p\in\mathbb Z^{E(G)}).
\]
Every group element has a unique decomposition \(s(p)u\) with \(u\in\Pi_G'\): its abelianized class determines \(p\), then multiplying by \(s(p)^{-1}\) determines \(u\). The central commutator identity
\[
         x_e^{p_e}x_f^{q_f}
                  =[x_e,x_f]^{p_e q_f}x_f^{q_f}x_e^{p_e}
\]
holds for all integer exponents in a group with central commutators (by repeated commutation and inversion). Multiplying two ordered products \(s(p)s(q)\), move each \(x_f^{q_f}\) left across the earlier product's \(x_e^{p_e}\) for every \(e>f\). This contributes exactly the central cocycle
\(\sum_{e>f}p_e q_f\,\omega(e,f)\), with no extra terms because the commutators are central. The result is \(s(p+q)\) times that element. This proves (6) by the unique decomposition, without relying on a candidate presentation whose kernel might be larger than stated. In particular the construction is an exact group isomorphism, with the additive \(A_G\) computed by an integral Smith normal form. It also confirms directly that every finite torsion element must have zero edge-coordinate vector.

This class-two description has several immediate consequences. A \(K_4\)-free graph gives an abelian determinant group if and only if its clique complex has zero second integral cohomology, including any torsion contribution. For example a forest gives a free abelian group on edges, whereas the octahedral graph gives a nonabelian torsion-free class-two group with cyclic commutator. A flag triangulation of \(\mathbb{RP}^2\) gives a class-two group with a nontrivial central element of order exactly two. These assertions are strictly limited to the \(K_4\)-free class. For general graphs, Theorem 1 of [P] identifies the entire group by a presentation, and §8 of [P] identifies the second lower-central quotient, but its higher class and actual torsion are not classified by the present proof.

## 5. Antecedents and current scope

[P] Companion: *Fundamental groups of graph-determinantal complements: exact pure-braid centralization and clique-tree reconstruction*, January 2, 2027, all-graph Theorems 1 and 3, especially the exact quotient by central outer windings and integral cohomology computation. Immutable repository pin: [a3e9704a488e44b17691cef34a304d0a2e15462b](https://github.com/blakestone-x/math/blob/a3e9704a488e44b17691cef34a304d0a2e15462b/Algebra/YimJanaszCohenFalk-GraphDeterminantalComplement-FundamentalGroupAllGraphs-PureBraidCentralizationAndCliqueTree-20270102/proof.md). The present manuscript uses these proofs as mathematical inputs and does not reassert their priority.

[Y] Arnold Yim, *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2, printed p. 13 Remark 4.5, actual source https://arxiv.org/pdf/1506.05145v2 . The original determinant-group question is the source of [P]. We make no claim about whether every result was independently anticipated in the inaccessible full 2016 dissertation of same author/title.

[KS] Thomas Koberda and Alexander I. Suciu, *Graphic arrangement groups are torsion-free and residually finite*, arXiv:2612.21043v1, actual HTML https://arxiv.org/html/2612.21043v1 . Exact Theorem 1.1(ii), formula (1.3), proves injectivity of the clique-restriction map for ordinary graphic hyperplane arrangement groups; Theorem 1.3(iv), Eq. (7.3), and Theorem 7.8(iii) identify their integral meridian holonomy Lie ring (used in [P]). Those prior groups are torsion-free (Theorem 1.1(iii), Corollary 1.2), and each graded piece is free abelian (Theorem 1.3(ii)). Our quotient \(\Pi_G\) centralizes the total strand windings for reasons specific to graph-determinantal complements, and it has very different torsion behavior. The ordinary graphic-group embedding and graded torsion-free theorem are not claimed new.

[CF] Daniel C. Cohen and Michael J. Falk, *On graphic arrangement groups*, arXiv:1908.07664, Adv. Appl. Math. 126 (2021), 102130, DOI 10.1016/j.aam.2020.102130, https://arxiv.org/abs/1908.07664 . Their earlier result for \(K_4\)-free ordinary graphic hyperplane groups also supplies a clique embedding and demonstrates the sharp distinction from the determinant quotient. We use [KS]'s exact natural injection statement as a convenient general primary reference.

Classical inputs: the ordinary three-strand pure braid group and its full twist, conjugacy of positive based meridians of a connected diagonal, and central-commutator collection in groups of class at most two. We give the exact supported-coordinate and group-normal-form arguments that bridge those prior facts to the new determinant-group classification. Current exact prior-art screening and independent mathematical audits are recorded below.


## Independent verification and scoped prior record

- Independent combinatorics audit (January 2): HARD on the exact 22,087-byte mathematical draft. Reconstructed natural KS injection, supported commutator normal generation and direct product, outer winding conjugation to full twist times inverse opposite edge, second commutator localization, centrality and class-two identity, actual torsion, and ordered-product cocycle.
- Independent prior/mathematical audit (January 2): HARD on the same draft. Independently reconstructed all supported groups and localization relations, actual class two and torsion, signs of the cocycle, finite realization. Fresh exact WRS (14,045 records) and AIRR (5,380 records) records searched for determinant arrangements, fundamental groups, and torsion; no matching result. Current direct targeted search found the distinct Koberda–Suciu 2026 graphic hyperplane torsion-free theorem, explicitly credited. Scope GREEN, not an exhaustive priority guarantee.
- Parent mathematical input independently audited and now published at the above immutable commit; its separate integer cohomology diagnostic independently replayed exactly. The mathematical argument here is unchanged from the independent audits. No Lean formalization or external peer review is claimed.
