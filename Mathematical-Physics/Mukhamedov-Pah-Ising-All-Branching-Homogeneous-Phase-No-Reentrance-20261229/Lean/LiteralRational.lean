import PolynomialBridge
namespace Ising
open Real Finset
open scoped BigOperators
noncomputable def P (k:ℕ) (a b z:ℝ):ℝ:=∑ t∈range (k+1),weight k a b t*z^t
noncomputable def Q (k:ℕ) (a b z:ℝ):ℝ:=∑ t∈range (k+1),(k.choose t:ℝ)*a^(-M k t)*b^(W k t)*z^t

theorem w_reflect (k t:ℕ) (a b:ℝ) (ht:t≤k):
    weight k a b (k-t)=(k.choose t:ℝ)*a^(-M k t)*b^(W k t):=by
  have hm:M k (k-t)= -M k t:=by unfold M; rw [Nat.cast_sub ht]; ring
  have hw:W k (k-t)=W k t:=by unfold W; rw [hm]; ring
  unfold weight
  rw [Nat.choose_symm ht,hm,hw]

theorem sourceP_eq (k:ℕ) (a b z:ℝ):sourceP k a b z=P k a b z:=by
  unfold sourceP P
  rw [show k+2=(k+1)+1 by omega,sum_range_succ]
  simp [wExt,show ¬k+1≤k by omega]
  apply sum_congr rfl
  intro t ht
  have h: t≤k:=by have hh:=mem_range.mp ht; omega
  simp [h]

theorem sourceShiftQ_eq (k:ℕ) (a b z:ℝ):sourceShiftQ k a b z=z*Q k a b z:=by
  unfold sourceShiftQ Q
  rw [show k+2=(k+1)+1 by omega,sum_range_succ']
  simp [wExt,show ¬k+1≤k by omega]
  rw [mul_sum]
  apply sum_congr rfl
  intro t ht
  have h:t≤k:=by have hh:=mem_range.mp ht; omega
  rw [w_reflect k t a b h,pow_succ]
  ring

theorem actual_numerator (k:ℕ) (a b u:ℝ):
    P k a b (exp (2*u))-exp (2*u)*Q k a b (exp (2*u)) =
    2*exp (((k:ℝ)+1)*u)*signal k a b u:=by
  rw [←sourceP_eq,←sourceShiftQ_eq,polynomial_signal]

theorem Q_pos (k:ℕ) (a b z:ℝ) (ha:0<a) (hb:0<b) (hz:0<z):
  0<Q k a b z:=by
  unfold Q
  apply Finset.sum_pos
  · intro t ht
    have h: t≤k:=by have hh:=mem_range.mp ht; omega
    have hc:0<(k.choose t:ℝ):=by exact_mod_cast Nat.choose_pos h
    positivity
  · exact ⟨0,mem_range.mpr (by omega)⟩

noncomputable def f (k:ℕ) (a b z:ℝ):ℝ:=P k a b z/Q k a b z

theorem fixed_iff_signal (k:ℕ) (a b u:ℝ) (ha:0<a) (hb:0<b):
    f k a b (exp (2*u))=exp (2*u) ↔ signal k a b u=0:=by
  unfold f
  rw [div_eq_iff (Q_pos k a b _ ha hb (exp_pos _)).ne',←sub_eq_zero,actual_numerator]
  have hp:2*exp (((k:ℝ)+1)*u)≠0:=by positivity
  simp [hp]

theorem fixed_above_one_phase (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):
    (initialSlope k a b≤0 → ¬ ∃ z:ℝ,1<z ∧ f k a b z=z) ∧
    (0 < initialSlope k a b → ∃! z:ℝ,1<z ∧ f k a b z=z):=by
  have hp:=literal_phase k a b ha hb
  have hexp (z:ℝ) (hz:1<z):exp (2*(log z/2))=z:=by rw [show 2*(log z/2)=log z by ring,exp_log (zero_lt_one.trans hz)]
  constructor
  · intro h he
    obtain ⟨z,hz,hfix⟩:=he
    have hu:0<log z/2:=div_pos (log_pos hz) (by norm_num)
    have hh:=hp.1 h (log z/2) hu
    have hr:signal k a b (log z/2)=0:=(fixed_iff_signal k a b _ ha hb).1 (by rw [hexp z hz]; exact hfix)
    linarith
  · intro h
    obtain ⟨u,hu,huniq⟩:=hp.2 h
    have hz:1<exp (2*u):=by rw [←exp_zero,exp_lt_exp]; linarith [hu.1]
    refine ⟨exp (2*u),⟨hz,(fixed_iff_signal k a b _ ha hb).2 hu.2⟩,?_⟩
    intro z hzf
    have ht:0<log z/2:=div_pos (log_pos hzf.1) (by norm_num)
    have hr:signal k a b (log z/2)=0:=(fixed_iff_signal k a b _ ha hb).1 (by rw [hexp z hzf.1]; exact hzf.2)
    have he:=huniq (log z/2) ⟨ht,hr⟩
    rw [←hexp z hzf.1,he]
end Ising

#print axioms Ising.w_reflect
#print axioms Ising.sourceP_eq
#print axioms Ising.sourceShiftQ_eq
#print axioms Ising.actual_numerator
#print axioms Ising.Q_pos
#print axioms Ising.fixed_iff_signal
#print axioms Ising.fixed_above_one_phase
