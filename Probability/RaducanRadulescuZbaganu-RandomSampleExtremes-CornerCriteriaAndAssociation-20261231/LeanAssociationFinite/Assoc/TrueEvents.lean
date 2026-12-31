import Assoc.Events
import Mathlib.Analysis.SpecialFunctions.Exp
namespace Assoc
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {J : Type*} [Fintype J]

def trueLeader (z : Fin n→J→ℝ) (x : Fin n→Bool) : Prop := ∃ i, x i=true ∧ ∀ k,x k=true → ∀ j,z k j≤z i j

def trueAnti (z : Fin n→J→ℝ) (x : Fin n→Bool) : Prop := ∃ i, x i=true ∧ ∀ k,x k=true → ∀ j,z i j≤z k j

def absent (S : Finset (Fin n)) (x : Fin n→Bool) : Prop := ∀ i ∈ S, x i=false

noncomputable def upSites (z : Fin n→J→ℝ) (u : J→ℝ) (j : J) : Finset (Fin n) := by
  classical
  exact Finset.univ.filter (fun i => u j≤z i j)

noncomputable def lowSites (z : Fin n→J→ℝ) (l : J→ℝ) (j : J) : Finset (Fin n) := by
  classical
  exact Finset.univ.filter (fun i => z i j≤l j)

theorem leader_truncated_subset (z : Fin n→J→ℝ) (u : J→ℝ) (x : Fin n→Bool) : leaderIn z u x → trueLeader z x := by rintro ⟨i,hi,hx,hd⟩; exact ⟨i,hx,hd⟩

theorem anti_truncated_subset (z : Fin n→J→ℝ) (l : J→ℝ) (x : Fin n→Bool) : antiIn z l x → trueAnti z x := by rintro ⟨i,hi,hx,hd⟩; exact ⟨i,hx,hd⟩

theorem upper_discrepancy (z : Fin n→J→ℝ) (u : J→ℝ) (x : Fin n→Bool) : trueLeader z x →
    leaderIn z u x ∨ ∃ j, absent (upSites z u j) x := by
  rintro ⟨i,hi,hd⟩
  classical
  by_cases hA : upCandidate z u i
  · exact Or.inl ⟨i,hA,hi,hd⟩
  · change ¬∀ j,u j≤z i j at hA
    push Not at hA
    obtain ⟨j,hj⟩ := hA
    refine Or.inr ⟨j,fun k hk => ?_⟩
    have hk' : u j≤z k j := (Finset.mem_filter.mp hk).2
    by_cases hx : x k=true
    · exact False.elim ((not_le_of_gt hj) (le_trans hk' (hd k hx j)))
    · cases h : x k <;> simp_all

theorem lower_discrepancy (z : Fin n→J→ℝ) (l : J→ℝ) (x : Fin n→Bool) : trueAnti z x →
    antiIn z l x ∨ ∃ j, absent (lowSites z l j) x := by
  rintro ⟨i,hi,hd⟩
  classical
  by_cases hB : lowCandidate z l i
  · exact Or.inl ⟨i,hB,hi,hd⟩
  · change ¬∀ j,z i j≤l j at hB
    push Not at hB
    obtain ⟨j,hj⟩ := hB
    refine Or.inr ⟨j,fun k hk => ?_⟩
    have hk' : z k j≤l j := (Finset.mem_filter.mp hk).2
    by_cases hx : x k=true
    · exact False.elim ((not_le_of_gt hj) (le_trans (hd k hx j) hk'))
    · cases h : x k <;> simp_all

theorem indicator_nonneg (P : Prop) : 0 ≤ indicator P := by
  classical
  by_cases h : P <;> simp [indicator,h]

theorem indicator_le_one (P : Prop) : indicator P ≤ 1 := by
  classical
  by_cases h : P <;> simp [indicator,h]

theorem indicator_absent (S : Finset (Fin n)) (x : Fin n→Bool) : indicator (absent S x) = ∏ i, indicator (i∈S → x i=false) := by
  classical
  by_cases h : absent S x
  · simp only [indicator,if_pos h]
    have he : ∀ i, i∈S → x i=false := h
    symm
    apply Finset.prod_eq_one
    intro i _; exact if_pos (he i)
  · unfold absent at h; push Not at h
    obtain ⟨i,hi,hx⟩ := h
    rw [indicator,if_neg (fun H => hx (H i hi))]
    exact (Finset.prod_eq_zero (Finset.mem_univ i) (by simp [indicator,hi,hx])).symm

theorem absent_probability (p : Fin n→ℝ) (S : Finset (Fin n)) : expect p (fun x => indicator (absent S x)) = ∏ i∈S, (1-p i) := by
  classical
  simp only [expect,weight,indicator_absent,←Finset.prod_mul_distrib]
  rw [←Fintype.prod_sum (fun (i : Fin n) (b : Bool) => coinWeight (p i) b * indicator (i∈S → b=false))]
  have hfactor (i : Fin n) : ∑ b : Bool, coinWeight (p i) b * indicator (i∈S → b=false) = if i∈S then 1-p i else 1 := by
    rw [show (Finset.univ : Finset Bool) = {false,true} by decide]
    by_cases hi : i∈S <;> simp [coinWeight,indicator,hi] 
  simp_rw [hfactor]
  rw [←Finset.prod_filter]
  simp

theorem expect_add (p : Fin n→ℝ) (f g : (Fin n→Bool)→ℝ) : expect p (fun x => f x+g x)=expect p f+expect p g := by simp [expect,mul_add,Finset.sum_add_distrib]

theorem expect_sum (p : Fin n→ℝ) (f : J→(Fin n→Bool)→ℝ) : expect p (fun x => ∑ j, f j x)=∑ j, expect p (f j) := by
  simp only [expect,Finset.mul_sum]; rw [Finset.sum_comm]

theorem expect_event_nonneg (p : Fin n→ℝ) (hp : probParams p) (P : (Fin n→Bool)→Prop) : 0≤expect p (fun x => indicator (P x)) := by
  exact Finset.sum_nonneg (fun x _ => mul_nonneg (weight_nonneg p hp x) (indicator_nonneg _))

theorem expect_event_le_one (p : Fin n→ℝ) (hp : probParams p) (P : (Fin n→Bool)→Prop) : expect p (fun x => indicator (P x))≤1 := by
  rw [←weights_total p]
  exact expect_mono p hp _ _ (fun x => indicator_le_one _)

theorem discrepancy_bound {P Q : (Fin n→Bool)→Prop} {R : J→(Fin n→Bool)→Prop} (p : Fin n→ℝ) (hp : probParams p)
    (h : ∀ x, P x → Q x ∨ ∃ j,R j x) :
    expect p (fun x => indicator (P x))≤expect p (fun x => indicator (Q x)) + ∑ j, expect p (fun x => indicator (R j x)) := by
  classical
  rw [←expect_sum,←expect_add]
  apply expect_mono p hp
  intro x
  by_cases hx : P x
  · rw [show indicator (P x)=1 by simp [indicator,hx]]
    rcases h x hx with hq|⟨j,hj⟩
    · rw [show indicator (Q x)=1 by simp [indicator,hq]]
      have := Finset.sum_nonneg (fun k (_ : k∈Finset.univ) => indicator_nonneg (R k x))
      linarith
    · have hsum : indicator (R j x)≤∑ k, indicator (R k x) := Finset.single_le_sum (fun k _ => indicator_nonneg (R k x)) (Finset.mem_univ j)
      rw [show indicator (R j x)=1 by simp [indicator,hj]] at hsum
      linarith [indicator_nonneg (Q x)]
  · rw [show indicator (P x)=0 by simp [indicator,hx]]
    exact add_nonneg (indicator_nonneg _) (Finset.sum_nonneg (fun _ _ => indicator_nonneg _))

theorem finite_association [Nonempty J] (z : Fin n→J→ℝ) (l u : J→ℝ) (h : ∀ j,l j<u j) (p : Fin n→ℝ) (hp : probParams p) :
    expect p (fun x => indicator (trueLeader z x))*expect p (fun x => indicator (trueAnti z x)) -
      (∑ j, ∏ i∈upSites z u j, (1-p i)) - (∑ j, ∏ i∈lowSites z l j, (1-p i)) ≤
        expect p (fun x => indicator (trueLeader z x ∧ trueAnti z x)) := by
  have ha := discrepancy_bound (R:=fun j x => absent (upSites z u j) x) p hp (upper_discrepancy z u)
  have hb := discrepancy_bound (R:=fun j x => absent (lowSites z l j) x) p hp (lower_discrepancy z l)
  simp_rw [absent_probability] at ha hb
  have ha' := expect_mono p hp _ _ (fun x => indicator_mono (leader_truncated_subset z u x))
  have hb' := expect_mono p hp _ _ (fun x => indicator_mono (anti_truncated_subset z l x))
  have hh := truncated_association z l u h p hp
  have Hjoint : expect p (fun x => indicator (leaderIn z u x ∧ antiIn z l x)) ≤ expect p (fun x => indicator (trueLeader z x ∧ trueAnti z x)) :=
    expect_mono p hp _ _ (fun x => indicator_mono (fun h => ⟨leader_truncated_subset z u x h.1,anti_truncated_subset z l x h.2⟩))
  -- Product difference is bounded by the sum of individual probability differences.
  let a := expect p (fun x => indicator (trueLeader z x))
  let b := expect p (fun x => indicator (trueAnti z x))
  let a' := expect p (fun x => indicator (leaderIn z u x))
  let b' := expect p (fun x => indicator (antiIn z l x))
  have h1 : a*b-a'*b' ≤ (a-a')+(b-b') := by
    have ha0 : 0≤a-a' := sub_nonneg.mpr ha'
    have hb0 : 0≤b-b' := sub_nonneg.mpr hb'
    have hb1 : b≤1 := expect_event_le_one p hp _
    have ha1 : a'≤1 := expect_event_le_one p hp _
    nlinarith [mul_nonneg ha0 (sub_nonneg.mpr hb1),mul_nonneg hb0 (sub_nonneg.mpr ha1)]
  change a ≤ a' + _ at ha
  change b ≤ b' + _ at hb
  change a*b- _ - _ ≤ _
  change a' * b' ≤ _ at hh
  exact le_trans (by change a*b - _ - _ ≤ a'*b'; linarith [ha,hb,h1]) (le_trans hh Hjoint)

end Assoc

#print axioms Assoc.trueLeader
#print axioms Assoc.trueAnti
#print axioms Assoc.absent
#print axioms Assoc.upSites
#print axioms Assoc.lowSites
#print axioms Assoc.leader_truncated_subset
#print axioms Assoc.anti_truncated_subset
#print axioms Assoc.upper_discrepancy
#print axioms Assoc.lower_discrepancy
#print axioms Assoc.indicator_nonneg
#print axioms Assoc.indicator_le_one
#print axioms Assoc.indicator_absent
#print axioms Assoc.absent_probability
#print axioms Assoc.expect_add
#print axioms Assoc.expect_sum
#print axioms Assoc.expect_event_nonneg
#print axioms Assoc.expect_event_le_one
#print axioms Assoc.discrepancy_bound
#print axioms Assoc.finite_association
