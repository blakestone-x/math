# Independent local fresh object importer PASS: dense undirected monoid

26 December 2026 UTC. Independently inspected actual fresh root wrapper directory fresh object directory, exact source 17188B SHA19fcb68f04c063cdadf36eab99eefe51b09948e1b9b4498b6f484dda4f93047a and Check1156B SHA08fc90088ade6d16be59586ed43606238c1efaa1b61b2e452f3c7ac2b55bcd92. Actual object 770336B SHA2a34cfaf15082bd1dfa81cbab283e38b0f5ff6247dd46082356cad05a73c4338, proof log1115B SHAd24707e356cbf59039b268ebdaaed8a29e2736f710bf2b93408fec2e12691a9a, importer log5102B SHAd2be96c0d1327266e2b567a5eb111ed77b388d3ad7e320eae1a0eacf8d6a34aa.

Independently piped frozen exact Check.lean into fresh lean -j1 --stdin using above sole ZhaoZhaoUndir library path followed by existing exact pinned dependencies. EXIT0. All thirteen actual signatures checked with thirteen standard-only axiom reports. Deterministic finite endomorphism iff permutation and fixed-point subset, uniqueness, exact composition, idempotents and image classification; finite power and join core proved. Explicit hypotheses match source deterministic witnesses following good random event, not a Lean proof of random event or rank-cardinality/Poisson laws. Local source replay not immutable public yet; network-bootstrap and external review untested.

Actual importer:
```text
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
UNDIR IMPORTER EXIT0

```

