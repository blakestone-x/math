import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Tactic
open Matrix
open scoped BigOperators Matrix
namespace RIGMoments
set_option linter.unusedSectionVars false
set_option linter.unnecessarySimpa false
variable {V L : Type*} [Fintype V] [Fintype L] [DecidableEq L]

def select (R : Matrix V L ℚ) (b : L → V) : Matrix L L ℚ := fun i j => R (b i) j
def gram (R : Matrix V L ℚ) : Matrix V V ℚ := R * Rᵀ
def triple (R : Matrix V L ℚ) (i j k : V) : ℚ := ∑ l, R i l * R j l * R k l
def gramSlice (Q : Matrix V V ℚ) (b : L → V) : Matrix L L ℚ := fun i j => Q (b i) (b j)
def tripleSlice (T : V → V → V → ℚ) (b : L → V) (i : V) : Matrix L L ℚ :=
  fun j k => T i (b j) (b k)
noncomputable def decoder (Q : Matrix V V ℚ) (T : V → V → V → ℚ) (b : L → V) (i : V) :
    Matrix L L ℚ := tripleSlice T b i * (gramSlice Q b)⁻¹

theorem gramSlice_eq (R : Matrix V L ℚ) (b : L → V) :
    gramSlice (gram R) b = select R b * (select R b)ᵀ := by
  ext i j
  simp [gramSlice, gram, select, Matrix.mul_apply]

theorem tripleSlice_eq (R : Matrix V L ℚ) (b : L → V) (i : V) :
    tripleSlice (triple R) b i = select R b * diagonal (R i) * (select R b)ᵀ := by
  ext j k
  simp only [tripleSlice, triple, Matrix.mul_apply, Matrix.transpose_apply]
  apply Finset.sum_congr rfl
  intro l _
  rw [← Matrix.mul_apply, Matrix.mul_diagonal]
  simp [select, mul_comm]

theorem decoder_conjugation (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (i : V) :
    decoder (gram R) (triple R) b i = select R b * diagonal (R i) * (select R b)⁻¹ := by
  rw [decoder, gramSlice_eq, tripleSlice_eq, Matrix.mul_inv_rev]
  have ht : IsUnit (select R b)ᵀ.det := Matrix.isUnit_det_transpose _ h
  rw [← Matrix.mul_assoc, Matrix.mul_nonsing_inv_cancel_right (select R b)ᵀ _ ht]

theorem decoder_mul_selected (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (i : V) :
    decoder (gram R) (triple R) b i * select R b = select R b * diagonal (R i) := by
  rw [decoder_conjugation _ _ h, Matrix.mul_assoc _ (select R b)⁻¹ (select R b), Matrix.nonsing_inv_mul _ h, Matrix.mul_one]

theorem decoder_for_column (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (i : V) (l : L) (j : L) :
    (decoder (gram R) (triple R) b i *ᵥ fun k => select R b k l) j =
    R i l * select R b j l := by
  have hh := congrArg (fun A : Matrix L L ℚ => A j l) (decoder_mul_selected R b h i)
  change (decoder (gram R) (triple R) b i * select R b) j l = (select R b * diagonal (R i)) j l at hh
  rw [Matrix.mul_diagonal] at hh
  simpa [Matrix.mul_apply, Matrix.mulVec, dotProduct, mul_comm] using hh

theorem selected_column_nonzero (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (l : L) :
    (fun j => select R b j l) ≠ (0 : L → ℚ) := by
  intro hz
  have hh := congrArg (fun A : Matrix L L ℚ => A l l) (Matrix.nonsing_inv_mul _ h)
  simp only [Matrix.mul_apply, Matrix.one_apply_eq] at hh
  have hh' : ∀ j, select R b j l = 0 := fun j => congrFun hz j
  simp [hh'] at hh

theorem columns_distinct (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) :
    Function.Injective (fun l : L => fun i : V => R i l) := by
  intro l k hk
  by_contra hne
  have hh := congrArg (fun A : Matrix L L ℚ => A l l) (Matrix.nonsing_inv_mul _ h)
  have hj := congrArg (fun A : Matrix L L ℚ => A l k) (Matrix.nonsing_inv_mul _ h)
  simp only [Matrix.mul_apply, Matrix.one_apply_eq] at hh
  simp only [Matrix.mul_apply, Matrix.one_apply, if_neg hne] at hj
  have hr : ∀ j, select R b j l = select R b j k := fun j => congrFun hk (b j)
  simpa [hr, hj] using hh
theorem joint_eigenvalue_iff_column (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (u : V → ℚ) :
    (∃ v : L → ℚ, v ≠ 0 ∧ ∀ i, decoder (gram R) (triple R) b i *ᵥ v = u i • v) ↔
    ∃ l : L, ∀ i, R i l = u i := by
  constructor
  · rintro ⟨v, hv, he⟩
    let A := select R b
    let w := A⁻¹ *ᵥ v
    have hw : w ≠ 0 := by
      intro hz
      have heq : A *ᵥ w = v := by
        dsimp [w]
        rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ h, Matrix.one_mulVec]
      rw [hz, Matrix.mulVec_zero] at heq
      exact hv heq.symm
    obtain ⟨l, hl⟩ : ∃ l, w l ≠ 0 := by
      by_contra! hn
      apply hw
      funext j
      exact hn j
    refine ⟨l, fun i => ?_⟩
    have hi := he i
    have heq := congrArg (fun x : L → ℚ => A⁻¹ *ᵥ x) hi
    change A⁻¹ *ᵥ (decoder (gram R) (triple R) b i *ᵥ v) = A⁻¹ *ᵥ (u i • v) at heq
    rw [decoder_conjugation _ _ h, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
      Matrix.mulVec_mulVec, Matrix.mulVec_smul] at heq
    have ha : A⁻¹ * select R b = 1 := Matrix.nonsing_inv_mul _ h
    rw [ha, Matrix.one_mulVec] at heq
    change diagonal (R i) *ᵥ w = u i • w at heq
    have hj := congrFun heq l
    change (diagonal (R i) *ᵥ w) l = u i * w l at hj
    rw [Matrix.mulVec_diagonal] at hj
    exact mul_right_cancel₀ hl hj
  · rintro ⟨l, hl⟩
    refine ⟨fun j => select R b j l, selected_column_nonzero R b h l, ?_⟩
    intro i
    funext j
    rw [decoder_for_column R b h, hl]
    rfl

theorem selected_second_invertible (R S : Matrix V L ℚ) (b : L → V)
    (hR : IsUnit (select R b).det) (hQ : gram R = gram S) :
    IsUnit (select S b).det := by
  have hg := congrArg (fun Q => gramSlice Q b) hQ
  change gramSlice (gram R) b = gramSlice (gram S) b at hg
  rw [gramSlice_eq, gramSlice_eq] at hg
  have hd := congrArg Matrix.det hg
  simp only [Matrix.det_mul, Matrix.det_transpose] at hd
  rw [isUnit_iff_ne_zero] at *
  intro hz
  rw [hz, mul_zero] at hd
  exact (mul_ne_zero hR hR) hd

theorem same_moments_imply_column_permutation (R S : Matrix V L ℚ) (b : L → V)
    (hR : IsUnit (select R b).det) (hQ : gram R = gram S)
    (hT : triple R = triple S) :
    ∃ e : L ≃ L, ∀ i l, R i (e l) = S i l := by
  classical
  have hS := selected_second_invertible R S b hR hQ
  have hex (l : L) : ∃ k : L, ∀ i, R i k = S i l := by
    apply (joint_eigenvalue_iff_column R b hR _).mp
    rw [hQ, hT]
    apply (joint_eigenvalue_iff_column S b hS _).mpr
    exact ⟨l, fun _ => rfl⟩
  let f (l : L) := Classical.choose (hex l)
  have hf (l : L) (i : V) : R i (f l) = S i l := Classical.choose_spec (hex l) i
  have hinj : Function.Injective f := by
    intro l k hk
    apply columns_distinct S b hS
    funext i
    change S i l = S i k
    rw [← hf l i, ← hf k i, hk]
  refine ⟨Equiv.ofBijective f ⟨hinj, Finite.injective_iff_surjective.mp hinj⟩, ?_⟩
  exact fun i l => hf l i

def binary (R : Matrix V L ℚ) := ∀ i l, R i l = 0 ∨ R i l = 1

def unionMass (R : Matrix V L ℚ) [DecidableEq V] (A : Finset V) : ℚ :=
  ∑ l, if ∃ i ∈ A, R i l = 1 then 1 else 0

theorem pair_inclusion_exclusion [DecidableEq V] (R : Matrix V L ℚ) (h : binary R)
    (i j : V) :
    gram R i j = unionMass R {i} + unionMass R {j} - unionMass R {i,j} := by
  unfold gram unionMass
  rw [Matrix.mul_apply, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro l _
  rcases h i l with hi|hi <;> rcases h j l with hj|hj <;>
    simp [hi,hj,Matrix.transpose_apply]

theorem triple_inclusion_exclusion [DecidableEq V] (R : Matrix V L ℚ) (h : binary R)
    (i j k : V) :
    triple R i j k = unionMass R {i} + unionMass R {j} + unionMass R {k}
      - unionMass R {i,j} - unionMass R {i,k} - unionMass R {j,k} + unionMass R {i,j,k} := by
  unfold triple unionMass
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib,
    ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro l _
  rcases h i l with hi|hi <;> rcases h j l with hj|hj <;> rcases h k l with hk|hk <;>
    simp [hi,hj,hk]

theorem actual_binary_union_reconstruction [DecidableEq V] (R S : Matrix V L ℚ)
    (b : L → V) (hR : binary R) (hS : binary S) (hA : IsUnit (select R b).det)
    (hU : ∀ A : Finset V, A.card ≤ 3 → unionMass R A = unionMass S A) :
    ∃ e : L ≃ L, ∀ i l, R i (e l) = S i l := by
  have h1 (i : V) : unionMass R {i} = unionMass S {i} := hU _ (by simp)
  have h2 (i j : V) : unionMass R {i,j} = unionMass S {i,j} :=
    hU _ (by have := Finset.card_insert_le i ({j} : Finset V); simp at this; omega)
  have h3 (i j k : V) : unionMass R {i,j,k} = unionMass S {i,j,k} :=
    hU _ (by have h := Finset.card_insert_le i ({j,k} : Finset V)
             have h' := Finset.card_insert_le j ({k} : Finset V)
             simp at h'; omega)
  apply same_moments_imply_column_permutation R S b hA
  · ext i j
    rw [pair_inclusion_exclusion R hR, pair_inclusion_exclusion S hS, h1, h1, h2]
  · funext i j k
    rw [triple_inclusion_exclusion R hR, triple_inclusion_exclusion S hS,
      h1, h1, h1, h2, h2, h2, h3]

theorem unionMass_actual_card [DecidableEq V] (R : Matrix V L ℚ) (A : Finset V) :
    unionMass R A = ((Finset.univ.filter (fun l : L => ∃ i ∈ A, R i l = 1)).card : ℚ) := by
  unfold unionMass
  rw [Finset.card_filter, Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro l _
  split <;> simp_all

theorem decoder_idempotent (R : Matrix V L ℚ) (b : L → V)
    (hR : binary R) (hA : IsUnit (select R b).det) (i : V) :
    decoder (gram R) (triple R) b i * decoder (gram R) (triple R) b i =
      decoder (gram R) (triple R) b i := by
  have hd : diagonal (R i) * diagonal (R i) = diagonal (R i) := by
    rw [Matrix.diagonal_mul_diagonal]
    congr 1
    funext l
    rcases hR i l with h|h <;> simp [h]
  rw [decoder_conjugation _ _ hA]
  simp only [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left (select R b) _ hA]
  rw [← Matrix.mul_assoc (diagonal (R i)), hd]

theorem decoder_commute (R : Matrix V L ℚ) (b : L → V)
    (hA : IsUnit (select R b).det) (i j : V) :
    decoder (gram R) (triple R) b i * decoder (gram R) (triple R) b j =
      decoder (gram R) (triple R) b j * decoder (gram R) (triple R) b i := by
  have hd : diagonal (R i) * diagonal (R j) = diagonal (R j) * diagonal (R i) := by
    rw [Matrix.diagonal_mul_diagonal, Matrix.diagonal_mul_diagonal]
    congr 1
    funext l
    exact mul_comm _ _
  rw [decoder_conjugation _ _ hA, decoder_conjugation _ _ hA]
  simp only [Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left (select R b) _ hA]
  rw [← Matrix.mul_assoc (diagonal (R i)), ← Matrix.mul_assoc (diagonal (R j)), hd]

theorem joint_eigenspace_exact_line (R : Matrix V L ℚ) (b : L → V)
    (h : IsUnit (select R b).det) (l : L) (v : L → ℚ) :
    (∀ i, decoder (gram R) (triple R) b i *ᵥ v = R i l • v) ↔
      ∃ a : ℚ, v = a • (fun j => select R b j l) := by
  constructor
  · intro he
    let A := select R b
    let w := A⁻¹ *ᵥ v
    have haw : A *ᵥ w = v := by
      dsimp [w]
      rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv _ h, Matrix.one_mulVec]
    have hz (k : L) (hk : k ≠ l) : w k = 0 := by
      by_contra hw
      have hr : ∀ i, R i k = R i l := by
        intro i
        have heq := congrArg (fun x : L → ℚ => A⁻¹ *ᵥ x) (he i)
        change A⁻¹ *ᵥ (decoder (gram R) (triple R) b i *ᵥ v) =
          A⁻¹ *ᵥ (R i l • v) at heq
        rw [decoder_conjugation _ _ h, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec,
          Matrix.mulVec_mulVec, Matrix.mulVec_smul] at heq
        have ha : A⁻¹ * select R b = 1 := Matrix.nonsing_inv_mul _ h
        rw [ha, Matrix.one_mulVec] at heq
        change diagonal (R i) *ᵥ w = R i l • w at heq
        have hj := congrFun heq k
        change (diagonal (R i) *ᵥ w) k = R i l * w k at hj
        rw [Matrix.mulVec_diagonal] at hj
        exact mul_right_cancel₀ hw hj
      exact hk (columns_distinct R b h (funext hr))
    refine ⟨w l, ?_⟩
    rw [← haw]
    funext j
    change ∑ k, A j k * w k = w l * A j l
    rw [Finset.sum_eq_single l]
    · ring
    · intro k _ hk
      simp [hz k hk]
    · simp
  · rintro ⟨a, rfl⟩
    intro i
    rw [Matrix.mulVec_smul]
    funext j
    change a * (decoder (gram R) (triple R) b i *ᵥ fun k => select R b k l) j =
      R i l * (a * select R b j l)
    rw [decoder_for_column R b h]
    ring


theorem actual_card_union_reconstruction [DecidableEq V] (R S : Matrix V L ℚ)
    (b : L → V) (hR : binary R) (hS : binary S) (hA : IsUnit (select R b).det)
    (hU : ∀ A : Finset V, A.card ≤ 3 →
      (Finset.univ.filter (fun l : L => ∃ i ∈ A, R i l = 1)).card =
      (Finset.univ.filter (fun l : L => ∃ i ∈ A, S i l = 1)).card) :
    ∃ e : L ≃ L, ∀ i l, R i (e l) = S i l := by
  apply actual_binary_union_reconstruction R S b hR hS hA
  intro A h
  rw [unionMass_actual_card, unionMass_actual_card, hU A h]

end RIGMoments
#print axioms RIGMoments.gramSlice_eq
#print axioms RIGMoments.tripleSlice_eq
#print axioms RIGMoments.decoder_conjugation
#print axioms RIGMoments.decoder_mul_selected
#print axioms RIGMoments.decoder_for_column
#print axioms RIGMoments.selected_column_nonzero
#print axioms RIGMoments.columns_distinct
#print axioms RIGMoments.joint_eigenvalue_iff_column
#print axioms RIGMoments.selected_second_invertible
#print axioms RIGMoments.same_moments_imply_column_permutation
#print axioms RIGMoments.pair_inclusion_exclusion
#print axioms RIGMoments.triple_inclusion_exclusion
#print axioms RIGMoments.actual_binary_union_reconstruction
#print axioms RIGMoments.unionMass_actual_card
#print axioms RIGMoments.decoder_idempotent
#print axioms RIGMoments.decoder_commute
#print axioms RIGMoments.joint_eigenspace_exact_line
#print axioms RIGMoments.actual_card_union_reconstruction
