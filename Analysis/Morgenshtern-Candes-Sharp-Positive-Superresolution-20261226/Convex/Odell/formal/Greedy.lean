import Mathlib.Analysis.InnerProductSpace.Dual
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countable compact approximants to Hilbert functionals

Only changes of the running predictor are recorded. The squared error pays
for every change, and changes at late labels are invisible on earlier inputs.
-/

open Set Filter Topology
open scoped RealInnerProductSpace
noncomputable section
namespace Predictor

set_option maxHeartbeats 800000

abbrev Seq := ℕ → ℝ

structure Small (A : Set Seq) : Prop where
  compact : IsCompact A
  countable : A.Countable

theorem singletonSmall (f : Seq) : Small {f} :=
  ⟨isCompact_singleton, countable_singleton _⟩

theorem unionSmall {A B : Set Seq} (ha : Small A) (hb : Small B) : Small (A ∪ B) :=
  ⟨ha.compact.union hb.compact, ha.countable.union hb.countable⟩

theorem combine {A B : Set Seq} (ha : Small A) (hb : Small B)
    (f : Seq × Seq → Seq) (hf : Continuous f) : Small (f '' (A ×ˢ B)) :=
  ⟨(ha.compact.prod hb.compact).image hf, (ha.countable.prod hb.countable).image f⟩

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (y : ℕ → H)

def update (t : ℝ) (i : ℕ) : Seq :=
  fun k => if i ≤ k then ⟪t • y i, y k⟫ else 0

theorem updateCompact (t : ℝ) : Small (insert 0 (Set.range (update y t))) := by
  have h : Tendsto (update y t) atTop (𝓝 0) := by
    apply tendsto_pi_nhds.mpr
    intro k
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop k] with i hi
    simp [update, Nat.not_le_of_gt hi]
  exact ⟨h.isCompact_insert_range, (countable_range _).insert _⟩

def steps (δ : ℝ) : Set Seq :=
  insert 0 (Set.range (update y δ)) ∪ insert 0 (Set.range (update y (-δ)))

def codes (δ : ℝ) : ℕ → Set Seq
  | 0 => {0}
  | m+1 => (fun p : Seq × Seq => p.1 + p.2) '' (steps y δ ×ˢ codes δ m)

theorem codesSmall (δ : ℝ) (m : ℕ) : Small (codes y δ m) := by
  induction m with
  | zero => exact singletonSmall _
  | succ _ ih =>
    exact combine (unionSmall (updateCompact y δ) (updateCompact y (-δ))) ih _
      (continuous_fst.add continuous_snd)

theorem zeroCode (δ : ℝ) (m : ℕ) : (0 : Seq) ∈ codes y δ m := by
  induction m with
  | zero => exact Set.mem_singleton _
  | succ _ ih =>
    exact ⟨(0, 0), ⟨Or.inl (Set.mem_insert _ _), ih⟩, zero_add _⟩

theorem energy {δ : ℝ} (hd : 0 < δ) {x v : H} (hv : ‖v‖ ≤ 1)
    (h : δ < |⟪x, v⟫|) :
    ∃ t : ℝ, (t = δ ∨ t = -δ) ∧ ‖x - t • v‖^2 < ‖x‖^2 - δ^2 := by
  have hsq : (δ * ‖v‖)^2 ≤ δ^2 :=
    pow_le_pow_left₀ (by positivity) (mul_le_of_le_one_right hd.le hv) _
  rcases lt_abs.mp h with hp|hm
  · refine ⟨δ, Or.inl rfl, ?_⟩
    rw [norm_sub_sq_real, real_inner_smul_right, norm_smul,
        Real.norm_eq_abs, abs_of_pos hd]
    nlinarith [mul_lt_mul_of_pos_left hp hd]
  · refine ⟨-δ, Or.inr rfl, ?_⟩
    rw [norm_sub_sq_real, real_inner_smul_right, norm_smul,
        norm_neg, Real.norm_eq_abs, abs_of_pos hd]
    nlinarith [mul_lt_mul_of_pos_left hm hd]

theorem greedy (hy : ∀ i, ‖y i‖ ≤ 1) {δ : ℝ} (hd : 0 < δ)
    (m : ℕ) (x : H) (k : ℕ) (hx : ‖x‖^2 < m * δ^2) :
    ∃ f ∈ codes y δ m, (∀ j < k, f j = 0) ∧
       ∀ j ≥ k, |⟪x, y j⟫ - f j| ≤ δ := by
  classical
  induction m generalizing x k with
  | zero =>
    have : (0:ℝ) ≤ ‖x‖^2 := sq_nonneg _
    norm_num at hx
    linarith
  | succ m ih =>
    by_cases bad : ∃ i : ℕ, k ≤ i ∧ δ < |⟪x, y i⟫|
    · let i := Nat.find bad
      have hi : k ≤ i ∧ δ < |⟪x, y i⟫| := Nat.find_spec bad
      obtain ⟨t, ht, hdrop⟩ := energy hd (hy i) hi.2
      have small : ‖x - t • y i‖^2 < m * δ^2 := by
        push_cast at hx
        linarith
      obtain ⟨f, hf, hbefore, hafter⟩ := ih (x - t • y i) i small
      have hmark : update y t i ∈ steps y δ := by
        rcases ht with rfl|rfl
        · exact Or.inl (Set.mem_insert_of_mem _ (Set.mem_range_self i))
        · exact Or.inr (Set.mem_insert_of_mem _ (Set.mem_range_self i))
      refine ⟨update y t i + f, ⟨(update y t i,f), ⟨hmark,hf⟩,rfl⟩, ?_, ?_⟩
      · intro j hj
        have hji := hj.trans_le hi.1
        simp [update, not_le_of_gt hji, hbefore j hji]
      · intro j hj
        rcases lt_or_ge j i with hji|hij
        · have hgood : |⟪x, y j⟫| ≤ δ :=
            le_of_not_gt fun hbad => Nat.find_min bad hji ⟨hj,hbad⟩
          simpa [update, not_le_of_gt hji, hbefore j hji] using hgood
        · have good := hafter j hij
          rw [inner_sub_left, sub_sub] at good
          simpa [update, hij] using good
    · refine ⟨0, zeroCode y δ _, fun _ _ => rfl, ?_⟩
      intro j hj
      simpa using (show |⟪x, y j⟫| ≤ δ from le_of_not_gt fun hh => bad ⟨j,hj,hh⟩)

theorem model [CompleteSpace H] (hy : ∀ i, ‖y i‖ ≤ 1) {δ : ℝ} (hd : 0 < δ) :
    ∃ A : Set Seq, Small A ∧ ∀ b : H →L[ℝ] ℝ, ‖b‖ = 1 →
      ∃ f ∈ A, ∀ i, |b (y i) - f i| ≤ δ := by
  obtain ⟨m, hm⟩ := exists_nat_gt (1/δ^2)
  rw [div_lt_iff₀ (sq_pos_of_pos hd)] at hm
  refine ⟨codes y δ m, codesSmall y δ m, ?_⟩
  intro b hb
  obtain ⟨x, rfl⟩ := (InnerProductSpace.toDual ℝ H).surjective b
  have hx : ‖x‖ = 1 := ((InnerProductSpace.toDual ℝ H).norm_map x).symm.trans hb
  obtain ⟨f, hf, -, he⟩ := greedy y hy hd m x 0 (by rw [hx, one_pow]; exact hm)
  exact ⟨f,hf,fun i => he i (Nat.zero_le i)⟩

end Predictor

#print axioms Predictor.singletonSmall
#print axioms Predictor.unionSmall
#print axioms Predictor.combine
#print axioms Predictor.updateCompact
#print axioms Predictor.codesSmall
#print axioms Predictor.zeroCode
#print axioms Predictor.energy
#print axioms Predictor.greedy
#print axioms Predictor.model
