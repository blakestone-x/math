import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open scoped BigOperators
namespace ConsensusReset

variable {ι Ω : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

def support (A : ι → ι → Bool) (i : ι) : Finset ι :=
  Finset.univ.filter fun j => i = j ∨ A i j = true

def row (A : ι → ι → Bool) (i j : ι) : ℚ :=
  if j ∈ support A i then 1 / ((support A i).card : ℚ) else 0

theorem support_pos (A : ι → ι → Bool) (i : ι) : 0 < (support A i).card := by
  apply Finset.card_pos.mpr
  exact ⟨i, by simp [support]⟩

theorem row_sum (A : ι → ι → Bool) (i : ι) : ∑ j, row A i j = 1 := by
  classical
  have h : ((support A i).card : ℚ) ≠ 0 := by exact_mod_cast (support_pos A i).ne'
  simp only [row, ← Finset.sum_filter]
  simp [h]

theorem row_nonnegative (A : ι → ι → Bool) (i j : ι) : 0 ≤ row A i j := by
  unfold row
  split_ifs <;> positivity

def step (A : ι → ι → Bool) (x : ι → ℚ) (i : ι) : ℚ :=
  ∑ j, row A i j * x j

def full : ι → ι → Bool := fun _ _ => true

def average (x : ι → ℚ) : ℚ := (∑ j, x j) / Fintype.card ι

theorem full_step (x : ι → ℚ) (i : ι) : step full x i = average x := by
  simp only [step, row, support, full, Bool.true_eq, or_true, Finset.filter_true,
    Finset.mem_univ, if_true, Finset.card_univ, average]
  rw [← Finset.mul_sum]
  ring

theorem constant_step (A : ι → ι → Bool) (c : ℚ) :
  step A (fun _ => c) = fun _ => c := by
  funext i
  simp only [step, ← Finset.sum_mul, row_sum, one_mul]

def evolve : List (ι → ι → Bool) → (ι → ℚ) → (ι → ℚ)
  | [], x => x
  | A::rest, x => evolve rest (step A x)

theorem evolve_constant (hist : List (ι → ι → Bool)) (c : ℚ) :
    evolve hist (fun _ => c) = fun _ => c := by
  induction hist with
  | nil => rfl
  | cons A hist ih => rw [evolve, constant_step, ih]

theorem evolve_append (a b : List (ι → ι → Bool)) (x : ι → ℚ) :
    evolve (a ++ b) x = evolve b (evolve a x) := by
  induction a generalizing x with
  | nil => rfl
  | cons A a ih => simpa only [List.cons_append,evolve] using ih (step A x)

theorem first_full_absorbs (a b : List (ι → ι → Bool)) (x : ι → ℚ) :
    evolve (a ++ full :: b) x = fun _ => average (evolve a x) := by
  rw [evolve_append, evolve]
  have hf : step full (evolve a x) = fun _ => average (evolve a x) := by
    funext i
    exact full_step _ _
  rw [hf, evolve_constant]

variable [Fintype Ω]

def wordWeight (w : Ω → ℝ) {k : ℕ} (u : Fin k → Ω) : ℝ := ∏ j, w (u j)

theorem wordWeight_total (w : Ω → ℝ) (k : ℕ) :
  ∑ u : Fin k → Ω, wordWeight w u = (∑ a, w a)^k := by
  classical
  unfold wordWeight
  rw [← Fintype.prod_sum]
  simp

theorem wordWeight_nonnegative (w : Ω → ℝ) (hw : ∀ a, 0 ≤ w a) {k : ℕ} (u : Fin k → Ω) :
    0 ≤ wordWeight w u := by
  unfold wordWeight
  exact Finset.prod_nonneg fun i _ => hw _

theorem truncation_mass (w : Ω → ℝ) (h : ℝ) (hw : ∑ a, w a = 1-h) (K : ℕ) :
  (∑ k ∈ Finset.range (K+1), h * ∑ u : Fin k → Ω, wordWeight w u) = 1 - (1-h)^(K+1) := by
  simp only [wordWeight_total, hw]
  induction K with
  | zero => simp
  | succ K ih =>
    rw [show K+1+1 = (K+1)+1 by omega, Finset.sum_range_succ, ih, pow_succ]
    ring

section DirectedER

def Edge (ι : Type*) [DecidableEq ι] := {ij : ι × ι // ij.1 ≠ ij.2}
instance : Fintype (Edge ι) := inferInstanceAs (Fintype {ij : ι × ι // ij.1 ≠ ij.2})
instance : DecidableEq (Edge ι) := inferInstanceAs (DecidableEq {ij : ι × ι // ij.1 ≠ ij.2})
abbrev Graph (ι : Type*) [DecidableEq ι] := Edge ι → Bool

def decode (g : Graph ι) (i j : ι) : Bool :=
  if h : i ≠ j then g ⟨(i,j),h⟩ else true

def fullGraph : Graph ι := fun _ => true

theorem decode_full : decode (fullGraph : Graph ι) = full := by
  funext i j
  simp [decode,fullGraph,full]

def graphWeight (p : ℝ) (g : Graph ι) : ℝ :=
  ∏ e, if g e then p else 1-p

theorem graphWeight_total (p : ℝ) : ∑ g : Graph ι, graphWeight p g = 1 := by
  classical
  have hh := (Fintype.prod_sum (fun (_ : Edge ι) (b : Bool) => if b then p else 1-p)).symm
  calc
    _ = ∏ e : Edge ι, ∑ b : Bool, (if b then p else 1-p) := hh
    _ = 1 := by simp [Fintype.sum_bool]

def hit (p : ℝ) : ℝ := p ^ Fintype.card (Edge ι)

theorem graphWeight_full (p : ℝ) :
  graphWeight p (fullGraph : Graph ι) = hit (ι:=ι) p := by
  simp [graphWeight, fullGraph, hit]

noncomputable def badWeight (p : ℝ) (g : Graph ι) : ℝ :=
  if g = fullGraph then 0 else graphWeight p g

theorem badWeight_total (p : ℝ) :
  ∑ g : Graph ι, badWeight p g = 1 - hit (ι:=ι) p := by
  classical
  have h : ∀ g : Graph ι, badWeight p g =
    graphWeight p g - (if g = fullGraph then hit (ι:=ι) p else 0) := by
    intro g
    by_cases hg : g = fullGraph
    · subst g
      simp [badWeight, graphWeight_full]
    · simp [badWeight,hg]
  simp only [h, Finset.sum_sub_distrib, graphWeight_total]
  simp

theorem badWeight_nonnegative (p : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1) :
  ∀ g : Graph ι, 0 ≤ badWeight p g := by
  classical
  intro g
  unfold badWeight
  split_ifs
  · exact le_rfl
  · unfold graphWeight
    apply Finset.prod_nonneg
    intro e _
    split_ifs <;> linarith

def atom (x : ι → ℚ) {k : ℕ} (u : Fin k → Graph ι) : ℚ :=
  average (evolve (List.ofFn fun j => decode (u j)) x)

theorem atom_reset (x : ι → ℚ) {k : ℕ} (u : Fin k → Graph ι)
    (after : List (ι → ι → Bool)) :
  evolve (List.ofFn (fun j => decode (u j)) ++ decode fullGraph :: after) x =
    fun _ => atom x u := by
  rw [decode_full]
  exact first_full_absorbs _ _ _

noncomputable def truncatedEvent (x : ι → ℚ) (p : ℝ) (K : ℕ) (E : ℚ → Prop) : ℝ := by
  classical
  exact ∑ k ∈ Finset.range (K+1), hit (ι:=ι) p *
    ∑ u : Fin k → Graph ι, if E (atom x u) then wordWeight (badWeight p) u else 0

theorem truncatedEvent_all (x : ι → ℚ) (p : ℝ) (K : ℕ) :
  truncatedEvent x p K (fun _ => True) = 1 - (1-hit (ι:=ι) p)^(K+1) := by
  classical
  simp only [truncatedEvent, if_true]
  exact truncation_mass _ _ (badWeight_total p) K

theorem truncatedEvent_nonnegative (x : ι → ℚ) (p : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1)
    (K : ℕ) (E : ℚ → Prop) : 0 ≤ truncatedEvent x p K E := by
  classical
  unfold truncatedEvent
  apply Finset.sum_nonneg
  intro k _
  apply mul_nonneg
  · exact pow_nonneg hp _
  · apply Finset.sum_nonneg
    intro u _
    split_ifs
    · exact wordWeight_nonnegative _ (badWeight_nonnegative p hp hq) _
    · exact le_rfl

theorem truncatedEvent_le_all (x : ι → ℚ) (p : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1)
    (K : ℕ) (E : ℚ → Prop) :
    truncatedEvent x p K E ≤ 1 - (1-hit (ι:=ι) p)^(K+1) := by
  rw [← truncatedEvent_all x p K]
  classical
  unfold truncatedEvent
  apply Finset.sum_le_sum
  intro k _
  apply mul_le_mul_of_nonneg_left _ (pow_nonneg hp _)
  apply Finset.sum_le_sum
  intro u _
  simp only [if_true]
  split_ifs
  · exact le_rfl
  · exact wordWeight_nonnegative _ (badWeight_nonnegative p hp hq) _

theorem truncatedEvent_split (x : ι → ℚ) (p : ℝ) (K : ℕ) (E : ℚ → Prop) :
  truncatedEvent x p K E + truncatedEvent x p K (fun a => ¬ E a) =
    1 - (1-hit (ι:=ι) p)^(K+1) := by
  classical
  rw [← truncatedEvent_all x p K]
  unfold truncatedEvent
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro k _
  rw [← mul_add, ← Finset.sum_add_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro u _
  by_cases he : E (atom x u) <;> simp [he]

theorem truncatedEvent_error (x : ι → ℚ) (p : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1)
  (K L : ℕ) (hKL : K ≤ L) (E : ℚ → Prop) :
  0 ≤ truncatedEvent x p L E - truncatedEvent x p K E ∧
  truncatedEvent x p L E - truncatedEvent x p K E ≤ (1-hit (ι:=ι) p)^(K+1) := by
  classical
  have mono (F : ℚ → Prop) : truncatedEvent x p K F ≤ truncatedEvent x p L F := by
    unfold truncatedEvent
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · exact Finset.range_mono (by omega)
    · intro k _ _
      apply mul_nonneg (pow_nonneg hp _)
      apply Finset.sum_nonneg
      intro u _
      split_ifs
      · exact wordWeight_nonnegative _ (badWeight_nonnegative p hp hq) _
      · exact le_rfl
  constructor
  · exact sub_nonneg.mpr (mono E)
  · have ha := truncatedEvent_split x p K E
    have hb := truncatedEvent_split x p L E
    have hc := mono (fun a => ¬E a)
    have hh : hit (ι:=ι) p ≤ 1 := pow_le_one₀ hp hq
    have hd : 0 ≤ (1-hit (ι:=ι) p)^(L+1) := pow_nonneg (sub_nonneg.mpr hh) _
    linarith

end DirectedER

section MomentAlgebra

variable [Fintype Ω]

def rowGram (W : Ω → ι → ι → ℝ) (w : Ω → ℝ) (i k : ι) : ℝ :=
  ∑ ω, w ω * ∑ j, W ω i j * W ω k j

theorem norm_expansion (W : ι → ι → ℝ) (z : ι → ℝ) :
  ∑ j, (∑ i, W i j * z i)^2 =
    ∑ i, ∑ k, z i * z k * (∑ j, W i j * W k j) := by
  classical
  calc
    _ = ∑ j, ∑ i, ∑ k, z i * z k * (W i j * W k j) := by
      apply Finset.sum_congr rfl
      intro j _
      simp only [pow_two, Finset.sum_mul, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      apply Finset.sum_congr rfl
      intro k _
      ring
    _ = ∑ i, ∑ j, ∑ k, z i * z k * (W i j * W k j) := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.sum_comm]
      simp only [Finset.mul_sum]

theorem expected_norm_expansion (W : Ω → ι → ι → ℝ) (w : Ω → ℝ) (z : ι → ℝ) :
  ∑ ω, w ω * (∑ j, (∑ i, W ω i j * z i)^2) =
    ∑ i, ∑ k, z i * z k * rowGram W w i k := by
  classical
  simp only [norm_expansion, Finset.mul_sum, rowGram]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro ω _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem expected_norm_two_moments (W : Ω → ι → ι → ℝ) (w : Ω → ℝ)
    (z : ι → ℝ) (a b : ℝ)
    (hg : ∀ i k, rowGram W w i k = if i=k then a else b) :
    ∑ ω, w ω * (∑ j, (∑ i, W ω i j * z i)^2) =
      (a-b) * ∑ i, z i ^ 2 + b * (∑ i, z i)^2 := by
  classical
  rw [expected_norm_expansion]
  have hid (i k : ι) : z i * z k * rowGram W w i k =
      (if i=k then (a-b)*z i^2 else 0) + b*z i*z k := by
    rw [hg]
    by_cases h : i=k
    · subst k
      simp
      ring
    · simp [h]
      ring
  simp only [hid, Finset.sum_add_distrib]
  simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
  simp only [pow_two, Finset.mul_sum, Finset.sum_mul]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro k _
  ring

theorem zero_sum_contraction (W : Ω → ι → ι → ℝ) (w : Ω → ℝ)
    (z : ι → ℝ) (a b : ℝ) (hz : ∑ i, z i = 0)
    (hg : ∀ i k, rowGram W w i k = if i=k then a else b) :
    ∑ ω, w ω * (∑ j, (∑ i, W ω i j * z i)^2) =
      (a-b) * ∑ i, z i^2 := by
  rw [expected_norm_two_moments W w z a b hg, hz]
  ring

end MomentAlgebra

#print axioms ConsensusReset.support_pos
#print axioms ConsensusReset.row_sum
#print axioms ConsensusReset.row_nonnegative
#print axioms ConsensusReset.full_step
#print axioms ConsensusReset.constant_step
#print axioms ConsensusReset.evolve_constant
#print axioms ConsensusReset.evolve_append
#print axioms ConsensusReset.first_full_absorbs
#print axioms ConsensusReset.wordWeight_total
#print axioms ConsensusReset.wordWeight_nonnegative
#print axioms ConsensusReset.truncation_mass
#print axioms ConsensusReset.decode_full
#print axioms ConsensusReset.graphWeight_total
#print axioms ConsensusReset.graphWeight_full
#print axioms ConsensusReset.badWeight_total
#print axioms ConsensusReset.badWeight_nonnegative
#print axioms ConsensusReset.atom_reset
#print axioms ConsensusReset.truncatedEvent_all
#print axioms ConsensusReset.truncatedEvent_nonnegative
#print axioms ConsensusReset.truncatedEvent_le_all
#print axioms ConsensusReset.truncatedEvent_split
#print axioms ConsensusReset.truncatedEvent_error
#print axioms ConsensusReset.norm_expansion
#print axioms ConsensusReset.expected_norm_expansion
#print axioms ConsensusReset.expected_norm_two_moments
#print axioms ConsensusReset.zero_sum_contraction
end ConsensusReset
