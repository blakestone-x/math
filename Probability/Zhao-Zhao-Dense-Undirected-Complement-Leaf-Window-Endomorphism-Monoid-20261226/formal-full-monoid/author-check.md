# Author direct Lean elaboration PASS: dense undirected complement-leaf full deterministic monoid

Exact 17,188B source SHA19fcb68f04c063cdadf36eab99eefe51b09948e1b9b4498b6f484dda4f93047a frozen source; Check1156B SHA08fc90088ade6d16be59586ed43606238c1efaa1b61b2e452f3c7ac2b55bcd92 frozen source; wrapper1638B SHAe13bdb2e38689dcabfdf4a4530bfbe098046bfc4c1b309d30e4b9eaac63f6811 frozen source Wrapper expects ZhaoZhaoUndir.lean/Check.lean, ZHAO_ZHAO_DEPS and LEAN_BIN, same exact nine pins as Energy.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and existing pinned deps. Two exact direct source replays via lean -j1 --stdin EXIT0 and actual #check signatures; 13 axiom reports only standard propext/Quot.sound or additionally Classical.choice, no sorry/admit/axiom. Separate importer prepared; author sandbox read-only cannot produce own fresh object. Independent fresh root wrapper/importer and immutable public replay pending.

Scope matches deterministic section of exact source frozen source SHA b596d1b79f6d086afed9fd9c7ccfad17dda969e0ba5d45ca2ce93588551865d2. Finite base W and leaf-parent index I. Present base arcs A; B i w indicates missing parent i–base w adjacency. Dense relation encodes base, leaf, parent vertex constructors exactly, leaf-to-base universal, leaf/parent cliques, only own leaf-parent pair missing. No assumptions on stochastic graph. Base A loopless, rigid, has a nonneighbor distinct at each vertex. Each parent has at least one missing base adjacency, each possible parent-to-base collapse has a witness z with missing base w–z but present parent–z; distinct parents j≠i have witness missing j–w and present i–w. These witness forms are consequences of manuscript's many complement neighbors (≥30) and common-neighbor cap≤2, and low-degree parent separation. We do not formalize those probabilistic hypotheses. Finite idempotent power proved using pigeonhole on iterate maps and positive periodic multiple. Join core proved every idempotent hom identity and every hom bijective with universal leaves permuted and base fixed. Actual full deterministic endomorphism iff unique pair permutation σ and K⊆Fix σ; constructor map preserves all edges, converse proved from join collapse and witnesses. Exact composition outer(τ,L) after inner(σ,K) is (σ.trans τ,K∩L), idempotence iff σ=id, all base/leaf present in image, parent i in image iff i∈K. No arithmetic cardinal/rank polynomial or Poisson law formalized, no external acceptance.

Actual output:
```text
'ZhaoZhaoUndir.full_pair_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_parent_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_base_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_leaf_in_image' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_hom' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.all_form_mapOf' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.mapOf_comp' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_unique' depends on axioms: [propext, Quot.sound]
'ZhaoZhaoUndir.mapOf_idempotent_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.finite_idempotent_power' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_retraction_identity' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.join_classification' depends on axioms: [propext, Classical.choice, Quot.sound]
'ZhaoZhaoUndir.full_endomorphism_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
ZhaoZhaoUndir.full_pair_classification.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] [DecidableEq I]
  (A : W → W → Prop) (B : I → W → Prop) (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A)
  (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z) (hb : ∀ (i : I), ∃ w, B i w)
  (hbase_sep : ∀ (i : I) (w : W), B i w → ∃ z, z ≠ w ∧ ¬A w z ∧ ¬B i z)
  (hparent_sep : ∀ (i j : I), i ≠ j → ∃ w, B j w ∧ ¬B i w) (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) f ↔ ∃ σ K, (∀ i ∈ K, σ i = i) ∧ f = ZhaoZhaoUndir.mapOf σ K
ZhaoZhaoUndir.mapOf_parent_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (i : I) : (∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.parent i) ↔ i ∈ K
ZhaoZhaoUndir.mapOf_base_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (w : W) : ∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.base w
ZhaoZhaoUndir.mapOf_leaf_in_image.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (i : I) : ∃ v, ZhaoZhaoUndir.mapOf σ K v = ZhaoZhaoUndir.Vertex.leaf i
ZhaoZhaoUndir.mapOf_hom.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (A : W → W → Prop) (B : I → W → Prop)
  (σ : I ≃ I) (K : Finset I) (hk : ∀ i ∈ K, σ i = i) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) (ZhaoZhaoUndir.mapOf σ K)
ZhaoZhaoUndir.all_form_mapOf.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype I] [DecidableEq I] (σ : I ≃ I)
  (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) (h : ZhaoZhaoUndir.Form f σ) :
  ∃ K, (∀ i ∈ K, σ i = i) ∧ f = ZhaoZhaoUndir.mapOf σ K
ZhaoZhaoUndir.mapOf_comp.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
  (hk : ∀ i ∈ K, σ i = i) : ZhaoZhaoUndir.mapOf τ L ∘ ZhaoZhaoUndir.mapOf σ K = ZhaoZhaoUndir.mapOf (σ.trans τ) (K ∩ L)
ZhaoZhaoUndir.mapOf_unique.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
  (he : ZhaoZhaoUndir.mapOf σ K = ZhaoZhaoUndir.mapOf τ L) : σ = τ ∧ K = L
ZhaoZhaoUndir.mapOf_idempotent_iff.{u_2, u_3} {W : Type u_2} {I : Type u_3} [DecidableEq I] (σ : I ≃ I) (K : Finset I)
  (hk : ∀ i ∈ K, σ i = i) :
  (∀ (v : ZhaoZhaoUndir.Vertex W I), ZhaoZhaoUndir.mapOf σ K (ZhaoZhaoUndir.mapOf σ K v) = ZhaoZhaoUndir.mapOf σ K v) ↔
    σ = Equiv.refl I
ZhaoZhaoUndir.finite_idempotent_power.{u_1} {V : Type u_1} [Fintype V] (f : V → V) :
  ∃ n, 0 < n ∧ ∀ (x : V), f^[n] (f^[n] x) = f^[n] x
ZhaoZhaoUndir.join_retraction_identity.{u_2, u_3} {W : Type u_2} {I : Type u_3} (A : W → W → Prop)
  (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (g : W ⊕ I → W ⊕ I)
  (hg : ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Join A) g) (hi : ∀ (v : W ⊕ I), g (g v) = g v) (v : W ⊕ I) : g v = v
ZhaoZhaoUndir.join_classification.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] (A : W → W → Prop)
  (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z) (g : W ⊕ I → W ⊕ I)
  (hg : ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Join A) g) :
  ∃ σ, (∀ (w : W), g (Sum.inl w) = Sum.inl w) ∧ ∀ (i : I), g (Sum.inr i) = Sum.inr (σ i)
ZhaoZhaoUndir.full_endomorphism_iff.{u_2, u_3} {W : Type u_2} {I : Type u_3} [Fintype W] [Fintype I] (A : W → W → Prop)
  (B : I → W → Prop) (ha : ∀ (w : W), ¬A w w) (hr : ZhaoZhaoUndir.Rigid A) (hn : ∀ (w : W), ∃ z, z ≠ w ∧ ¬A w z)
  (hb : ∀ (i : I), ∃ w, B i w) (hbase_sep : ∀ (i : I) (w : W), B i w → ∃ z, z ≠ w ∧ ¬A w z ∧ ¬B i z)
  (hparent_sep : ∀ (i j : I), i ≠ j → ∃ w, B j w ∧ ¬B i w) (f : ZhaoZhaoUndir.Vertex W I → ZhaoZhaoUndir.Vertex W I) :
  ZhaoZhaoUndir.Hom (ZhaoZhaoUndir.Dense A B) f ↔ ∃ σ, ZhaoZhaoUndir.Form f σ

```
