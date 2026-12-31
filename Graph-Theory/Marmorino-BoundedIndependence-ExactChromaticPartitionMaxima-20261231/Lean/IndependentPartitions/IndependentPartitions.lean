import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Tactic

namespace IndependentPartitions
open Finset
open scoped BigOperators
variable {C U I : Type*} [Fintype C] [DecidableEq C] [Fintype U] [DecidableEq U] [Fintype I] [DecidableEq I]

def Independent {V : Type*} (adj : V → V → Prop) (S : Finset V) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, x ≠ y → ¬ adj x y

def neighbors (adj : U → C → Prop) [DecidableRel adj] (D : Finset U) : Finset C :=
  univ.filter (fun c => ∃ u ∈ D, adj u c)

def combinedAdj (adjU : U → U → Prop) (cross : U → C → Prop) :
    Sum U C → Sum U C → Prop
  | .inl u, .inl v => adjU u v
  | .inl u, .inr c => cross u c
  | .inr c, .inl u => cross u c
  | .inr _, .inr _ => False

omit [Fintype U] in
theorem independent_neighbor_lower (adjU : U → U → Prop) (cross : U → C → Prop)
    [DecidableRel cross]
    (hmax : ∀ S : Finset (Sum U C), Independent (combinedAdj adjU cross) S → S.card ≤ Fintype.card C)
    (D : Finset U) (hD : Independent adjU D) :
    D.card ≤ (neighbors cross D).card := by
  let A : Finset (Sum U C) := D.map ⟨Sum.inl,Sum.inl_injective⟩
  let B : Finset (Sum U C) := (univ \ neighbors cross D).map ⟨Sum.inr,Sum.inr_injective⟩
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨u,hu,rfl⟩ := mem_map.mp hx
    simp [B] at hy
  have hI : Independent (combinedAdj adjU cross) (A ∪ B) := by
    intro x hx y hy hxy hbad
    rcases mem_union.mp hx with hx|hx <;> rcases mem_union.mp hy with hy|hy
    · obtain ⟨u,hu,rfl⟩ := mem_map.mp hx
      obtain ⟨v,hv,rfl⟩ := mem_map.mp hy
      exact hD u hu v hv (fun he => hxy (congrArg Sum.inl he)) hbad
    · obtain ⟨u,hu,rfl⟩ := mem_map.mp hx
      obtain ⟨c,hc,rfl⟩ := mem_map.mp hy
      exact (mem_sdiff.mp hc).2 (mem_filter.mpr ⟨mem_univ _,u,hu,hbad⟩)
    · obtain ⟨c,hc,rfl⟩ := mem_map.mp hx
      obtain ⟨u,hu,rfl⟩ := mem_map.mp hy
      exact (mem_sdiff.mp hc).2 (mem_filter.mpr ⟨mem_univ _,u,hu,hbad⟩)
    · obtain ⟨c,hc,rfl⟩ := mem_map.mp hx
      obtain ⟨d,hd,rfl⟩ := mem_map.mp hy
      exact hbad
  have hh := hmax (A ∪ B) hI
  rw [card_union_of_disjoint hAB] at hh
  simp only [A,B,card_map,card_sdiff_of_subset (subset_univ _),card_univ] at hh
  have hc : (neighbors cross D).card ≤ Fintype.card C := card_le_univ _
  omega

def oldBlock (old : U → I) (i : I) : Finset U := univ.filter (fun u => old u = i)

def available (cross : U → C → Prop) [DecidableRel cross] (old : U → I) (c : C) : Finset I :=
  univ.filter (fun i => c ∉ neighbors cross (oldBlock old i))

theorem availability_budget (adjU : U → U → Prop) (cross : U → C → Prop)
    [DecidableRel cross] (old : U → I)
    (hmax : ∀ S : Finset (Sum U C), Independent (combinedAdj adjU cross) S → S.card ≤ Fintype.card C)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    (∑ c, (available cross old c).card) + Fintype.card U ≤ Fintype.card C * Fintype.card I := by
  have h1 (i : I) := independent_neighbor_lower adjU cross hmax (oldBlock old i) (hblocks i)
  have h2 : (∑ i, (oldBlock old i).card) = Fintype.card U := by
    simp only [oldBlock,card_filter]
    rw [sum_comm]
    simp
  have h3 : ∑ c, ((available cross old c).card +
      (univ.filter (fun i => c ∈ neighbors cross (oldBlock old i))).card) =
      Fintype.card C * Fintype.card I := by
    calc
      _ = ∑ _c : C, Fintype.card I := by
        apply sum_congr rfl
        intro c hc
        unfold available
        rw [add_comm,card_filter_add_card_filter_not,card_univ]
      _ = _ := by simp
  have h4 : (∑ c, (univ.filter (fun i => c ∈ neighbors cross (oldBlock old i))).card) =
      ∑ i, (neighbors cross (oldBlock old i)).card := by
    simp only [neighbors,card_filter,mem_filter,mem_univ,true_and]
    rw [sum_comm]
  rw [sum_add_distrib,h4] at h3
  have h5 : (∑ i, (oldBlock old i).card) ≤ ∑ i, (neighbors cross (oldBlock old i)).card :=
    sum_le_sum (fun i _ => h1 i)
  omega

section Partition
variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y]

def IsPartition (P : Finset (Finset X)) (k : ℕ) : Prop :=
  P.card = k ∧ (∀ D ∈ P, D.Nonempty) ∧
    (∀ x : X, ∃ D ∈ P, x ∈ D) ∧
    (∀ D ∈ P, ∀ E ∈ P, (D ∩ E).Nonempty → D = E)

def Part (X : Type*) [DecidableEq X] (k : ℕ) :=
  {P : Finset (Finset X) // IsPartition P k}

noncomputable instance (k : ℕ) : Fintype (Part X k) := by
  classical
  unfold Part
  infer_instance

def mapBlock (f : X ≃ Y) : Finset X ↪ Finset Y :=
  ⟨Finset.map f.toEmbedding, map_injective _⟩

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem mem_mapBlock (f : X ≃ Y) (D : Finset X) (y : Y) :
    y ∈ mapBlock f D ↔ f.symm y ∈ D := by
  simp [mapBlock]

omit [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] in
theorem mapBlock_inverse (f : X ≃ Y) (D : Finset X) :
    mapBlock f.symm (mapBlock f D) = D := by
  ext x
  simp [mem_mapBlock]

def mapPart (f : X ≃ Y) (k : ℕ) (P : Part X k) : Part Y k := by
  refine ⟨P.1.map (mapBlock f), ?_⟩
  rcases P.2 with ⟨hcard,hne,hcover,huniq⟩
  refine ⟨by simpa using hcard, ?_, ?_, ?_⟩
  · intro D hD
    obtain ⟨D',hD',rfl⟩ := mem_map.mp hD
    obtain ⟨x,hx⟩ := hne D' hD'
    exact ⟨f x,(mem_mapBlock f D' _).mpr (by simpa using hx)⟩
  · intro y
    obtain ⟨D,hD,hy⟩ := hcover (f.symm y)
    exact ⟨mapBlock f D,mem_map.mpr ⟨D,hD,rfl⟩,(mem_mapBlock f D y).mpr hy⟩
  · intro D hD E hE hi
    obtain ⟨D',hD',rfl⟩ := mem_map.mp hD
    obtain ⟨E',hE',rfl⟩ := mem_map.mp hE
    obtain ⟨y,hy⟩ := hi
    have hh := huniq D' hD' E' hE' ⟨f.symm y,mem_inter.mpr
      ⟨(mem_mapBlock f D' y).mp (mem_inter.mp hy).1, (mem_mapBlock f E' y).mp (mem_inter.mp hy).2⟩⟩
    rw [hh]

def partEquiv (f : X ≃ Y) (k : ℕ) : Part X k ≃ Part Y k where
  toFun := mapPart f k
  invFun := mapPart f.symm k
  left_inv P := by
    apply Subtype.ext
    change (P.1.map (mapBlock f)).map (mapBlock f.symm) = P.1
    rw [map_map]
    have h : (mapBlock f).trans (mapBlock f.symm) = Function.Embedding.refl (Finset X) := by
      apply Function.Embedding.ext
      intro D
      exact mapBlock_inverse f D
    rw [h,map_refl]
  right_inv P := by
    apply Subtype.ext
    change (P.1.map (mapBlock f.symm)).map (mapBlock f) = P.1
    rw [map_map]
    have h : (mapBlock f.symm).trans (mapBlock f) = Function.Embedding.refl (Finset Y) := by
      apply Function.Embedding.ext
      intro D
      exact mapBlock_inverse f.symm D
    rw [h,map_refl]

noncomputable def stirlingParts (n k : ℕ) : ℕ := Fintype.card (Part (Fin n) k)

theorem part_count (k : ℕ) :
    Fintype.card (Part X k) = stirlingParts (Fintype.card X) k :=
  Fintype.card_congr (partEquiv (Fintype.equivFin X) k)

end Partition

section ExtensionCount
variable (A : C → Finset I)
def ChoiceType (S : Finset C) := (c : S) → {i : I // i ∈ A c.1}
noncomputable instance (S : Finset C) : Fintype (ChoiceType A S) := by
  classical
  unfold ChoiceType
  infer_instance

omit [Fintype C] [Fintype I] [DecidableEq I] in
theorem choices_count (S : Finset C) :
    Fintype.card (ChoiceType A S) = ∏ c ∈ S, (A c).card := by
  rw [show Fintype.card (ChoiceType A S) = Fintype.card ((c : S) → {i : I // i ∈ A c.1}) by rfl,
    Fintype.card_pi]
  simp only [Fintype.card_coe]
  exact Finset.prod_coe_sort S (fun c => (A c).card)

def NewType (S : Finset C) := {c : C // c ∉ S}
noncomputable instance (S : Finset C) : Fintype (NewType S) := by
  classical
  unfold NewType
  infer_instance
instance (S : Finset C) : DecidableEq (NewType S) := inferInstanceAs (DecidableEq {c : C // c ∉ S})

theorem new_count (S : Finset C) : Fintype.card (NewType S) = Fintype.card C - S.card := by
  rw [show Fintype.card (NewType S) = Fintype.card {c : C // c ∉ S} by rfl]
  have h : Fintype.card {c : C // c ∉ S} = (univ \ S).card :=
    (Fintype.card_congr (⟨fun c => ⟨c.1,mem_sdiff.mpr ⟨mem_univ _,c.2⟩⟩,
      fun c => ⟨c.1,(mem_sdiff.mp c.2).2⟩,fun _ => rfl,fun _ => rfl⟩ :
        {c : C // c ∉ S} ≃ {c : C // c ∈ (univ \ S : Finset C)})).trans (Fintype.card_coe _)
  rw [h,card_sdiff_of_subset (subset_univ _),card_univ]

def ExtensionData (knew : ℕ) :=
  (S : Finset C) × (ChoiceType A S × Part (NewType S) knew)

noncomputable instance (knew : ℕ) : Fintype (ExtensionData A knew) := by
  unfold ExtensionData
  infer_instance

omit [Fintype I] [DecidableEq I] in
theorem extensionData_count (knew : ℕ) :
    Fintype.card (ExtensionData A knew) =
      ∑ S : Finset C, (∏ c ∈ S, (A c).card) * stirlingParts (Fintype.card C - S.card) knew := by
  rw [show Fintype.card (ExtensionData A knew) =
    Fintype.card ((S : Finset C) × (ChoiceType A S × Part (NewType S) knew)) by rfl,
    Fintype.card_sigma]
  simp_rw [Fintype.card_prod,choices_count,part_count,new_count]

def elementary (a : C → ℕ) (d : ℕ) :=
  ∑ S ∈ (univ : Finset C).powersetCard d, ∏ c ∈ S, a c

omit [Fintype I] [DecidableEq I] in
theorem extensionData_elementary (knew : ℕ) :
    Fintype.card (ExtensionData A knew) =
      ∑ d ∈ range (Fintype.card C+1), elementary (fun c => (A c).card) d *
        stirlingParts (Fintype.card C-d) knew := by
  rw [extensionData_count]
  unfold elementary
  simp_rw [sum_mul]
  have hh : (∑ d ∈ range (Fintype.card C+1), ∑ S ∈ (univ : Finset C).powersetCard d, (∏ c ∈ S, (A c).card) * stirlingParts (Fintype.card C-d) knew) =
      ∑ d ∈ range (Fintype.card C+1), ∑ S ∈ (univ : Finset C).powersetCard d, (∏ c ∈ S, (A c).card) * stirlingParts (Fintype.card C-S.card) knew := by
    apply sum_congr rfl
    intro d hd
    apply sum_congr rfl
    intro S hS
    rw [(mem_powersetCard.mp hS).2]
  rw [hh,← sum_biUnion]
  · congr 1
    ext S
    simp [mem_biUnion,mem_powersetCard,card_le_univ]
  · intro d hd e he hne
    change Disjoint (powersetCard d (univ : Finset C)) (powersetCard e univ)
    rw [disjoint_left]
    intro S hdS heS
    exact hne ((mem_powersetCard.mp hdS).2.symm.trans (mem_powersetCard.mp heS).2)

end ExtensionCount
section Smoothing
open Polynomial
variable {C : Type*} [Fintype C] [DecidableEq C]

noncomputable def elementaryPoly (a : C → ℕ) : ℕ[X] :=
  ∏ i, (monomial 1 (a i) + 1)

theorem elementary_coeff (a : C → ℕ) (d : ℕ) :
    (elementaryPoly a).coeff d = elementary a d := by
  rw [elementaryPoly,Finset.prod_add]
  simp only [prod_const_one,mul_one]
  have hp (S : Finset C) : (∏ c ∈ S, monomial 1 (a c) : ℕ[X]) =
      monomial S.card (∏ c ∈ S, a c) := by
    induction S using Finset.induction_on with
    | empty => simp
    | insert i S hi ih =>
      rw [prod_insert hi,prod_insert hi,ih,monomial_mul_monomial,card_insert_of_notMem hi]
      simp [Nat.add_comm]
  simp_rw [hp]
  rw [finset_sum_coeff]
  simp only [coeff_monomial]
  unfold elementary
  rw [show (univ : Finset C).powersetCard d = (univ : Finset C).powerset.filter (fun S => S.card = d) by ext S; simp]
  rw [sum_filter]

omit [DecidableEq C] in
theorem elementary_mono (a b : C → ℕ) (h : ∀ i, a i ≤ b i) (d : ℕ) :
    elementary a d ≤ elementary b d := by
  apply sum_le_sum
  intro S hS
  exact Finset.prod_le_prod' (fun i hi => h i)

def smooth (a : C → ℕ) (i j : C) : C → ℕ :=
  Function.update (Function.update a i (a i-1)) j (a j+1)

omit [Fintype C] in
theorem smooth_val (a : C → ℕ) (i j : C) (hij : i ≠ j) :
    smooth a i j i = a i-1 ∧ smooth a i j j = a j+1 := by
  simp [smooth,hij]

omit [Fintype C] in
theorem smooth_other (a : C → ℕ) (i j k : C) (hi : k ≠ i) (hj : k ≠ j) :
    smooth a i j k = a k := by simp [smooth,hi,hj]

theorem twoFactor_smooth (x y : ℕ) (h : y+2 ≤ x) :
    (monomial 1 (x-1) + 1 : ℕ[X]) * (monomial 1 (y+1)+1) =
      (monomial 1 x+1)*(monomial 1 y+1) + monomial 2 (x-y-1) := by
  have hsum : x-1+(y+1)=x+y := by omega
  have hprod : (x-1)*(y+1)=x*y+(x-y-1) := by
    have h1 : x-1+1=x := by omega
    have h2 : x-y-1+y+1=x := by omega
    nlinarith
  have hh (u v : ℕ) : (monomial 1 u+1 : ℕ[X])*(monomial 1 v+1) =
      monomial 2 (u*v) + monomial 1 (u+v)+1 := by
    simp only [add_mul,mul_add,one_mul,mul_one,monomial_mul_monomial,show (1:ℕ)+1=2 by decide]
    rw [map_add]
    ac_rfl
  rw [hh,hh,hprod,hsum,map_add]
  ac_rfl

theorem elementary_smooth (a : C → ℕ) (i j : C) (hij : i ≠ j) (h : a j+2 ≤ a i) (d : ℕ) :
    elementary a d ≤ elementary (smooth a i j) d := by
  rw [← elementary_coeff,← elementary_coeff]
  let R := ((univ : Finset C).erase i).erase j
  have hu : (univ : Finset C) = insert i (insert j R) := by
    dsimp [R]
    rw [insert_erase (by simp [hij.symm]),insert_erase (mem_univ _)]
  have hi : i ∉ insert j R := by simp [R,hij]
  have hj : j ∉ R := by simp [R]
  have hp (f : C → ℕ[X]) : (∏ k, f k) = f i * f j * ∏ k ∈ R, f k := by
    conv_lhs => rw [hu]
    rw [prod_insert hi,prod_insert hj,mul_assoc]
  unfold elementaryPoly
  rw [hp,hp]
  have hrest : (∏ k ∈ R, (monomial 1 (smooth a i j k)+1 : ℕ[X])) =
      ∏ k ∈ R, (monomial 1 (a k)+1 : ℕ[X]) := by
    apply prod_congr rfl
    intro k hk
    have hh : k ≠ i ∧ k ≠ j := by simpa [R,and_comm] using hk
    rw [smooth_other a i j k hh.1 hh.2]
  rw [hrest,(smooth_val a i j hij).1,(smooth_val a i j hij).2,twoFactor_smooth (a i) (a j) h]
  simp only [add_mul,coeff_add]
  omega

def Balanced (a : C → ℕ) : Prop := ∀ i j, a i ≤ a j+1

theorem smooth_sum_energy (a : C → ℕ) (i j : C) (hij : i ≠ j) (h : a j+2 ≤ a i) :
    (∑ k, smooth a i j k) = (∑ k, a k) ∧
      (∑ k, (smooth a i j k)^2) < ∑ k, (a k)^2 := by
  let R := ((univ : Finset C).erase i).erase j
  have hu : (univ : Finset C) = insert i (insert j R) := by
    dsimp [R]
    rw [insert_erase (by simp [hij.symm]),insert_erase (mem_univ _)]
  have hi : i ∉ insert j R := by simp [R,hij]
  have hj : j ∉ R := by simp [R]
  have hp (f : C → ℕ) : (∑ k, f k) = f i + f j + ∑ k ∈ R, f k := by
    conv_lhs => rw [hu]
    rw [sum_insert hi,sum_insert hj,add_assoc]
  have hrest (g : ℕ → ℕ) :
      (∑ k ∈ R, g (smooth a i j k)) = ∑ k ∈ R, g (a k) := by
    apply sum_congr rfl
    intro k hk
    have hh : k ≠ i ∧ k ≠ j := by simpa [R,and_comm] using hk
    rw [smooth_other a i j k hh.1 hh.2]
  have h1 : a i-1+1=a i := by omega
  constructor
  · have hh : (∑ k ∈ R,smooth a i j k) = ∑ k ∈ R,a k := hrest id
    rw [hp,hp,hh,(smooth_val a i j hij).1,(smooth_val a i j hij).2]
    omega
  · rw [hp,hp,hrest (fun n => n^2),(smooth_val a i j hij).1,(smooth_val a i j hij).2]
    nlinarith

theorem balance_same_sum (a : C → ℕ) :
    ∃ b : C → ℕ, Balanced b ∧ (∑ i, b i)=(∑ i,a i) ∧
      ∀ d, elementary a d ≤ elementary b d := by
  let E (a : C → ℕ) := ∑ i, (a i)^2
  induction hE : E a using Nat.strong_induction_on generalizing a with
  | h e ih =>
    by_cases h : Balanced a
    · exact ⟨a,h,rfl,fun _ => le_rfl⟩
    · unfold Balanced at h
      push Not at h
      obtain ⟨i,j,hij⟩ := h
      have hne : i ≠ j := by rintro rfl; omega
      have hgap : a j+2 ≤ a i := by omega
      obtain ⟨hs,he⟩ := smooth_sum_energy a i j hne hgap
      have he' : E (smooth a i j) < e := by simpa [E,← hE] using he
      obtain ⟨b,hb,hbs,hbe⟩ := ih _ he' (smooth a i j) rfl
      refine ⟨b,hb,hbs.trans hs,fun d => (elementary_smooth a i j hne hgap d).trans (hbe d)⟩

theorem balance_to_total [Nonempty C] (a : C → ℕ) (A : ℕ) (hA : ∑ i,a i ≤ A) :
    ∃ b : C → ℕ, Balanced b ∧ (∑ i,b i)=A ∧ ∀ d, elementary a d ≤ elementary b d := by
  classical
  let i : C := Classical.choice inferInstance
  let a' := Function.update a i (a i + (A-∑ j,a j))
  have hs : ∑ j, a' j = A := by
    have hsum := sum_erase_add (univ : Finset C) a (mem_univ i)
    rw [← sum_erase_add (univ : Finset C) a' (mem_univ i)]
    have hrest : (∑ j ∈ univ.erase i, a' j) = ∑ j ∈ univ.erase i, a j := by
      apply sum_congr rfl
      intro j hj
      simp [a', (mem_erase.mp hj).1]
    rw [hrest]
    simp only [a',Function.update_self]
    omega
  have ha (j : C) : a j ≤ a' j := by
    by_cases hj : j=i
    · subst j
      simp [a']
    · simp [a',hj]
  obtain ⟨b,hb,ht,he⟩ := balance_same_sum a'
  exact ⟨b,hb,ht.trans hs,fun d => (elementary_mono a a' ha d).trans (he d)⟩

theorem balanced_poly_formula [Nonempty C] (a : C → ℕ) (h : Balanced a) :
    elementaryPoly a =
      (monomial 1 ((∑ i,a i)/Fintype.card C)+1 : ℕ[X])^
        (Fintype.card C-(∑ i,a i)%Fintype.card C) *
      (monomial 1 ((∑ i,a i)/Fintype.card C+1)+1)^
        ((∑ i,a i)%Fintype.card C) := by
  classical
  obtain ⟨i,hi,hmin⟩ := exists_min_image (univ : Finset C) a univ_nonempty
  let m := a i
  let H : Finset C := univ.filter (fun j => a j = m+1)
  have ha (j : C) : a j = m ∨ a j = m+1 := by
    have h1 := h j i
    have h2 := hmin j (mem_univ j)
    dsimp [m]
    omega
  have hH : H.card < Fintype.card C := by
    have he : H ⊂ (univ : Finset C) := by
      apply ssubset_iff_subset_ne.mpr
      refine ⟨subset_univ _, ?_⟩
      intro he
      have hh : i ∈ H := he ▸ mem_univ i
      simp [H,m] at hh
    exact (card_lt_card he).trans_eq card_univ
  have hsum : (∑ j,a j) = H.card + m*Fintype.card C := by
    have he (j : C) : a j = m + if j ∈ H then 1 else 0 := by
      rcases ha j with hh|hh
      · simp [H,hh]
      · simp [H,hh]
    simp_rw [he]
    rw [sum_add_distrib,← sum_filter]
    simp [mul_comm,add_comm]
  have hm : (∑ j,a j)/Fintype.card C = m := by
    rw [hsum,mul_comm m,Nat.add_mul_div_left _ _ Fintype.card_pos,Nat.div_eq_of_lt hH,zero_add]
  have hr : (∑ j,a j)%Fintype.card C = H.card := by
    rw [hsum,mul_comm m,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hH]
  rw [hm,hr,elementaryPoly]
  let L := (univ : Finset C) \ H
  have hdu : Disjoint L H := by
    rw [disjoint_left]
    intro j hj hHj
    exact (mem_sdiff.mp hj).2 hHj
  have hU : L ∪ H = univ := by simp [L]
  rw [← hU,prod_union hdu]
  have hL : (∏ j ∈ L, (monomial 1 (a j)+1 : ℕ[X])) =
      (monomial 1 m+1 : ℕ[X])^L.card := by
    rw [← prod_const]
    apply prod_congr rfl
    intro j hj
    rcases ha j with hh|hh
    · rw [hh]
    · exfalso
      exact (mem_sdiff.mp hj).2 (mem_filter.mpr ⟨mem_univ _,hh⟩)
  have hH' : (∏ j ∈ H, (monomial 1 (a j)+1 : ℕ[X])) =
      (monomial 1 (m+1)+1 : ℕ[X])^H.card := by
    rw [← prod_const]
    apply prod_congr rfl
    intro j hj
    rw [(mem_filter.mp hj).2]
  rw [hL,hH']
  simp [L,card_sdiff_of_subset (subset_univ _)]

theorem balanced_elementary_eq [Nonempty C] (a b : C → ℕ)
    (ha : Balanced a) (hb : Balanced b) (hs : (∑ i,a i) = ∑ i,b i) :
    ∀ d, elementary a d = elementary b d := by
  have he := (balanced_poly_formula a ha).trans (by rw [hs,← balanced_poly_formula b hb])
  intro d
  rw [← elementary_coeff,← elementary_coeff,he]

theorem elementary_balanced_max [Nonempty C] (a b : C → ℕ)
    (hb : Balanced b) (hs : (∑ i,a i) ≤ ∑ i,b i) :
    ∀ d, elementary a d ≤ elementary b d := by
  obtain ⟨z,hz,ht,he⟩ := balance_to_total a _ hs
  intro d
  exact (he d).trans_eq (balanced_elementary_eq z b hz hb ht d)

omit [Fintype I] [DecidableEq I] in
theorem extension_balanced_bound [Nonempty C] (A : C → Finset I) (b : C → ℕ)
    (hb : Balanced b) (hs : (∑ c,(A c).card) ≤ ∑ c,b c) (knew : ℕ) :
    Fintype.card (ExtensionData A knew) ≤
      ∑ d ∈ range (Fintype.card C+1), elementary b d * stirlingParts (Fintype.card C-d) knew := by
  rw [extensionData_elementary]
  apply sum_le_sum
  intro d hd
  exact Nat.mul_le_mul_right _ (elementary_balanced_max _ b hb hs d)

end Smoothing
section ActualExtension

variable (old : U → I)
def leftProj (D : Finset (U ⊕ C)) : Finset U := univ.filter (fun u => Sum.inl u ∈ D)
def rightProj (D : Finset (U ⊕ C)) : Finset C := univ.filter (fun c => Sum.inr c ∈ D)

omit [Fintype C] in
theorem leftProj_mem (D : Finset (U ⊕ C)) (u : U) :
    u ∈ leftProj D ↔ Sum.inl u ∈ D := by simp [leftProj]

omit [Fintype U] in
theorem rightProj_mem (D : Finset (U ⊕ C)) (c : C) :
    c ∈ rightProj D ↔ Sum.inr c ∈ D := by simp [rightProj]

omit [DecidableEq U] [Fintype I] in
theorem oldBlock_inj (hs : Function.Surjective old) : Function.Injective (oldBlock old) := by
  intro i j h
  obtain ⟨u,hu⟩ := hs i
  have hmem : u ∈ oldBlock old i := by simp [oldBlock,hu]
  rw [h] at hmem
  exact hu.symm.trans (mem_filter.mp hmem).2

omit [DecidableEq U] [Fintype I] in
theorem oldBlock_nonempty (hs : Function.Surjective old) (i : I) :
    (oldBlock old i).Nonempty := by
  obtain ⟨u,rfl⟩ := hs i
  exact ⟨u,by simp [oldBlock]⟩

variable (adjU : U → U → Prop) (cross : U → C → Prop) [DecidableRel cross]

def Extension (k : ℕ) :=
  {P : Part (U ⊕ C) (Fintype.card I + k) //
    (∀ D ∈ P.1, Independent (combinedAdj adjU cross) D) ∧
    ∀ D ∈ P.1, (leftProj D).Nonempty → ∃ i, leftProj D = oldBlock old i}
noncomputable instance (k : ℕ) : Fintype (Extension old adjU cross k) := by
  classical
  unfold Extension
  infer_instance

variable {old adjU cross}
def joinedBlock {k : ℕ} (d : ExtensionData (available cross old) k) (i : I) : Finset (U ⊕ C) :=
  (oldBlock old i).map ⟨Sum.inl,Sum.inl_injective⟩ ∪
    ((d.1.attach.filter (fun c => (d.2.1 c).1 = i)).map
      ⟨fun c => Sum.inr c.1, fun _ _ h => Subtype.ext (Sum.inr_injective h)⟩)

def newEmb (S : Finset C) : NewType S ↪ (U ⊕ C) :=
  ⟨fun c => Sum.inr c.1, fun _ _ h => Subtype.ext (Sum.inr_injective h)⟩

def embeddedNew (S : Finset C) : Finset (NewType S) ↪ Finset (U ⊕ C) :=
  ⟨Finset.map (newEmb S), map_injective _⟩

def fullBlocks {k : ℕ} (d : ExtensionData (available cross old) k) : Finset (Finset (U ⊕ C)) :=
  univ.image (joinedBlock d) ∪ d.2.2.1.map (embeddedNew d.1)

theorem joined_left {k : ℕ} (d : ExtensionData (available cross old) k) (i : I) :
    leftProj (joinedBlock d i) = oldBlock old i := by
  ext u
  simp [leftProj,joinedBlock]

theorem joined_mem_left {k : ℕ} (d : ExtensionData (available cross old) k) (i : I) (u : U) :
    Sum.inl u ∈ joinedBlock d i ↔ old u = i := by
  simp [joinedBlock,oldBlock]

theorem joined_mem_right {k : ℕ} (d : ExtensionData (available cross old) k) (i : I) (c : C) :
    Sum.inr c ∈ joinedBlock d i ↔ ∃ hc : c ∈ d.1, (d.2.1 ⟨c,hc⟩).1 = i := by
  simp [joinedBlock]

omit [Fintype C] in
theorem embeddedNew_left (S : Finset C) (D : Finset (NewType S)) :
    leftProj (embeddedNew (U := U) S D) = ∅ := by
  ext u
  simp [leftProj,embeddedNew,newEmb]

omit [Fintype C] [DecidableEq C] [Fintype U] [DecidableEq U] in
theorem embeddedNew_mem_right (S : Finset C) (D : Finset (NewType S)) (c : C) :
    Sum.inr c ∈ embeddedNew (U := U) S D ↔ ∃ hc : c ∉ S, (⟨c,hc⟩ : NewType S) ∈ D := by
  simp [embeddedNew,newEmb]
  constructor
  · rintro ⟨x,hD,hx⟩
    have hh : x.1=c := hx
    subst c
    exact ⟨x.2,hD⟩
  · rintro ⟨hc,hD⟩
    exact ⟨⟨c,hc⟩,hD,rfl⟩

theorem fullBlocks_partition {k : ℕ} (d : ExtensionData (available cross old) k)
    (hs : Function.Surjective old) :
    IsPartition (fullBlocks d) (Fintype.card I+k) := by
  have hIJ : Function.Injective (joinedBlock d) := by
    intro i j he
    exact oldBlock_inj old hs ((joined_left d i).symm.trans ((congrArg leftProj he).trans (joined_left d j)))
  have hdis : Disjoint (univ.image (joinedBlock d)) (d.2.2.1.map (embeddedNew d.1)) := by
    rw [disjoint_left]
    intro D hD hE
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
    obtain ⟨E,hE,he⟩ := mem_map.mp hE
    have hbad := congrArg leftProj he
    rw [embeddedNew_left,joined_left] at hbad
    exact (oldBlock_nonempty old hs i).ne_empty hbad.symm
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [fullBlocks,card_union_of_disjoint hdis,card_image_of_injective _ hIJ,card_map,card_univ,d.2.2.2.1]
  · intro D hD
    rcases mem_union.mp hD with hD|hD
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      obtain ⟨u,hu⟩ := hs i
      exact ⟨Sum.inl u,(joined_mem_left d i u).mpr hu⟩
    · obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
      obtain ⟨c,hc⟩ := d.2.2.2.2.1 E hE
      exact ⟨Sum.inr c.1,(embeddedNew_mem_right d.1 E c.1).mpr ⟨c.2,hc⟩⟩
  · intro x
    cases x with
    | inl u =>
      exact ⟨joinedBlock d (old u),mem_union_left _ (mem_image.mpr ⟨_,mem_univ _,rfl⟩),
        (joined_mem_left d _ u).mpr rfl⟩
    | inr c =>
      by_cases hc : c ∈ d.1
      · exact ⟨joinedBlock d (d.2.1 ⟨c,hc⟩).1,mem_union_left _ (mem_image.mpr ⟨_,mem_univ _,rfl⟩),
          (joined_mem_right d _ c).mpr ⟨hc,rfl⟩⟩
      · obtain ⟨E,hE,hcE⟩ := d.2.2.2.2.2.1 ⟨c,hc⟩
        exact ⟨embeddedNew d.1 E,mem_union_right _ (mem_map.mpr ⟨E,hE,rfl⟩),
          (embeddedNew_mem_right d.1 E c).mpr ⟨hc,hcE⟩⟩
  · intro D hD E hE hDE
    obtain ⟨x,hx⟩ := hDE
    obtain ⟨hxD,hxE⟩ := mem_inter.mp hx
    rcases mem_union.mp hD with hD|hD <;> rcases mem_union.mp hE with hE|hE
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      obtain ⟨j,hj,rfl⟩ := mem_image.mp hE
      cases x with
      | inl u =>
        rw [joined_mem_left] at hxD hxE
        rw [hxD.symm.trans hxE]
      | inr c =>
        obtain ⟨hc,hci⟩ := (joined_mem_right d i c).mp hxD
        obtain ⟨hc',hcj⟩ := (joined_mem_right d j c).mp hxE
        rw [hci.symm.trans hcj]
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      obtain ⟨D',hD',rfl⟩ := mem_map.mp hE
      cases x with
      | inl u => simp [embeddedNew,newEmb] at hxE
      | inr c =>
        obtain ⟨hc,hci⟩ := (joined_mem_right d i c).mp hxD
        obtain ⟨hc',hcD⟩ := (embeddedNew_mem_right d.1 D' c).mp hxE
        exact False.elim (hc' hc)
    · obtain ⟨D',hD',rfl⟩ := mem_map.mp hD
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hE
      cases x with
      | inl u => simp [embeddedNew,newEmb] at hxD
      | inr c =>
        obtain ⟨hc,hci⟩ := (joined_mem_right d i c).mp hxE
        obtain ⟨hc',hcD⟩ := (embeddedNew_mem_right d.1 D' c).mp hxD
        exact False.elim (hc' hc)
    · obtain ⟨D',hD',rfl⟩ := mem_map.mp hD
      obtain ⟨E',hE',rfl⟩ := mem_map.mp hE
      cases x with
      | inl u => simp [embeddedNew,newEmb] at hxD
      | inr c =>
        obtain ⟨hc,hcD⟩ := (embeddedNew_mem_right d.1 D' c).mp hxD
        obtain ⟨hc',hcE⟩ := (embeddedNew_mem_right d.1 E' c).mp hxE
        rw [d.2.2.2.2.2.2 D' hD' E' hE' ⟨⟨c,hc⟩,mem_inter.mpr ⟨hcD,hcE⟩⟩]

theorem joined_independent {k : ℕ} (d : ExtensionData (available cross old) k)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) (i : I) :
    Independent (combinedAdj adjU cross) (joinedBlock d i) := by
  intro x hx y hy hne hbad
  cases x with
  | inl u =>
    cases y with
    | inl v =>
      exact hblocks i u (by simp [oldBlock,(joined_mem_left d i u).mp hx]) v
        (by simp [oldBlock,(joined_mem_left d i v).mp hy]) (fun he => hne (congrArg Sum.inl he)) hbad
    | inr c =>
      obtain ⟨hc,hci⟩ := (joined_mem_right d i c).mp hy
      have ha := (d.2.1 ⟨c,hc⟩).2
      change (d.2.1 ⟨c,hc⟩).1 ∈ available cross old c at ha
      rw [hci] at ha
      exact (mem_filter.mp ha).2 (mem_filter.mpr ⟨mem_univ _,u,
        by simp [oldBlock,(joined_mem_left d i u).mp hx],hbad⟩)
  | inr c =>
    cases y with
    | inl u =>
      obtain ⟨hc,hci⟩ := (joined_mem_right d i c).mp hx
      have ha := (d.2.1 ⟨c,hc⟩).2
      change (d.2.1 ⟨c,hc⟩).1 ∈ available cross old c at ha
      rw [hci] at ha
      exact (mem_filter.mp ha).2 (mem_filter.mpr ⟨mem_univ _,u,
        by simp [oldBlock,(joined_mem_left d i u).mp hy],hbad⟩)
    | inr e => exact hbad

def buildExtension {k : ℕ} (d : ExtensionData (available cross old) k)
    (hs : Function.Surjective old) (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    Extension old adjU cross k := by
  refine ⟨⟨fullBlocks d, fullBlocks_partition d hs⟩, ?_, ?_⟩
  · intro D hD
    rcases mem_union.mp hD with hD|hD
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      exact joined_independent d hblocks i
    · obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
      intro x hx y hy hxy hb
      obtain ⟨u,hu,rfl⟩ := mem_map.mp hx
      obtain ⟨v,hv,rfl⟩ := mem_map.mp hy
      exact hb
  · intro D hD hn
    rcases mem_union.mp hD with hD|hD
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      exact ⟨i,joined_left d i⟩
    · obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
      rw [embeddedNew_left] at hn
      exact False.elim (not_nonempty_empty hn)

theorem joinedBlock_eq_of_fullBlocks_eq {k : ℕ}
    (d e : ExtensionData (available cross old) k) (hs : Function.Surjective old)
    (he : fullBlocks d = fullBlocks e) (i : I) :
    joinedBlock d i = joinedBlock e i := by
  have hh : joinedBlock d i ∈ fullBlocks e := by
    rw [← he]
    exact mem_union_left _ (mem_image.mpr ⟨i,mem_univ _,rfl⟩)
  rcases mem_union.mp hh with hh|hh
  · obtain ⟨j,hj,hEq⟩ := mem_image.mp hh
    have h := oldBlock_inj old hs ((joined_left e j).symm.trans ((congrArg leftProj hEq).trans (joined_left d i)))
    subst j
    exact hEq.symm
  · obtain ⟨D,hD,hEq⟩ := mem_map.mp hh
    have h := congrArg leftProj hEq
    rw [embeddedNew_left,joined_left] at h
    exact False.elim ((oldBlock_nonempty old hs i).ne_empty h.symm)

theorem selected_eq_of_fullBlocks_eq {k : ℕ}
    (d e : ExtensionData (available cross old) k) (hs : Function.Surjective old)
    (he : fullBlocks d = fullBlocks e) : d.1 = e.1 := by
  ext c
  constructor
  · intro hc
    have h := (joined_mem_right d (d.2.1 ⟨c,hc⟩).1 c).mpr ⟨hc,rfl⟩
    rw [joinedBlock_eq_of_fullBlocks_eq d e hs he] at h
    exact ((joined_mem_right e _ c).mp h).choose
  · intro hc
    have h := (joined_mem_right e (e.2.1 ⟨c,hc⟩).1 c).mpr ⟨hc,rfl⟩
    rw [joinedBlock_eq_of_fullBlocks_eq e d hs he.symm] at h
    exact ((joined_mem_right d _ c).mp h).choose

theorem fullBlocks_injective {k : ℕ} (hs : Function.Surjective old) :
    Function.Injective (fullBlocks (old := old) (cross := cross) (k := k)) := by
  intro d e he
  have hS := selected_eq_of_fullBlocks_eq d e hs he
  rcases d with ⟨S,f,P⟩
  rcases e with ⟨S',g,Q⟩
  change S = S' at hS
  subst S'
  have hfg : f = g := by
    funext c
    apply Subtype.ext
    have hh := (joined_mem_right (⟨S,f,P⟩ : ExtensionData (available cross old) k)
      (f c).1 c.1).mpr ⟨c.2,rfl⟩
    rw [joinedBlock_eq_of_fullBlocks_eq _ _ hs he] at hh
    obtain ⟨hc,heq⟩ := (joined_mem_right (⟨S,g,Q⟩ : ExtensionData (available cross old) k) _ c.1).mp hh
    exact heq.symm
  subst g
  have hP : P = Q := by
    apply Subtype.ext
    apply map_injective (embeddedNew (U := U) S)
    have he' : (univ.image (joinedBlock (⟨S,f,P⟩ : ExtensionData (available cross old) k))) =
        univ.image (joinedBlock (⟨S,f,Q⟩ : ExtensionData (available cross old) k)) := rfl
    unfold fullBlocks at he
    rw [← he'] at he
    ext D
    have hn : ∀ (R : Part (NewType S) k), D ∈ R.1.map (embeddedNew (U := U) S) →
        D ∉ univ.image (joinedBlock (⟨S,f,P⟩ : ExtensionData (available cross old) k)) := by
      intro R hR hD
      obtain ⟨i,hi,hD⟩ := mem_image.mp hD
      obtain ⟨E,hE,hR⟩ := mem_map.mp hR
      have hbad := congrArg leftProj (hR.trans hD.symm)
      rw [embeddedNew_left,joined_left] at hbad
      exact (oldBlock_nonempty old hs i).ne_empty hbad.symm
    constructor
    · intro hD
      have hmem : D ∈ univ.image (joinedBlock (⟨S,f,P⟩ : ExtensionData (available cross old) k)) ∪ Q.1.map (embeddedNew (U := U) S) := by
        rw [← he]
        exact mem_union_right _ hD
      exact (mem_union.mp hmem).resolve_left (hn P hD)
    · intro hD
      have hmem : D ∈ univ.image (joinedBlock (⟨S,f,P⟩ : ExtensionData (available cross old) k)) ∪ P.1.map (embeddedNew (U := U) S) := by
        rw [he]
        exact mem_union_right _ hD
      exact (mem_union.mp hmem).resolve_left (hn Q hD)
  subst Q
  rfl

theorem buildExtension_injective {k : ℕ} (hs : Function.Surjective old)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    Function.Injective (fun d : ExtensionData (available cross old) k => buildExtension d hs hblocks) := by
  intro d e he
  exact fullBlocks_injective hs (congrArg (fun x : Extension old adjU cross k => x.1.1) he)

omit [Fintype C] [DecidableRel cross] in
theorem old_exists {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (i : I) :
    ∃ D ∈ P.1.1, leftProj D = oldBlock old i := by
  obtain ⟨u,hu⟩ := hs i
  obtain ⟨D,hD,huD⟩ := P.1.2.2.2.1 (Sum.inl u)
  obtain ⟨j,hj⟩ := P.2.2 D hD ⟨u,(leftProj_mem D u).mpr huD⟩
  have hmem := (leftProj_mem D u).mpr huD
  rw [hj] at hmem
  have hh := (mem_filter.mp hmem).2
  exact ⟨D,hD,hj.trans (congrArg (oldBlock old) (hh.symm.trans hu))⟩

noncomputable def getOld {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (i : I) : Finset (U ⊕ C) :=
  Classical.choose (old_exists P hs i)

omit [Fintype C] [DecidableRel cross] in
theorem getOld_mem {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (i : I) : getOld P hs i ∈ P.1.1 :=
  (Classical.choose_spec (old_exists P hs i)).1

omit [Fintype C] [DecidableRel cross] in
theorem getOld_left {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (i : I) : leftProj (getOld P hs i) = oldBlock old i :=
  (Classical.choose_spec (old_exists P hs i)).2

omit [Fintype C] [DecidableRel cross] in
theorem getOld_unique {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (i : I) (D : Finset (U ⊕ C)) (hD : D ∈ P.1.1)
    (hleft : leftProj D = oldBlock old i) : D = getOld P hs i := by
  obtain ⟨u,hu⟩ := oldBlock_nonempty old hs i
  apply P.1.2.2.2.2 D hD _ (getOld_mem P hs i)
  refine ⟨Sum.inl u,mem_inter.mpr ⟨?_,?_⟩⟩
  · exact (leftProj_mem D u).mp (hleft ▸ hu)
  · exact (leftProj_mem _ u).mp (getOld_left P hs i ▸ hu)

omit [Fintype C] [DecidableRel cross] in
theorem getOld_inj {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) : Function.Injective (getOld P hs) := by
  intro i j h
  exact oldBlock_inj old hs ((getOld_left P hs i).symm.trans ((congrArg leftProj h).trans (getOld_left P hs j)))

noncomputable def selected {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old) : Finset C :=
  univ.filter (fun c => ∃ i, Sum.inr c ∈ getOld P hs i)

omit [DecidableRel cross] in
theorem selected_iff {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (c : C) :
    c ∈ selected P hs ↔ ∃ i, Sum.inr c ∈ getOld P hs i := by
  simp [selected]

omit [Fintype C] [DecidableRel cross] in
theorem old_c_unique {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (c : C) (i j : I)
    (hi : Sum.inr c ∈ getOld P hs i) (hj : Sum.inr c ∈ getOld P hs j) : i=j := by
  apply getOld_inj P hs
  exact P.1.2.2.2.2 _ (getOld_mem P hs i) _ (getOld_mem P hs j)
    ⟨Sum.inr c,mem_inter.mpr ⟨hi,hj⟩⟩

noncomputable def oldChoice {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) : ChoiceType (available cross old) (selected P hs) := by
  intro c
  let i := Classical.choose ((selected_iff P hs c.1).mp c.2)
  have hi : Sum.inr c.1 ∈ getOld P hs i :=
    Classical.choose_spec ((selected_iff P hs c.1).mp c.2)
  refine ⟨i,mem_filter.mpr ⟨mem_univ _, ?_⟩⟩
  intro h
  obtain ⟨u,hu,hcross⟩ := (mem_filter.mp h).2
  have hu' : Sum.inl u ∈ getOld P hs i := (leftProj_mem _ u).mp (getOld_left P hs i ▸ hu)
  exact P.2.1 _ (getOld_mem P hs i) (Sum.inl u) hu' (Sum.inr c.1) hi (by simp) hcross

theorem oldChoice_spec {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old)
    (c : selected P hs) :
    Sum.inr c.1 ∈ getOld P hs (oldChoice P hs c).1 :=
  Classical.choose_spec ((selected_iff P hs c.1).mp c.2)

def newOnly {k : ℕ} (P : Extension old adjU cross k) : Finset (Finset (U ⊕ C)) :=
  P.1.1.filter (fun D => leftProj D = ∅)

omit [DecidableRel cross] in
theorem newOnly_no_selected {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) (D : Finset (U ⊕ C)) (hD : D ∈ newOnly P)
    (c : C) (hc : Sum.inr c ∈ D) : c ∉ selected P hs := by
  intro hm
  obtain ⟨i,hi⟩ := (selected_iff P hs c).mp hm
  have he := P.1.2.2.2.2 _ (mem_filter.mp hD).1 _ (getOld_mem P hs i) ⟨Sum.inr c,mem_inter.mpr ⟨hc,hi⟩⟩
  have h := congrArg leftProj he
  rw [(mem_filter.mp hD).2,getOld_left] at h
  exact (oldBlock_nonempty old hs i).ne_empty h.symm

noncomputable def newRestrict {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old)
    (D : Finset (U ⊕ C)) : Finset (NewType (selected P hs)) :=
  univ.filter (fun c => Sum.inr c.1 ∈ D)

omit [DecidableRel cross] in
theorem newRestrict_inverse {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old)
    (D : Finset (U ⊕ C)) (hD : D ∈ newOnly P) :
    embeddedNew (selected P hs) (newRestrict P hs D) = D := by
  ext x
  cases x with
  | inl u =>
    simp only [embeddedNew,newEmb]
    have hleft := (mem_filter.mp hD).2
    have hn : Sum.inl u ∉ D := by
      intro h
      have hh := (leftProj_mem D u).mpr h
      rw [hleft] at hh
      exact notMem_empty _ hh
    simp [hn]
  | inr c =>
    rw [embeddedNew_mem_right]
    constructor
    · rintro ⟨hc,hcD⟩
      exact (mem_filter.mp hcD).2
    · intro hc
      exact ⟨newOnly_no_selected P hs D hD c hc,mem_filter.mpr ⟨mem_univ _,hc⟩⟩

omit [Fintype C] [DecidableRel cross] in
theorem old_new_decomp {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) :
    P.1.1 = univ.image (getOld P hs) ∪ newOnly P := by
  ext D
  constructor
  · intro hD
    by_cases he : leftProj D = ∅
    · exact mem_union_right _ (mem_filter.mpr ⟨hD,he⟩)
    · have hn : (leftProj D).Nonempty := nonempty_iff_ne_empty.mpr he
      obtain ⟨i,hi⟩ := P.2.2 D hD hn
      exact mem_union_left _ (mem_image.mpr ⟨i,mem_univ _,(getOld_unique P hs i D hD hi).symm⟩)
  · intro hD
    rcases mem_union.mp hD with hD|hD
    · obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
      exact getOld_mem P hs i
    · exact (mem_filter.mp hD).1

omit [Fintype C] [DecidableRel cross] in
theorem newOnly_card {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old) :
    (newOnly P).card = k := by
  have hdis : Disjoint (univ.image (getOld P hs)) (newOnly P) := by
    rw [disjoint_left]
    intro D hD hN
    obtain ⟨i,hi,rfl⟩ := mem_image.mp hD
    have hh := (mem_filter.mp hN).2
    rw [getOld_left] at hh
    exact (oldBlock_nonempty old hs i).ne_empty hh
  have he := congrArg Finset.card (old_new_decomp P hs)
  rw [card_union_of_disjoint hdis,card_image_of_injective _ (getOld_inj P hs),card_univ,P.1.2.1] at he
  omega

noncomputable def newPartition {k : ℕ} (P : Extension old adjU cross k)
    (hs : Function.Surjective old) : Part (NewType (selected P hs)) k := by
  refine ⟨(newOnly P).image (newRestrict P hs), ?_⟩
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [card_image_of_injOn, newOnly_card P hs]
    intro D hD E hE he
    have hh := congrArg (embeddedNew (U := U) (selected P hs)) he
    rwa [newRestrict_inverse P hs D hD,newRestrict_inverse P hs E hE] at hh
  · intro D hD
    obtain ⟨E,hE,rfl⟩ := mem_image.mp hD
    obtain ⟨x,hx⟩ := P.1.2.2.1 E (mem_filter.mp hE).1
    cases x with
    | inl u =>
      have hh := (leftProj_mem E u).mpr hx
      rw [(mem_filter.mp hE).2] at hh
      exact False.elim (notMem_empty _ hh)
    | inr c =>
      exact ⟨⟨c,newOnly_no_selected P hs E hE c hx⟩,mem_filter.mpr ⟨mem_univ _,hx⟩⟩
  · intro c
    obtain ⟨D,hD,hc⟩ := P.1.2.2.2.1 (Sum.inr c.1)
    have hN : D ∈ newOnly P := by
      have hd := hD
      rw [old_new_decomp P hs] at hd
      rcases mem_union.mp hd with hd|hd
      · obtain ⟨i,hi,rfl⟩ := mem_image.mp hd
        exact False.elim (c.2 ((selected_iff P hs c.1).mpr ⟨i,hc⟩))
      · exact hd
    exact ⟨newRestrict P hs D,mem_image.mpr ⟨D,hN,rfl⟩,mem_filter.mpr ⟨mem_univ _,hc⟩⟩
  · intro D hD E hE hi
    obtain ⟨D',hD',rfl⟩ := mem_image.mp hD
    obtain ⟨E',hE',rfl⟩ := mem_image.mp hE
    obtain ⟨c,hc⟩ := hi
    have hce := mem_inter.mp hc
    have he := P.1.2.2.2.2 D' (mem_filter.mp hD').1 E' (mem_filter.mp hE').1
      ⟨Sum.inr c.1,mem_inter.mpr ⟨(mem_filter.mp hce.1).2,(mem_filter.mp hce.2).2⟩⟩
    rw [he]

noncomputable def recoverExtension {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old) :
    ExtensionData (available cross old) k :=
  ⟨selected P hs,oldChoice P hs,newPartition P hs⟩

theorem recover_joined {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old)
    (i : I) : joinedBlock (recoverExtension P hs) i = getOld P hs i := by
  ext x
  cases x with
  | inl u =>
    rw [joined_mem_left,← leftProj_mem,getOld_left]
    simp [oldBlock]
  | inr c =>
    rw [joined_mem_right]
    constructor
    · rintro ⟨hc,hi⟩
      have hh := oldChoice_spec P hs ⟨c,hc⟩
      change (oldChoice P hs ⟨c,hc⟩).1 = i at hi
      simpa [hi] using hh
    · intro hc
      have hS := (selected_iff P hs c).mpr ⟨i,hc⟩
      refine ⟨hS, ?_⟩
      exact old_c_unique P hs c _ i (oldChoice_spec P hs ⟨c,hS⟩) hc

theorem recover_full {k : ℕ} (P : Extension old adjU cross k) (hs : Function.Surjective old) :
    fullBlocks (recoverExtension P hs) = P.1.1 := by
  rw [old_new_decomp P hs]
  unfold fullBlocks
  congr 1
  · congr 1
    funext i
    exact recover_joined P hs i
  · change ((newOnly P).image (newRestrict P hs)).map (embeddedNew (U := U) (selected P hs)) = newOnly P
    ext D
    constructor
    · intro hD
      obtain ⟨E,hE,rfl⟩ := mem_map.mp hD
      obtain ⟨F,hF,rfl⟩ := mem_image.mp hE
      simpa [newRestrict_inverse P hs F hF] using hF
    · intro hD
      exact mem_map.mpr ⟨newRestrict P hs D,mem_image.mpr ⟨D,hD,rfl⟩,newRestrict_inverse P hs D hD⟩

theorem buildExtension_surjective {k : ℕ} (hs : Function.Surjective old)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    Function.Surjective (fun d : ExtensionData (available cross old) k => buildExtension d hs hblocks) := by
  intro P
  refine ⟨recoverExtension P hs, ?_⟩
  apply Subtype.ext
  apply Subtype.ext
  exact recover_full P hs

noncomputable def extensionEquiv {k : ℕ} (hs : Function.Surjective old)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    ExtensionData (available cross old) k ≃ Extension old adjU cross k :=
  Equiv.ofBijective _ ⟨buildExtension_injective hs hblocks,buildExtension_surjective hs hblocks⟩

theorem actual_extension_count {k : ℕ} (hs : Function.Surjective old)
    (hblocks : ∀ i, Independent adjU (oldBlock old i)) :
    Fintype.card (Extension old adjU cross k) =
      ∑ d ∈ range (Fintype.card C+1), elementary (fun c => (available cross old c).card) d *
        stirlingParts (Fintype.card C-d) k := by
  rw [← Fintype.card_congr (extensionEquiv hs hblocks)]
  exact extensionData_elementary _ _

theorem actual_extension_bound {k : ℕ} [Nonempty C]
    (hs : Function.Surjective old) (hblocks : ∀ i, Independent adjU (oldBlock old i))
    (hmax : ∀ S : Finset (Sum U C), Independent (combinedAdj adjU cross) S → S.card ≤ Fintype.card C)
    (b : C → ℕ) (hb : Balanced b)
    (hbs : ∑ c,b c = Fintype.card C * Fintype.card I - Fintype.card U) :
    Fintype.card (Extension old adjU cross k) ≤
      ∑ d ∈ range (Fintype.card C+1), elementary b d *
        stirlingParts (Fintype.card C-d) k := by
  rw [← Fintype.card_congr (extensionEquiv hs hblocks)]
  apply extension_balanced_bound _ b hb
  have h := availability_budget adjU cross old hmax hblocks
  omega

end ActualExtension
end IndependentPartitions

#print axioms IndependentPartitions.independent_neighbor_lower
#print axioms IndependentPartitions.availability_budget
#print axioms IndependentPartitions.mem_mapBlock
#print axioms IndependentPartitions.mapBlock_inverse
#print axioms IndependentPartitions.part_count
#print axioms IndependentPartitions.choices_count
#print axioms IndependentPartitions.new_count
#print axioms IndependentPartitions.extensionData_count
#print axioms IndependentPartitions.extensionData_elementary
#print axioms IndependentPartitions.elementary_coeff
#print axioms IndependentPartitions.elementary_mono
#print axioms IndependentPartitions.smooth_val
#print axioms IndependentPartitions.smooth_other
#print axioms IndependentPartitions.twoFactor_smooth
#print axioms IndependentPartitions.elementary_smooth
#print axioms IndependentPartitions.smooth_sum_energy
#print axioms IndependentPartitions.balance_same_sum
#print axioms IndependentPartitions.balance_to_total
#print axioms IndependentPartitions.balanced_poly_formula
#print axioms IndependentPartitions.balanced_elementary_eq
#print axioms IndependentPartitions.elementary_balanced_max
#print axioms IndependentPartitions.extension_balanced_bound
#print axioms IndependentPartitions.leftProj_mem
#print axioms IndependentPartitions.rightProj_mem
#print axioms IndependentPartitions.oldBlock_inj
#print axioms IndependentPartitions.oldBlock_nonempty
#print axioms IndependentPartitions.joined_left
#print axioms IndependentPartitions.joined_mem_left
#print axioms IndependentPartitions.joined_mem_right
#print axioms IndependentPartitions.embeddedNew_left
#print axioms IndependentPartitions.embeddedNew_mem_right
#print axioms IndependentPartitions.fullBlocks_partition
#print axioms IndependentPartitions.joined_independent
#print axioms IndependentPartitions.joinedBlock_eq_of_fullBlocks_eq
#print axioms IndependentPartitions.selected_eq_of_fullBlocks_eq
#print axioms IndependentPartitions.fullBlocks_injective
#print axioms IndependentPartitions.buildExtension_injective
#print axioms IndependentPartitions.old_exists
#print axioms IndependentPartitions.getOld_mem
#print axioms IndependentPartitions.getOld_left
#print axioms IndependentPartitions.getOld_unique
#print axioms IndependentPartitions.getOld_inj
#print axioms IndependentPartitions.selected_iff
#print axioms IndependentPartitions.old_c_unique
#print axioms IndependentPartitions.oldChoice_spec
#print axioms IndependentPartitions.newOnly_no_selected
#print axioms IndependentPartitions.newRestrict_inverse
#print axioms IndependentPartitions.old_new_decomp
#print axioms IndependentPartitions.newOnly_card
#print axioms IndependentPartitions.recover_joined
#print axioms IndependentPartitions.recover_full
#print axioms IndependentPartitions.buildExtension_surjective
#print axioms IndependentPartitions.actual_extension_count
#print axioms IndependentPartitions.actual_extension_bound
