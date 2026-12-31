import Lee.Trajectory
import Lee.Weights
import Mathlib.Algebra.Polynomial.Basic

namespace Lee
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
open scoped BigOperators
variable {R : Type*} [CommSemiring R]

def polySum (n : ℕ) (q : R) (xs : List State) : R :=
  (xs.map (fun x => q^weight n x)).sum

theorem polySum_append (n : ℕ) (q : R) (xs ys : List State) :
    polySum n q (xs++ys) = polySum n q xs + polySum n q ys := by
  simp [polySum,List.sum_append]

theorem polySum_formula (n len : ℕ) (q : R) (X : ℕ→State) (a : ℕ→ℕ)
    (h : ∀ j < len, weight n (X j)=a j) :
    polySum n q ((List.range len).map X) = ∑ j ∈ Finset.range len, q^a j := by
  unfold polySum
  rw [List.map_map,← List.sum_toFinset _ ((List.nodup_range : (List.range len).Nodup)),List.toFinset_range]
  apply Finset.sum_congr rfl
  intro j hj
  simp only [Function.comp_apply]
  rw [h j (Finset.mem_range.mp hj)]

theorem shift_sum_positive (r J : ℕ) (q : R) (hr : 0<r) (hJ : 0<J) :
    (∑ j ∈ Finset.range J, q^(2*r-1+(if j=0 then 0 else 1))) =
      q^(2*r-1)+(J-1) • q^(2*r) := by
  have he : J=J-1+1 := by omega
  nth_rewrite 1 [he]
  rw [Finset.sum_range_succ']
  simp only [if_pos rfl, Nat.add_zero, Nat.succ_ne_zero,if_false]
  rw [show 2*r-1+1=2*r by omega,Finset.sum_const,Finset.card_range,add_comm]
  simp

theorem phase_I_poly (r : ℕ) (hr : 2≤r) (q : R) :
    polySum (2*r) q (trI r) = ∑ j ∈ Finset.range (2*r-1), q^j := by
  apply polySum_formula
  intro j hj
  exact init_weight r j hr (by omega)

theorem phase_Is_poly (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (q : R) :
    polySum (2*r) q (trIs r b) = q^(2*r-1)+(b-r) • q^(2*r) := by
  unfold trIs
  rw [polySum_formula _ _ _ _ (fun j => 2*r-1+(if j=0 then 0 else 1))
    (fun j _ => Ishift_weight r j hr),shift_sum_positive _ _ _ (by omega) (by omega)]
  simp

theorem phase_II_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trII r b h) = ∑ j ∈ Finset.range (r-h), q^(2*r-j) := by
  apply polySum_formula
  intro j hj
  exact II_weight r b j hr hb (by omega)

theorem phase_III_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trIII r b h) = ∑ j ∈ Finset.range (r-1), q^(r+j) := by
  apply polySum_formula
  intro j hj
  exact IIIramp_weight r b h j hr hb hh (by omega)

theorem phase_IIIs_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trIIIs r b h) = q^(2*r-1)+(b-3*r+h) • q^(2*r) := by
  unfold trIIIs
  rw [polySum_formula _ _ _ _ (fun j => 2*r-1+(if j=0 then 0 else 1))
    (fun j _ => IIIshift_weight r b h j hr hb hh),shift_sum_positive _ _ _ (by omega) (by omega),
    show b-3*r+1+h-1=b-3*r+h by omega]

theorem phase_IV_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trIV r b h) = ∑ j ∈ Finset.range (r-1+h), q^(2*r-j) := by
  apply polySum_formula
  intro j hj
  exact IV_weight r b h j hr hb hh (by omega)

theorem phase_V_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trV r b h) = r • q^r := by
  unfold trV
  rw [polySum_formula _ _ _ _ (fun _ => r) (fun j hj => V_weight r b h j hr hb hh hj),
    Finset.sum_const,Finset.card_range]

theorem phase_VI_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trVI r b h) = ∑ j ∈ Finset.range (r-1), q^(r+j) := by
  apply polySum_formula
  intro j hj
  exact VIramp_weight r b h j hr hb hh (by omega)

theorem phase_VIs_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trVIs r b h) = q^(2*r-1)+(b-r-h) • q^(2*r) := by
  unfold trVIs
  rw [polySum_formula _ _ _ _ (fun j => 2*r-1+(if j=0 then 0 else 1))
    (fun j _ => VIshift_weight r b h j hr hb hh),shift_sum_positive _ _ _ (by omega) (by omega),
    show b-r+1-h-1=b-r-h by omega]

theorem phase_VII_poly (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trVII r b h) = q^(2*r)+(∑ j ∈ Finset.range (r-1), q^(2*r-2*(j+1)+1)) := by
  unfold trVII
  rw [polySum_formula _ _ _ _ (fun j => if j=0 then 2*r else 2*r-2*j+1)
    (fun j hj => VII_weight r b h j hr hb hh hj)]
  nth_rewrite 1 [show r=r-1+1 by omega]
  rw [Finset.sum_range_succ']
  simp only [if_pos rfl, Nat.succ_ne_zero,if_false]
  rw [add_comm]
  -- Restore the rewritten r in all expressions.
  all_goals congr 1 <;> try omega

theorem trace_poly_raw (r b h : ℕ) (hr : 2≤r) (hb : 3*r≤b) (hh : h≤1) (q : R) :
    polySum (2*r) q (trace r b h) =
      (∑ j ∈ Finset.range (2*r-1), q^j) +
      q^(2*r-1) + (b-r) • q^(2*r) +
      (∑ j ∈ Finset.range (r-h), q^(2*r-j)) +
      (∑ j ∈ Finset.range (r-1), q^(r+j)) +
      q^(2*r-1) + (b-3*r+h) • q^(2*r) +
      (∑ j ∈ Finset.range (r-1+h), q^(2*r-j)) +
      r • q^r + (∑ j ∈ Finset.range (r-1), q^(r+j)) +
      q^(2*r-1) + (b-r-h) • q^(2*r) +
      q^(2*r)+(∑ j ∈ Finset.range (r-1), q^(2*r-2*(j+1)+1)) := by
  simp only [trace,polySum_append,phase_I_poly _ hr,phase_Is_poly _ _ hr hb,
    phase_II_poly _ _ _ hr hb hh,phase_III_poly _ _ _ hr hb hh,phase_IIIs_poly _ _ _ hr hb hh,
    phase_IV_poly _ _ _ hr hb hh,phase_V_poly _ _ _ hr hb hh,phase_VI_poly _ _ _ hr hb hh,
    phase_VIs_poly _ _ _ hr hb hh,phase_VII_poly _ _ _ hr hb hh]
  ac_rfl

theorem trace_poly_equal (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (q : R) :
    polySum (2*r) q (trace r b 0) = polySum (2*r) q (trace r b 1) := by
  rw [trace_poly_raw _ _ _ hr hb (by omega),trace_poly_raw _ _ _ hr hb (by omega)]
  simp only [Nat.sub_zero,Nat.add_zero,show r-1+1=r by omega]
  -- Bring the identical terms together and use the equality of shift lengths.
  -- More direct: one extra third-block shift cancels the lost final shift.
  have h1 : (b-3*r+1) • q^(2*r) = (b-3*r) • q^(2*r)+q^(2*r) := by rw [add_nsmul,one_nsmul]
  have h2 : (b-r) • q^(2*r) = (b-r-1) • q^(2*r)+q^(2*r) := by
    nth_rewrite 1 [show b-r=b-r-1+1 by omega]
    rw [add_nsmul,one_nsmul]
  rw [h1,h2]
  ac_rfl
#print axioms Lee.polySum_append
#print axioms Lee.polySum_formula
#print axioms Lee.shift_sum_positive
#print axioms Lee.phase_I_poly
#print axioms Lee.phase_Is_poly
#print axioms Lee.phase_II_poly
#print axioms Lee.phase_III_poly
#print axioms Lee.phase_IIIs_poly
#print axioms Lee.phase_IV_poly
#print axioms Lee.phase_V_poly
#print axioms Lee.phase_VI_poly
#print axioms Lee.phase_VIs_poly
#print axioms Lee.phase_VII_poly
#print axioms Lee.trace_poly_raw
#print axioms Lee.trace_poly_equal

end Lee
