import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic

open Set
open scoped BigOperators
namespace HiddenPairing

variable {I J : Type*}

def Route (S : Set I) (J : Type*) := {f : J → I // Function.Injective f ∧ S ⊆ Set.range f}

def Admissible (h : ℕ) (S : Set I) (u : I → ℕ) (v : J → ℕ) : Prop :=
  (∀ i, u i ≤ h) ∧ (∀ j, v j ≤ h) ∧ ∀ i ∈ S, u i ≠ 0

def Matches (S : Set I) (u : I → ℕ) (v : J → ℕ) (f : Route S J) : Prop :=
  (∀ j, u (f.val j) = v j) ∧ ∀ i, i ∉ Set.range f.val → u i = 0

noncomputable def column (S : Set I) (u : I → ℕ) (v : J → ℕ) (f : Route S J) : ℝ := by
  classical
  exact if Matches S u v f then 1 else 0

def generators (h : ℕ) (S : Set I) : Set (Route S J → ℝ) :=
  {c | ∃ (u : I → ℕ) (v : J → ℕ), Admissible h S u v ∧ c = column S u v}

noncomputable def colorSpan (h : ℕ) (S : Set I) : Submodule ℝ (Route S J → ℝ) :=
  Submodule.span ℝ (generators h S)

noncomputable def unit (S : Set I) (f : Route S J) (g : Route S J) : ℝ := by
  classical
  exact if f = g then 1 else 0

theorem column_mem (h : ℕ) (S : Set I) (u : I → ℕ) (v : J → ℕ)
    (ha : Admissible h S u v) : column S u v ∈ colorSpan (J:=J) h S :=
  Submodule.subset_span ⟨u,v,ha,rfl⟩

theorem isolated_unit (S : Set I) (f : Route S J) (u : I → ℕ) (v : J → ℕ)
    (hm : Matches S u v f) (hu : ∀ j i, u i = v j → i = f.val j) :
    column S u v = unit S f := by
  classical
  funext g
  by_cases hg : Matches S u v g
  · have he : g = f := Subtype.ext (funext fun j => hu j (g.val j) (hg.1 j))
    simp [column,unit,hm,he]
  · have he : f ≠ g := fun he => hg (he ▸ hm)
    simp [column,unit,hg,he]

noncomputable def assigned (f : J → I) (c : J → ℕ) (i : I) : ℕ := by
  classical
  exact if hi : i ∈ Set.range f then c (Classical.choose hi) else 0

theorem assigned_at (f : J → I) (hf : Function.Injective f) (c : J → ℕ) (j : J) :
    assigned f c (f j) = c j := by
  classical
  unfold assigned
  split_ifs with h
  · congr 1
    exact hf (Classical.choose_spec h)
  · exact (h ⟨j,rfl⟩).elim

theorem assigned_outside (f : J → I) (c : J → ℕ) (i : I) (hi : i ∉ Set.range f) :
    assigned f c i = 0 := by simp [assigned,hi]

theorem assigned_bound (f : J → I) (c : J → ℕ) (h : ℕ)
    (hc : ∀ j, c j ≤ h) (i : I) : assigned f c i ≤ h := by
  classical
  unfold assigned
  split_ifs with hi
  · exact hc _
  · omega

theorem assigned_unique (f : J → I) (c : J → ℕ) (hc : Function.Injective c)
    (hn : ∀ j, c j ≠ 0) (j : J) (i : I) (he : assigned f c i = c j) :
    i = f j := by
  classical
  unfold assigned at he
  split_ifs at he with hi
  · have hx := Classical.choose_spec hi
    have hj := hc he
    simpa [hj] using hx.symm
  · exact (hn j he.symm).elim

theorem unit_col_nonzero (h : ℕ) (S : Set I) (f : Route S J)
    (c : J → ℕ) (hc : Function.Injective c) (hn : ∀ j, c j ≠ 0)
    (hb : ∀ j, c j ≤ h) : unit S f ∈ colorSpan (J:=J) h S := by
  let u := assigned f.val c
  have hm : Matches S u c f :=
    ⟨fun j => assigned_at f.val f.property.1 c j, fun i hi => assigned_outside _ _ _ hi⟩
  have ha : Admissible h S u c := by
    refine ⟨assigned_bound _ _ _ hb,hb,?_⟩
    intro i hi
    rcases f.property.2 hi with ⟨j,rfl⟩
    rw [hm.1]
    exact hn j
  rw [← isolated_unit S f u c hm (assigned_unique f.val c hc hn)]
  exact column_mem h S u c ha

theorem unit_col_full (h : ℕ) (S : Set I) (f : Route S J)
    (hs : Function.Surjective f.val)
    (u : I → ℕ) (hu : Function.Injective u) (hb : ∀ i, u i ≤ h)
    (hn : ∀ i ∈ S, u i ≠ 0) : unit S f ∈ colorSpan (J:=J) h S := by
  let v := u ∘ f.val
  have hm : Matches S u v f := ⟨fun j => rfl, fun i hi => (hi (hs i)).elim⟩
  have ha : Admissible h S u v := ⟨hb, fun j => hb _,hn⟩
  rw [← isolated_unit S f u v hm (fun j i he => hu he)]
  exact column_mem h S u v ha

theorem span_top_of_units (h : ℕ) (S : Set I) [Finite (Route S J)]
    (hu : ∀ f : Route S J, unit S f ∈ colorSpan (J:=J) h S) :
    colorSpan (J:=J) h S = ⊤ := by
  classical
  letI := Fintype.ofFinite (Route S J)
  apply top_unique
  intro w _
  have hm : ∑ f : Route S J, w f • unit S f ∈ colorSpan (J:=J) h S :=
    Submodule.sum_mem _ fun f _ => Submodule.smul_mem _ _ (hu f)
  have he : (∑ f : Route S J, w f • unit S f) = w := by
    funext g
    simp [unit, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mul_ite]
  rwa [he] at hm

theorem span_top_small (h : ℕ) (S : Set I) [Fintype J]
    [Finite (Route S J)] (hh : Fintype.card J ≤ h) :
    colorSpan (J:=J) h S = ⊤ := by
  apply span_top_of_units
  intro f
  let c := fun j : J => (Fintype.equivFin J j).val+1
  apply unit_col_nonzero h S f c
  · intro a b he
    apply (Fintype.equivFin J).injective
    apply Fin.ext
    dsimp [c] at he
    omega
  · intro j
    dsimp [c]
    omega
  · intro j
    have hj := (Fintype.equivFin J j).isLt
    dsimp [c]
    omega

theorem span_top_full_missing (h : ℕ) (S : Set I) [Fintype I] [Fintype J]
    [Finite (Route S J)] (hcard : Fintype.card I = Fintype.card J)
    (hh : Fintype.card I ≤ h+1) (i₀ : I) (hi₀ : i₀ ∉ S) :
    colorSpan (J:=J) h S = ⊤ := by
  classical
  let e := Fintype.equivFin I
  let e' := e.trans (Equiv.swap (e i₀) ⟨0, Fintype.card_pos_iff.mpr ⟨i₀⟩⟩)
  let u := fun i => (e' i).val
  apply span_top_of_units
  intro f
  refine unit_col_full h S f ?_ u ?_ ?_ ?_
  · exact (Finite.injective_iff_surjective_of_equiv (Fintype.equivOfCardEq hcard.symm)).1 f.property.1
  · intro i j he
    exact e'.injective (Fin.ext he)
  · intro i
    have hi := (e' i).isLt
    dsimp [u]
    omega
  · intro i hi he
    have he0 : u i₀ = 0 := by simp [u,e']
    have hE : e' i = e' i₀ := Fin.ext (he.trans he0.symm)
    exact hi₀ (e'.injective hE ▸ hi)

noncomputable instance routeFintype (S : Set I) [Fintype I] [Fintype J] :
    Fintype (Route S J) := by
  classical
  unfold Route
  infer_instance

theorem span_rank_top (h : ℕ) (S : Set I) [Fintype (Route S J)]
    (hh : colorSpan (J:=J) h S = ⊤) :
    Module.finrank ℝ (colorSpan (J:=J) h S) = Fintype.card (Route S J) := by
  rw [hh, finrank_top, Module.finrank_pi]

theorem rank_small (h : ℕ) (S : Set I) [Fintype J] [Fintype (Route S J)]
    (hh : Fintype.card J ≤ h) :
    Module.finrank ℝ (colorSpan (J:=J) h S) = Fintype.card (Route S J) :=
  span_rank_top h S (span_top_small h S hh)

theorem rank_full_missing (h : ℕ) (S : Set I) [Fintype I] [Fintype J]
    (hcard : Fintype.card I = Fintype.card J) (hh : Fintype.card I ≤ h+1)
    (i₀ : I) (hi₀ : i₀ ∉ S) :
    Module.finrank ℝ (colorSpan (J:=J) h S) = Fintype.card (Route S J) :=
  span_rank_top h S (span_top_full_missing h S hcard hh i₀ hi₀)

open Classical in
theorem column_all_nonconstant_one (u : I → ℕ) (v : J → ℕ)
    (ha : Admissible 1 (Set.univ : Set I) u v) :
    column Set.univ u v = (if (∀ j, v j = 1) then (fun _ => 1) else (fun _ => 0)) := by
  classical
  have hu : ∀ i, u i = 1 := fun i => by
    have hh := ha.1 i
    have hne := ha.2.2 i (mem_univ i)
    omega
  funext f
  have hf : Function.Surjective f.val := fun i => f.property.2 (mem_univ i)
  have hm : Matches Set.univ u v f ↔ ∀ j, v j = 1 := by
    constructor
    · intro h j
      exact (h.1 j).symm.trans (hu _)
    · intro hh
      exact ⟨fun j => (hu _).trans (hh j).symm, fun i hi => (hi (hf i)).elim⟩
  by_cases hh : ∀ j, v j = 1 <;> simp [column,hm,hh]

theorem span_all_nonconstant_one :
    colorSpan (J:=J) 1 (Set.univ : Set I) =
      Submodule.span ℝ { (fun _ : Route (Set.univ : Set I) J => (1:ℝ)) } := by
  classical
  apply le_antisymm
  · apply Submodule.span_le.mpr
    rintro w ⟨u,v,ha,rfl⟩
    rw [column_all_nonconstant_one u v ha]
    split_ifs
    · exact Submodule.subset_span (Set.mem_singleton _)
    · exact Submodule.zero_mem _
  · apply Submodule.span_le.mpr
    intro w hw
    rw [Set.mem_singleton_iff] at hw
    subst w
    let u := fun _ : I => (1:ℕ)
    let v := fun _ : J => (1:ℕ)
    have ha : Admissible 1 Set.univ u v := by simp [Admissible,u,v]
    have he := column_all_nonconstant_one u v ha
    simp [v] at he
    rw [← he]
    exact column_mem 1 Set.univ u v ha

theorem rank_all_nonconstant_one [Nonempty (Route (Set.univ : Set I) J)] :
    Module.finrank ℝ (colorSpan (J:=J) 1 (Set.univ : Set I)) = 1 := by
  rw [span_all_nonconstant_one]
  apply finrank_span_singleton
  intro he
  let f : Route (Set.univ : Set I) J := Classical.choice inferInstance
  have hh := congrFun he f
  norm_num at hh

noncomputable def twoFullEquiv (S : Set (Fin 2)) : Route S (Fin 2) ≃ Fin 2 where
  toFun f := f.val 0
  invFun k := ⟨Equiv.swap 0 k, (Equiv.swap 0 k).injective,
    fun i _ => (Equiv.swap 0 k).surjective i⟩
  left_inv f := by
    apply Subtype.ext
    funext j
    fin_cases j
    · simp
    · have hne : f.val 0 ≠ f.val 1 := fun h => by
        have hh := f.property.1 h
        norm_num at hh
      change Equiv.swap 0 (f.val 0) 1 = f.val 1
      generalize h0 : f.val 0 = a at *
      generalize h1 : f.val 1 = b at *
      fin_cases a <;> fin_cases b <;> simp_all
  right_inv k := by simp

theorem two_full_card (S : Set (Fin 2)) : Fintype.card (Route S (Fin 2)) = 2 := by
  simpa using Fintype.card_congr (twoFullEquiv S)

theorem two_full_rank_large (h : ℕ) (hh : 2≤h) (S : Set (Fin 2)) :
    Module.finrank ℝ (colorSpan (J:=Fin 2) h S) = 2 := by
  rw [rank_small h S (by simpa using hh), two_full_card]

theorem two_full_rank_missing (S : Set (Fin 2)) (i₀ : Fin 2) (hi₀ : i₀ ∉ S) :
    Module.finrank ℝ (colorSpan (J:=Fin 2) 1 S) = 2 := by
  rw [rank_full_missing 1 S rfl (by simp) i₀ hi₀, two_full_card]

theorem two_full_rank_all :
    Module.finrank ℝ (colorSpan (J:=Fin 2) 1 (Set.univ : Set (Fin 2))) = 1 := by
  letI : Nonempty (Route (Set.univ : Set (Fin 2)) (Fin 2)) := ⟨(twoFullEquiv _).symm 0⟩
  exact rank_all_nonconstant_one

noncomputable def oneEmptyEquiv : Route (∅ : Set (Fin 2)) (Fin 1) ≃ Fin 2 where
  toFun f := f.val 0
  invFun k := ⟨fun _ => k, fun a b _ => Subsingleton.elim a b, by simp⟩
  left_inv f := by
    apply Subtype.ext
    funext j
    have hj : j = 0 := Subsingleton.elim _ _
    subst j
    rfl
  right_inv _ := rfl

theorem one_empty_card : Fintype.card (Route (∅ : Set (Fin 2)) (Fin 1)) = 2 := by
  simpa using Fintype.card_congr oneEmptyEquiv

noncomputable def oneSingletonEquiv (i : Fin 2) : Route ({i} : Set (Fin 2)) (Fin 1) ≃ Unit where
  toFun _ := ()
  invFun _ := ⟨fun _ => i,fun a b _ => Subsingleton.elim a b,by simp⟩
  left_inv f := by
    apply Subtype.ext
    funext j
    have h := f.property.2 (Set.mem_singleton i)
    obtain ⟨k,hk⟩ := h
    have he : k=j := Subsingleton.elim _ _
    simpa [he] using hk.symm
  right_inv _ := rfl

theorem one_singleton_card (i : Fin 2) : Fintype.card (Route ({i} : Set (Fin 2)) (Fin 1)) = 1 := by
  simpa using Fintype.card_congr (oneSingletonEquiv i)

theorem one_univ_card : Fintype.card (Route (Set.univ : Set (Fin 2)) (Fin 1)) = 0 := by
  letI : IsEmpty (Route (Set.univ : Set (Fin 2)) (Fin 1)) := ⟨fun f => by
    have h0 := f.property.2 (Set.mem_univ (0:Fin 2))
    have h1 := f.property.2 (Set.mem_univ (1:Fin 2))
    obtain ⟨j,hj⟩ := h0
    obtain ⟨k,hk⟩ := h1
    have h : j=k := Subsingleton.elim _ _
    rw [h,hk] at hj
    norm_num at hj⟩
  exact Fintype.card_eq_zero

theorem one_rank_empty (h : ℕ) (hh : 1≤h) :
    Module.finrank ℝ (colorSpan (J:=Fin 1) h (∅ : Set (Fin 2))) = 2 := by
  rw [rank_small h _ (by simpa using hh), one_empty_card]

theorem one_rank_singleton (h : ℕ) (hh : 1≤h) (i : Fin 2) :
    Module.finrank ℝ (colorSpan (J:=Fin 1) h ({i} : Set (Fin 2))) = 1 := by
  rw [rank_small h _ (by simpa using hh), one_singleton_card]

theorem one_rank_univ (h : ℕ) (hh : 1≤h) :
    Module.finrank ℝ (colorSpan (J:=Fin 1) h (Set.univ : Set (Fin 2))) = 0 := by
  rw [rank_small h _ (by simpa using hh), one_univ_card]

noncomputable def zeroEmptyEquiv : Route (∅ : Set (Fin 2)) (Fin 0) ≃ Unit where
  toFun _ := ()
  invFun _ := ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, by simp⟩
  left_inv f := by
    apply Subtype.ext
    funext j
    exact Fin.elim0 j
  right_inv _ := rfl

theorem zero_rank_empty (h : ℕ) :
    Module.finrank ℝ (colorSpan (J:=Fin 0) h (∅ : Set (Fin 2))) = 1 := by
  rw [rank_small h _ (by simp)]
  simpa using Fintype.card_congr zeroEmptyEquiv

theorem zero_rank_nonempty (h : ℕ) (S : Set (Fin 2)) (hs : S.Nonempty) :
    Module.finrank ℝ (colorSpan (J:=Fin 0) h S) = 0 := by
  rw [rank_small h _ (by simp)]
  letI : IsEmpty (Route S (Fin 0)) := ⟨fun f => by
    obtain ⟨i,hi⟩ := hs
    obtain ⟨j,_⟩ := f.property.2 hi
    exact Fin.elim0 j⟩
  exact Fintype.card_eq_zero

noncomputable def twoRankSum (h m₁ m₂ L₁ L₂ : ℕ) : ℕ :=
  let a := m₁-1
  let b := m₂-1
  Module.finrank ℝ (colorSpan (J:=Fin 0) h (∅ : Set (Fin 2))) +
  (Module.finrank ℝ (colorSpan (J:=Fin 1) h (∅ : Set (Fin 2))) +
    a * Module.finrank ℝ (colorSpan (J:=Fin 1) h ({0} : Set (Fin 2))) +
    b * Module.finrank ℝ (colorSpan (J:=Fin 1) h ({1} : Set (Fin 2))) +
    a*b * Module.finrank ℝ (colorSpan (J:=Fin 1) h (Set.univ : Set (Fin 2))))*(L₁+L₂) +
  (Module.finrank ℝ (colorSpan (J:=Fin 2) h (∅ : Set (Fin 2))) +
    a * Module.finrank ℝ (colorSpan (J:=Fin 2) h ({0} : Set (Fin 2))) +
    b * Module.finrank ℝ (colorSpan (J:=Fin 2) h ({1} : Set (Fin 2))) +
    a*b * Module.finrank ℝ (colorSpan (J:=Fin 2) h (Set.univ : Set (Fin 2))))*L₁*L₂

def twoMax (m₁ m₂ L₁ L₂ : ℕ) : ℕ :=
  1+(m₁+m₂)*(L₁+L₂)+2*m₁*m₂*L₁*L₂

theorem two_rank_large (h m₁ m₂ L₁ L₂ : ℕ) (hh : 2≤h) (hm₁ : 0<m₁) (hm₂ : 0<m₂) :
    twoRankSum h m₁ m₂ L₁ L₂ = twoMax m₁ m₂ L₁ L₂ := by
  unfold twoRankSum twoMax
  dsimp
  rw [zero_rank_empty, one_rank_empty h (by omega), one_rank_singleton h (by omega),
    one_rank_singleton h (by omega), one_rank_univ h (by omega)]
  simp only [two_full_rank_large h hh]
  obtain ⟨a,ha⟩ : ∃ a, m₁ = a+1 := ⟨m₁-1,by omega⟩
  obtain ⟨b,hb⟩ : ∃ b, m₂ = b+1 := ⟨m₂-1,by omega⟩
  rw [ha,hb]
  simp
  ring

theorem two_rank_binary (m₁ m₂ L₁ L₂ : ℕ) (hm₁ : 0<m₁) (hm₂ : 0<m₂) :
    twoRankSum 1 m₁ m₂ L₁ L₂ + (m₁-1)*(m₂-1)*L₁*L₂ = twoMax m₁ m₂ L₁ L₂ := by
  unfold twoRankSum twoMax
  dsimp
  rw [zero_rank_empty, one_rank_empty 1 (by omega), one_rank_singleton 1 (by omega),
    one_rank_singleton 1 (by omega), one_rank_univ 1 (by omega),
    two_full_rank_missing (∅ : Set (Fin 2)) 0 (by simp),
    two_full_rank_missing ({0} : Set (Fin 2)) 1 (by decide),
    two_full_rank_missing ({1} : Set (Fin 2)) 0 (by decide),
    two_full_rank_all]
  obtain ⟨a,ha⟩ : ∃ a, m₁ = a+1 := ⟨m₁-1,by omega⟩
  obtain ⟨b,hb⟩ : ∃ b, m₂ = b+1 := ⟨m₂-1,by omega⟩
  rw [ha,hb]
  simp
  ring

theorem source_classical_rank : twoRankSum 1 4 4 2 2 = 125 := by
  have h := two_rank_binary 4 4 2 2 (by omega) (by omega)
  norm_num [twoMax] at h
  omega

theorem source_quantum_rank : twoRankSum 3 4 4 2 2 = 161 := by
  rw [two_rank_large 3 4 4 2 2 (by omega) (by omega) (by omega)]
  decide

section DetWitness

variable {K : Type*} [Fintype K] [DecidableEq K]

def fullRoute (σ : Equiv.Perm K) : Route (Set.univ : Set K) K :=
  ⟨σ,σ.injective,fun i _ => σ.surjective i⟩

noncomputable def indicator (a b : ℕ) : ℝ := if a=b then 1 else 0

noncomputable def colorMatrix (u v : K → ℕ) : Matrix K K ℝ :=
  fun i j => indicator (u i) (v j)

theorem prod_indicator {T : Type*} [Fintype T] (a b : T → ℕ) :
    (∏ j, indicator (a j) (b j)) = if ∀ j, a j = b j then 1 else 0 := by
  classical
  by_cases hh : ∀ j, a j = b j
  · simp [indicator,hh]
  · obtain ⟨j,hj⟩ := not_forall.mp hh
    rw [if_neg hh]
    exact Finset.prod_eq_zero (Finset.mem_univ j) (by simp [indicator,hj])

omit [DecidableEq K] in
theorem full_column_prod (u v : K → ℕ) (σ : Equiv.Perm K) :
    column Set.univ u v (fullRoute σ) = ∏ j, colorMatrix u v (σ j) j := by
  classical
  change column Set.univ u v (fullRoute σ) = ∏ j, indicator (u (σ j)) (v j)
  rw [prod_indicator (fun j => u (σ j)) v]
  have hm : Matches Set.univ u v (fullRoute σ) ↔ ∀ j, u (σ j) = v j :=
    ⟨fun h => h.1,fun h => ⟨h,fun i hi => (hi (σ.surjective i)).elim⟩⟩
  simp [column,hm]

noncomputable def fullWitness : (Route (Set.univ : Set K) K → ℝ) →ₗ[ℝ] ℝ where
  toFun w := ∑ σ : Equiv.Perm K, Equiv.Perm.sign σ • w (fullRoute σ)
  map_add' x y := by
    simp [Pi.add_apply,smul_add,Finset.sum_add_distrib]
  map_smul' a x := by
    simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro σ _
    exact smul_comm (Equiv.Perm.sign σ) a _

theorem full_witness_det (u v : K → ℕ) :
    fullWitness (K:=K) (column Set.univ u v) = (colorMatrix u v).det := by
  rw [Matrix.det_apply]
  simp only [fullWitness, LinearMap.coe_mk, AddHom.coe_mk, full_column_prod]

theorem repeated_color_det (u v : K → ℕ) (i j : K) (hne : i≠j) (he : u i=u j) :
    (colorMatrix u v).det = 0 := by
  apply Matrix.det_zero_of_row_eq hne
  funext k
  simp [colorMatrix,he]

theorem full_witness_vanishes (h : ℕ) (hh : h<Fintype.card K) :
    colorSpan (J:=K) h (Set.univ : Set K) ≤ (fullWitness (K:=K)).ker := by
  apply Submodule.span_le.mpr
  rintro w ⟨u,v,ha,rfl⟩
  change fullWitness (column Set.univ u v) = 0
  rw [full_witness_det]
  let c := fun i : K => (⟨u i-1, by
    have hb := ha.1 i
    have hn := ha.2.2 i (Set.mem_univ i)
    omega⟩ : Fin h)
  have hni : ¬ Function.Injective c := fun hi => by
    have hcard := Fintype.card_le_of_injective c hi
    simp at hcard
    omega
  obtain ⟨i,j,hij,hne⟩ := Function.not_injective_iff.mp hni
  have he := congrArg Fin.val hij
  change u i-1 = u j-1 at he
  apply repeated_color_det u v i j hne
  have hi := ha.2.2 i (Set.mem_univ i)
  have hj := ha.2.2 j (Set.mem_univ j)
  omega

theorem full_witness_unit : fullWitness (K:=K) (unit Set.univ (fullRoute (Equiv.refl K))) = 1 := by
  classical
  change (∑ σ : Equiv.Perm K, Equiv.Perm.sign σ • unit Set.univ (fullRoute (Equiv.refl K)) (fullRoute σ)) = 1
  have he : ∀ σ : Equiv.Perm K, fullRoute (Equiv.refl K) = fullRoute σ ↔ σ=1 := by
    intro σ
    constructor
    · intro h
      apply Equiv.ext
      intro i
      have hh := congrArg (fun f : Route (Set.univ : Set K) K => f.val i) h
      exact hh.symm
    · intro h
      subst σ
      rfl
  simp [unit,he,smul_ite]

theorem full_span_proper (h : ℕ) (hh : h<Fintype.card K) :
    colorSpan (J:=K) h (Set.univ : Set K) ≠ ⊤ := by
  intro he
  have hh' := full_witness_vanishes (K:=K) h hh
  rw [he] at hh'
  have hw : unit (Set.univ : Set K) (fullRoute (Equiv.refl K)) ∈ (fullWitness (K:=K)).ker :=
    hh' (Submodule.mem_top)
  change fullWitness _ = 0 at hw
  rw [full_witness_unit] at hw
  norm_num at hw

end DetWitness

section Augmented

variable {K : Type*} [Fintype K] [DecidableEq K]

def optionRoute (σ : Equiv.Perm (Option K)) : Route (∅ : Set (Option K)) K :=
  ⟨fun j => σ (some j),fun j k he => Option.some.inj (σ.injective he),by simp⟩

omit [Fintype K] [DecidableEq K] in
theorem option_outside (σ : Equiv.Perm (Option K)) (i : Option K) :
    i ∉ Set.range (optionRoute σ).val ↔ i = σ none := by
  constructor
  · intro hi
    obtain ⟨j,rfl⟩ := σ.surjective i
    cases j with
    | none => rfl
    | some j => exact (hi ⟨j,rfl⟩).elim
  · intro hi
    rintro ⟨j,hj⟩
    have he : σ (some j) = σ none := hj.trans hi
    have hx := σ.injective he
    simp at hx

def augmentV (v : K → ℕ) : Option K → ℕ
  | none => 0
  | some j => v j

omit [DecidableEq K] in
theorem option_column_prod (u : Option K → ℕ) (v : K → ℕ) (σ : Equiv.Perm (Option K)) :
    column ∅ u v (optionRoute σ) = ∏ j, colorMatrix u (augmentV v) (σ j) j := by
  classical
  change column ∅ u v (optionRoute σ) = ∏ j, indicator (u (σ j)) (augmentV v j)
  rw [prod_indicator (fun j => u (σ j)) (augmentV v)]
  have hm : Matches ∅ u v (optionRoute σ) ↔ ∀ j, u (σ j) = augmentV v j := by
    constructor
    · intro h j
      cases j with
      | none => exact h.2 _ ((option_outside σ _).2 rfl)
      | some j => exact h.1 j
    · intro h
      exact ⟨fun j => h (some j),fun i hi => by
        rw [(option_outside σ i).1 hi]
        exact h none⟩
  simp [column,hm]

noncomputable def optionWitness : (Route (∅ : Set (Option K)) K → ℝ) →ₗ[ℝ] ℝ where
  toFun w := ∑ σ : Equiv.Perm (Option K), Equiv.Perm.sign σ • w (optionRoute σ)
  map_add' x y := by
    simp [Pi.add_apply,smul_add,Finset.sum_add_distrib]
  map_smul' a x := by
    simp only [Pi.smul_apply, RingHom.id_apply, smul_eq_mul, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro σ _
    exact smul_comm (Equiv.Perm.sign σ) a _

theorem option_witness_det (u : Option K → ℕ) (v : K → ℕ) :
    optionWitness (K:=K) (column ∅ u v) = (colorMatrix u (augmentV v)).det := by
  rw [Matrix.det_apply]
  simp only [optionWitness, LinearMap.coe_mk, AddHom.coe_mk, option_column_prod]

theorem option_witness_vanishes (h : ℕ) (hh : h < Fintype.card K) :
    colorSpan (J:=K) h (∅ : Set (Option K)) ≤ (optionWitness (K:=K)).ker := by
  apply Submodule.span_le.mpr
  rintro w ⟨u,v,ha,rfl⟩
  change optionWitness (column ∅ u v) = 0
  rw [option_witness_det]
  let c := fun i : Option K => (⟨u i, Nat.lt_succ_of_le (ha.1 i)⟩ : Fin (h+1))
  have hni : ¬ Function.Injective c := fun hi => by
    have hcard := Fintype.card_le_of_injective c hi
    simp at hcard
    omega
  obtain ⟨i,j,hij,hne⟩ := Function.not_injective_iff.mp hni
  have he := congrArg Fin.val hij
  exact repeated_color_det u (augmentV v) i j hne he

theorem option_witness_unit : optionWitness (K:=K) (unit ∅ (optionRoute (Equiv.refl (Option K)))) = 1 := by
  classical
  change (∑ σ : Equiv.Perm (Option K), Equiv.Perm.sign σ • unit ∅ (optionRoute (Equiv.refl (Option K))) (optionRoute σ)) = 1
  have he : ∀ σ : Equiv.Perm (Option K), optionRoute (Equiv.refl (Option K)) = optionRoute σ ↔ σ=1 := by
    intro σ
    constructor
    · intro h
      have hsome : ∀ j : K, σ (some j) = some j := by
        intro j
        have hh := congrArg (fun f : Route (∅ : Set (Option K)) K => f.val j) h
        exact hh.symm
      have hnone : σ none = none := by
        cases hh : σ none with
        | none => rfl
        | some j =>
          have hx : σ none = σ (some j) := hh.trans (hsome j).symm
          have he := σ.injective hx
          simp at he
      apply Equiv.ext
      intro i
      cases i with
      | none => exact hnone
      | some j => exact hsome j
    · intro h
      subst σ
      rfl
  simp [unit,he,smul_ite]

theorem option_span_proper (h : ℕ) (hh : h<Fintype.card K) :
    colorSpan (J:=K) h (∅ : Set (Option K)) ≠ ⊤ := by
  intro he
  have hh' := option_witness_vanishes (K:=K) h hh
  rw [he] at hh'
  have hw : unit (∅ : Set (Option K)) (optionRoute (Equiv.refl (Option K))) ∈ (optionWitness (K:=K)).ker :=
    hh' Submodule.mem_top
  change optionWitness _ = 0 at hw
  rw [option_witness_unit] at hw
  norm_num at hw

def embedRoute (ι : Option K ↪ I) (f : Route (∅ : Set (Option K)) K) :
    Route (∅ : Set I) K :=
  ⟨fun j => ι (f.val j),ι.injective.comp f.property.1,by simp⟩

omit [Fintype K] [DecidableEq K] in
theorem embed_route_injective (ι : Option K ↪ I) :
    Function.Injective (embedRoute ι) := by
  intro f g he
  apply Subtype.ext
  funext j
  exact ι.injective (congrArg (fun r : Route (∅ : Set I) K => r.val j) he)

def restrictEmbedding (ι : Option K ↪ I) :
    (Route (∅ : Set I) K → ℝ) →ₗ[ℝ] (Route (∅ : Set (Option K)) K → ℝ) where
  toFun w f := w (embedRoute ι f)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

omit [Fintype K] [DecidableEq K] in
theorem outside_embedding_route (ι : Option K ↪ I) (f : Route (∅ : Set (Option K)) K)
    (i : I) (hi : i ∉ Set.range ι) : i ∉ Set.range (embedRoute ι f).val := by
  rintro ⟨j,hj⟩
  exact hi ⟨f.val j,hj⟩

omit [Fintype K] [DecidableEq K] in
theorem embedded_matches (ι : Option K ↪ I) (u : I → ℕ) (v : K → ℕ)
    (f : Route (∅ : Set (Option K)) K)
    (h₀ : ∀ i, i ∉ Set.range ι → u i = 0) :
    Matches ∅ u v (embedRoute ι f) ↔ Matches ∅ (u ∘ ι) v f := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro i hi
    apply h.2
    rintro ⟨j,hj⟩
    exact hi ⟨j,ι.injective hj⟩
  · intro h
    refine ⟨h.1,?_⟩
    intro i hi
    by_cases hmem : i ∈ Set.range ι
    · obtain ⟨j,rfl⟩ := hmem
      apply h.2
      rintro ⟨k,hk⟩
      exact hi ⟨k, congrArg ι hk⟩
    · exact h₀ i hmem

omit [Fintype K] [DecidableEq K] in
open Classical in
theorem restrict_column (ι : Option K ↪ I) (u : I → ℕ) (v : K → ℕ) :
    restrictEmbedding ι (column ∅ u v) =
      if ∀ i, i ∉ Set.range ι → u i = 0 then column ∅ (u ∘ ι) v else 0 := by
  classical
  by_cases hh : ∀ i, i ∉ Set.range ι → u i = 0
  · rw [if_pos hh]
    funext f
    change column ∅ u v (embedRoute ι f) = column ∅ (u ∘ ι) v f
    simp [column,embedded_matches ι u v f hh]
  · rw [if_neg hh]
    funext f
    change column ∅ u v (embedRoute ι f) = 0
    have hn : ¬ Matches ∅ u v (embedRoute ι f) := fun hm => hh fun i hi =>
      hm.2 i (outside_embedding_route ι f i hi)
    simp [column,hn]

theorem embedding_witness_vanishes (ι : Option K ↪ I) (h : ℕ) (hh : h < Fintype.card K) :
    colorSpan (J:=K) h (∅ : Set I) ≤ ((optionWitness (K:=K)).comp (restrictEmbedding ι)).ker := by
  classical
  apply Submodule.span_le.mpr
  rintro w ⟨u,v,ha,rfl⟩
  change optionWitness (restrictEmbedding ι (column ∅ u v)) = 0
  rw [restrict_column]
  split_ifs
  · have hb : Admissible h (∅ : Set (Option K)) (u ∘ ι) v :=
      ⟨fun i => ha.1 _,ha.2.1,by simp⟩
    exact option_witness_vanishes h hh (column_mem h ∅ _ _ hb)
  · exact map_zero _

omit [Fintype K] [DecidableEq K] in
theorem restrict_unit (ι : Option K ↪ I) (f : Route (∅ : Set (Option K)) K) :
    restrictEmbedding ι (unit ∅ (embedRoute ι f)) = unit ∅ f := by
  classical
  funext g
  change unit ∅ (embedRoute ι f) (embedRoute ι g) = unit ∅ f g
  simp [unit,(embed_route_injective ι).eq_iff]

theorem embedded_span_proper (ι : Option K ↪ I) (h : ℕ) (hh : h < Fintype.card K) :
    colorSpan (J:=K) h (∅ : Set I) ≠ ⊤ := by
  intro he
  have hh' := embedding_witness_vanishes ι h hh
  rw [he] at hh'
  have hw : unit ∅ (embedRoute ι (optionRoute (Equiv.refl (Option K)))) ∈
      ((optionWitness (K:=K)).comp (restrictEmbedding ι)).ker := hh' Submodule.mem_top
  change optionWitness (restrictEmbedding ι _) = 0 at hw
  rw [restrict_unit,option_witness_unit] at hw
  norm_num at hw

theorem embedded_span_gap (ι : Option K ↪ I) (h₁ h₂ : ℕ)
    [Finite (Route (∅ : Set I) K)] (h₁lt : h₁ < Fintype.card K)
    (h₂ge : Fintype.card K ≤ h₂) :
    colorSpan (J:=K) h₁ (∅ : Set I) < colorSpan (J:=K) h₂ (∅ : Set I) := by
  rw [span_top_small h₂ _ h₂ge]
  exact lt_of_le_of_ne le_top (embedded_span_proper ι h₁ h₁lt)

end Augmented

theorem full_span_gap {K : Type*} [Fintype K] [DecidableEq K] (h₁ h₂ : ℕ)
    (h₁lt : h₁ < Fintype.card K) (h₂ge : Fintype.card K ≤ h₂) :
    colorSpan (J:=K) h₁ (Set.univ : Set K) < colorSpan (J:=K) h₂ (Set.univ : Set K) := by
  rw [span_top_small h₂ _ h₂ge]
  exact lt_of_le_of_ne le_top (full_span_proper h₁ h₁lt)

end HiddenPairing

#print axioms HiddenPairing.column_mem
#print axioms HiddenPairing.isolated_unit
#print axioms HiddenPairing.assigned_at
#print axioms HiddenPairing.assigned_outside
#print axioms HiddenPairing.assigned_bound
#print axioms HiddenPairing.assigned_unique
#print axioms HiddenPairing.unit_col_nonzero
#print axioms HiddenPairing.unit_col_full
#print axioms HiddenPairing.span_top_of_units
#print axioms HiddenPairing.span_top_small
#print axioms HiddenPairing.span_top_full_missing
#print axioms HiddenPairing.span_rank_top
#print axioms HiddenPairing.rank_small
#print axioms HiddenPairing.rank_full_missing
#print axioms HiddenPairing.column_all_nonconstant_one
#print axioms HiddenPairing.span_all_nonconstant_one
#print axioms HiddenPairing.rank_all_nonconstant_one
#print axioms HiddenPairing.two_full_card
#print axioms HiddenPairing.two_full_rank_large
#print axioms HiddenPairing.two_full_rank_missing
#print axioms HiddenPairing.two_full_rank_all
#print axioms HiddenPairing.one_empty_card
#print axioms HiddenPairing.one_singleton_card
#print axioms HiddenPairing.one_univ_card
#print axioms HiddenPairing.one_rank_empty
#print axioms HiddenPairing.one_rank_singleton
#print axioms HiddenPairing.one_rank_univ
#print axioms HiddenPairing.zero_rank_empty
#print axioms HiddenPairing.zero_rank_nonempty
#print axioms HiddenPairing.two_rank_large
#print axioms HiddenPairing.two_rank_binary
#print axioms HiddenPairing.source_classical_rank
#print axioms HiddenPairing.source_quantum_rank
#print axioms HiddenPairing.prod_indicator
#print axioms HiddenPairing.full_column_prod
#print axioms HiddenPairing.full_witness_det
#print axioms HiddenPairing.repeated_color_det
#print axioms HiddenPairing.full_witness_vanishes
#print axioms HiddenPairing.full_witness_unit
#print axioms HiddenPairing.full_span_proper
#print axioms HiddenPairing.option_outside
#print axioms HiddenPairing.option_column_prod
#print axioms HiddenPairing.option_witness_det
#print axioms HiddenPairing.option_witness_vanishes
#print axioms HiddenPairing.option_witness_unit
#print axioms HiddenPairing.option_span_proper
#print axioms HiddenPairing.embed_route_injective
#print axioms HiddenPairing.outside_embedding_route
#print axioms HiddenPairing.embedded_matches
#print axioms HiddenPairing.restrict_column
#print axioms HiddenPairing.embedding_witness_vanishes
#print axioms HiddenPairing.restrict_unit
#print axioms HiddenPairing.embedded_span_proper
#print axioms HiddenPairing.embedded_span_gap
#print axioms HiddenPairing.full_span_gap
