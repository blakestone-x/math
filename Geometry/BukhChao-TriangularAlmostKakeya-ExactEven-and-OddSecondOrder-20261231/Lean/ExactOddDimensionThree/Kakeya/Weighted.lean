import Kakeya.Planar
open scoped BigOperators
namespace Kakeya
universe u
variable (F : Type u) [Field F] [Fintype F] [DecidableEq F]

def b : ℕ := (Fintype.card F+1)/2
def p0 : ℚ := ((Fintype.card F:ℚ)-1)/2
def D (f : F→F) (s : F) : ℚ := (b F:ℚ)-(M F f s:ℚ)

omit [Field F] [DecidableEq F] in
theorem b_formula (hodd : Fintype.card F%2=1) : (b F:ℚ)=((Fintype.card F:ℚ)+1)/2 := by
  have h : 2*b F=Fintype.card F+1 := by unfold b; omega
  have hq : (2:ℚ)*(b F:ℚ)=(Fintype.card F:ℚ)+1 := by exact_mod_cast h
  linarith

theorem P_surplus (f : F→F) (s : F) (hodd : Fintype.card F%2=1) :
    P F f s-p0 F=D F f s+E F f s := by
  unfold p0 D
  rw [b_formula F hodd]
  linarith [M_identity F f s]

theorem Dpos_ge_one (f : F→F) (s : F) (h : 0<D F f s) : 1≤D F f s := by
  unfold D at *
  have h' : M F f s<b F := by exact_mod_cast (sub_pos.mp h)
  have hh : (M F f s:ℚ)+1≤b F := by exact_mod_cast (show M F f s+1≤b F by omega)
  linarith

theorem Dneg_le_p0 (f : F→F) (s : F) (hodd : Fintype.card F%2=1) :
    max 0 (-D F f s)≤p0 F := by
  have hq : (1:ℚ)≤Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
  apply max_le
  · unfold p0; linarith
  · unfold D p0
    rw [b_formula F hodd]
    have hm : (M F f s:ℚ)≤Fintype.card F := by exact_mod_cast M_le F f s
    linarith

theorem collision_surplus_bound (f : F→F) (s : F) (hodd : Fintype.card F%2=1) :
    2*max 0 (D F f s)-max 0 (-D F f s) ≤ P F f s-p0 F := by
  rw [P_surplus F f s hodd]
  by_cases h : 0<D F f s
  · rw [max_eq_right h.le,max_eq_left (by linarith)]
    have hE := E_ge_q_sub_two_M F f s
    have hb := b_formula F hodd
    have hD := Dpos_ge_one F f s h
    unfold D at *
    linarith
  · rw [max_eq_left (le_of_not_gt h),max_eq_right (by linarith)]
    linarith [E_nonneg F f s]

theorem deficit_balance (f : F→F) (hodd : Fintype.card F%2=1) :
    2*(∑ s : F,max 0 (D F f s))≤∑ s : F,max 0 (-D F f s) := by
  have h := Finset.sum_le_sum (fun s (_:s∈Finset.univ)=>collision_surplus_bound F f s hodd)
  simp only [Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_const,Finset.card_univ,nsmul_eq_mul,P_total] at h
  unfold p0 at h
  linarith

theorem weighted_pointwise (f : F→F) (s : F) (w : ℚ) (_h0 : 0≤w) (h1 : w≤1) (hodd : Fintype.card F%2=1) :
    w*D F f s≤max 0 (D F f s)-(1/2:ℚ)*max 0 (-D F f s)+p0 F*max 0 (1/2-w) := by
  have hp : 0≤p0 F := by
    unfold p0
    have h : (1:ℚ)≤Fintype.card F := by exact_mod_cast (Fintype.card_pos : 0<Fintype.card F)
    linarith
  by_cases hD : 0≤D F f s
  · rw [max_eq_right hD,max_eq_left (by linarith)]
    have hh := mul_le_mul_of_nonneg_right h1 hD
    nlinarith [mul_nonneg hp (le_max_left 0 (1/2-w))]
  · rw [max_eq_left (le_of_not_ge hD),max_eq_right (by linarith)]
    by_cases hw : (1/2:ℚ)≤w
    · rw [max_eq_left (by linarith)]
      nlinarith [mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr hw) (le_of_not_ge hD)]
    · rw [max_eq_right (by linarith)]
      have h := Dneg_le_p0 F f s hodd
      rw [max_eq_right (by linarith)] at h
      nlinarith [mul_le_mul_of_nonneg_left h (show (0:ℚ)≤1/2-w by linarith)]

theorem weighted_planar (f : F→F) (w : F→ℚ) (hw0 : ∀ s,0≤w s) (hw1 : ∀ s,w s≤1)
    (hodd : Fintype.card F%2=1) :
    (b F:ℚ)*(∑ s : F,w s)-p0 F*(∑ s : F,max 0 (1/2-w s)) ≤ ∑ s : F,w s*(M F f s:ℚ) := by
  have h := Finset.sum_le_sum (fun s (_:s∈Finset.univ)=>weighted_pointwise F f s (w s) (hw0 s) (hw1 s) hodd)
  simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum] at h
  unfold D at h
  simp_rw [mul_sub,Finset.sum_sub_distrib,←Finset.sum_mul] at h
  have hb := deficit_balance F f hodd
  unfold D at hb
  nlinarith

end Kakeya

#print axioms Kakeya.b
#print axioms Kakeya.p0
#print axioms Kakeya.D
#print axioms Kakeya.b_formula
#print axioms Kakeya.P_surplus
#print axioms Kakeya.Dpos_ge_one
#print axioms Kakeya.Dneg_le_p0
#print axioms Kakeya.collision_surplus_bound
#print axioms Kakeya.deficit_balance
#print axioms Kakeya.weighted_pointwise
#print axioms Kakeya.weighted_planar
