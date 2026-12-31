import IndependentPartitions
namespace IndependentPartitions
open Finset
open scoped BigOperators
variable {C U V I : Type*} [Fintype C] [DecidableEq C] [Fintype U] [DecidableEq U] [Fintype V] [DecidableEq V]

def GraphPart (adj : V → V → Prop) (k : ℕ) :=
  {P : Part V k // ∀ D ∈ P.1, Independent adj D}
noncomputable instance (adj : V → V → Prop) (k : ℕ) : Fintype (GraphPart adj k) := by
  classical
  unfold GraphPart
  infer_instance

variable (adjU : U → U → Prop) (cross : U → C → Prop) [DecidableRel cross]

def restricted (P : Finset (Finset (U ⊕ C))) : Finset (Finset U) :=
  (P.filter (fun D => (leftProj D).Nonempty)).image leftProj

omit [Fintype C] in
theorem restricted_card_le (P : Finset (Finset (U ⊕ C))) :
    (restricted P).card ≤ P.card :=
  card_image_le.trans (card_filter_le _ _)

omit [Fintype C] in
theorem restrict_partition (P : Finset (Finset (U ⊕ C))) (k : ℕ)
    (hP : IsPartition P k) : IsPartition (restricted P) (restricted P).card := by
  refine ⟨rfl, ?_, ?_, ?_⟩
  · intro D hD
    obtain ⟨E,hE,rfl⟩ := mem_image.mp hD
    exact (mem_filter.mp hE).2
  · intro u
    obtain ⟨D,hD,hu⟩ := hP.2.2.1 (Sum.inl u)
    have hu' := (leftProj_mem D u).mpr hu
    exact ⟨leftProj D,mem_image.mpr ⟨D,mem_filter.mpr ⟨hD,⟨u,hu'⟩⟩,rfl⟩,hu'⟩
  · intro D hD E hE hi
    obtain ⟨D',hD',rfl⟩ := mem_image.mp hD
    obtain ⟨E',hE',rfl⟩ := mem_image.mp hE
    obtain ⟨u,hu⟩ := hi
    have hh := hP.2.2.2 D' (mem_filter.mp hD').1 E' (mem_filter.mp hE').1
      ⟨Sum.inl u,mem_inter.mpr ⟨(leftProj_mem D' u).mp (mem_inter.mp hu).1,
        (leftProj_mem E' u).mp (mem_inter.mp hu).2⟩⟩
    rw [hh]

omit [Fintype C] [DecidableRel cross] in
theorem restricted_independent (P : Finset (Finset (U ⊕ C)))
    (hP : ∀ D ∈ P, Independent (combinedAdj adjU cross) D) :
    ∀ D ∈ restricted P, Independent adjU D := by
  intro D hD
  obtain ⟨E,hE,rfl⟩ := mem_image.mp hD
  intro u hu v hv hne hbad
  exact hP E (mem_filter.mp hE).1 (Sum.inl u) ((leftProj_mem E u).mp hu)
    (Sum.inl v) ((leftProj_mem E v).mp hv) (fun he => hne (Sum.inl_injective he)) hbad

def RestrictRange (k : ℕ) := (j : Fin (k+1)) × GraphPart adjU j.val
noncomputable instance (k : ℕ) : Fintype (RestrictRange adjU k) := by
  unfold RestrictRange
  infer_instance

def restrictGraphPart (k : ℕ) (P : GraphPart (combinedAdj adjU cross) k) : RestrictRange adjU k :=
  ⟨⟨(restricted P.1.1).card, Nat.lt_succ_of_le ((restricted_card_le _).trans_eq P.1.2.1)⟩,
    ⟨⟨restricted P.1.1,restrict_partition _ k P.1.2⟩,restricted_independent adjU cross _ P.2⟩⟩

noncomputable def oldLabel {j : ℕ} (P : GraphPart adjU j) (u : U) : P.1.1 :=
  ⟨Classical.choose (P.1.2.2.2.1 u), (Classical.choose_spec (P.1.2.2.2.1 u)).1⟩

omit [Fintype U] in
theorem oldLabel_mem {j : ℕ} (P : GraphPart adjU j) (u : U) :
    u ∈ (oldLabel adjU P u).1 := (Classical.choose_spec (P.1.2.2.2.1 u)).2

omit [Fintype U] in
theorem oldLabel_eq {j : ℕ} (P : GraphPart adjU j) (D : P.1.1) (u : U) (hu : u ∈ D.1) :
    oldLabel adjU P u = D := by
  apply Subtype.ext
  exact P.1.2.2.2.2 _ (oldLabel adjU P u).2 D.1 D.2
    ⟨u,mem_inter.mpr ⟨oldLabel_mem adjU P u,hu⟩⟩

omit [Fintype U] in
theorem oldLabel_surjective {j : ℕ} (P : GraphPart adjU j) : Function.Surjective (oldLabel adjU P) := by
  intro D
  obtain ⟨u,hu⟩ := P.1.2.2.1 D.1 D.2
  exact ⟨u,oldLabel_eq adjU P D u hu⟩

theorem oldLabel_block {j : ℕ} (P : GraphPart adjU j) (D : P.1.1) :
    oldBlock (oldLabel adjU P) D = D.1 := by
  ext u
  simp only [oldBlock,mem_filter,mem_univ,true_and]
  constructor
  · intro hu
    simpa [hu] using oldLabel_mem adjU P u
  · exact oldLabel_eq adjU P D u

theorem oldLabel_independent {j : ℕ} (P : GraphPart adjU j) (D : P.1.1) :
    Independent adjU (oldBlock (oldLabel adjU P) D) := by
  rw [oldLabel_block]
  exact P.2 _ D.2

def RestrictFiber (k : ℕ) (Q : RestrictRange adjU k) :=
  {P : GraphPart (combinedAdj adjU cross) k // restrictGraphPart adjU cross k P = Q}
noncomputable instance (k : ℕ) (Q : RestrictRange adjU k) : Fintype (RestrictFiber adjU cross k Q) := by
  classical
  unfold RestrictFiber
  infer_instance

omit [Fintype C] [DecidableRel cross] in
theorem restrict_eq_iff (k : ℕ) (P : GraphPart (combinedAdj adjU cross) k)
    (Q : RestrictRange adjU k) :
    restrictGraphPart adjU cross k P = Q ↔ restricted P.1.1 = Q.2.1.1 := by
  constructor
  · intro h
    exact congrArg (fun x : RestrictRange adjU k => x.2.1.1) h
  · intro h
    have hc : (restricted P.1.1).card = Q.1.val := (congrArg Finset.card h).trans Q.2.1.2.1
    rcases Q with ⟨j,Q⟩
    have hj : (⟨(restricted P.1.1).card,Nat.lt_succ_of_le ((restricted_card_le _).trans_eq P.1.2.1)⟩ : Fin (k+1)) = j :=
      Fin.ext hc
    unfold restrictGraphPart
    cases hj
    congr 1
    apply Subtype.ext
    apply Subtype.ext
    exact h

omit [Fintype U] in
theorem label_card (k : ℕ) (Q : RestrictRange adjU k) :
    Fintype.card Q.2.1.1 = Q.1.val := by
  rw [Fintype.card_coe,Q.2.1.2.1]

omit [Fintype U] in
theorem label_count_add (k : ℕ) (Q : RestrictRange adjU k) :
    Fintype.card Q.2.1.1 + (k-Q.1.val) = k := by
  rw [label_card]
  omega

noncomputable def fiberToExtension (k : ℕ) (Q : RestrictRange adjU k)
    (P : RestrictFiber adjU cross k Q) :
    Extension (oldLabel adjU Q.2) adjU cross (k-Q.1.val) := by
  refine ⟨⟨P.1.1.1, ?_⟩,P.1.2, ?_⟩
  · rw [label_count_add]
    exact P.1.1.2
  · intro D hD hn
    have hh : leftProj D ∈ restricted P.1.1.1 :=
      mem_image.mpr ⟨D,mem_filter.mpr ⟨hD,hn⟩,rfl⟩
    rw [(restrict_eq_iff adjU cross k P.1 Q).mp P.2] at hh
    exact ⟨⟨leftProj D,hh⟩,(oldLabel_block adjU Q.2 ⟨leftProj D,hh⟩).symm⟩

noncomputable def extensionToFiber (k : ℕ) (Q : RestrictRange adjU k)
    (P : Extension (oldLabel adjU Q.2) adjU cross (k-Q.1.val)) :
    RestrictFiber adjU cross k Q := by
  let P' : GraphPart (combinedAdj adjU cross) k :=
    ⟨⟨P.1.1, ⟨P.1.2.1.trans (label_count_add adjU k Q),P.1.2.2⟩⟩,P.2.1⟩
  refine ⟨P', (restrict_eq_iff adjU cross k P' Q).mpr ?_⟩
  change restricted P.1.1 = Q.2.1.1
  ext D
  constructor
  · intro hD
    obtain ⟨E,hE,rfl⟩ := mem_image.mp hD
    obtain ⟨i,hi⟩ := P.2.2 E (mem_filter.mp hE).1 (mem_filter.mp hE).2
    rw [hi,oldLabel_block]
    exact i.2
  · intro hD
    let i : Q.2.1.1 := ⟨D,hD⟩
    have hleft := getOld_left P (oldLabel_surjective adjU Q.2) i
    rw [oldLabel_block] at hleft
    exact mem_image.mpr ⟨getOld P (oldLabel_surjective adjU Q.2) i,
      mem_filter.mpr ⟨getOld_mem P (oldLabel_surjective adjU Q.2) i,
      by rw [hleft]; exact Q.2.1.2.2.1 D hD⟩,hleft⟩

noncomputable def fiberExtensionEquiv (k : ℕ) (Q : RestrictRange adjU k) :
    RestrictFiber adjU cross k Q ≃ Extension (oldLabel adjU Q.2) adjU cross (k-Q.1.val) where
  toFun := fiberToExtension adjU cross k Q
  invFun := extensionToFiber adjU cross k Q
  left_inv P := by apply Subtype.ext; apply Subtype.ext; apply Subtype.ext; rfl
  right_inv P := by apply Subtype.ext; apply Subtype.ext; rfl

omit [DecidableRel cross] in
theorem restriction_partition_count (k : ℕ) :
    Fintype.card (GraphPart (combinedAdj adjU cross) k) =
      ∑ Q : RestrictRange adjU k, Fintype.card (RestrictFiber adjU cross k Q) := by
  classical
  rw [← Fintype.card_sigma]
  exact (Fintype.card_congr (Equiv.sigmaFiberEquiv (restrictGraphPart adjU cross k))).symm

theorem global_extension_identity (k : ℕ) :
    Fintype.card (GraphPart (combinedAdj adjU cross) k) =
      ∑ Q : RestrictRange adjU k,
        ∑ d ∈ range (Fintype.card C+1),
          elementary (fun c => (available cross (oldLabel adjU Q.2) c).card) d *
            stirlingParts (Fintype.card C-d) (k-Q.1.val) := by
  rw [restriction_partition_count]
  apply sum_congr rfl
  intro Q hQ
  rw [Fintype.card_congr (fiberExtensionEquiv adjU cross k Q)]
  exact actual_extension_count (oldLabel_surjective adjU Q.2) (oldLabel_independent adjU Q.2)

theorem global_balanced_bound [Nonempty C] (k : ℕ) (b : Fin (k+1) → C → ℕ)
    (hmax : ∀ S : Finset (Sum U C), Independent (combinedAdj adjU cross) S → S.card ≤ Fintype.card C)
    (hb : ∀ j, Balanced (b j))
    (hbs : ∀ j, ∑ c,b j c = Fintype.card C * j.val - Fintype.card U) :
    Fintype.card (GraphPart (combinedAdj adjU cross) k) ≤
      ∑ j : Fin (k+1), Fintype.card (GraphPart adjU j.val) *
        (∑ d ∈ range (Fintype.card C+1), elementary (b j) d *
            stirlingParts (Fintype.card C-d) (k-j.val)) := by
  rw [restriction_partition_count]
  have h : ∀ Q : RestrictRange adjU k,
      Fintype.card (RestrictFiber adjU cross k Q) ≤
        ∑ d ∈ range (Fintype.card C+1), elementary (b Q.1) d *
            stirlingParts (Fintype.card C-d) (k-Q.1.val) := by
    intro Q
    rw [Fintype.card_congr (fiberExtensionEquiv adjU cross k Q)]
    apply actual_extension_bound (oldLabel_surjective adjU Q.2) (oldLabel_independent adjU Q.2) hmax _ (hb Q.1)
    rw [label_card]
    exact hbs Q.1
  refine (sum_le_sum (fun Q _ => h Q)).trans_eq ?_
  change (∑ Q : (j : Fin (k+1)) × GraphPart adjU j.val, _) = _
  rw [Fintype.sum_sigma]
  simp

section CliqueComparator
variable {C : Type*} [Fintype C] [DecidableEq C]
variable (sz : C → ℕ)

abbrev CliqueOld (sz : C → ℕ) := (c : C) × Fin (sz c)
def cliqueAdj (u v : CliqueOld sz) : Prop := u.1 = v.1
def cliqueCross (u : CliqueOld sz) (c : C) : Prop := u.1 = c
instance : DecidableRel (cliqueCross sz) := fun u c => inferInstanceAs (Decidable (u.1=c))

-- Independence ignores loops, so the same-index relation is equivalent to edges
-- between distinct vertices in one clique.
theorem clique_forbidden_count (j : ℕ) (P : GraphPart (cliqueAdj sz) j) (c : C) :
    (univ.filter (fun i : P.1.1 => c ∈ neighbors (cliqueCross sz)
      (oldBlock (oldLabel (cliqueAdj sz) P) i))).card = sz c := by
  let f : Fin (sz c) → P.1.1 := fun d => oldLabel (cliqueAdj sz) P ⟨c,d⟩
  have hf : Function.Injective f := by
    intro a b h
    have hh : (⟨c,a⟩ : CliqueOld sz) ∈ (f a).1 :=
      oldLabel_mem (cliqueAdj sz) P _
    have hh' : (⟨c,b⟩ : CliqueOld sz) ∈ (f a).1 := by
      rw [h]
      exact oldLabel_mem (cliqueAdj sz) P _
    by_contra hne
    exact P.2 _ (f a).2 _ hh _ hh' (fun he => hne (by injection he)) rfl
  have he : (univ.filter (fun i : P.1.1 => c ∈ neighbors (cliqueCross sz)
      (oldBlock (oldLabel (cliqueAdj sz) P) i))) = univ.image f := by
    ext i
    simp only [mem_filter,mem_univ,true_and,neighbors,mem_image]
    constructor
    · rintro ⟨u,hu,huc⟩
      rw [oldLabel_block] at hu
      rcases u with ⟨d,v⟩
      change d=c at huc
      subst d
      exact ⟨v,oldLabel_eq (cliqueAdj sz) P i _ hu⟩
    · rintro ⟨v,rfl⟩
      refine ⟨⟨c,v⟩, ?_,rfl⟩
      rw [oldLabel_block]
      exact oldLabel_mem (cliqueAdj sz) P _
  rw [he,card_image_of_injective _ hf,card_univ,Fintype.card_fin]

theorem clique_availability (j : ℕ) (P : GraphPart (cliqueAdj sz) j) (c : C) :
    (available (cliqueCross sz) (oldLabel (cliqueAdj sz) P) c).card = j-sz c := by
  have hh := card_filter_add_card_filter_not (s := (univ : Finset P.1.1))
    (fun i => c ∈ neighbors (cliqueCross sz) (oldBlock (oldLabel (cliqueAdj sz) P) i))
  rw [clique_forbidden_count,card_univ,Fintype.card_coe,P.1.2.1] at hh
  change sz c + (available (cliqueCross sz) (oldLabel (cliqueAdj sz) P) c).card = j at hh
  omega

theorem clique_global_identity (k : ℕ) :
    Fintype.card (GraphPart (combinedAdj (cliqueAdj sz) (cliqueCross sz)) k) =
      ∑ j : Fin (k+1), Fintype.card (GraphPart (cliqueAdj sz) j.val) *
        (∑ d ∈ range (Fintype.card C+1), elementary (fun c => j.val-sz c) d *
            stirlingParts (Fintype.card C-d) (k-j.val)) := by
  rw [global_extension_identity]
  have hh (Q : RestrictRange (cliqueAdj sz) k) :
      (fun c => (available (cliqueCross sz) (oldLabel (cliqueAdj sz) Q.2) c).card) =
        fun c => Q.1.val-sz c := by
    funext c
    exact clique_availability sz _ Q.2 c
  simp_rw [hh]
  change (∑ Q : (j : Fin (k+1)) × GraphPart (cliqueAdj sz) j.val, _) = _
  rw [Fintype.sum_sigma]
  simp

omit [DecidableEq C] in
theorem balanced_availability [Nonempty C] (h : Balanced sz) (j : ℕ) :
    Balanced (fun c : C => j-sz c) ∧
      (∑ c : C, (j-sz c)) = Fintype.card C*j-(∑ c : C,sz c) := by
  refine ⟨?_,?_⟩
  · intro c d
    have hh := h d c
    change j - sz c ≤ (j - sz d) + 1
    omega
  by_cases hle : ∀ c, sz c ≤ j
  · have hh (c : C) : j-sz c+sz c=j := by have h := hle c; omega
    have he : (∑ c : C, (j-sz c))+(∑ c,sz c)=Fintype.card C*j := by
      rw [← sum_add_distrib]
      simp [hh]
    omega
  · push Not at hle
    obtain ⟨c,hc⟩ := hle
    have hh (d : C) : j ≤ sz d := by
      have hh := h c d
      omega
    have he : Fintype.card C*j ≤ ∑ d,sz d := by
      simpa using (sum_le_sum (fun d (_ : d ∈ univ) => hh d) :
        (∑ _d : C,j) ≤ ∑ d,sz d)
    have hzero : ∀ d : C, j-sz d=0 := fun d => Nat.sub_eq_zero_of_le (hh d)
    simp [hzero,Nat.sub_eq_zero_of_le he]

theorem one_level_comparison [Nonempty C] {U : Type*} [Fintype U] [DecidableEq U]
    (adjU : U → U → Prop) (cross : U → C → Prop) [DecidableRel cross]
    (k : ℕ) (hbal : Balanced sz) (hsz : ∑ c,sz c=Fintype.card U)
    (hmax : ∀ S : Finset (Sum U C), Independent (combinedAdj adjU cross) S → S.card ≤ Fintype.card C)
    (hold : ∀ j : ℕ, Fintype.card (GraphPart adjU j) ≤ Fintype.card (GraphPart (cliqueAdj sz) j)) :
    Fintype.card (GraphPart (combinedAdj adjU cross) k) ≤
      Fintype.card (GraphPart (combinedAdj (cliqueAdj sz) (cliqueCross sz)) k) := by
  rw [clique_global_identity]
  refine (global_balanced_bound adjU cross k (fun j c => j.val-sz c) hmax
    (fun j => (balanced_availability sz hbal j.val).1)
    (fun j => by rw [← hsz]; exact (balanced_availability sz hbal j.val).2)).trans ?_
  apply sum_le_sum
  intro j hj
  exact Nat.mul_le_mul_right _ (hold j.val)

end CliqueComparator
section Relabel
variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]
variable (a : X → X → Prop) (b : Y → Y → Prop)
variable (f : X ≃ Y)
omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem map_independent (h : ∀ x y, x ≠ y → (a x y ↔ b (f x) (f y))) (D : Finset X) :
    Independent a D ↔ Independent b (mapBlock f D) := by
  constructor
  · intro hD x hx y hy hxy hb
    have hne : f.symm x ≠ f.symm y := fun he => hxy (f.symm.injective he)
    exact hD _ ((mem_mapBlock f D x).mp hx) _ ((mem_mapBlock f D y).mp hy) hne
      ((h _ _ hne).mpr (by simpa using hb))
  · intro hD x hx y hy hxy ha
    exact hD _ ((mem_mapBlock f D (f x)).mpr (by simpa using hx))
      _ ((mem_mapBlock f D (f y)).mpr (by simpa using hy))
      (fun he => hxy (f.injective he)) ((h x y hxy).mp ha)

noncomputable def graphPartEquiv (h : ∀ x y, x ≠ y → (a x y ↔ b (f x) (f y))) (k : ℕ) :
    GraphPart a k ≃ GraphPart b k where
  toFun P := ⟨mapPart f k P.1, by
    intro D hD
    obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
    exact (map_independent a b f h E).mp (P.2 E hE)⟩
  invFun Q := ⟨mapPart f.symm k Q.1, by
    intro D hD
    obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
    apply (map_independent b a f.symm (fun x y hne => ?_) E).mp (Q.2 E hE)
    have hh := h (f.symm x) (f.symm y) (fun he => hne (f.symm.injective he))
    simpa using hh.symm⟩
  left_inv P := by apply Subtype.ext; exact (partEquiv f k).left_inv P.1
  right_inv Q := by apply Subtype.ext; exact (partEquiv f k).right_inv Q.1

theorem part_card_relabel (h : ∀ x y, x ≠ y → (a x y ↔ b (f x) (f y))) (k : ℕ) :
    Fintype.card (GraphPart a k) = Fintype.card (GraphPart b k) :=
  Fintype.card_congr (graphPartEquiv a b f h k)

theorem part_card_delete {a b : X → X → Prop}
    (h : ∀ x y, b x y → a x y) (k : ℕ) :
    Fintype.card (GraphPart a k) ≤ Fintype.card (GraphPart b k) := by
  let g (P : GraphPart a k) : GraphPart b k := ⟨P.1,by
    intro D hD x hx y hy hne hb
    exact P.2 D hD x hx y hy hne (h x y hb)⟩
  exact Fintype.card_le_of_injective g (fun P Q he => Subtype.ext (congrArg (fun q : GraphPart b k => q.1) he))

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem independent_image (a : X → X → Prop) (b : Y → Y → Prop) (f : X ≃ Y)
    (h : ∀ x y, x ≠ y → (a x y ↔ b (f x) (f y))) (D : Finset X)
    (hD : Independent a D) : Independent b (D.map f.toEmbedding) :=
  (map_independent a b f h D).mp hD

end Relabel

section MaxIndependent
variable {X : Type*} [Fintype X] [DecidableEq X]
variable (a : X → X → Prop)
noncomputable def indepSets : Finset (Finset X) := by
  classical
  exact univ.filter (Independent a)

omit [DecidableEq X] in
theorem exists_max_independent :
    ∃ S : Finset X, Independent a S ∧ ∀ T : Finset X, Independent a T → T.card ≤ S.card := by
  classical
  have hn : (indepSets a).Nonempty := ⟨∅,mem_filter.mpr ⟨mem_univ _,by simp [Independent]⟩⟩
  obtain ⟨S,hS,hm⟩ := exists_max_image (indepSets a) Finset.card hn
  exact ⟨S,(mem_filter.mp hS).2,fun T hT => hm T (mem_filter.mpr ⟨mem_univ _,hT⟩)⟩

def isolate (a : X → X → Prop) (x : X) : X → X → Prop :=
  fun u v => u ≠ x ∧ v ≠ x ∧ a u v

omit [Fintype X] [DecidableEq X] in
theorem isolate_symm (a : X → X → Prop) (h : Symmetric a) (x : X) : Symmetric (isolate a x) := by
  intro u v h'
  exact ⟨h'.2.1,h'.1,h h'.2.2⟩

omit [Fintype X] in
theorem isolate_upper (S : Finset X) (hS : ∀ T, Independent a T → T.card ≤ S.card)
    (x : X) (D : Finset X) (hD : Independent (isolate a x) D) : D.card ≤ S.card+1 := by
  have he : Independent a (D.erase x) := by
    intro u hu v hv hne ha
    exact hD u (mem_erase.mp hu).2 v (mem_erase.mp hv).2 hne
      ⟨(mem_erase.mp hu).1,(mem_erase.mp hv).1,ha⟩
  have h := hS _ he
  by_cases hx : x∈D
  · rw [card_erase_of_mem hx] at h
    omega
  · rw [erase_eq_of_notMem hx] at h
    omega

omit [Fintype X] in
theorem isolate_lower (S : Finset X) (hS : Independent a S) (x : X) :
    Independent (isolate a x) (insert x S) := by
  intro u hu v hv hne h
  exact hS u ((mem_insert.mp hu).resolve_left h.1) v
    ((mem_insert.mp hv).resolve_left h.2.1) hne h.2.2

theorem extend_independence_exact (r : ℕ) (hr : r ≤ Fintype.card X)
    (hmax : ∀ T, Independent a T → T.card ≤ r) (hsym : Symmetric a) :
    ∃ b : X → X → Prop, Symmetric b ∧ (∀ x y, b x y → a x y) ∧
      (∀ T, Independent b T → T.card ≤ r) ∧ ∃ S, Independent b S ∧ S.card = r := by
  classical
  obtain ⟨S,hS,hSm⟩ := exists_max_independent a
  let deficit := r-S.card
  have hsle := hmax S hS
  suffices H : ∀ d : ℕ, ∀ a : X → X → Prop, ∀ S : Finset X,
      Independent a S → (∀ T, Independent a T → T.card ≤ S.card) →
      Symmetric a → S.card+d=r →
      ∃ b : X → X → Prop, Symmetric b ∧ (∀ x y, b x y → a x y) ∧
        (∀ T, Independent b T → T.card ≤ r) ∧ ∃ T, Independent b T ∧ T.card = r by
    exact H deficit a S hS hSm hsym (by dsimp [deficit]; omega)
  intro d
  induction d with
  | zero =>
    intro a S hS hm hs he
    refine ⟨a,hs,fun _ _ h => h,?_,S,hS,by omega⟩
    intro T hT
    have hh := hm T hT
    omega
  | succ d ih =>
    intro a S hS hm hs he
    have hex : ∃ x : X, x ∉ S := by
      by_contra! h
      have hcard : S.card = Fintype.card X := by
        rw [show S=univ from eq_univ_of_forall h,card_univ]
      omega
    obtain ⟨x,hx⟩ := hex
    have hSm : ∀ T, Independent (isolate a x) T → T.card ≤ (insert x S).card := by
      intro T hT
      rw [card_insert_of_notMem hx]
      exact isolate_upper a S hm x T hT
    obtain ⟨b,hb,hdel,hmax',T,hT,hTr⟩ := ih (isolate a x) (insert x S)
      (isolate_lower a S hS x) hSm (isolate_symm a hs x) (by rw [card_insert_of_notMem hx]; omega)
    exact ⟨b,hb,fun u v huv => (hdel u v huv).2.2,hmax',T,hT,hTr⟩

end MaxIndependent
section CliqueSuccessor
variable {C : Type*} [Fintype C] [DecidableEq C]
variable (sz : C → ℕ)

def cliqueSuccEquiv : Sum (CliqueOld sz) C ≃ CliqueOld (fun c => sz c+1) where
  toFun
    | .inl u => ⟨u.1,u.2.castSucc⟩
    | .inr c => ⟨c,Fin.last (sz c)⟩
  invFun u := if h : u.2.val < sz u.1 then Sum.inl ⟨u.1,⟨u.2.val,h⟩⟩ else Sum.inr u.1
  left_inv x := by
    cases x with
    | inl u =>
      rcases u with ⟨c,i⟩
      simp [Fin.castSucc]
    | inr c => simp [Fin.last]
  right_inv u := by
    rcases u with ⟨c,i⟩
    dsimp
    split_ifs with h
    · congr
    · have he : i = Fin.last (sz c) := by apply Fin.ext; simp [Fin.last]; omega
      rw [he]

omit [Fintype C] [DecidableEq C] in
theorem cliqueSucc_relation (x y : Sum (CliqueOld sz) C) (h : x ≠ y) :
    combinedAdj (cliqueAdj sz) (cliqueCross sz) x y ↔
      cliqueAdj (fun c => sz c+1) (cliqueSuccEquiv sz x) (cliqueSuccEquiv sz y) := by
  cases x <;> cases y <;> simp [combinedAdj,cliqueAdj,cliqueCross,cliqueSuccEquiv] at *
  · exact eq_comm
  · exact h

theorem cliqueSucc_card (k : ℕ) :
    Fintype.card (GraphPart (combinedAdj (cliqueAdj sz) (cliqueCross sz)) k) =
      Fintype.card (GraphPart (cliqueAdj (fun c => sz c+1)) k) :=
  part_card_relabel _ _ (cliqueSuccEquiv sz) (cliqueSucc_relation sz) k

omit [DecidableEq C] in
theorem cliqueVertex_card : Fintype.card (CliqueOld sz) = ∑ c,sz c := by
  rw [Fintype.card_sigma]
  simp

end CliqueSuccessor

section SplitGraph
variable {X : Type*} [Fintype X] [DecidableEq X]
variable (S : Finset X) (r : ℕ) (hr : S.card=r)
noncomputable def labelEquiv : Fin r ≃ S :=
  (finCongr (hr.symm.trans (Fintype.card_coe S).symm)).trans (Fintype.equivFin S).symm

noncomputable def splitEquiv : Sum (NewType S) (Fin r) ≃ X where
  toFun
    | .inl x => x.1
    | .inr i => (labelEquiv S r hr i).1
  invFun x := if hx : x∈S then Sum.inr ((labelEquiv S r hr).symm ⟨x,hx⟩) else Sum.inl ⟨x,hx⟩
  left_inv x := by
    cases x with
    | inl x => simp [x.2]
    | inr i => simp [(labelEquiv S r hr i).2]
  right_inv x := by
    dsimp
    split_ifs with h
    · simp
    · rfl

variable (a : X → X → Prop)
def splitOld (u v : NewType S) : Prop := a u.1 v.1
noncomputable def splitCross (u : NewType S) (c : Fin r) : Prop := a u.1 (labelEquiv S r hr c).1

omit [Fintype X] in
theorem split_relation (hSym : Symmetric a) (hS : Independent a S)
    (x y : Sum (NewType S) (Fin r)) (h : x ≠ y) :
    combinedAdj (splitOld S a) (splitCross S r hr a) x y ↔
      a (splitEquiv S r hr x) (splitEquiv S r hr y) := by
  cases x <;> cases y
  · rfl
  · rfl
  · constructor <;> intro hh <;> exact hSym hh
  · constructor
    · exact False.elim
    · intro hb
      apply hS _ (labelEquiv S r hr _).2 _ (labelEquiv S r hr _).2 ?_ hb
      intro he
      apply h
      congr
      exact (labelEquiv S r hr).injective (Subtype.ext he)

theorem split_card (hSym : Symmetric a) (hS : Independent a S) (k : ℕ) :
    Fintype.card (GraphPart (combinedAdj (splitOld S a) (splitCross S r hr a)) k) =
      Fintype.card (GraphPart a k) :=
  part_card_relabel _ _ (splitEquiv S r hr) (split_relation S r hr a hSym hS) k

omit [Fintype X] in
theorem split_indep_upper (hSym : Symmetric a) (hS : Independent a S)
    (hmax : ∀ T, Independent a T → T.card ≤ r) :
    ∀ T : Finset (Sum (NewType S) (Fin r)),
      Independent (combinedAdj (splitOld S a) (splitCross S r hr a)) T → T.card ≤ r := by
  intro T hT
  have hh := independent_image _ _ (splitEquiv S r hr) (split_relation S r hr a hSym hS) T hT
  simpa using hmax _ hh

omit [Fintype X] [DecidableEq X] in
theorem splitOld_indep_upper (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r) :
    ∀ T : Finset (NewType S), Independent (splitOld S a) T → T.card ≤ r := by
  intro T hT
  let D := T.map ⟨Subtype.val,Subtype.val_injective⟩
  have hD : Independent a D := by
    intro x hx y hy hne hbad
    obtain ⟨u,hu,rfl⟩ := mem_map.mp hx
    obtain ⟨v,hv,rfl⟩ := mem_map.mp hy
    exact hT _ hu _ hv (fun h => hne (congrArg Subtype.val h)) hbad
  simpa [D] using hmax D hD

end SplitGraph
section FullInduction
variable {C : Type*} [Fintype C] [DecidableEq C]

theorem balanced_small (sz : C → ℕ) (hbal : Balanced sz)
    (hs : ∑ c,sz c ≤ Fintype.card C) : ∀ c, sz c ≤ 1 := by
  intro c
  by_contra! hc
  have hl (d : C) : 1 ≤ sz d := by
    have h := hbal c d
    omega
  have hrest : ((univ : Finset C).erase c).card ≤ ∑ d ∈ univ.erase c, sz d := by
    simpa using (sum_le_sum (fun d (_ : d ∈ univ.erase c) => hl d) :
      ∑ _d ∈ (univ : Finset C).erase c, (1:ℕ) ≤ ∑ d ∈ univ.erase c, sz d)
  rw [card_erase_of_mem (mem_univ c),card_univ] at hrest
  have hsum := sum_erase_add (univ : Finset C) sz (mem_univ c)
  have hpos : 0 < Fintype.card C := Fintype.card_pos_iff.mpr ⟨c⟩
  omega

theorem balanced_positive (sz : C → ℕ) (hbal : Balanced sz)
    (hs : Fintype.card C ≤ ∑ c,sz c) : ∀ c, 0 < sz c := by
  intro c
  by_contra! hc
  have hz : sz c = 0 := by omega
  have hu (d : C) : sz d ≤ 1 := by
    have hh := hbal d c
    omega
  have hrest : (∑ d ∈ univ.erase c, sz d) ≤ ((univ : Finset C).erase c).card := by
    simpa using (sum_le_sum (fun d (_ : d ∈ univ.erase c) => hu d) :
      ∑ d ∈ univ.erase c, sz d ≤ ∑ _d ∈ (univ : Finset C).erase c, (1:ℕ))
  rw [card_erase_of_mem (mem_univ c),card_univ] at hrest
  have hsum := sum_erase_add (univ : Finset C) sz (mem_univ c)
  have hpos : 0 < Fintype.card C := Fintype.card_pos_iff.mpr ⟨c⟩
  omega

theorem clique_small_all (sz : C → ℕ) (hs : ∀ c, sz c ≤ 1) (k : ℕ) :
    Fintype.card (GraphPart (cliqueAdj sz) k) = stirlingParts (∑ c,sz c) k := by
  have hno (u v : CliqueOld sz) (hne : u ≠ v) : ¬ cliqueAdj sz u v := by
    rcases u with ⟨c,i⟩
    rcases v with ⟨d,j⟩
    intro he
    change c=d at he
    subst d
    apply hne
    have hh : i=j := by apply Fin.ext; have h := hs c; omega
    rw [hh]
  let E : GraphPart (cliqueAdj sz) k ≃ Part (CliqueOld sz) k :=
    ⟨Subtype.val, fun P => ⟨P,fun D hD u hu v hv hne => hno u v hne⟩,
      fun _ => rfl, fun _ => rfl⟩
  rw [Fintype.card_congr E,part_count,cliqueVertex_card]

universe u
theorem balanced_clique_max_aux (n : ℕ) :
    ∀ (X : Type u) [Fintype X] [DecidableEq X], Fintype.card X=n →
      ∀ (a : X → X → Prop) (r k : ℕ), 0 < r → Symmetric a →
        (∀ T : Finset X, Independent a T → T.card ≤ r) →
        ∀ sz : Fin r → ℕ, Balanced sz → (∑ c,sz c)=n →
          Fintype.card (GraphPart a k) ≤ Fintype.card (GraphPart (cliqueAdj sz) k) := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro X _ _ hn a r k hr hSym hmax sz hbal hsz
    classical
    by_cases hnr : n ≤ r
    · have hs : ∑ c,sz c ≤ Fintype.card (Fin r) := by simpa [hsz]
      rw [clique_small_all sz (balanced_small sz hbal hs),hsz]
      have hh := Fintype.card_le_of_injective (fun P : GraphPart a k => P.1) Subtype.val_injective
      rw [part_count,hn] at hh
      exact hh
    · have hrn : r ≤ Fintype.card X := by omega
      obtain ⟨b,hbSym,hdel,hbmax,S,hS,hScard⟩ := extend_independence_exact a r hrn hmax hSym
      refine (part_card_delete hdel k).trans ?_
      let sz0 (c : Fin r) := sz c-1
      have hpos : ∀ c, 0 < sz c := balanced_positive sz hbal (by simp [hsz]; omega)
      have he (c : Fin r) : sz0 c+1=sz c := by dsimp [sz0]; have h := hpos c; omega
      have hb0 : Balanced sz0 := by
        intro i j
        change sz i-1 ≤ (sz j-1)+1
        have hh := hbal i j
        omega
      have hs0 : ∑ c,sz0 c = n-r := by
        have h : (∑ c,sz0 c)+(∑ _c : Fin r,(1:ℕ))=n := by
          rw [← sum_add_distrib]
          simp_rw [he]
          exact hsz
        simp at h
        omega
      let U := NewType S
      let old := splitOld S b
      let cross := splitCross S r hScard b
      have hU : Fintype.card U = n-r := by
        change Fintype.card (NewType S) = n-r
        rw [new_count,hn,hScard]
      have hn' : n-r<n := by omega
      have hOld : ∀ j, Fintype.card (GraphPart old j) ≤ Fintype.card (GraphPart (cliqueAdj sz0) j) := by
        intro j
        apply ih (n-r) hn' U hU old r j hr (fun u v huv => hbSym huv)
          (splitOld_indep_upper S r b hbmax) sz0 hb0 hs0
      letI : Nonempty (Fin r) := ⟨⟨0,hr⟩⟩
      letI : DecidableRel cross := fun u c => Classical.propDecidable (cross u c)
      have hstep := one_level_comparison sz0 old cross k hb0 (hs0.trans hU.symm)
        (by simpa using split_indep_upper S r hScard b hbSym hS hbmax) hOld
      have hleft := split_card S r hScard b hbSym hS k
      change Fintype.card (GraphPart (combinedAdj old cross) k) = _ at hleft
      rw [hleft,cliqueSucc_card] at hstep
      exact hstep.trans_eq (congrArg (fun z : Fin r → ℕ => Fintype.card (GraphPart (cliqueAdj z) k)) (funext he))

theorem all_finite_partition_coefficients {X : Type u} [Fintype X] [DecidableEq X]
    (a : X → X → Prop) (r k : ℕ) (hr : 0 < r) (hsym : Symmetric a)
    (hmax : ∀ T : Finset X, Independent a T → T.card ≤ r)
    (sz : Fin r → ℕ) (hbal : Balanced sz) (hsz : ∑ c,sz c=Fintype.card X) :
    Fintype.card (GraphPart a k) ≤ Fintype.card (GraphPart (cliqueAdj sz) k) :=
  balanced_clique_max_aux _ X rfl a r k hr hsym hmax sz hbal hsz

theorem balanced_clique_sizes_exist (n r : ℕ) (hr : 0 < r) :
    ∃ sz : Fin r → ℕ, Balanced sz ∧ (∑ i,sz i)=n := by
  letI : Nonempty (Fin r) := ⟨⟨0,hr⟩⟩
  obtain ⟨sz,hb,hs,_⟩ := balance_to_total (fun _ : Fin r => 0) n (by simp)
  exact ⟨sz,hb,hs⟩

end FullInduction
end IndependentPartitions

#print axioms IndependentPartitions.restricted_card_le
#print axioms IndependentPartitions.restrict_partition
#print axioms IndependentPartitions.restricted_independent
#print axioms IndependentPartitions.oldLabel_mem
#print axioms IndependentPartitions.oldLabel_eq
#print axioms IndependentPartitions.oldLabel_surjective
#print axioms IndependentPartitions.oldLabel_block
#print axioms IndependentPartitions.oldLabel_independent
#print axioms IndependentPartitions.restrict_eq_iff
#print axioms IndependentPartitions.label_card
#print axioms IndependentPartitions.label_count_add
#print axioms IndependentPartitions.restriction_partition_count
#print axioms IndependentPartitions.global_extension_identity
#print axioms IndependentPartitions.global_balanced_bound
#print axioms IndependentPartitions.clique_forbidden_count
#print axioms IndependentPartitions.clique_availability
#print axioms IndependentPartitions.clique_global_identity
#print axioms IndependentPartitions.balanced_availability
#print axioms IndependentPartitions.one_level_comparison
#print axioms IndependentPartitions.map_independent
#print axioms IndependentPartitions.part_card_relabel
#print axioms IndependentPartitions.part_card_delete
#print axioms IndependentPartitions.independent_image
#print axioms IndependentPartitions.exists_max_independent
#print axioms IndependentPartitions.isolate_symm
#print axioms IndependentPartitions.isolate_upper
#print axioms IndependentPartitions.isolate_lower
#print axioms IndependentPartitions.extend_independence_exact
#print axioms IndependentPartitions.cliqueSucc_relation
#print axioms IndependentPartitions.cliqueSucc_card
#print axioms IndependentPartitions.cliqueVertex_card
#print axioms IndependentPartitions.split_relation
#print axioms IndependentPartitions.split_card
#print axioms IndependentPartitions.split_indep_upper
#print axioms IndependentPartitions.splitOld_indep_upper
#print axioms IndependentPartitions.balanced_small
#print axioms IndependentPartitions.balanced_positive
#print axioms IndependentPartitions.clique_small_all
#print axioms IndependentPartitions.balanced_clique_max_aux
#print axioms IndependentPartitions.all_finite_partition_coefficients
#print axioms IndependentPartitions.balanced_clique_sizes_exist
