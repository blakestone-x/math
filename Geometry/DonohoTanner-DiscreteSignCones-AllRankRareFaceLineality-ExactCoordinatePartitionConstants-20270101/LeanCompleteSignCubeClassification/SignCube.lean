import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Real.Basic
import Mathlib.LinearAlgebra.Dimension.OrzechProperty
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Fintype.Prod
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators
open Finset
noncomputable section
namespace SignCube

def sg (b : Bool) : ℝ := if b then 1 else -1

theorem sg_injective : Function.Injective sg := by
  intro a b h
  cases a <;> cases b <;> norm_num [sg] at *

theorem sg_sq (b : Bool) : sg b ^ 2 = 1 := by
  cases b <;> norm_num [sg]

def signs {ι : Type*} (x : ι → Bool) : ι → ℝ := sg ∘ x

theorem signs_injective {ι : Type*} : Function.Injective (@signs ι) := by
  intro x y h
  funext i
  exact sg_injective (congrFun h i)

theorem four_not_all (c a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    ¬ (∀ x y : Bool, (c + a * sg x + b * sg y)^2 = 1) := by
  intro h
  have h₀ := h false false
  have h₁ := h false true
  have h₂ := h true false
  have h₃ := h true true
  simp only [sg, Bool.false_eq_true, if_false, if_true, mul_neg, mul_one] at h₀ h₁ h₂ h₃
  have hh : a * b = 0 := by nlinarith
  exact (mul_ne_zero ha hb) hh

theorem sign_span_top {ι : Type*} [Fintype ι] :
    Submodule.span ℝ (Set.range (@signs ι)) = ⊤ := by
  classical
  apply top_unique
  intro x hx
  rw [← show (∑ i : ι, x i • (Pi.single i (1:ℝ) : ι → ℝ)) = x by ext j; simp [Pi.single_apply]]
  apply Submodule.sum_mem
  intro i hi
  apply Submodule.smul_mem
  let u : ι → Bool := fun _ => true
  let v : ι → Bool := fun j => if j = i then false else true
  have hu : signs u ∈ Submodule.span ℝ (Set.range (@signs ι)) :=
    Submodule.subset_span ⟨u, rfl⟩
  have hv : signs v ∈ Submodule.span ℝ (Set.range (@signs ι)) :=
    Submodule.subset_span ⟨v, rfl⟩
  have he : Pi.single i (1:ℝ) = (1/2 : ℝ) • (signs u - signs v) := by
    ext j
    by_cases h : j = i <;> simp [signs, sg, u, v, Pi.single_apply, h]
    all_goals norm_num
  rw [he]
  exact Submodule.smul_mem _ _ (Submodule.sub_mem _ hu hv)

end SignCube
#print axioms SignCube.sg_injective
#print axioms SignCube.sg_sq
#print axioms SignCube.signs_injective
#print axioms SignCube.four_not_all
#print axioms SignCube.sign_span_top


open Module
noncomputable section
namespace SignCube
variable {ι : Type*} [Fintype ι]
def coord (F : Submodule ℝ (ι → ℝ)) (i : ι) : Module.Dual ℝ F :=
  (LinearMap.proj i).comp F.subtype

omit [Fintype ι] in
@[simp] theorem coord_apply (F : Submodule ℝ (ι → ℝ)) (i : ι) (x : F) :
    coord F i x = x.val i := rfl

theorem coord_span (F : Submodule ℝ (ι → ℝ)) :
    Submodule.span ℝ (Set.range (coord F)) = ⊤ := by
  apply Submodule.span_eq_top_of_ne_zero
  intro x hx
  by_contra! hh
  apply hx
  apply Subtype.ext
  funext i
  exact hh (coord F i) ⟨i, rfl⟩

theorem pivot_exists (F : Submodule ℝ (ι → ℝ)) :
    ∃ p : Fin (Module.finrank ℝ F) → ι,
      Function.Injective p ∧
      ∃ e : F ≃ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ),
        ∀ x i, e x i = x.val (p i) := by
  classical
  obtain ⟨κ, a, ha, hs, hi⟩ := exists_linearIndependent' ℝ (coord F)
  letI : Fintype κ := Fintype.ofInjective a ha
  rw [coord_span F] at hs
  have hc : Fintype.card κ = Module.finrank ℝ F := by
    have h := (linearIndependent_iff_card_eq_finrank_span).mp hi
    change Fintype.card κ = Module.finrank ℝ (Submodule.span ℝ (Set.range (coord F ∘ a))) at h
    rw [hs, finrank_top, Subspace.dual_finrank_eq] at h
    exact h
  let z : κ ≃ Fin (Module.finrank ℝ F) :=
    (Fintype.equivFin κ).trans (finCongr hc)
  let p : Fin (Module.finrank ℝ F) → ι := a ∘ z.symm
  let f : F →ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ) :=
    LinearMap.pi (coord F ∘ p)
  have hf : Function.Injective f := by
    intro x y h
    have hz : ∀ j, coord F (a j) (x-y) = 0 := by
      intro j
      have hj := congrFun h (z j)
      change coord F (a (z.symm (z j))) x = coord F (a (z.symm (z j))) y at hj
      rw [Equiv.symm_apply_apply] at hj
      rw [map_sub, hj, sub_self]
    have hall : ∀ g : Module.Dual ℝ F, g (x-y) = 0 := by
      intro g
      have hg : g ∈ Submodule.span ℝ (Set.range (coord F ∘ a)) := by
        rw [hs]; trivial
      induction hg using Submodule.span_induction with
      | mem g hg => obtain ⟨j,rfl⟩ := hg; exact hz j
      | zero => simp
      | add g h _ _ hg hh => simp [hg,hh]
      | smul r g _ hg => simp [hg]
    apply sub_eq_zero.mp
    apply Subtype.ext
    funext i
    exact hall (coord F i)
  have hd : Module.finrank ℝ F =
      Module.finrank ℝ (Fin (Module.finrank ℝ F) → ℝ) := by rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin]
  exact ⟨p, ha.comp z.symm.injective, f.linearEquivOfInjective hf hd, fun _ _ => rfl⟩

end SignCube
#print axioms SignCube.coord_apply
#print axioms SignCube.coord_span
#print axioms SignCube.pivot_exists


open scoped BigOperators
open Finset
noncomputable section
namespace SignCube

-- import Basic in modular version
variable {ι : Type*} [Fintype ι]

def dot (a : ι → ℝ) (x : ι → Bool) : ℝ := ∑ i, a i * sg (x i)

abbrev Good (a : ι → ℝ) := {x : ι → Bool // dot a x ^ 2 = 1}

abbrev Rest (i j : ι) := {u : ι // u ≠ i ∧ u ≠ j}
noncomputable instance restFintype (i j : ι) : Fintype (Rest i j) :=
  Fintype.ofFinite _
def restrict (i j : ι) (x : ι → Bool) : Rest i j → Bool := fun u => x u.val

theorem dot_split (a : ι → ℝ) (x : ι → Bool) (i j : ι) (hij : i ≠ j) :
    dot a x = (∑ u : Rest i j, a u.val * sg (x u.val)) +
      a i * sg (x i) + a j * sg (x j) := by
  classical
  let f : ι → ℝ := fun u => a u * sg (x u)
  have h₁ : i ∈ (univ : Finset ι) := mem_univ i
  have h₂ : j ∈ (univ : Finset ι).erase i := by simp [hij.symm]
  have h₃ := sum_erase_add (univ : Finset ι) f h₁
  have h₄ := sum_erase_add ((univ : Finset ι).erase i) f h₂
  have hsub : (∑ u : Rest i j, f u.val) = ∑ u ∈ ((univ : Finset ι).erase i).erase j, f u := by
    apply sum_bij (fun u _ => u.val)
    · intro u hu
      simp [u.property.1,u.property.2]
    · intro u hu v hv huv
      exact Subtype.ext huv
    · intro u hu
      have h : u ≠ i ∧ u ≠ j := by simpa [and_comm] using hu
      exact ⟨⟨u,h⟩,mem_univ _,rfl⟩
    · simp
  unfold dot
  change ∑ u, f u = (∑ u : Rest i j, f u.val) + f i + f j
  rw [hsub, ← h₃, ← h₄]
  ring

omit [Fintype ι] in
theorem fibre_pair_injective (i j : ι) (r : Rest i j → Bool) :
    Function.Injective (fun x : {x : ι → Bool // restrict i j x = r} =>
      (x.val i, x.val j)) := by
  classical
  intro x y h
  apply Subtype.ext
  funext u
  by_cases hi : u = i
  · subst u; exact congrArg Prod.fst h
  by_cases hj : u = j
  · subst u; exact congrArg Prod.snd h
  exact congrFun (x.property.trans y.property.symm) ⟨u,hi,hj⟩

theorem good_fibre_le_three (a : ι → ℝ) (i j : ι) (hij : i ≠ j)
    (hi : a i ≠ 0) (hj : a j ≠ 0) (r : Rest i j → Bool) :
    Nat.card {x : Good a // restrict i j x.val = r} ≤ 3 := by
  classical
  let T := {x : Good a // restrict i j x.val = r}
  letI : Fintype T := Fintype.ofFinite T
  let f : T → Bool × Bool := fun x => (x.val.val i, x.val.val j)
  have hf : Function.Injective f := by
    intro x y h
    apply Subtype.ext
    apply Subtype.ext
    have he : (⟨x.val.val,x.property⟩ : {x : ι → Bool // restrict i j x = r}) = ⟨y.val.val,y.property⟩ :=
      fibre_pair_injective i j r h
    exact congrArg (fun u : {x : ι → Bool // restrict i j x = r} => u.val) he
  have hns : ¬ Function.Surjective f := by
    intro hs
    apply four_not_all (∑ u : Rest i j, a u.val * sg (r u)) (a i) (a j) hi hj
    intro b c
    obtain ⟨x,hx⟩ := hs (b,c)
    have h1 : x.val.val i = b := congrArg Prod.fst hx
    have h2 : x.val.val j = c := congrArg Prod.snd hx
    have h3 := x.val.property
    rw [dot_split a x.val.val i j hij, h1, h2] at h3
    have hr : ∀ u : Rest i j, x.val.val u.val = r u :=
      congrFun x.property
    simp_rw [hr] at h3
    exact h3
  have hlt := Fintype.card_lt_of_injective_not_surjective f hf hns
  simpa [Nat.card_eq_fintype_card] using (show Fintype.card T ≤ 3 by
    simp at hlt; omega)

theorem full_fibre_four (i j : ι) (hij : i ≠ j) (r : Rest i j → Bool) :
    Nat.card {x : ι → Bool // restrict i j x = r} = 4 := by
  classical
  let T := {x : ι → Bool // restrict i j x = r}
  letI : Fintype T := Fintype.ofFinite T
  let f : T → Bool × Bool := fun x => (x.val i, x.val j)
  have hsur : Function.Surjective f := by
    rintro ⟨b,c⟩
    let x : ι → Bool := fun u => if hu : u = i then b else
      if hv : u = j then c else r ⟨u,hu,hv⟩
    have hx : restrict i j x = r := by
      funext u
      simp [restrict,x,u.property.1,u.property.2]
    exact ⟨⟨x,hx⟩, by simp [f,x,hij.symm]⟩
  let e := Equiv.ofBijective f ⟨fibre_pair_injective i j r,hsur⟩
  rw [Nat.card_eq_fintype_card, Fintype.card_congr e]
  decide

theorem all_fibre_count {X Y : Type*} [Finite X] [Fintype Y] (f : X → Y) :
    Nat.card X = ∑ y : Y, Nat.card {x : X // f x = y} := by
  classical
  letI : Fintype X := Fintype.ofFinite X
  letI : ∀ y : Y, Fintype {x : X // f x = y} :=
    fun _ => Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card, ← Fintype.card_congr (Equiv.sigmaFiberEquiv f),
    Fintype.card_sigma]
  simp_rw [Nat.card_eq_fintype_card]

theorem two_nonzero_gap (a : ι → ℝ) (i j : ι) (hij : i ≠ j)
    (hi : a i ≠ 0) (hj : a j ≠ 0) :
    4 * Nat.card (Good a) ≤ 3 * 2 ^ Fintype.card ι := by
  classical
  let f : Good a → (Rest i j → Bool) := fun x => restrict i j x.val
  have h1 : Nat.card (Good a) ≤ 3 * Fintype.card (Rest i j → Bool) := by
    rw [all_fibre_count f]
    calc
      _ ≤ ∑ _ : Rest i j → Bool, 3 := sum_le_sum (fun r _ =>
        good_fibre_le_three a i j hij hi hj r)
      _ = _ := by simp [mul_comm]
  have h2 : 2 ^ Fintype.card ι = 4 * Fintype.card (Rest i j → Bool) := by
    have h := all_fibre_count (restrict i j)
    simp_rw [full_fibre_four i j hij] at h
    simpa [Nat.card_eq_fintype_card, Fintype.card_pi, mul_comm] using h
  rw [h2]
  omega

theorem dot_single (a : ι → ℝ) (i : ι) (h : ∀ j, j ≠ i → a j = 0)
    (x : ι → Bool) : dot a x = a i * sg (x i) := by
  classical
  unfold dot
  apply sum_eq_single i
  · intro j _ hji
    simp [h j hji]
  · simp

def SignedRow (a : ι → ℝ) : Prop :=
  ∃ i : ι, ∃ b : Bool, a i = sg b ∧ ∀ j, j ≠ i → a j = 0

theorem row_gap (a : ι → ℝ) (h : ¬ SignedRow a) :
    4 * Nat.card (Good a) ≤ 3 * 2 ^ Fintype.card ι := by
  classical
  by_cases hzero : ∃ i, a i ≠ 0
  · obtain ⟨i,hi⟩ := hzero
    by_cases hmore : ∃ j, j ≠ i ∧ a j ≠ 0
    · obtain ⟨j,hji,hj⟩ := hmore
      exact two_nonzero_gap a i j hji.symm hi hj
    · push Not at hmore
      have hno : IsEmpty (Good a) := ⟨fun x => by
        have hx := x.property
        rw [dot_single a i hmore, mul_pow, sg_sq, mul_one] at hx
        have hp : a i = 1 ∨ a i = -1 := by
          have hm : (a i - 1) * (a i + 1) = 0 := by nlinarith
          rcases mul_eq_zero.mp hm with hm|hm <;> [left; right] <;> linarith
        rcases hp with hp|hp
        · exact h ⟨i,true,by simpa [sg] using hp,hmore⟩
        · exact h ⟨i,false,by simpa [sg] using hp,hmore⟩⟩
      rw [Nat.card_eq_zero.mpr (Or.inl hno)]
      omega
  · push Not at hzero
    have hno : IsEmpty (Good a) := ⟨fun x => by
      have hx := x.property
      simp [dot,hzero] at hx⟩
    rw [Nat.card_eq_zero.mpr (Or.inl hno)]
    omega

variable {ι : Type*} [Fintype ι]

abbrev CubePoints (F : Submodule ℝ (ι → ℝ)) :=
  {x : ι → Bool // signs x ∈ F}

def SignedPartition (F : Submodule ℝ (ι → ℝ)) : Prop :=
  ∃ q : ι → Fin (Module.finrank ℝ F), Function.Surjective q ∧
    ∃ b : ι → Bool, ∀ z : ι → ℝ,
      z ∈ F ↔ ∃ y : Fin (Module.finrank ℝ F) → ℝ,
        ∀ i, z i = sg (b i) * y (q i)

def pivotSigns {F : Submodule ℝ (ι → ℝ)}
    (p : Fin (Module.finrank ℝ F) → ι) (x : CubePoints F) :
    Fin (Module.finrank ℝ F) → Bool := fun i => x.val (p i)

omit [Fintype ι] in
theorem pivotSigns_injective {F : Submodule ℝ (ι → ℝ)}
    (p : Fin (Module.finrank ℝ F) → ι)
    (e : F ≃ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ))
    (he : ∀ x i, e x i = x.val (p i)) :
    Function.Injective (pivotSigns p) := by
  intro x y h
  apply Subtype.ext
  apply signs_injective
  have hh : e ⟨signs x.val,x.property⟩ = e ⟨signs y.val,y.property⟩ := by
    funext i
    rw [he,he]
    exact congrArg sg (congrFun h i)
  exact congrArg Subtype.val (e.injective hh)

theorem cube_count_upper (F : Submodule ℝ (ι → ℝ)) :
    Nat.card (CubePoints F) ≤ 2 ^ Module.finrank ℝ F := by
  classical
  obtain ⟨p,hp,e,he⟩ := pivot_exists F
  letI : Fintype (CubePoints F) := Fintype.ofFinite _
  simpa [Nat.card_eq_fintype_card,Fintype.card_pi] using
    Fintype.card_le_of_injective (pivotSigns p) (pivotSigns_injective p e he)

theorem signedPartition_count (F : Submodule ℝ (ι → ℝ)) (h : SignedPartition F) :
    Nat.card (CubePoints F) = 2 ^ Module.finrank ℝ F := by
  classical
  obtain ⟨q,hq,b,hb⟩ := h
  let f : (Fin (Module.finrank ℝ F) → Bool) → CubePoints F := fun y =>
    ⟨fun i => if b i then y (q i) else !(y (q i)), (hb _).2 ⟨signs y, fun i => by
      change sg (if b i then y (q i) else !(y (q i))) = sg (b i) * sg (y (q i))
      cases b i <;> cases y (q i) <;> norm_num [sg]⟩⟩
  have hf : Function.Injective f := by
    intro x y hxy
    funext j
    obtain ⟨i,hi⟩ := hq j
    have hh := congrFun (congrArg Subtype.val hxy) i
    change (if b i then x (q i) else !(x (q i))) =
      (if b i then y (q i) else !(y (q i))) at hh
    rw [hi] at hh
    cases hbval : b i <;> simp [hbval] at hh <;> exact hh
  letI : Fintype (CubePoints F) := Fintype.ofFinite _
  apply le_antisymm (cube_count_upper F)
  simpa [Nat.card_eq_fintype_card,Fintype.card_pi] using Fintype.card_le_of_injective f hf

-- Linear coordinate coefficients in the pivot representation.
def rowCoeffs {F : Submodule ℝ (ι → ℝ)}
    (e : F ≃ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ)) (i : ι) :
    Fin (Module.finrank ℝ F) → ℝ :=
  fun j => (e.symm (Pi.single j (1:ℝ))).val i

omit [Fintype ι] in
theorem pivot_expand {F : Submodule ℝ (ι → ℝ)}
    (e : F ≃ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ)) (y : Fin (Module.finrank ℝ F) → ℝ) (i : ι) :
    (e.symm y).val i = ∑ j, rowCoeffs e i j * y j := by
  let L : (Fin (Module.finrank ℝ F) → ℝ) →ₗ[ℝ] ℝ :=
    (coord F i).comp e.symm.toLinearMap
  have hy : (∑ j, y j • (Pi.single j (1:ℝ) : Fin (Module.finrank ℝ F) → ℝ)) = y := by
    ext j
    simp [Pi.single_apply]
  change L y = _
  conv_lhs => rw [← hy, map_sum]
  apply sum_congr rfl
  intro j hj
  rw [map_smul]
  change y j * rowCoeffs e i j = rowCoeffs e i j * y j
  ring

omit [Fintype ι] in
theorem row_signed_implies_partition {F : Submodule ℝ (ι → ℝ)}
    (p : Fin (Module.finrank ℝ F) → ι)
    (e : F ≃ₗ[ℝ] (Fin (Module.finrank ℝ F) → ℝ))
    (he : ∀ x i, e x i = x.val (p i))
    (h : ∀ i, SignedRow (rowCoeffs e i)) : SignedPartition F := by
  classical
  choose q b hcoef hzero using h
  have hr (y : Fin (Module.finrank ℝ F) → ℝ) (i : ι) :
      (e.symm y).val i = sg (b i) * y (q i) := by
    rw [pivot_expand]
    rw [sum_eq_single (q i)]
    · rw [hcoef]
    · intro j hj hji
      simp [hzero i j hji]
    · simp
  refine ⟨q,?_,b,?_⟩
  · intro j
    refine ⟨p j,?_⟩
    by_contra hne
    have hh := hr (Pi.single j (1:ℝ)) (p j)
    rw [← he, e.apply_symm_apply] at hh
    simp [hne] at hh
  · intro z
    constructor
    · intro hz
      refine ⟨e ⟨z,hz⟩,fun i => ?_⟩
      simpa using hr (e ⟨z,hz⟩) i
    · rintro ⟨y,hy⟩
      have hz : z = (e.symm y).val := funext fun i => (hy i).trans (hr y i).symm
      rw [hz]
      exact (e.symm y).property

theorem subspace_gap (F : Submodule ℝ (ι → ℝ)) (h : ¬ SignedPartition F) :
    4 * Nat.card (CubePoints F) ≤ 3 * 2 ^ Module.finrank ℝ F := by
  classical
  obtain ⟨p,hp,e,he⟩ := pivot_exists F
  have hbad : ∃ i, ¬ SignedRow (rowCoeffs e i) := by
    by_contra! hall
    exact h (row_signed_implies_partition p e he hall)
  obtain ⟨i,hi⟩ := hbad
  let f : CubePoints F → Good (rowCoeffs e i) := fun x =>
    ⟨pivotSigns p x, by
      have hx : e ⟨signs x.val,x.property⟩ = signs (pivotSigns p x) := by
        funext j
        rw [he]
        rfl
      have hy := pivot_expand e (signs (pivotSigns p x)) i
      rw [← hx, e.symm_apply_apply] at hy
      have hd : dot (rowCoeffs e i) (pivotSigns p x) = sg (x.val i) := by
        unfold dot
        simp only [he] at hy
        exact hy.symm
      rw [hd,sg_sq]⟩
  have hf : Function.Injective f := by
    intro x y hh
    exact pivotSigns_injective p e he (congrArg Subtype.val hh)
  letI : Fintype (CubePoints F) := Fintype.ofFinite _
  letI : Fintype (Good (rowCoeffs e i)) := Fintype.ofFinite _
  have hb := Fintype.card_le_of_injective f hf
  have hg := row_gap (rowCoeffs e i) hi
  rw [Nat.card_eq_fintype_card] at hg ⊢
  rw [Fintype.card_fin] at hg
  simpa using (show 4 * Fintype.card (CubePoints F) ≤ 3 * 2 ^ Module.finrank ℝ F by omega)

theorem cube_count_eq_iff_partition (F : Submodule ℝ (ι → ℝ)) :
    Nat.card (CubePoints F) = 2 ^ Module.finrank ℝ F ↔ SignedPartition F := by
  constructor
  · intro h
    by_contra hn
    have hg := subspace_gap F hn
    rw [h] at hg
    have hp : 0 < 2 ^ Module.finrank ℝ F := by positivity
    omega
  · exact signedPartition_count F

theorem extremal_spans (F : Submodule ℝ (ι → ℝ))
    (h : Nat.card (CubePoints F) = 2 ^ Module.finrank ℝ F) :
    Submodule.span ℝ (Set.range (fun x : CubePoints F => signs x.val)) = F := by
  classical
  obtain ⟨p,_,e,he⟩ := pivot_exists F
  letI : Fintype (CubePoints F) := Fintype.ofFinite _
  have hcard : Fintype.card (CubePoints F) =
      Fintype.card (Fin (Module.finrank ℝ F) → Bool) := by
    simpa [Nat.card_eq_fintype_card,Fintype.card_pi] using h
  have hs : Function.Surjective (pivotSigns p) := by
    by_contra hn
    have hh := Fintype.card_lt_of_injective_not_surjective (pivotSigns p)
      (pivotSigns_injective p e he) hn
    omega
  let L : (Fin (Module.finrank ℝ F) → ℝ) →ₗ[ℝ] (ι → ℝ) :=
    F.subtype.comp e.symm.toLinearMap
  have hr : Set.range (fun x : CubePoints F => signs x.val) = L '' Set.range (@signs (Fin (Module.finrank ℝ F))) := by
    ext z
    constructor
    · rintro ⟨x,rfl⟩
      refine ⟨signs (pivotSigns p x),⟨_,rfl⟩,?_⟩
      have hx : e ⟨signs x.val,x.property⟩ = signs (pivotSigns p x) := by
        funext i
        rw [he]
        rfl
      rw [← hx]
      change (e.symm (e ⟨signs x.val,x.property⟩)).val = _
      simp
    · rintro ⟨_,⟨y,rfl⟩,rfl⟩
      obtain ⟨x,hx⟩ := hs y
      refine ⟨x,?_⟩
      have hy : e ⟨signs x.val,x.property⟩ = signs y := by
        funext i
        rw [he]
        exact congrArg sg (congrFun hx i)
      rw [← hy]
      change signs x.val = (e.symm (e ⟨signs x.val,x.property⟩)).val
      simp
  rw [hr, ← Submodule.map_span, sign_span_top]
  ext z
  constructor
  · rintro ⟨y,hy,rfl⟩
    exact (e.symm y).property
  · intro hz
    refine ⟨e ⟨z,hz⟩,trivial,?_⟩
    change (e.symm (e ⟨z,hz⟩)).val = z
    simp

def geometricCubePoints (F : Submodule ℝ (ι → ℝ)) :=
  {z : ι → ℝ // z ∈ F ∧ ∀ i, z i = 1 ∨ z i = -1}

def cubePointEquiv (F : Submodule ℝ (ι → ℝ)) :
    CubePoints F ≃ geometricCubePoints F := by
  classical
  refine Equiv.ofBijective (fun x => ⟨signs x.val,x.property,fun i => by
    change sg (x.val i) = 1 ∨ sg (x.val i) = -1
    cases x.val i <;> simp [sg]⟩) ⟨?_,?_⟩
  · intro x y h
    exact Subtype.ext (signs_injective (congrArg Subtype.val h))
  · intro z
    let x : ι → Bool := fun i => if z.val i = 1 then true else false
    have h : signs x = z.val := by
      funext i
      rcases z.property.2 i with hi|hi
      · simp [signs,sg,x,hi]
      · simp [signs,sg,x,hi]
        norm_num
    exact ⟨⟨x,h ▸ z.property.1⟩, Subtype.ext h⟩

theorem literal_cube_flat_classification (F : Submodule ℝ (ι → ℝ)) :
    Nat.card (geometricCubePoints F) ≤ 2 ^ Module.finrank ℝ F ∧
      (Nat.card (geometricCubePoints F) = 2 ^ Module.finrank ℝ F ↔ SignedPartition F) ∧
      (¬ SignedPartition F → 4 * Nat.card (geometricCubePoints F) ≤ 3 * 2 ^ Module.finrank ℝ F) ∧
      (Nat.card (geometricCubePoints F) = 2 ^ Module.finrank ℝ F →
       Submodule.span ℝ (Set.range (fun z : geometricCubePoints F => z.val)) = F) := by
  rw [← Nat.card_congr (cubePointEquiv F)]
  refine ⟨cube_count_upper F,cube_count_eq_iff_partition F,subspace_gap F,?_⟩
  intro h
  have hs := extremal_spans F h
  have hr : Set.range (fun z : geometricCubePoints F => z.val) =
      Set.range (fun x : CubePoints F => signs x.val) := by
    ext z
    constructor
    · rintro ⟨x,rfl⟩
      obtain ⟨y,hy⟩ := (cubePointEquiv F).surjective x
      exact ⟨y,congrArg Subtype.val hy⟩
    · rintro ⟨x,rfl⟩
      exact ⟨cubePointEquiv F x,rfl⟩
  rw [hr]
  exact hs

end SignCube
#print axioms SignCube.dot_split
#print axioms SignCube.fibre_pair_injective
#print axioms SignCube.good_fibre_le_three

#print axioms SignCube.full_fibre_four
#print axioms SignCube.all_fibre_count
#print axioms SignCube.two_nonzero_gap
#print axioms SignCube.dot_single
#print axioms SignCube.row_gap

#print axioms SignCube.pivotSigns_injective
#print axioms SignCube.cube_count_upper
#print axioms SignCube.signedPartition_count
#print axioms SignCube.pivot_expand
#print axioms SignCube.row_signed_implies_partition
#print axioms SignCube.subspace_gap
#print axioms SignCube.cube_count_eq_iff_partition

#print axioms SignCube.extremal_spans
#print axioms SignCube.cubePointEquiv
#print axioms SignCube.literal_cube_flat_classification
