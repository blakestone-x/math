Reproduce with `bash build-clean-slice.sh` and the pinned Lean and built dependencies on PATH. This formalizes the explicit allocated-block finite copy core only.

# Clean-edge side-slice actual graph copy formal supplement



Actual theorem scope: literal graph product ((K×H)×J), target edge changes H coordinate s→t inside quotient q0. Given explicit allocated label W→Bool×Q, every vertex outside roots assigned adjacent quotient fiber, adjacent outside vertices same block, attachments to u/v have distinct side labels, at most one anchor per block. Starting from original injective non-induced F embedding into transitive K, build_block_map constructs actual translated per-block graph embeddings using graph automorphisms, then explicit sliceMap separates roots, quotient labels, side slices, and within-block injection. clean_slice_single_copy gives actual injective non-induced F copy mapping uv to target edge and every other edge active, with all allocated neighbor fibers' stars active. clean_slice_activate derives literal bootstrap rule activation. This checks core gluing/injectivity/attachment correctness under explicit allocation; deriving allocation existence from clean components/cardinality and full arbitrary-coordinate Cartesian iterations remain prose, as do probabilistic comparison/threshold, full all-forest theorem and external novelty. No external review claim.

Hashes, axiom report distribution and final signatures:
      2 [Quot.sound]
     68 [propext, Classical.choice, Quot.sound]
      2 [propext, Quot.sound]
     10 [propext]
     16 none
3cf9152dfbd301056420c7c6ebe15cecdf2c3644905941d82e9695bd695e2aa5  Base.lean
36f51ec54cf2c98856c333be68b406977271c21d73cf70cb3383cca6b90d9f93  Leaf.lean
a9a68a819f546915ad222599fcde364a38dfbf800cfa98f43d69991dca45f5a1  Path.lean
d552620459e4b38ba685fea9b6c580fd0b60becc87c0ea4f454cf928fca4be98  Growth.lean
f90959f38d9d68ad2d0dc756d61ab989ec4d7519980061b32b1c48d82b2dd6bd  Stages.lean
99d0aa78917c5bb4074753d9bc15d77e3e52ca5da3b28d286409dc6e8ed35e08  Products.lean
d5341f84b6625889f809535c7c601910d48fb848f0a6037fad3e0ce6734804fd  Allocation.lean
1d2d6bcae2e7712e8b053605bbff726a25d9d233ca7a35270d8c1303589f46ae  Slice.lean
76b1b2fd06b09539adf5f25b812fc96c9373743f9bd3bf5f3d6b3d3cf8cdc0e7  Activate.lean
deebdd0298a421313db6140ec862ab8e39552457add183116fab285106939810  CheckClean.lean
710d46d8510932e509d071e2479101b2bc4d16e638ed9543f007ea0563638448  build.sh
PendantBootstrap.clean_slice_single_copy.{u_1, u_2, u_3, u_4} {W : Type u_1} {V : Type u_2} {U : Type u_3}
  {Q : Type u_4} {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q} {u v : W} {q0 : Q}
  {l : W → Bool × Q} {a : V} {s t : U} {A : (V × U) × Q → (V × U) × Q → Prop} (huv : F.Adj u v) (hst : H.Adj s t)
  (hl : PendantBootstrap.Allocation F J u v q0 l) (ht : PendantBootstrap.TransitiveGraph K) (g : W → V)
  (hi : Function.Injective g) (ha : ∀ (i j : W), F.Adj i j → K.Adj (g i) (g j)) (hsym : Symmetric A)
  (hstars :
    ∀ (w : W),
      PendantBootstrap.Outside u v w → PendantBootstrap.LayerStars (PendantBootstrap.Product K H) J A (l w).2) :
  ∃ map,
    Function.Injective map ∧
      map u = ((a, s), q0) ∧
        map v = ((a, t), q0) ∧
          (∀ (i j : W), F.Adj i j → (PendantBootstrap.Product (PendantBootstrap.Product K H) J).Adj (map i) (map j)) ∧
            ∀ (i j : W), F.Adj i j → ¬(i = u ∧ j = v ∨ i = v ∧ j = u) → A (map i) (map j)
PendantBootstrap.clean_slice_activate.{u_1, u_2, u_3, u_4} {W : Type u_1} {V : Type u_2} {U : Type u_3} {Q : Type u_4}
  {F : SimpleGraph W} {K : SimpleGraph V} {H : SimpleGraph U} {J : SimpleGraph Q} {u v : W} {q0 : Q} {l : W → Bool × Q}
  {a : V} {s t : U} {A : (V × U) × Q → (V × U) × Q → Prop} (huv : F.Adj u v) (hst : H.Adj s t)
  (hl : PendantBootstrap.Allocation F J u v q0 l) (ht : PendantBootstrap.TransitiveGraph K) (g : W → V)
  (hi : Function.Injective g) (ha : ∀ (i j : W), F.Adj i j → K.Adj (g i) (g j)) (hsym : Symmetric A)
  (hc : PendantBootstrap.Closed F (PendantBootstrap.Product (PendantBootstrap.Product K H) J) A)
  (hstars :
    ∀ (w : W),
      PendantBootstrap.Outside u v w → PendantBootstrap.LayerStars (PendantBootstrap.Product K H) J A (l w).2) :
  A ((a, s), q0) ((a, t), q0)
PASS proof module and standalone importer, two fresh pinned replays. 49 combined declarations, 98 reports (including 16 no axioms).
