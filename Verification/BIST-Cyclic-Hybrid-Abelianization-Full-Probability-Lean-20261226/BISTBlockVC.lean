import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Data.Sym.Card
import Mathlib.Data.Finsupp.Multiset
import Mathlib.Data.Fintype.Powerset
open scoped BigOperators
set_option linter.unusedSectionVars false
namespace BISTBlockVC
variable {F σ I : Type*} [Field F] [Fintype σ] [Fintype I] [DecidableEq I]
variable {J : I → Type*}
variable (P : (i : I) → J i → MvPolynomial σ F) (x : Finset I → σ → F)
def Shatters : Prop := ∀ S : Finset I, ∀ i : I, i ∈ S ↔ ∃ j : J i, MvPolynomial.eval (x S) (P i j) ≠ 0
noncomputable def witness (h : Shatters P x) (S : Finset I) (i : I) : J i :=
  if hi : i ∈ S then Classical.choose ((h S i).mp hi)
  else Classical.choose ((h Finset.univ i).mp (Finset.mem_univ i))
noncomputable def product (h : Shatters P x) (S : Finset I) : MvPolynomial σ F :=
  ∏ i ∈ S, P i (witness P x h S i)
theorem witness_nonzero (h : Shatters P x) (S : Finset I) (i : I) (hi : i ∈ S) :
    MvPolynomial.eval (x S) (P i (witness P x h S i)) ≠ 0 := by
  simpa [witness, hi] using Classical.choose_spec ((h S i).mp hi)
theorem diagonal (h : Shatters P x) (S : Finset I) :
    MvPolynomial.eval (x S) (product P x h S) ≠ 0 := by
  rw [product, map_prod]
  exact Finset.prod_ne_zero_iff.mpr fun i hi => witness_nonzero P x h S i hi
theorem off_diagonal (h : Shatters P x) (S T : Finset I) (hst : ¬ S ⊆ T) :
    MvPolynomial.eval (x T) (product P x h S) = 0 := by
  classical
  rw [Finset.not_subset] at hst
  obtain ⟨i, hi, hn⟩ := hst
  rw [product, map_prod]
  apply Finset.prod_eq_zero hi
  by_contra hc
  exact hn ((h T i).mpr ⟨_, hc⟩)
theorem product_degree (h : Shatters P x) (D : ℕ)
    (hD : ∀ i j, (P i j).totalDegree ≤ D) (S : Finset I) :
    (product P x h S).totalDegree ≤ D * Fintype.card I := by
  unfold product
  calc
    _ ≤ ∑ i ∈ S, (P i (witness P x h S i)).totalDegree :=
      MvPolynomial.totalDegree_finset_prod _ _
    _ ≤ ∑ _i ∈ S, D := Finset.sum_le_sum fun i _ => hD i _
    _ = D * S.card := by simp [Nat.mul_comm]
    _ ≤ D * Fintype.card I := Nat.mul_le_mul_left _ (Finset.card_le_univ S)
theorem independent (h : Shatters P x) :
    LinearIndependent F (product P x h) := by
  classical
  rw [linearIndependent_iff']
  intro A c hs S hS
  by_contra hc
  let B := A.filter fun T => c T ≠ 0
  have hB : B.Nonempty := ⟨S, Finset.mem_filter.mpr ⟨hS, hc⟩⟩
  obtain ⟨T, hT, hmin⟩ := Finset.exists_min_image B Finset.card hB
  have hTA : T ∈ A := (Finset.mem_filter.mp hT).1
  have hTc : c T ≠ 0 := (Finset.mem_filter.mp hT).2
  have hev := congrArg (MvPolynomial.eval (x T)) hs
  simp only [map_sum, map_zero, MvPolynomial.smul_eval] at hev
  have hz : ∀ U ∈ A, U ≠ T → c U * MvPolynomial.eval (x T) (product P x h U) = 0 := by
    intro U hU hne
    by_cases hcu : c U = 0
    · simp [hcu]
    have huB : U ∈ B := Finset.mem_filter.mpr ⟨hU,hcu⟩
    have hnot : ¬ U ⊆ T := by
      intro hsub
      exact hne (Finset.eq_of_subset_of_card_le hsub (hmin U huB))
    simp [off_diagonal P x h U T hnot]
  rw [Finset.sum_eq_single T (fun U hU hne => hz U hU hne) (fun hn => False.elim (hn hTA))] at hev
  exact (mul_ne_zero hTc (diagonal P x h T)) hev

def Monomials (σ : Type*) (m : ℕ) := {s : σ →₀ ℕ // s.sum (fun _ e => e) ≤ m}
noncomputable def pad (m : ℕ) (s : Monomials σ m) : Sym (Option σ) m :=
  ⟨s.1.toMultiset.map some + Multiset.replicate (m - s.1.toMultiset.card) none, by
    rw [Multiset.card_add, Multiset.card_map, Multiset.card_replicate]
    exact Nat.add_sub_of_le (by simpa [Finsupp.card_toMultiset] using s.2)⟩
theorem pad_injective (m : ℕ) : Function.Injective (pad (σ := σ) m) := by
  classical
  intro s t h
  apply Subtype.ext
  ext i
  have hc := congrArg (fun v : Sym (Option σ) m => v.1.count (some i)) h
  simpa [pad, Multiset.count_add, Multiset.count_map_eq_count' _ _ (Option.some_injective σ), Multiset.count_replicate,
    Finsupp.count_toMultiset] using hc
theorem block_bound (h : Shatters P x) (D : ℕ)
    (hD : ∀ i j, (P i j).totalDegree ≤ D) :
    2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (D * Fintype.card I) := by
  classical
  let m := D * Fintype.card I
  let M := MvPolynomial.restrictTotalDegree σ F m
  let v : Finset I → M := fun S => ⟨product P x h S,
    (MvPolynomial.mem_restrictTotalDegree _ _ _).mpr (product_degree P x h D hD S)⟩
  have hlin : LinearIndependent F v := by
    rw [linearIndependent_iff']
    intro A c hs S hS
    have hs' := congrArg M.subtype hs
    simp only [map_sum,map_smul,map_zero,Submodule.subtype_apply] at hs'
    exact (linearIndependent_iff'.mp (independent P x h)) A c hs' S hS
  letI : Finite (Monomials σ m) := Finite.of_injective (pad (σ := σ) m) (pad_injective m)
  letI : Fintype (Monomials σ m) := Fintype.ofFinite _
  let b : Module.Basis (Monomials σ m) F M := MvPolynomial.basisRestrictSupport F _
  have hc := hlin.fintype_card_le_finrank
  rw [Module.finrank_eq_card_basis b, Fintype.card_finset] at hc
  have hp := Fintype.card_le_of_injective (pad (σ:=σ) m) (pad_injective m)
  rw [Sym.card_sym_eq_choose] at hp
  simp only [Fintype.card_option] at hp
  have hs : Fintype.card σ + 1 + m - 1 = Fintype.card σ + m := by omega
  rw [hs] at hp
  exact hc.trans hp
theorem block_bound_variables (h : Shatters P x) (D : ℕ)
    (hD : ∀ i j, (P i j).totalDegree ≤ D) :
    2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (Fintype.card σ) := by
  have hb := block_bound P x h D hD
  rw [Nat.choose_symm_add]
  exact hb
theorem shattering_bound (X : Set (σ → F)) (D : ℕ)
    (hD : ∀ i j, (P i j).totalDegree ≤ D)
    (hs : ∀ S : Finset I, ∃ z ∈ X, ∀ i : I, i ∈ S ↔ ∃ j : J i, MvPolynomial.eval z (P i j) ≠ 0) :
    2 ^ Fintype.card I ≤ (Fintype.card σ + D * Fintype.card I).choose (Fintype.card σ) := by
  classical
  choose z hz hzi using hs
  exact block_bound_variables P z hzi D hD
#print axioms shattering_bound
#print axioms witness_nonzero
#print axioms diagonal
#print axioms off_diagonal
#print axioms product_degree
#print axioms independent
#print axioms pad_injective
#print axioms block_bound
#print axioms block_bound_variables
end BISTBlockVC
