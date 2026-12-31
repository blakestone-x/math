import Lee.Polynomial
namespace Lee
open scoped BigOperators
variable {R : Type*} [CommSemiring R]

theorem pref_sum (r : ℕ) (hr : 2≤r) (q : R) :
    (∑ j ∈ Finset.range (2*r-1), q^j) + q^(2*r-1) =
      ∑ j ∈ Finset.range (2*r), q^j := by
  nth_rewrite 3 [show 2*r=(2*r-1)+1 by omega]
  rw [Finset.sum_range_succ]

theorem ramp_sum (r : ℕ) (hr : 2≤r) (q : R) :
    (∑ j ∈ Finset.range (r-1), q^(r+j))+q^(2*r-1) =
      ∑ j ∈ Finset.Ico r (2*r), q^j := by
  rw [Finset.sum_Ico_eq_sum_range,show 2*r-r=(r-1)+1 by omega,Finset.sum_range_succ,
      show r+(r-1)=2*r-1 by omega]

theorem descending_sum (r : ℕ) (hr : 2≤r) (q : R) :
    (∑ j ∈ Finset.range (r-1), q^(2*r-j)) =
      q^(2*r)+(∑ j ∈ Finset.Ico (r+2) (2*r), q^j) := by
  nth_rewrite 1 [show r-1=r-2+1 by omega]
  rw [Finset.sum_range_succ',Nat.sub_zero,add_comm]
  congr 1
  rw [Finset.sum_Ico_eq_sum_range,show 2*r-(r+2)=r-2 by omega,
    ← Finset.sum_range_reflect (fun j => q^(2*r-(j+1))) (r-2)]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' := Finset.mem_range.mp hj
  congr 1
  omega

theorem saturation_sum (r : ℕ) (hr : 2≤r) (q : R) :
    (∑ j ∈ Finset.range r, q^(2*r-j)) +(∑ j ∈ Finset.range (r-1), q^(2*r-j)) =
      q^(r+1) + (q^(2*r)+q^(2*r)) +
        ((∑ j ∈ Finset.Ico (r+2) (2*r), q^j)+(∑ j ∈ Finset.Ico (r+2) (2*r), q^j)) := by
  nth_rewrite 1 [show r=r-1+1 by omega]
  rw [Finset.sum_range_succ,show 2*r-(r-1)=r+1 by omega,descending_sum _ hr]
  ac_rfl

theorem odd_sum (r : ℕ) (q : R) :
    (∑ j ∈ Finset.range (r-1), q^(2*r-2*(j+1)+1)) =
      ∑ j ∈ Finset.Ico 1 r, q^(2*r-2*j+1) := by
  rw [Finset.sum_Ico_eq_sum_range]
  apply Finset.sum_congr rfl
  intro j hj
  congr 1
  omega

theorem trace_poly_closed0 (r b : ℕ) (hr : 2≤r) (hb : 3*r≤b) (q : R) :
    polySum (2*r) q (trace r b 0) =
      (∑ j ∈ Finset.range (2*r), q^j) +
      2 • (∑ j ∈ Finset.Ico r (2*r), q^j) + r • q^r + q^(r+1) +
      2 • (∑ j ∈ Finset.Ico (r+2) (2*r), q^j) +
      (∑ j ∈ Finset.Ico 1 r, q^(2*r-2*j+1)) + (3*b-5*r+3) • q^(2*r) := by
  rw [trace_poly_raw _ _ _ hr hb (by omega)]
  simp only [Nat.sub_zero,Nat.add_zero]
  have he : (b-r)+(b-3*r)+(b-r)+3 = 3*b-5*r+3 := by omega
  have hN : (b-r) • q^(2*r)+(b-3*r) • q^(2*r)+(b-r) • q^(2*r)+q^(2*r)+q^(2*r)+q^(2*r) =
      (3*b-5*r+3) • q^(2*r) := by
    calc
      _ = ((b-r)+(b-3*r)+(b-r)+3) • q^(2*r) := by
        simp only [add_nsmul,three_nsmul]
        ac_rfl
      _ = _ := by rw [he]
  calc
    _ = ((∑ j ∈ Finset.range (2*r-1), q^j)+q^(2*r-1))
        + (((∑ j ∈ Finset.range (r-1), q^(r+j))+q^(2*r-1))+
          ((∑ j ∈ Finset.range (r-1), q^(r+j))+q^(2*r-1)))
        + r • q^r
        + ((∑ j ∈ Finset.range r, q^(2*r-j))+(∑ j ∈ Finset.range (r-1), q^(2*r-j)))
        + (∑ j ∈ Finset.range (r-1), q^(2*r-2*(j+1)+1))
        + ((b-r) • q^(2*r)+(b-3*r) • q^(2*r)+(b-r) • q^(2*r)+q^(2*r)) := by ac_rfl
    _ = _ := by
      rw [pref_sum _ hr,ramp_sum _ hr,saturation_sum _ hr,odd_sum,two_nsmul,two_nsmul]
      calc
        _ = (∑ j ∈ Finset.range (2*r), q^j) +
          ((∑ j ∈ Finset.Ico r (2*r), q^j)+(∑ j ∈ Finset.Ico r (2*r), q^j)) +
          r • q^r+q^(r+1) +
          ((∑ j ∈ Finset.Ico (r+2) (2*r), q^j)+(∑ j ∈ Finset.Ico (r+2) (2*r), q^j)) +
          (∑ j ∈ Finset.Ico 1 r, q^(2*r-2*j+1)) +
          ((b-r) • q^(2*r)+(b-3*r) • q^(2*r)+(b-r) • q^(2*r)+q^(2*r)+q^(2*r)+q^(2*r)) := by ac_rfl
        _ = _ := by rw [hN]

#print axioms Lee.pref_sum
#print axioms Lee.ramp_sum
#print axioms Lee.descending_sum
#print axioms Lee.saturation_sum
#print axioms Lee.odd_sum
#print axioms Lee.trace_poly_closed0

end Lee
