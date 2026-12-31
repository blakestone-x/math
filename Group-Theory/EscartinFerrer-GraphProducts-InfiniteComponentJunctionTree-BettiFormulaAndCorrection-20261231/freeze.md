# An exact first L²-Betti formula for graph products with a connected infinite hub, and a correction to the two-finite-vertex formula

## 1. Statements and scope

Let Γ be a finite simplicial graph with nontrivial countable vertex groups A_v, and let G be their graph product. Write I for the vertices with infinite A_v and F for the remaining vertices (finite A_v). For any subset S of vertices, use G_S to denote the full graph-product subgroup on S, with G_empty=1; all full subgraphs embed by the normal form theorem or the canonical retraction.

Suppose I is nonempty and some connected component C0 of Γ[I] has a neighbor at every finite vertex, i.e. every v in F is adjacent to at least one vertex of C0. This includes F empty. For any connected component C of Γ[I], put S_C={v in F : v has a neighbor in C}. Hence S_C0=F. Write h(S)=1/|G_S| when G_S is finite and h(S)=0 otherwise. Since the A_v for v in S are finite and nontrivial, h(S)=∏_{v∈S}|A_v|^{-1} if S is a clique (including the empty clique), and h(S)=0 otherwise. Indeed for a clique G_S is the direct product of its finite constituents; for a nonclique it contains the free product of two nontrivial finite groups, which is infinite.

For a component C and finite neighbor set S_C define B(C)=0 if C has at least two vertices or G_{S_C} is infinite; if C={x} and G_{S_C} is finite let B(C)=β₁^{(2)}(A_x)/|G_{S_C}|. This avoids an undefined 0·∞ when a countable group has infinite β₁.

THEOREM A. Under the above hub hypothesis,
    β₁^{(2)}(G)= B(C0)+ Σ_{C≠C0} [ B(C)+h(S_C) ].
For cyclic vertex groups this simplifies to
    β₁^{(2)}(G)= Σ_{C≠C0 : S_C clique} ∏_{v∈S_C}|A_v|^{-1}.
The latter formula is an explicit weighted separability criterion for arbitrary finite-order subgraph and any finite number of finite-order vertices. The hypothesis is necessary for this proof, not claimed for arbitrary mixed graph products. Under the same hypothesis the formula is also valid when finite vertex groups are arbitrary and infinite vertex groups have zero β₁. All groups countable; no torsion-free Atiyah assumption.

THEOREM B (correction of a published preprint statement). In Marcos Escartín-Ferrer, arXiv:2610.09704v1 (7 October 2026), introductory Theorem1.2 states a four-term weighted formula for graph products of cyclic groups with exactly two finite-order vertices u,v, of orders a,b. That formula is false as printed if u,v are nonadjacent; we exhibit a C4 counterexample, pinpoint the erroneous component-count identity in the proof, and give a direct proof of the correct three-term nonadjacent formula (already appearing as source Theorem4.14, with a typographical infinity/finite-vertex symbol in its hypothesis). The valid adjacent case is unaffected. The correction is independent of any later parts of the source.

## 2. Precise cocycle inputs

For a countable group H let N(H) be its left group von Neumann algebra on ℓ²(H), and U(H) its ring of affiliated operators. Peterson–Thom, *Group cocycles and the ring of affiliated operators*, Invent. Math. 185 (2011), 561–592, actual Theorem2.2 identifies β₁^{(2)}(H)=dim_{N(H)} H¹(H;U(H)), and their Remark2.3 gives for H≤G that dim_{N(G)} H¹(H;U(G))=β₁^{(2)}(H), with H¹(H;U(G))=0 exactly when this Betti number is zero. Their Eq.(2),(3) details the affiliated-algebra cohomology dimension. In these formulas dim is the extended von Neumann dimension for right modules (left multiplication is the group action); finite direct sums and short exact sequences are additive. The 1-cocycles c(g) satisfy c(gh)=c(g)+g c(h); inner ones have c(g)=(1−g)z for a fixed z∈U(G) (opposite sign to the usual representative harmless).

For any subgroup H≤G the H-fixed submodule of U(G) has dimension β₀^{(2)}(H)=1/|H| (zero for infinite H). More precisely it is e_H U(G), where e_H is the orthogonal projection onto H-fixed vectors of ℓ²(G). For H finite, e_H=|H|^{-1}Σ_{h∈H}h, and τ(e_H)=1/|H|. For H infinite, a fixed ℓ² vector is constant along each infinite H-orbit on G, so is zero. For an affiliated operator z, the equations (1−h)z=0 mean on its dense domain that its values lie in the intersection of fixed spaces, so e_H z=z (and conversely); composition with each bounded 1−h gives that equality on the domain, hence its closure. This also proves that an inner cocycle parameter on an infinite subgroup is unique. Standard dimension identity dim_N(e_H U)=τ(e_H) follows from rank-density of N in U, as in Peterson–Thom §2 (or flat dimension-preserving extension). In particular all invariant submodules referenced below are actual modules with the stated dimension.

We also use the standard L² Künneth formula for direct products of countable groups, in degree 1. If both factors are infinite then β₁^{(2)}=0 because β₀ of both is zero. If exactly one factor H is finite then β₁^{(2)}(W×H)=β₁^{(2)}(W)/|H|; this also follows by finite-index scaling. These facts have no finite presentation hypothesis (Lück *L²-Invariants*, Theorem 6.54(5), β₀ formula and product formula). In the both-infinite case with potentially infinite Betti numbers use the direct vanishing, which also follows directly from cocycles restricted to an infinite direct product: by Künneth convention 0·∞=0 for dimensions of tensor factors.

## 3. Pieces with a connected infinite induced graph

LEMMA. Let P be the graph product on a finite induced graph whose infinite-vertex induced graph C is connected and has at least two vertices, and each finite vertex has a neighbor in C. Then β₁^{(2)}(P)=0.

Proof. Regard any cocycle c:P→U(P). For each edge xy in Γ[C], the subgroup A_x×A_y is generated by two infinite commuting vertex groups and hence is a direct product with β₁^{(2)}=0. By Peterson–Thom Remark2.3 the restriction of c to it is inner. Write c(g)=(1−g)z_xy for every g∈A_x×A_y. If two edges meet at x, their parameters must be equal, because their difference is A_x-fixed and A_x is infinite. Since a connected graph with at least two vertices has no isolated vertices and its edges connect along chains, there is one common z for all edges and thus for every infinite vertex group.

A finite vertex v has a neighboring infinite vertex x. For every h∈A_v and g∈A_x one has gh=hg. The cocycle identity gives
    (1−g)c(h) = (1−h)c(g) = (1−h)(1−g)z.
The group elements commute, so (1−g)[c(h)−(1−h)z]=0 for every g∈A_x. Infinite fixed-space vanishing forces c(h)=(1−h)z. Thus the cocycle agrees with an inner cocycle on all vertex groups, which generate P, and is inner everywhere. Theorem2.2 yields β₁^{(2)}(P)=0. ∎

If instead C={x}, every finite vertex in the piece is adjacent to x, so the piece is A_x×G_S. The direct-product formula just recorded gives precisely B(C).

## 4. Star-of-groups decomposition and exact dimension

Define the central graph-product group P0=G_{C0∪F}. For any other infinite component C let P_C=G_{C∪S_C} and E_C=G_{S_C}. By construction these are all induced subgraphs, the intersections between a leaf and central graph are exactly S_C, and there are no edges between two distinct infinite components. Every edge of Γ is in the central graph or one of the leaf graphs: finite–finite edges are in central; infinite–infinite edges lie within one component; infinite–finite edges lie in the piece of that component. The presentation of the star of groups with central P0, leaf P_C and edge group E_C embedded by these canonical inclusions is therefore exactly the graph-product presentation: identical finite generator groups are identified with their central copies, no stable letters (the underlying graph is a tree), and all and only the required vertex relations and edge commutations are imposed. Thus G is its fundamental group. This also covers S_C empty (trivial edge group, free product).

For each vertex piece P_C, including P0, §3 gives β₁^{(2)}(P_C)=B(C), and P_C is infinite, so H⁰(P_C;U(G))=0. For each edge E_C either:
(a) E_C finite: H¹(E_C;U(G))=0 by averaging (or β₁ finite-group vanishing and Remark2.3);
(b) E_C infinite: the adjacent peripheral vertex has B(C)=0. Also G_F contains E_C and is therefore infinite; the central vertex has B(C0)=0 (whether singleton or not). Hence H¹(P0;U(G)) and H¹(P_C;U(G)) vanish by Remark2.3. It follows that the map from the sum of the vertex H¹'s to the sum of edge H¹'s is identically zero: each edge component is the difference of the two adjacent restrictions, and either the target or both sources vanish.

The ordinary Mayer–Vietoris sequence with coefficients U(G) for the Bass–Serre tree has segment
   ⊕_{vertices} H⁰(P_C;U(G)) → ⊕_{edges} H⁰(E_C;U(G))
    → H¹(G;U(G)) → ⊕_{vertices} H¹(P_C;U(G))
    → ⊕_{edges} H¹(E_C;U(G)).
For clarity this is the standard derived-Hom exact sequence of the augmented tree chain complex
  0→⊕_edges Z[G/E_C]→⊕_vertices Z[G/P_C]→Z→0,
using Shapiro's lemma; because the tree is contractible this sequence is exact even for infinite stabilizers. All maps are right N(G)-linear. The just-established endpoint vanishing therefore gives a short exact sequence with middle H¹(G;U(G)), left sum of edge H⁰, right sum of vertex H¹. Additivity of extended dimension, Remark2.3 for vertex groups and the invariant projection calculation in §2 for edge H⁰ give β₁^{(2)}(G)=Σ B(C)+Σ h(S_C). This is Theorem A including countable vertex groups and possible infinite β₁; no subtraction of infinite dimensions.

When all vertex groups are cyclic, every infinite cyclic group has vanishing β₁, so every B(C) is zero. Another direct proof in that special case (useful for checking the scope) is obtained by normalizing on each infinite generator x via invertible 1−x in U(G), whose kernel and cokernel vanish because x has infinite order. For connected C, the commutation relations give c(x)=(1−x)z_C with one z_C. The hub forces c(v)=(1−v)z_0 for every finite generator v. Remaining commuting relations require precisely z_C−z_0 to be G_{S_C}-fixed; finite relations are automatically satisfied by inner values. Every assignment of those parameters extends to a cocycle by the presentation; after quotienting by common inner z_0 this yields ⊕_{C≠C0}e_{G_{S_C}}U(G) directly. The star proof avoids even needing the invertibility assertion and gives arbitrary group version.

## 5. Correction of Escartín-Ferrer Theorem1.2 and all two nonadjacent finite vertices

Write b(Λ)=β₁^{(2)}(A_Λ), where A_Λ is the RAAG on Λ. For nonempty Λ, b(Λ)=#connected components−1, by the standard Davis–Leary RAAG formula (source Theorem2.6). For Λ empty b(Λ)=0.

The literal introductory Theorem1.2 (arXiv source printed p2) states
  β₁^{(2)}(G_Γ) = (1−1/a)(1−1/b)b(Γ)
        +(1/a)(1−1/b)b(Γ−u)+(1/b)(1−1/a)b(Γ−v)
        +(1/ab)b(Γ−{u,v}).
Take Γ=C4 with cyclic order a,b (both ≥2) on opposite vertices u,v and infinite cyclic on the remaining x,y. Then Γ is the join of the independent pairs {u,v} and {x,y}. Thus
  G_Γ=(C_a*C_b)×(Z*Z),
a direct product of two infinite groups. Its β₁^{(2)} is 0. But Γ, Γ−u and Γ−v are connected, whereas Γ−{u,v} is two isolated vertices, so the displayed formula gives 1/(ab)>0. No empty-graph convention is involved. This is a counterexample for every a,b≥2.

The valid formula for nonadjacent u,v is already in source Theorem4.14 (printed p14, where the hypothesis's Γ_∞ symbol should be Γ_<∞):
  β₁^{(2)}(G_Γ) = (1−1/a−1/b)b(Γ)+b(Γ−u)/a + b(Γ−v)/b.                 (*)
Here is an independent proof of this correct statement, including disconnected Γ and all orders.

If Γ is connected, u,v nonadjacent implies a path from u to v with all internal vertices infinite cyclic. Its interior lies in one connected component C0 of Γ−{u,v} touching both; this is the hub. Every other infinite component touches at least one of u,v by connectedness. Let c_u denote the number touching only u, c_v the number touching only v, and c_b the number touching both (c_b≥1, including C0). Theorem A gives β₁=c_u/a+c_v/b, as S_C={u,v} is nonclique when it has both. On deleting u, exactly the c_u components become detached from the unique component containing v; similarly after deleting v. Hence b(Γ−u)=c_u and b(Γ−v)=c_v. This proves (*). The false introductory expression differs from (*) by (c_b−1)/(ab). It therefore agrees in this connected case exactly if c_b=1, and overestimates otherwise.

For completeness let Γ have r connected components. If u,v lie in the same connected component, the preceding calculation and free-product formula yield β₁=r−1+c_u/a+c_v/b, since all components contain infinite vertices and all other connected RAAGs have zero β₁. Here b(Γ)=r−1, b(Γ−u)=r−1+c_u and b(Γ−v)=r−1+c_v, yielding (*).

If u,v are in distinct components, put k_u equal to the number of connected components left in the component of u after deleting u, including k_u=0 if u is isolated. Define k_v similarly. If k_u>0, all its infinite components touch u and choosing any as hub gives β₁=(k_u−1)/a. If k_u=0, that connected component group is C_a with β₁=0 and β₀=1/a. In both cases β₁−β₀=(k_u−1)/a, and likewise for v. Other components are connected nonempty RAAGs with β₁=β₀=0. The full free product is infinite, and the free-product β₁ formula gives β₁=r−1+(k_u−1)/a+(k_v−1)/b. But b(Γ−u)=r−1+k_u−1 and b(Γ−v)=r−1+k_v−1 (both remaining graphs nonempty); hence (*).

The precise source error is the component-count identity in the proof immediately after Theorem4.14, labeled "Theorem1.3" on printed p15 (intended Theorem1.2):
   b(Γ−{u,v}) = b(Γ−u)+b(Γ−v)−b(Γ).
For C4 the left side is 1 and right side 0. More generally with connected Γ and nonadjacent u,v the discrepancy is c_b−1. Thus the source's attempted algebraic passage from (*) to its introduction is invalid. We preserve Theorem4.14 as the correct nonadjacent formula, with independent proof above. If u,v are adjacent their finite-induced graph is a clique and the four-term expression is already supported by source Theorem1.1(1); this case is not contradicted. The source Remark4.15 cycle example is also consistent with actual β₁=0, so the counterexample does not invalidate the whole paper.

## 6. Bibliographic and prior scope

- Escartín-Ferrer, arXiv:2610.09704v1, actual introductory Theorem1.2 (printed p2), Theorem4.14 (printed p14), proof misnumbered Theorem1.3 and Remark4.15 (printed p15), Theorem1.1(1) adjacent case. Direct source: https://arxiv.org/pdf/2610.09704.
- Peterson–Thom, *Group cocycles and the ring of affiliated operators*, Invent. Math. 185 (2011), 561–592, Theorem2.2 and Remark2.3; author's PDF https://math.vanderbilt.edu/peters10/petersonthom.pdf. Exact dimensions and zero criterion checked on pp567–568.
- Lück, *L²-Invariants: Theory and Applications to Geometry and K-Theory*, Springer 2002, standard degree-one Künneth and finite-index/free-product formulas. The ordinary tree Mayer–Vietoris sequence is explained in §4 directly.
- Davis–Okun, *Cohomology computations for Artin groups, Bestvina–Brady groups, and graph products*, Groups Geom. Dyn. 6(2012), 485–531. Their explicit graph-product results distinguish all infinite factor groups and all finite factor groups, not general mixed products. This paper provides known L² formulas in those regimes and weighted Coxeter formulations; neither a general weighted Coxeter solution nor an all-finite RACG formula is claimed here.
- The RAAG β₁ component formula, graph-product subgroup embeddings, Bass–Serre assembly and affiliated-algebra cohomology are established antecedents. The contribution of Theorem A is a direct exact mixed-family graph criterion under the hub hypothesis and the arbitrary-countable extension. The correction is of the literal v1 introduction, not its adjacent case or the body three-term theorem. Recent/historical source searches, own and WRS/AIRR exact source/author queries returned no matching mixed hub formula or correction; independent prior scoped GREEN for cyclic/finite-infinite hub and requested for the general-countable extension. No first-solve claim for the already-known three-term formula.
