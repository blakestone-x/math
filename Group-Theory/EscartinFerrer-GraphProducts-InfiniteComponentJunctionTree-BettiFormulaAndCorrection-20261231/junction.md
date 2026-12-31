# Junction-tree extension of Theorem A

Keep the notation and arbitrary nontrivial countable vertex groups of the main freeze, with I nonempty. Do not require a hub. For every component C of Γ[I] let S_C be its finite neighbors and write P_C=G_{C∪S_C}. Assume the following two conditions.

1. Every finite vertex is in some S_C, and each edge of Γ[F] has both endpoints in some S_C.
2. There exists a tree T on the family of infinite components such that for every finite vertex v, the nonempty set of nodes C with v∈S_C induces a connected subtree of T (running intersection).

Then
  β₁^{(2)}(G)= Σ_C B(C) + Σ_{CD∈E(T)} h(S_C∩S_D),
with B(C) as in the main theorem (defined using S_C) and h(S)=1/|G_S|, zero for infinite. In particular for cyclic factors the first sum vanishes. The formula is independent of the chosen running-intersection tree, as each right-hand side equals β₁^{(2)}(G).

Proof. Place P_C at node C and full subgroup G_{S_C∩S_D} at edge CD, with canonical injections. In the presentation of the fundamental group of this tree of groups every infinite vertex group occurs in exactly one node group. Every finite vertex group occurs at the connected family of nodes containing it, and the edge identifications identify precisely these copies, transitively along that subtree. Thus every vertex group appears exactly once after identifications. Each original commutation relation is represented: edges between infinite vertices lie in the corresponding C; infinite–finite edges lie in C∪S_C; finite–finite edges are covered by hypothesis 1. Conversely every commutation in any node group is an original graph edge because the pieces are full induced subgraphs. No extra relations or stable letters arise. The group is therefore the original graph product.

Each node group is infinite and has β₁=B(C) by the proof of §3. An edge group E=G_{S_C∩S_D} is either finite, in which case its H¹ with ambient affiliated coefficients is zero; or infinite, in which case G_{S_C} and G_{S_D} are both infinite because they contain E, so B(C)=B(D)=0. Thus the corresponding restriction from the two incident H¹ groups to H¹(E) vanishes in either case. This is exactly the same Mayer–Vietoris short exact sequence and dimension calculation as §4. The claimed formula follows without further assumptions.

For the hub hypothesis originally stated, take T the star centered at C0. Every finite vertex belongs to the hub bag (S_C0=F), so the running intersection condition is automatic, and the central bag covers all finite–finite edges. Then each intersection S_C∩S_C0=S_C, recovering Theorem A. No claim for support families lacking such a junction tree.
