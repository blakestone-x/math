import Mathlib.Data.Rat.Lemmas
import Mathlib.Data.Fin.VecNotation
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Tactic

namespace CubicActivity
open scoped BigOperators
abbrev V := Fin 8

def E : V → ℕ := ![0,0,1,1,30,30,31,31]

def neighbors : V → Finset V :=
  ![{1,2,3},{0,2,3},{0,1,4},{0,1,5},{2,6,7},{3,6,7},{4,5,7},{4,5,6}]

def adj (i j : V) : Prop := j ∈ neighbors i
instance (i j : V) : Decidable (adj i j) := inferInstanceAs (Decidable (_ ∈ _))

theorem adj_symm : ∀ i j, adj i j → adj j i := by decide +kernel
theorem adj_irrefl : ∀ i, ¬ adj i i := by decide +kernel
theorem cubic : ∀ i, (neighbors i).card = 3 := by decide +kernel

def graph : SimpleGraph V where
  Adj := adj
  symm := fun {_ _} h => adj_symm _ _ h
  loopless := ⟨adj_irrefl⟩

theorem root_reachable (i : V) : graph.Reachable 0 i := by
  have h01 : graph.Adj 0 1 := by change adj 0 1; decide +kernel
  have h02 : graph.Adj 0 2 := by change adj 0 2; decide +kernel
  have h03 : graph.Adj 0 3 := by change adj 0 3; decide +kernel
  have h24 : graph.Adj 2 4 := by change adj 2 4; decide +kernel
  have h35 : graph.Adj 3 5 := by change adj 3 5; decide +kernel
  have h46 : graph.Adj 4 6 := by change adj 4 6; decide +kernel
  have h47 : graph.Adj 4 7 := by change adj 4 7; decide +kernel
  fin_cases i
  · exact SimpleGraph.Reachable.refl _
  · exact h01.reachable
  · exact h02.reachable
  · exact h03.reachable
  · exact h02.reachable.trans h24.reachable
  · exact h03.reachable.trans h35.reachable
  · exact (h02.reachable.trans h24.reachable).trans h46.reachable
  · exact (h02.reachable.trans h24.reachable).trans h47.reachable

theorem graph_connected : graph.Connected := by
  exact { preconnected := fun i j => (root_reachable i).symm.trans (root_reachable j) }

/-- Rational Gibbs weights, multiplied by q^31 to avoid negative exponents. -/
def weight (q : ℚ) (i : V) : ℚ := q^(31-E i)
def gibbs (q : ℚ) (i : V) : ℚ := weight q i / ∑ j, weight q j
def rate (q : ℚ) (i j : V) : ℚ :=
  if adj i j then weight q j / (3*(weight q i + weight q j)) else 0
def exitRate (q : ℚ) (i : V) : ℚ := ∑ j, rate q i j
/-- Row convention: P q i j means from i to j. -/
def P (q : ℚ) (i j : V) : ℚ :=
  if i=j then 1-exitRate q i else rate q i j

def update (q : ℚ) (p : V → ℚ) (j : V) : ℚ := ∑ i, p i * P q i j
def activity (q : ℚ) (p : V → ℚ) : ℚ := ∑ i, p i * exitRate q i

def q0 : ℚ := 10001/10000
def q1 : ℚ := 11/10
def q2 : ℚ := 10
def p0 : V → ℚ := gibbs q0
def p1 : V → ℚ := update q1 p0
def p2 : V → ℚ := update q2 p1

theorem cooling : 1 < q0 ∧ q0 < q1 ∧ q1 < q2 := by norm_num [q0,q1,q2]

theorem weight_positive (q : ℚ) (hq : 0 < q) (i : V) : 0 < weight q i := by
  unfold weight
  positivity

theorem energy_le : ∀ i, E i ≤ 31 := by decide +kernel

theorem weight_scaled (q : ℚ) (hq : 0 < q) (i : V) :
    weight q i = q^31 / q^(E i) := by
  rw [weight,pow_sub₀ q hq.ne' (energy_le i),div_eq_mul_inv]

theorem gibbs_positive (q : ℚ) (hq : 0 < q) (i : V) : 0 < gibbs q i := by
  unfold gibbs
  apply div_pos (weight_positive q hq i)
  exact Finset.sum_pos (fun j _ => weight_positive q hq j) Finset.univ_nonempty

theorem gibbs_sum (q : ℚ) (hq : 0 < q) : ∑ i, gibbs q i = 1 := by
  simp only [gibbs, ← Finset.sum_div]
  apply div_self
  exact ne_of_gt (Finset.sum_pos (fun j _ => weight_positive q hq j) Finset.univ_nonempty)

theorem gibbs_inverse_power (q : ℚ) (hq : 0 < q) (i : V) :
    gibbs q i = (q^(E i))⁻¹ / ∑ j, (q^(E j))⁻¹ := by
  unfold gibbs
  simp_rw [weight_scaled q hq,div_eq_mul_inv]
  rw [← Finset.mul_sum]
  have hp : q^31 ≠ 0 := pow_ne_zero _ hq.ne'
  rw [mul_inv_rev,← mul_assoc, mul_comm (q^31) _, mul_assoc]
  -- cancel common positive scale
  field_simp [hp]

theorem rate_nonneg (q : ℚ) (hq : 0 < q) (i j : V) : 0 ≤ rate q i j := by
  unfold rate
  split
  · have := weight_positive q hq i
    have := weight_positive q hq j
    positivity
  · simp

theorem diagonal_rate (q : ℚ) (i : V) : rate q i i = 0 := by simp [rate,adj_irrefl]

theorem exit_le_one (q : ℚ) (hq : 0 < q) (i : V) : exitRate q i ≤ 1 := by
  have hb (j : V) : rate q i j ≤ if adj i j then 1/3 else 0 := by
    unfold rate
    split
    · have hi := weight_positive q hq i
      have hj := weight_positive q hq j
      apply (div_le_iff₀ (by positivity)).mpr
      linarith
    · exact le_rfl
  calc
    _ ≤ ∑ j : V, (if adj i j then (1/3:ℚ) else 0) := Finset.sum_le_sum (fun j _ => hb j)
    _ = 1 := by
      rw [← Finset.sum_filter]
      have he : Finset.univ.filter (adj i) = neighbors i := by ext j; simp [adj]
      simp [he,cubic]

theorem P_nonneg (q : ℚ) (hq : 0 < q) (i j : V) : 0 ≤ P q i j := by
  unfold P
  split
  · linarith [exit_le_one q hq i]
  · exact rate_nonneg q hq i j

theorem P_row (q : ℚ) (i : V) : ∑ j, P q i j = 1 := by
  have he (j : V) : P q i j = (if i=j then 1-exitRate q i else 0)+rate q i j := by
    by_cases h : i=j
    · subst j; simp [P,diagonal_rate]
    · simp [P,h]
  simp_rw [he]
  rw [Finset.sum_add_distrib]
  simp [exitRate]

theorem detailed_balance (q : ℚ) (hq : 0 < q) (i j : V) :
    gibbs q i * P q i j = gibbs q j * P q j i := by
  by_cases he : i=j
  · subst j; rfl
  · have hji := Ne.symm he
    by_cases ha : adj i j
    · have hb := adj_symm i j ha
      simp only [P,if_neg he,if_neg hji,rate,if_pos ha,if_pos hb,gibbs]
      have hs : 0 < ∑ k, weight q k :=
        Finset.sum_pos (fun k _ => weight_positive q hq k) Finset.univ_nonempty
      have hi := weight_positive q hq i
      have hj := weight_positive q hq j
      field_simp
      ring
    · have hb : ¬ adj j i := fun h => ha (adj_symm j i h)
      simp [P,he,hji,rate,ha,hb]

theorem actual_exit (q : ℚ) (i : V) :
    (∑ j, if i=j then 0 else P q i j) = exitRate q i := by
  have he (j : V) : (if i=j then 0 else P q i j) = rate q i j := by
    by_cases h : i=j
    · subst j; simp [diagonal_rate]
    · simp [P,h]
  simp_rw [he]; rfl

theorem actual_activity (q : ℚ) (p : V → ℚ) :
    activity q p = ∑ i, ∑ j, if i=j then 0 else p i * P q i j := by
  unfold activity
  simp_rw [← actual_exit q]
  apply Finset.sum_congr rfl
  intro i hi
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  by_cases h : i=j <;> simp [h]

theorem update_sum (q : ℚ) (p : V → ℚ) : ∑ j, update q p j = ∑ i, p i := by
  simp only [update]
  rw [Finset.sum_comm]
  simp [← Finset.mul_sum,P_row]

theorem update_nonneg (q : ℚ) (hq : 0 < q) (p : V → ℚ) (hp : ∀ i, 0 ≤ p i) (j : V) :
    0 ≤ update q p j := by
  apply Finset.sum_nonneg
  intro i hi
  exact mul_nonneg (hp i) (P_nonneg q hq i j)

theorem p0_law : (∀ i, 0 ≤ p0 i) ∧ ∑ i, p0 i = 1 := by
  have h : 0 < q0 := by norm_num [q0]
  exact ⟨fun i => (gibbs_positive q0 h i).le,gibbs_sum q0 h⟩

theorem p1_law : (∀ i, 0 ≤ p1 i) ∧ ∑ i, p1 i = 1 := by
  have h : 0 < q1 := by norm_num [q1]
  exact ⟨update_nonneg q1 h p0 p0_law.1,by rw [p1,update_sum,p0_law.2]⟩

theorem p2_law : (∀ i, 0 ≤ p2 i) ∧ ∑ i, p2 i = 1 := by
  have h : 0 < q2 := by norm_num [q2]
  exact ⟨update_nonneg q2 h p1 p1_law.1,by rw [p2,update_sum,p1_law.2]⟩

set_option maxHeartbeats 4000000 in
theorem second_activity_strict : 505/1000 < activity q2 p1 := by decide +kernel

set_option maxHeartbeats 4000000 in
theorem average_activity_strict : 502/1000 < (activity q1 p0 + activity q2 p1)/2 := by decide +kernel

theorem pointwise_violation : (1/2:ℚ) < activity q2 p1 := by
  linarith [second_activity_strict]

theorem averaged_violation : (1/2:ℚ) < (activity q1 p0 + activity q2 p1)/2 := by
  linarith [average_activity_strict]

/-- The actual source finite counterexample, including normalized initial Gibbs
law, positive strictly cooling bases and a connected cubic neighborhood. -/
theorem actual_cooling_counterexample :
    graph.Connected ∧ (∀ i, (neighbors i).card = 3) ∧
    1 < q0 ∧ q0 < q1 ∧ q1 < q2 ∧
    (∀ i, 0 ≤ p0 i) ∧ (∑ i, p0 i)=1 ∧
    (∀ i, 0 ≤ p1 i) ∧ (∑ i, p1 i)=1 ∧
    (∀ i, 0 ≤ p2 i) ∧ (∑ i, p2 i)=1 ∧
    (1/2:ℚ) < (∑ i, ∑ j, if i=j then 0 else p1 i * P q2 i j) ∧
    (1/2:ℚ) < ((∑ i, ∑ j, if i=j then 0 else p0 i * P q1 i j) +
      (∑ i, ∑ j, if i=j then 0 else p1 i * P q2 i j))/2 := by
  refine ⟨graph_connected,cubic,cooling.1,cooling.2.1,cooling.2.2,
    p0_law.1,p0_law.2,p1_law.1,p1_law.2,p2_law.1,p2_law.2,?_,?_⟩
  · rw [← actual_activity]; exact pointwise_violation
  · rw [← actual_activity, ← actual_activity]; exact averaged_violation

end CubicActivity
#print axioms CubicActivity.V
#print axioms CubicActivity.E
#print axioms CubicActivity.neighbors
#print axioms CubicActivity.adj
#print axioms CubicActivity.adj_symm
#print axioms CubicActivity.adj_irrefl
#print axioms CubicActivity.cubic
#print axioms CubicActivity.graph
#print axioms CubicActivity.root_reachable
#print axioms CubicActivity.graph_connected
#print axioms CubicActivity.weight
#print axioms CubicActivity.gibbs
#print axioms CubicActivity.rate
#print axioms CubicActivity.exitRate
#print axioms CubicActivity.P
#print axioms CubicActivity.update
#print axioms CubicActivity.activity
#print axioms CubicActivity.q0
#print axioms CubicActivity.q1
#print axioms CubicActivity.q2
#print axioms CubicActivity.p0
#print axioms CubicActivity.p1
#print axioms CubicActivity.p2
#print axioms CubicActivity.cooling
#print axioms CubicActivity.weight_positive
#print axioms CubicActivity.energy_le
#print axioms CubicActivity.weight_scaled
#print axioms CubicActivity.gibbs_positive
#print axioms CubicActivity.gibbs_sum
#print axioms CubicActivity.gibbs_inverse_power
#print axioms CubicActivity.rate_nonneg
#print axioms CubicActivity.diagonal_rate
#print axioms CubicActivity.exit_le_one
#print axioms CubicActivity.P_nonneg
#print axioms CubicActivity.P_row
#print axioms CubicActivity.detailed_balance
#print axioms CubicActivity.actual_exit
#print axioms CubicActivity.actual_activity
#print axioms CubicActivity.update_sum
#print axioms CubicActivity.update_nonneg
#print axioms CubicActivity.p0_law
#print axioms CubicActivity.p1_law
#print axioms CubicActivity.p2_law
#print axioms CubicActivity.second_activity_strict
#print axioms CubicActivity.average_activity_strict
#print axioms CubicActivity.pointwise_violation
#print axioms CubicActivity.averaged_violation
#print axioms CubicActivity.actual_cooling_counterexample
