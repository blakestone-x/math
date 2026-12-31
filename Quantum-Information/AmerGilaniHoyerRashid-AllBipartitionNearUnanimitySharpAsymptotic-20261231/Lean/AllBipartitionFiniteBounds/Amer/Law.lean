import Amer.Rectangle

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {X Y R V K : Type*} [Fintype X] [Fintype Y] [Fintype R] [Fintype V] [Fintype K] [DecidableEq V]

structure Law (X : Type*) [Fintype X] where
  mass : X → ℝ
  nonneg : ∀ x, 0 ≤ mass x
  total : ∑ x,mass x = 1

noncomputable def pushMass (p : R → ℝ) (f : R → X) (x : X) : ℝ := by
  classical
  exact ∑ r, if f r = x then p r else 0

theorem push_expectation (p : R → ℝ) (f : R → X) (g : X → ℝ) :
    ∑ x,(pushMass p f x)*g x = ∑ r,p r*g (f r) := by
  classical
  simp only [pushMass,Finset.sum_mul,ite_mul,zero_mul]
  rw [Finset.sum_comm]
  simp

theorem push_total (p : R → ℝ) (f : R → X) :
    ∑ x,pushMass p f x = ∑ r,p r := by
  simpa using push_expectation p f (fun _ => 1)

theorem push_nonneg (p : R → ℝ) (f : R → X) (hp : ∀ r, 0 ≤ p r) (x : X) :
    0 ≤ pushMass p f x := by
  classical
  unfold pushMass
  apply Finset.sum_nonneg
  intro r _
  split <;> simp [hp]

noncomputable def cornerMass {S : Finset V} {d : ℕ} (p : Law R)
    (rect : R → Rectangle S d) (D : Finset V) : ℝ :=
  pushMass p.mass (fun r => (rect r).D) D +
  pushMass p.mass (fun r => (rect r).X) D +
  pushMass p.mass (fun r => (rect r).Y) D +
  pushMass p.mass (fun r => (rect r).Z) D

theorem source_domination {S : Finset V} {d : ℕ}
    (p : Law R) (rect : R → Rectangle S d) (hard : Law (Finset V))
    (q : ℝ) (hq : 0 ≤ q) (hdom : ∀ D, q * cornerMass p rect D ≤ hard.mass D)
    (a b : Finset V → Bool) :
    q ≤ ∑ D,hard.mass D * err d S a b D := by
  calc
    q = q * (∑ r,p.mass r) := by rw [p.total,mul_one]
    _ ≤ q * (∑ r,p.mass r * (err d S a b (rect r).D + err d S a b (rect r).X +
        err d S a b (rect r).Y + err d S a b (rect r).Z)) := by
      apply mul_le_mul_of_nonneg_left _ hq
      apply Finset.sum_le_sum
      intro r _
      simpa using mul_le_mul_of_nonneg_left (source_rectangle (rect r) a b) (p.nonneg r)
    _ = ∑ D,(q*cornerMass p rect D)*err d S a b D := by
      calc
        _ = q * ∑ D, cornerMass p rect D * err d S a b D := by
          congr 1
          simp only [cornerMass,add_mul,mul_add,Finset.sum_add_distrib,push_expectation]
        _ = _ := by
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro D _
          ring
    _ ≤ _ := Finset.sum_le_sum (fun D _ => mul_le_mul_of_nonneg_right (hdom D) (err_nonneg d S a b D))

theorem law_maximum (p : Law X) (g : X → ℝ) (q : ℝ)
    (h : q ≤ ∑ x,p.mass x*g x) : ∃ x,q ≤ g x := by
  classical
  by_contra hn
  push Not at hn
  have hp : ∃ x,0 < p.mass x := by
    by_contra h'
    push Not at h'
    have hh : (∑ x,p.mass x) ≤ 0 := by
      exact Finset.sum_nonpos (fun x _ => h' x)
    rw [p.total] at hh
    norm_num at hh
  obtain ⟨x,hx⟩ := hp
  have hlt : (∑ i,p.mass i*g i) < ∑ i,p.mass i*q := by
    apply Finset.sum_lt_sum
    · intro i _
      exact mul_le_mul_of_nonneg_left (hn i).le (p.nonneg i)
    · exact ⟨x,Finset.mem_univ _,mul_lt_mul_of_pos_left (hn x) hx⟩
  rw [← Finset.sum_mul,p.total,one_mul] at hlt
  linarith

theorem source_mixture_lower (hard : Law X) (seed : Law K) (e : K → X → ℝ)
    (q : ℝ) (h : ∀ k,q ≤ ∑ x,hard.mass x * e k x) :
    ∃ x, q ≤ ∑ k,seed.mass k * e k x := by
  apply law_maximum hard
  calc
    q = (∑ k,seed.mass k * q) := by rw [← Finset.sum_mul,seed.total,one_mul]
    _ ≤ ∑ k,seed.mass k * ∑ x,hard.mass x*e k x :=
      Finset.sum_le_sum (fun k _ => mul_le_mul_of_nonneg_left (h k) (seed.nonneg k))
    _ = _ := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro x _
      apply Finset.sum_congr rfl
      intro k _
      ring

end Amer
#print axioms Amer.push_expectation
#print axioms Amer.push_total
#print axioms Amer.push_nonneg
#print axioms Amer.source_domination
#print axioms Amer.law_maximum
#print axioms Amer.source_mixture_lower
