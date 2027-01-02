# Fundamental groups of graph-determinantal complements: exact pure-braid centralization and clique-tree reconstruction

January 2, 2027. Mathematical manuscript.

## 1. Exact source problem and statements

For a finite simple graph \(G\) with vertex set \([n]\), Arnold Yim [Y] defined the graph-determinantal arrangement by the edge minors of a generic \(2\times n\) complex matrix. Its complement is
\[
   U_G=\{(v_1,\ldots,v_n)\in(\mathbb C^2)^n:
                    \det(v_i,v_j)\ne0\text{ for all }ij\in E(G)\}.
 \tag{1}
\]
The actual source *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2, https://arxiv.org/pdf/1506.05145v2 , Theorem 4.4 computes higher homotopy groups via chordal-graph fibrations; printed page 13, Remark 4.5 explicitly says it is not clear what the fundamental group is in general, despite a short exact sequence from the fibration. Janasz [J], arXiv:2610.13291v1, October 9, 2026, Theorem A and Remark 4.3 solve the complete-graph fundamental group, but not the arbitrary graph question. We give an exact finite group presentation for every graph, and a more structured clique-tree answer for chordal graphs.

Discard isolated vertices of \(G\), which give contractible \(\mathbb C^2\) factors in (1), and relabel the remaining \(N\) vertices. Write \(P_N\) for the ordinary pure braid group of \(N\) ordered points in \(\mathbb C\), with its standard meridian generators \(A_{ij}\), \(1\le i<j\le N\). Let \(L_i\in P_N\) be a based motion in which strand \(i\) goes positively once around all the other points along a sufficiently large circle, other points fixed during that motion, with an access path from its original position and its reverse. These choices are well defined up to the conjugacy needed in the relations below; a concrete word convention is given in §4.

**Theorem 1 (all graphs).** The group of the complement (1) is
\[
 \boxed{\displaystyle
 \pi_1(U_G)\cong P_N\Big/
  \Big\langle\!\Big\langle
       A_{ij}\ (ij\notin E(G)),\
       [L_i,A_{jk}]\ (1\le i\le N,\ 1\le j<k\le N)
                  \Big\rangle\!\Big\rangle .}
 \tag{2}
\]
Here \(\langle\!\langle\cdot\rangle\!\rangle\) denotes normal closure; if there are no nonisolated vertices the group is trivial. Thus the answer is obtained from the ordinary graphic arrangement group (which kills the nonedge meridians) by making the total winding of each surviving strand central. With any standard finite presentation of \(P_N\), (2) is an explicit finite presentation involving finitely many added relators, computable directly from the input graph. No chordality or freeness assumption is used.

For each clique \(C\) with \(|C|=s\), let
\[
 \mathscr D_C=\{(v_i)_{i\in C}:v_i\ne0,\ [v_i,v_j]\ne0\ (i\ne j)\}.
\]
If \(s\ge2\) the individual nonzero conditions are automatic; for a singleton they make \(\mathscr D_C=\mathbb C^2\setminus\{0\}\).

**Theorem 2 (chordal clique reconstruction).** For a connected chordal graph with at least one edge, choose any clique tree of its maximal cliques. At each node \(C\) of size \(s\ge2\) assign the group
\[
              G_C=\pi_1(\mathscr D_C)
                         \cong \mathbb Z^{s-1}\times P_{s-1}.
 \tag{3}
\]
At each tree edge with separator \(S=C\cap C'\), assign the corresponding group \(G_S\) by the same formula if \(|S|\ge2\), or the trivial group for \(|S|=1\). The restriction homomorphisms from node groups to separator groups are explicit surjections described in §5. Then
\[
 \boxed{\displaystyle
       \pi_1(U_G)\cong
        \{(g_C)_C\in\prod_{\text{maximal }C}G_C:
                    g_C|_S=g_{C'}|_S
                  \text{ on every tree edge }CC'\}.}
 \tag{4}
\]
The node-group formula for complete cliques is due to Janasz [J]; the compatibility and restriction formula (4), together with the all-graph presentation (2), are the asserted extensions. In particular they give Yim's fundamental group explicitly for the chordal cases in his original fibration argument, without assuming freeness of the graph-determinantal divisor. Disconnected graphs split as products over their nontrivial connected components.

Theorem 1 can be used for any graph, including nonchordal examples; Theorem 2 also gives a direct iterative structure for chordal examples. No asphericity claim is made for the spaces (1), and ordinary pure braid groups \(P_s\) are distinct from robot braid groups of an underlying one-dimensional graph.

## 2. Meridians when coordinate divisors are filled in

We use the following elementary topological principle. Let \(X\) be a connected smooth complex manifold, with finitely many smooth connected hypersurfaces \(D_i\) (closed in \(X\)), such that every nonempty distinct-pair intersection is of complex codimension at least two, smooth transverse in our applications. Suppose their complement \(X^\circ\) is connected and each \(D_i\) minus the other hypersurfaces is path connected. Then
\[
      \pi_1(X^\circ)\twoheadrightarrow\pi_1(X)
\]
has kernel the normal closure of one meridian for every \(D_i\). A meridian means a small positively oriented circle in a transverse complex coordinate disk at a point of that hypersurface off all the others, based by an access path in \(X^\circ\).

For completeness, every loop in \(X\) can be perturbed, relative to the basepoint, to avoid the hypersurfaces by smooth approximation and general position: their real codimension is two, greater than the loop dimension. A nullhomotopy disk for a loop of \(X^\circ\), in \(X\), can likewise be perturbed relative to its boundary to meet each hypersurface transversely in finitely many interior points and avoid all pair intersections, whose real codimension is at least four. In the transverse coordinate at each intersection, the circle around a small disk in the source gives a positive or negative meridian according to the local orientation. Remove these finitely many source disks and join their boundary circles to the original boundary by disjoint access arcs. The fundamental group relation on the resulting punctured disk expresses the original loop as a product of conjugates of those meridians or their inverses. Conversely the meridians bound small transverse disks in \(X\). Finally any two points on the same component \(D_i\) off the others can be joined by a path there; a normal tubular disk bundle along that path transports the transverse oriented circle, giving conjugate based meridians in \(X^\circ\). The kernel assertion follows. In our polynomial applications the manifolds and intersections admit finite smooth stratifications; one can also simply apply transverse approximation to the coordinate linear strata in the ambient Euclidean space and keep the approximations within the open set \(X\). This is the standard filling-meridians argument, not a new topological theorem.

## 3. The open affine chart and its boundary meridians

After discarding isolated vertices, every column \(v_i=(a_i,b_i)^T\) is nonzero in \(U_G\): it has an edge to some other vertex and a zero column would violate that determinant condition. In the open chart
\[
      X=\{v\in U_G:a_i\ne0\text{ for every }i\},
\]
set \(z_i=b_i/a_i\). Then
\[
 [v_i,v_j]=a_i a_j(z_j-z_i).
\]
Consequently there is an explicit homeomorphism (indeed algebraic isomorphism)
\[
       X\cong(\mathbb C^*)^N\times
                 \operatorname{Conf}_G(\mathbb C),
 \quad \operatorname{Conf}_G(\mathbb C)
                =\{z\in\mathbb C^N:z_i\ne z_j\text{ if }ij\in E(G)\}.
 \tag{5}
\]
The second factor is the ordinary graphic hyperplane arrangement complement (not configuration of particles moving on the graph). Write its fundamental group as \(P_G\). Both factors are path connected, since the second is the complement of finitely many complex hyperplanes. \(U_G\) itself is path connected for the same elementary reason of being a nonempty Zariski open subset of complex affine space (a path can be obtained by avoiding finitely many algebraic hypersurfaces on a generic pair of complex lines).

The filled-in hypersurfaces in \(U_G\) are
\[
                    D_i=\{a_i=0\}\cap U_G .
\]
Each is an open subset of a complex affine coordinate hyperplane, so smooth of complex codimension one and irreducible as an algebraic open set. It is nonempty: choose \(b_i\ne0\), \(a_j\ne0\) for all other vertices and all their slopes distinct. The same choice proves \(D_i\) minus the other hypersurfaces is a nonempty open subset of this affine hyperplane. Such subsets are path connected as above. Distinct intersections, if nonempty, are transverse coordinate hyperplanes inside the open set \(U_G\); for adjacent \(i,j\) the intersection is actually empty since both columns with first coordinate zero would be collinear. These meet the exact hypotheses of §2.

Write \(t_i\) for the generator of the \(i\)-th \(\mathbb Z\) factor of \(\pi_1((\mathbb C^*)^N)\). Every \(t_i\) is central in the product group \(\pi_1(X)=\mathbb Z^N\times P_G\). We compute the meridian of \(D_i\) in these coordinates. Choose a base configuration with all \(a_j=1\) and all \(z_j\) pairwise distinct (so in particular in \(\operatorname{Conf}_G\)). Keep all other columns fixed and move \(z_i\), with \(a_i=1\), along an access path avoiding all the other \(z_j\) to a large positive real number \(R\) outside a disk containing them. Then adjust \(a_i\) along the positive real ray to a small \(\varepsilon>0\), keeping \(z_i=R\). At this point take the loop
\[
           a_i=\varepsilon e^{2\pi i s},\qquad
           b_i=\varepsilon R,\qquad 0\le s\le1 ,
 \tag{6}
\]
and reverse the two access paths.

Indeed the loop (6) bounds a transverse disk through the point \((0,\varepsilon R)\) of \(D_i\) by filling in \(a_i\). It meets no other filled-in divisor since the other \(a_j=1\). All edge determinants involving \(i\) remain nonzero throughout the disk: they are \(a_i z_j-\varepsilon R\), whose absolute nonconstant term is strictly smaller than \(\varepsilon R\) for \(|a_i|\le\varepsilon\), because \(R>|z_j|\). The other determinants remain fixed and nonzero. Thus this is a genuine positively oriented meridian of \(D_i\).

Under (5), its loop in the first torus factor is \(t_i\). Its slope \(z_i=R e^{-2\pi i s}\) makes a **clockwise** circuit about all the other points, with the same access path taken before and after. Hence its \(P_G\) component is the inverse of the image of the total winding loop \(L_i\) defined in §1. The meridian is exactly \(t_i L_i^{-1}\) in the direct product (where \(L_i\) denotes its image in \(P_G\)); path-choice changes do not affect its normal closure. By §2,
\[
             \pi_1(U_G)
                     =(\mathbb Z^N\times P_G)/
                                  \langle\!\langle t_iL_i^{-1}\rangle\!\rangle .
 \tag{7}
\]
This equality incorporates all the kernel relations introduced by filling the affine-chart divisors, not just sufficient relations.

## 4. Eliminate the torus and obtain an explicit pure-braid presentation

The ordinary graphic arrangement group \(P_G\) itself is a standard quotient of \(P_N\), as discussed by Cohen and Falk [CF], *On graphic arrangement groups*, and more generally by the same filling-meridians principle. Start from the full configuration space of pairwise distinct points in \(\mathbb C^N\) and fill in the diagonals \(z_i=z_j\) for nonedges. Each such filled-in diagonal is smooth in the open space \(\operatorname{Conf}_G(\mathbb C)\), and the complement of the other diagonals on it is nonempty and path connected. Distinct diagonal intersections have complex codimension at least two; their coordinate intersections are linear subspaces, so the general-position proof in §2 applies even where more than two meet. A meridian of the filled-in diagonal is the usual pure braid generator \(A_{ij}\), up to based conjugacy. Thus
\[
               P_G=P_N/\langle\!\langle
                                  A_{ij}\ (ij\notin E(G))
                                    \rangle\!\rangle .
 \tag{8}
\]
This part is a known graphic arrangement fact; the new relations come from (7), not from re-proving (8).

In (7), adjoin generators \(t_i\) to any presentation of \(P_G\) with all the centrality relations \([t_i,P_G]=[t_i,t_j]=1\), and impose \(t_i=L_i\). Eliminating these generators yields precisely the quotient of \(P_G\) by making every \(L_i\) central. It is sufficient to impose \([L_i,A_{jk}]=1\) for the images of the ordinary generating meridians of \(P_N\), since these generate \(P_G\). Commutativity of the \(L_i\)'s with each other then follows automatically because each is a word in those generators. Conversely the quotient by these commutators admits central elements \(L_i\), so mapping \(t_i\) to \(L_i\) defines an inverse to the natural map from that quotient to (7). This proves (2).

For clarity about finiteness and braid conventions, choose the standard real base configuration \(1,\ldots,N\), the elementary half-twists \(\sigma_j\) of adjacent points, and the usual pure generators
\[
        A_{ij}=\sigma_{j-1}\cdots\sigma_{i+1}\,
                  \sigma_i^2\,
                  \sigma_{i+1}^{-1}\cdots\sigma_{j-1}^{-1}.
\]
One can choose the access paths for the last strand's positive outer loop so that
\[
                     L_N=A_{1N} A_{2N}\cdots A_{N-1,N}
 \tag{9}
\]
in the convention of concatenation corresponding to this displayed order (reversing the path multiplication convention reverses the consistent order). This is the usual boundary loop in the fiber \(\mathbb C\setminus\{1,\ldots,N-1\}\) of the pure braid forgetting fibration: a circle about all punctures is the product of their positive meridians, with the arcs ordered from the basepoint. Equivalently this follows from the full-twist factorization \(\Delta_N^2=\Delta_{N-1}^2(A_{1N}\cdots A_{N-1,N})\). For a different \(i\), permute labels so the chosen strand is last; a permutation braid \(\beta\) carrying the labels to this order transports the word (9) to the corresponding pure braid, by conjugation with \(\beta\) (or its inverse according to the labeling convention). Geometrically this is just taking the outer loop after transporting the configuration, and transporting back. It is a based meridian image as in §3, up to conjugacy. Centrality of a conjugate of a group element is equivalent to centrality of that element, so any access-path conjugation has no effect on the group quotient (2). This provides an explicit braid-word prescription with finitely many operations in the standard braid generators; one may instead use the geometric description to define the same relators.

There is a useful consistency check. For a forest, the graphic arrangement group \(P_G\) is free abelian on its edges: after fixing one base coordinate per connected component, the edge differences and those base coordinates give an invertible linear coordinate chart, with precisely the edge-difference coordinates required nonzero. Thus centralization adds no relation and \(\pi_1(U_G)=\mathbb Z^{|E(G)|}\). For a complete graph, §5 recovers the known Janasz group. These are examples, not limitations of (2).

## 5. Complete-clique complement and exact restriction fibrations

For a clique \(C\) of size \(s\ge2\), choose two distinct labeled pivot vertices \(i_1,i_2\). Put \(A=(v_{i_1},v_{i_2})\in GL_2(\mathbb C)\). Every other column has unique coordinates
\[
             v_j=A\binom{\alpha_j}{\alpha_j z_j},
                \qquad \alpha_j,z_j\in\mathbb C^* .
\]
Both coordinates before taking the ratio must be nonzero because \(v_j\) is not collinear with either pivot. Two such other columns are linearly independent exactly when their \(z\)'s are distinct. Thus
\[
        \mathscr D_C\cong
       GL_2(\mathbb C)\times(\mathbb C^*)^{s-2}
                               \times\operatorname{Conf}_{s-2}(\mathbb C^*).
 \tag{10}
\]
The last factor is the configuration of \(s-2\) labeled nonzero distinct complex numbers, and is homeomorphic to the ordinary configuration of \(s-1\) points with one distinguished point fixed at zero; translation splits off \(\mathbb C\) from the full configuration, so its fundamental group is \(P_{s-1}\). Also \(\pi_1(GL_2(\mathbb C))=\mathbb Z\) by the deformation retract to \(U(2)\) and its determinant fibration with simply connected kernel \(SU(2)\cong S^3\). This proves (3), the known complete case. The ordinary configuration spaces of a punctured plane are aspherical by the classical Fadell–Neuwirth forgetting fibrations and induction, because the successive fibers are punctured planes. In particular \(\pi_2(\mathscr D_C)=0\), with the \(GL_2\) factor contributing no \(\pi_2\). For a singleton \(\mathscr D_{\{i\}}=\mathbb C^2\setminus0\simeq S^3\), so its \(\pi_1\) and \(\pi_2\) also vanish.

Let \(S\subseteq C\) be a nonempty subclique of size \(t\). Forgetting columns outside \(S\) defines
\[
                      r_{C,S}:\mathscr D_C\to\mathscr D_S .
\]
It is a locally trivial fibration with connected fiber. For \(t\ge2\), choose the pivots of (10) within \(S\) in both spaces, and use the same labels. Then the map is the identity on \(GL_2\), forgets the corresponding \(\alpha_j\)'s and exactly the \(z_j\)'s outside \(S\). This is locally trivial by the Fadell–Neuwirth theorem for configurations in \(\mathbb C^*\), or by choosing local pairwise disjoint small disks of the retained punctures and isotopies moving those punctures while fixing zero. The fiber is a torus times configuration of the removed points in the complement of the retained punctures, hence connected. If \(t=1\), retain its nonzero vector \(v=(a,b)\). We can choose a globally continuous matrix
\[
           A(v)=(v,(-\overline b,\overline a)^T)\in GL_2(\mathbb C).
\]
Its determinant is \(|a|^2+|b|^2>0\). Applying \(A(v)^{-1}\) to all other columns gives a global product trivialization of the forgetting map over \(\mathbb C^2\setminus0\), with the retained vector fixed to \(e_1\). Its fiber is connected: every other column has nonzero second coefficient (to avoid \(e_1\)), hence is uniquely \((w_j\alpha_j,\alpha_j)\), \(\alpha_j\in\mathbb C^*\) and the \(w_j\in\mathbb C\) distinct. The fiber is \((\mathbb C^*)^{s-1}\times\operatorname{Conf}_{s-1}(\mathbb C)\). This handles the one-vertex separator without excluding it or silently assuming an invertible retained pair.

For \(t\ge2\) the induced map on fundamental groups in the common pivot coordinates is particularly explicit: it keeps the \(GL_2\) winding factor, projects the \(\alpha\)-torus coordinates onto the retained labels, and is the ordinary pure-braid forgetful map deleting the discarded \(z\)-strands while retaining the distinguished zero strand. For \(t=1\) the target group is trivial. All these maps are surjective, by connectedness of the fibers and the homotopy long exact sequence.

Different separators of the same clique may require different pivot labels. The restriction maps are nevertheless intrinsic forget-column maps. To convert a node from one chosen pair of pivots to another, form the new \(2\times2\) matrix of the two corresponding coordinate columns in (10), multiply \(A\) on the right by that matrix, and apply its inverse to every remaining column before taking the new nonzero first-coordinate factor and ratio. This is an explicit invertible rational transition of coordinates on (10), whose denominators are nonzero because all clique minors are nonzero. On a based loop representing torus windings and pure braids, this rule computes the induced isomorphism by the same continuous matrix and slope operations. Hence the different-pivot convention neither alters the groups nor introduces an unspecified restriction homomorphism: one can compute each edge map on concrete labeled loops in the node group. Basepoints can be chosen simultaneously from one matrix with all column directions pairwise distinct, so forgetting columns uses the exact retained base configuration. This avoids hidden conjugations between unrelated choices.

## 6. Proof of clique-tree reconstruction

Let \(G\) be connected chordal on at least two vertices. Use the classical clique-tree theorem: its maximal cliques have a tree in which the cliques containing any vertex form a connected subtree. Every tree edge separator is nonempty, by the connectivity of \(G\). Root the tree at some maximal clique and add other cliques in parent-before-child order. The new clique meets the previous union exactly in its parent separator, since any vertex also in a previous clique belongs to all cliques on the connecting path by the running-intersection property. There are no edges between the new exclusive vertices and the previous exclusive vertices outside the separator: an edge would lie in some maximal clique, which is in the new vertex's connected clique subtree; the old vertex's subtree would then contain both that clique and a previous clique, forcing it into the separator.

Each nonisolated column is required nonzero in the final connected graph. We can therefore keep the nonzero-column condition in every intermediate union (its vertices already belong to some maximal clique of size at least two, so it is automatic there). The previous complement and the new clique complement glue exactly as the topological pullback
\[
        U_{\rm new}
          =U_{\rm old}\times_{\mathscr D_S}\mathscr D_C ,
 \tag{11}
\]
on the common coordinates \(S\), because the edge conditions are precisely those within the two parts and agree on the common subclique. The topology equality is immediate from the coordinate-product subspaces.

Here is the fundamental group pullback fact needed in (11). Suppose \(p:X\to B\) is any continuous based map of connected spaces, and \(q:Y\to B\) is a locally trivial fibration with path-connected fiber \(F\), with \(\pi_2(B)=0\). For its pullback \(E=X\times_B Y\), projection \(E\to X\) is a fibration with the same fiber \(F\). Its homotopy long exact sequence and naturality with \(Y\to B\) show that its boundary map \(\pi_2(X)\to\pi_1(F)\) factors through \(\pi_2(B)=0\). Thus both sequences
\[
  1\to\pi_1(F)\to\pi_1(E)\to\pi_1(X)\to1,\qquad
  1\to\pi_1(F)\to\pi_1(Y)\to\pi_1(B)\to1
 \tag{12}
\]
are exact. Connected fibers and connected base also make the pullback path connected. There is a canonical map
\[
          \pi_1(E)\to\pi_1(X)\times_{\pi_1(B)}\pi_1(Y).
\]
It is an isomorphism: the second group projects surjectively to \(\pi_1(X)\) because \(\pi_1(Y)\to\pi_1(B)\) does; its kernel is the identified \(\pi_1(F)\) of the second sequence. The canonical map is the identity on these kernels via the actual fiber inclusion and induces identity on the common quotient \(\pi_1(X)\). A homomorphism between short exact extensions with these properties is bijective (lift a quotient element to prove surjectivity and compare the kernels; injectivity follows in the same way). No base asphericity or section is required. This proves the pullback fact.

Apply it with \(B=\mathscr D_S\), \(Y=\mathscr D_C\), \(X=U_{\rm old}\). All its hypotheses were verified in §5, including \(\pi_2(B)=0\) for singleton separators. Thus each addition computes the new fundamental group as the fiber product of the old group and the known new clique group over the known separator group, with the explicit restriction maps. Induct from the root clique. At each stage membership in the resulting fiber product amounts precisely to compatibility on the tree edges already added; the induced restriction to a parent clique is the relevant component projection by construction. This gives exactly (4).

For example a chordal graph formed by joining two maximal cliques of sizes \(s_1,s_2\) along a single vertex has \(\pi_1\cong(\mathbb Z^{s_1-1}\times P_{s_1-1})\times(\mathbb Z^{s_2-1}\times P_{s_2-1})\). For \(K_4\vee\overline{K_t}\) of the separate graph-minor nonfreeness study, the maximal cliques have size five, meeting in the same clique of size four. Its group is the \(t\)-fold fiber product of \(\mathbb Z^4\times P_4\) over \(\mathbb Z^3\times P_3\), with the same two pivot columns in the common separator so all maps are simple forgetful maps. This illustrates that the topological structure computation is independent of the logarithmic freeness status of the arrangement.

The arguments use only \(\pi_2\) of the clique separators, not \(\pi_j\) for arbitrary graphs. We do not assert that complements (1) are Eilenberg–Mac Lane spaces; indeed even complete-clique complements have a nontrivial \(GL_2\) higher-homotopy factor, in accordance with Yim's known higher-homotopy calculation.

## 7. Antecedents and scope

[Y] Arnold Yim, *Homological Properties of Determinantal Arrangements*, arXiv:1506.05145v2 (July 12, 2015), actual Theorem 4.4 and printed page 13 Remark 4.5, https://arxiv.org/pdf/1506.05145v2 . The remark notes the fundamental group of the successive complements is not clear in general; his chordal forgetting argument and higher homotopy conclusions are credited. The later May 2016 Purdue thesis of the same title (abstract available, full direct PDF inaccessible in our source lookup) is also recorded: https://docs.lib.purdue.edu/open_access_dissertations/731/ . No claim of exhaustive absence of every unpublished antecedent.

[J] Marek Janasz, *Geometry of some determinantal arrangements*, arXiv:2610.13291v1 (October 9, 2026), actual Theorem A and Remark 4.3, https://arxiv.org/html/2610.13291v1 . Establishes the complete-maximal-minor group, including \(D_{2,n}\), which is precisely (3) for a complete graph. We make no priority claim for this individual node-group formula.

[CF] Daniel C. Cohen and Michael J. Falk, *On graphic arrangement groups*, Advances in Applied Mathematics 126 (2021), 102130, DOI 10.1016/j.aam.2020.102130, https://arxiv.org/abs/1908.07664 . The quotient of the pure braid group by nonedge meridians in (8) is a known graphical-arrangement fact. That paper concerns coordinate diagonal equations, not the homogeneous \(2\times n\) determinant equations (1). Our additional centralization relators arise from filling the affine-chart coordinate divisors, not from ordinary graphic configuration spaces.

Standard tools include general position for disks against complex hypersurfaces, the usual meridian presentation of the pure braid group and boundary product, the Fadell–Neuwirth configuration forgetting fibrations, homotopy long exact sequences and the classical chordal clique-tree characterization. These are credited and not claimed novel. The final verification and exact current-prior scope are recorded below.

[KS] Thomas Koberda and Alexander I. Suciu, *Graphic arrangement groups are torsion-free and residually finite*, arXiv:2612.21043v1, December 13, 2026, https://arxiv.org/abs/2612.21043 . The actual abstract proves the ordinary graphic HYPERPLANE arrangement groups are vertex-deletion fiber products for arbitrary graphs and embed into the product of clique pure braid groups as compatible tuples. This is an exact recent antecedent for the analogous clique-product topology and explicitly credited. It concerns coordinate diagonals in the affine plane, not the homogeneous determinant column complement (1). Our all-graph centralization quotient introduces the additional relations from the coordinate-divisor fillings; our chordal tree theorem uses the different clique groups (3), which retain the determinant-column torus factors and discards singleton separator groups. We do not infer the all-graph hyperplane residual or clique-product properties for the determinant quotient, nor claim discovery of the general clique-product idea.


## 8. Exact second lower-central quotient and arbitrary graded torsion

For a group \(H\), write \(\gamma_1(H)=H\) and \(\gamma_{j+1}(H)=[\gamma_j(H),H]\). Let \(K(G)\) denote the clique complex of \(G\), i.e. the simplicial complex whose simplices are its nonempty cliques, and \(K(G)^{(2)}\) its two-dimensional skeleton.

**Theorem 3.** For every graph \(G\), with \(\Pi_G=\pi_1(U_G)\),
\[
             \gamma_2(\Pi_G)/\gamma_3(\Pi_G)
                       \ \cong\ H^2(K(G)^{(2)};\mathbb Z).
 \tag{13}
\]
In particular every finitely generated abelian group occurs as the second lower-central quotient of a graph-determinantal complement **even for some \(K_4\)-free graph**. This includes arbitrary finite torsion in that graded quotient, in contrast to the torsion-free graded pieces of the ordinary graphic hyperplane group proved by Koberda–Suciu [KS]. We do not assert torsion in the determinant fundamental group itself, nor any converse criterion for its abelianness based solely on (13).

### 8.1. Exact integral triangle computation in the prior hyperplane group

We use the already established integral holonomy presentation for the ordinary graphic hyperplane group \(P_G\), not any conjecture about the determinant group. Specifically the actual [KS] §7.2, equation (7.3) gives Kohno's integral presentation by meridian generators \(x_H\) and relations
\([x_H,\sum_{K\supset X}x_K]=0\) over the codimension-two flats \(X\). Their Theorem 7.8(iii) identifies this integral holonomy Lie ring isomorphically with \(\operatorname{gr}(P_G)=\bigoplus_j\gamma_j(P_G)/\gamma_{j+1}(P_G)\); the map sends the meridian to its first graded class. This is a directly imported exact result, including its integral (not merely rational) scope. We spell out its degree-two consequence to fix all signs.

For an edge \(ij\), \(i<j\), denote its first graded meridian class by \(e_{ij}\). The first degree is free abelian on the graph edges. Every unordered pair of distinct edges determines one codimension-two flat of the graphic arrangement. If the edges are disjoint, no other hyperplane contains that flat; if they share one vertex, a third hyperplane contains the flat exactly when the three endpoints form a triangle, and it is then the third edge of that triangle. This is immediate from the equal-coordinate equations for the two edges. Thus the degree-two Lie group has all brackets of pairs not lying in a triangle equal to zero. For each triangle \(i<j<k\), the three potentially nonzero brackets are subject only to the ordinary infinitesimal braid relations
\[
 [e_{ij},e_{ik}+e_{jk}]=0,\quad
 [e_{ik},e_{ij}+e_{jk}]=0,\quad
 [e_{jk},e_{ij}+e_{ik}]=0.
\]
Define \(c_{ijk}=[e_{ij},e_{jk}]\). In antisymmetric bracket notation the relations are exactly
\[
             [e_{ij},e_{ik}]=-c_{ijk},\qquad
             [e_{ik},e_{jk}]=-c_{ijk}.                    \tag{14}
\]
The third relation is redundant. There is no other bracket in this triangle's degree-two component, and its three pair brackets do not belong to any other triangle's pair set. The free degree-two Lie ring on the edge generators is the exterior square; its degree-two subgroups on different unordered pairs are independent before imposing these relations. Consequently the quotient by the displayed two independent unit-coefficient relations per triangle, and by zero brackets for all the other pairs, is freely generated over \(\mathbb Z\) by the \(c_{ijk}\) indexed by all triangles. In particular this identifies \(\gamma_2(P_G)/\gamma_3(P_G)\) exactly with the integral degree-two triangle lattice, not just its rank.

### 8.2. Centralization gives the simplicial coboundary

By (7)–(8), \(\Pi_G\) is obtained from \(P_G\) by imposing commutators \([L_i,A_{ab}]\). Each of these is in \(\gamma_2(P_G)\). In the class-two quotient \(P_G/\gamma_3(P_G)\), the commutator subgroup is central, so the normal closure of these relators there is just the subgroup generated by their images in \(\gamma_2(P_G)/\gamma_3(P_G)\). Moreover lower central series commute with a surjective group homomorphism by induction on their definition. It follows that
\[
 \gamma_2(\Pi_G)/\gamma_3(\Pi_G)
  \ \cong\
   \big(\gamma_2(P_G)/\gamma_3(P_G)\big)\big/
            \left\langle [L_i,A_{ab}]\bmod\gamma_3(P_G)\right\rangle .
 \tag{15}
\]
No higher-order relation or conjugation can change this exact degree-two quotient: the indicated images are central in the class-two quotient, and the full kernel is their normal closure by Theorem 1.

The abelianized class of \(L_i\) in \(P_G\) is precisely \(\sum_{j:ij\in E(G)} e_{\min(i,j),\max(i,j)}\). Indeed a positive outer loop of strand \(i\) winds once positively around the diagonal for every incident edge, while all other coordinate differences have zero winding. Equivalently use the geometric definition in §1 and the ordinary meridian abelianization of the graphic group.

For an edge \(a<b\), only triangles containing that edge can contribute to \([L_i,e_{ab}]\) by §8.1. If \(i\) is neither endpoint, the only possible such triangle containing \(i\) is \(\{i,a,b\}\), and the two contributions from the incident edges \(ia,ib\) cancel by \([e_{ab},e_{ai}+e_{bi}]=0\). The relation is therefore zero in this case.

If \(i=a\) is the lower endpoint, the contribution of a triangle with sorted vertices \(j<k<l\) is as follows:
* for its edge \(jk\), the term is \([e_{jl},e_{jk}]=+c_{jkl}\);
* for its edge \(jl\), the term is \([e_{jk},e_{jl}]=-c_{jkl}\);
* for its edge \(kl\), the term is \([e_{jk},e_{kl}]=+c_{jkl}\).

These are exactly the signs of the oriented simplicial boundary
\(\partial_2[j,k,l]=[k,l]-[j,l]+[j,k]\). If \(i=b\) is the upper endpoint, the contribution is the negative of the lower-endpoint one, since their sum is the sum of both other triangle edges bracketed with the given edge and vanishes by the infinitesimal braid relation. Thus the relation subgroup in (15) is the image of the transpose of the integral oriented triangle boundary matrix: for every oriented edge \(a<b\), its lower-endpoint relation is precisely the incident-triangle signed sum \(\partial_2^{\mathsf T}e_{ab}\), all other relators are either its negative or zero.

Identify the triangle lattice with the free group of integral simplicial two-cochains of \(K(G)^{(2)}\), by assigning \(c_{ijk}\) to the usual increasing-oriented triangle basis cochain. The edge incidence transpose is exactly the coboundary \(C^1\to C^2\). The two-skeleton has no three-simplices, so every two-cochain is a cocycle. Equations (15) and (14) prove
\[
     \gamma_2(\Pi_G)/\gamma_3(\Pi_G)
          \cong C^2(K(G)^{(2)};\mathbb Z)/\delta C^1(K(G)^{(2)};\mathbb Z)
          =H^2(K(G)^{(2)};\mathbb Z).
\]
Isolated vertices removed in §1 have no edges or triangles, and do not change this degree-two cohomology. This proves (13) for the original graph too.

For the complete graph \(K_N\), the two-skeleton of the simplex has \(\operatorname{rank}H^2=\binom{N-1}{3}\) and no torsion, as follows from the simplicial simplex chain complex (or just the ranks of its exact boundary complex). This is consistent with the degree-two rank of \(P_{N-1}\) in the known complete group (3). In contrast, the octahedral graph \(K_{2,2,2}\) is \(K_4\)-free with clique complex the triangulated two-sphere. Formula (13) gives \(\mathbb Z\) in its second lower-central quotient, so its determinant fundamental group is nonabelian even though no clique has four vertices. The earlier chordal clique-tree abelian examples do not extend to all \(K_4\)-free graphs.

### 8.3. Exact graded torsion and universality via flag two-complexes

Let \(A\) be any finitely generated abelian group, written as
\(\mathbb Z^r\oplus\bigoplus_j\mathbb Z/m_j\) with \(m_j\ge2\).
There is a finite two-dimensional simplicial complex \(X\) with \(H^2(X;\mathbb Z)\cong A\): take the wedge of \(r\) triangulated two-spheres and, for each \(m_j\), a triangulated mapping cone of a degree-\(m_j\) map from a circle to a circle. The latter has the homotopy type of the CW complex with one cell in each of dimensions zero, one and two, the two-cell attaching with degree \(m_j\); its second integral cohomology is \(\mathbb Z/m_j\) by the cellular cochain complex. Wedges at a common vertex give direct sums in degree two. If \(A=0\), one may simply take a point.

For explicit finite simplicial realizations of each mapping cone, take a target three-cycle of vertices \(b_0,b_1,b_2\) (no filling triangle), and a disjoint domain cycle of \(3m_j\) vertices \(a_h\), labeled cyclically. Map \(a_h\) to \(b_{h\bmod3}\). A simplicial model of its mapping cylinder is the union of the two cycles and the triangles
\[
       \{a_h,a_{h+1},b_{(h+1)\bmod3}\},\qquad
       \{a_h,b_{h\bmod3},b_{(h+1)\bmod3}\}
\]
for cyclic \(h\): these split each strip quadrilateral into two triangles and identify their target edges according to the degree map. Their intersections are common faces, as is seen from the distinct domain labels and the cyclic target edges. This is the triangulated mapping cylinder, with domain and target circles both embedded. Add a new vertex and cone off the domain circle by one triangle over each of its edges. This is a finite two-dimensional simplicial mapping cone, homotopy equivalent to the above degree-\(m_j\) attachment. Thus no abstract nontriangulable CW space is required. Wedge these finite complexes by identifying just one vertex of each.

Take the barycentric subdivision \(\operatorname{sd}X\), a flag simplicial complex: its vertices are the nonempty faces of \(X\), and two vertices are adjacent in its one-skeleton precisely when the corresponding faces are comparable by inclusion. A pairwise adjacent collection is therefore a totally ordered chain of faces and spans exactly a simplex of the barycentric subdivision. Hence if \(G\) is its one-skeleton, \(K(G)=\operatorname{sd}X\). As \(X\) has dimension at most two, \(G\) contains no \(K_4\), and its clique complex is equal to its own two-skeleton. Barycentric subdivision preserves the realization and its cohomology, so (13) gives
\[
                \gamma_2(\Pi_G)/\gamma_3(\Pi_G)\cong A.
\]
In particular the graded quotient may have any finite abelian torsion group. For the special torsion \(\mathbb Z/2\), one could equally use the barycentric subdivision of a triangulated real projective plane. Koberda–Suciu's torsion-free result is for \(\operatorname{gr}(P_G)\), the graphic hyperplane group. The additional determinant filling relations change its degree-two lattice by exactly the simplicial coboundary, and account for this arbitrary torsion without contradiction. These examples do not prove that \(\Pi_G\) itself contains a torsion element, since a torsion class of an element modulo a deeper lower-central subgroup need not be represented by a finite-order element. They also do not claim residual torsion-free nilpotence of the determinant quotient or classify its higher graded pieces.


## 9. Independent checks and current scope

The supplementary exact integer diagnostic `GraphDeterminantalSecondLCS-CliqueCohomologyExactDiagnostic-20270102.js` constructs the explicit triangulated mapping cones of §8.3 and their barycentric subdivisions, then reduces the integral triangle coboundary by unit pivots. For m=2,3,4,5,7,9,12 (108 through 648 triangles), all but one row are eliminated by unit pivots, and the remaining row has gcd m, confirming the predicted cyclic torsion. It independently checks the octahedral sphere gives exactly one free row. This is a finite consistency check, not the unrestricted proof.

Independent director, prior-art and combinatorics cold audits reconstructed the full all-graph meridian centralization and chordal clique compatibility. The exact integral degree-two identity and Moore-space/flag universality were separately reconstructed by the director and prior lane; the combinatorics lane also reviewed the main proof. Own full repository tree at 579d (checked independently by the director) found no corresponding determinant fundamental-group result; fresh WRS 14,045 and AIRR 5,379 broad determinant arrangement, chordal and clique aliases at 11:50 UTC January 2, 2027 found no exact record. Focused current searches located the actual Yim Remark 4.5, complete case Janasz, ordinary graphic quotient Cohen–Falk and exact recent graphic hyperplane fiber products and integral holonomy Koberda–Suciu [KS], credited without extrapolating their conclusions to the homogeneous determinant groups. No independent later determinant fundamental-group presentation or integral triangle-coboundary identity was found. The 2016 dissertation abstract/full-text limitation is disclosed in §7. No external peer review or Lean formalization is claimed.
