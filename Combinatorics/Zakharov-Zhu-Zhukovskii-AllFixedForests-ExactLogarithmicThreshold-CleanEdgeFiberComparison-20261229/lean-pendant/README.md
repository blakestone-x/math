Reproduce with `bash build.sh` using the exact pinned Lean/dependencies on PATH (or CLONECHAIN_DEPS). This formalizes the graph-level **pendant two-edge path** deterministic growth lemma, not the complete all-forest probability threshold.

# Pendant two-edge path deterministic bootstrap theorem: exact finite graph formalization



Actual graph-level mathematical scope: literal simple Cartesian-product graph; non-induced injective F-copy closure with every other edge active; actual motif leaf z adjacent degree-two x, its other neighbor u; explicit injective one- and two-vertex attachment maps verifying all F edges; vertex-transitive automorphism translation of partial embedding, initial layer's full ambient stars, propagation to adjacent layer's entire stars, connected second factor fill. BootstrapClosure least symmetric rule closure, exact recursive synchronous Stage and proof closure iff some finite stage. deleted_embedding_percolates_finite takes actual injective non-induced embedding of F−z into K, initial internal K-layer full, transitive K and connected H, and gives finite number of rounds in which every product edge is active. Product transitivity and connectivity in actual Mathlib graph formalized; regrouped Cartesian powers follow by ordinary iteration. Probabilistic independent-fiber and union-bound exponential threshold, edge counts and arbitrary-degree forest comparison remain prose. No claim full Q6.1 or external review.

Frozen hashes, report distribution and checked signatures:
      2 [Quot.sound]
     40 [propext, Classical.choice, Quot.sound]
      2 [propext, Quot.sound]
      8 [propext]
     16 none
3cf9152dfbd301056420c7c6ebe15cecdf2c3644905941d82e9695bd695e2aa5  Base.lean
36f51ec54cf2c98856c333be68b406977271c21d73cf70cb3383cca6b90d9f93  Leaf.lean
a9a68a819f546915ad222599fcde364a38dfbf800cfa98f43d69991dca45f5a1  Path.lean
d552620459e4b38ba685fea9b6c580fd0b60becc87c0ea4f454cf928fca4be98  Growth.lean
f90959f38d9d68ad2d0dc756d61ab989ec4d7519980061b32b1c48d82b2dd6bd  Stages.lean
99d0aa78917c5bb4074753d9bc15d77e3e52ca5da3b28d286409dc6e8ed35e08  Products.lean
046250c518153b31ea2e2c276052d6bc5ca0180cd872ff214ca7113796fbb135  CheckBootstrap.lean
940e256d7ef15764340e1ebbd49295dcff267abf642dd3ba4169d6c26701b20f  build.sh
PendantBootstrap.pendant_bootstrap_percolates.{u_1, u_2, u_3} {W : Type u_1} {V : Type u_2} {U : Type u_3}
  {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {u x z : W} {A : V × U → V × U → Prop} {h₀ : U}
  (hm : PendantBootstrap.Motif F u x z) (hK : PendantBootstrap.TransitiveGraph K) (hH : H.Connected)
  (hf : ∃ f, PendantBootstrap.PartialEmbed F K (fun w => w = z) f) (hfull : PendantBootstrap.LayerFull K A h₀)
  (a b : V × U) :
  (PendantBootstrap.Product K H).Adj a b → PendantBootstrap.BootstrapClosure F (PendantBootstrap.Product K H) A a b
PendantBootstrap.deleted_embedding_percolates_finite.{u_1, u_2, u_3} {W : Type u_1} {V : Type u_2} {U : Type u_3}
  [Fintype W] [Fintype V] [Fintype U] {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {u x z : W}
  {A : V × U → V × U → Prop} {h₀ : U} (hm : PendantBootstrap.Motif F u x z) (hK : PendantBootstrap.TransitiveGraph K)
  (hH : H.Connected) (f : { w // w ≠ z } → V) (hi : Function.Injective f)
  (ha : ∀ (a b : { w // w ≠ z }), F.Adj ↑a ↑b → K.Adj (f a) (f b)) (hfull : PendantBootstrap.LayerFull K A h₀) :
  ∃ n,
    ∀ (a b : V × U),
      (PendantBootstrap.Product K H).Adj a b → PendantBootstrap.Stage F (PendantBootstrap.Product K H) A n a b
PendantBootstrap.transitive_product.{u_2, u_3} {V : Type u_2} {U : Type u_3} {K : SimpleGraph V} {H : SimpleGraph U}
  (hK : PendantBootstrap.TransitiveGraph K) (hH : PendantBootstrap.TransitiveGraph H) :
  PendantBootstrap.TransitiveGraph (PendantBootstrap.Product K H)
PendantBootstrap.connected_product.{u_2, u_3} {V : Type u_2} {U : Type u_3} {K : SimpleGraph V} {H : SimpleGraph U}
  (hK : K.Connected) (hH : H.Connected) : (PendantBootstrap.Product K H).Connected
PASS proof module and standalone importer, two fresh pinned replays. 34 declarations /68 axiom reports; no warnings or admissions.


[Lean-checked clean-edge slice copy and activation](CLEAN-SLICE.md) (49 combined theorem declarations/98 reports): explicit allocated blocks, translated graph embeddings, disjoint slices, actual injective copy and all remaining edges active. Existence of allocation from forest components and full threshold proof remain prose.
