import LiteralRational
import Dynamics
namespace Ising
open Real Finset
open scoped BigOperators
theorem P_pos (k:ℕ) (a b z:ℝ) (ha:0<a) (hb:0<b) (hz:0<z):
  0<P k a b z:=by
  unfold P
  apply Finset.sum_pos
  · intro t ht
    have h:t≤k:=by have hh:=mem_range.mp ht; omega
    have hp:=weight_pos k t a b ha hb h
    positivity
  · exact ⟨0,mem_range.mpr (by omega)⟩

theorem reciprocal_Q (k:ℕ) (a b z:ℝ) (hz:0<z):
    Q k a b z=z^k*P k a b z⁻¹:=by
  unfold Q P
  rw [mul_sum]
  apply Finset.sum_bij (fun t _=>k-t)
  · intro t ht
    exact mem_range.mpr (by have hh:=mem_range.mp ht; omega)
  · intro t ht j hj h
    have hh:=mem_range.mp ht
    have hh':=mem_range.mp hj
    omega
  · intro j hj
    have hh:=mem_range.mp hj
    exact ⟨k-j,mem_range.mpr (by omega),by omega⟩
  · intro t ht
    have h:t≤k:=by have hh:=mem_range.mp ht; omega
    rw [w_reflect k t a b h,inv_pow]
    have hpow:z^k=z^t*z^(k-t):=by rw [←pow_add,show t+(k-t)=k by omega]
    rw [hpow]
    have hn:z^(k-t)≠0:=pow_ne_zero _ hz.ne'
    field_simp

theorem f_pos (k:ℕ) (a b z:ℝ) (ha:0<a) (hb:0<b) (hz:0<z):
    0<f k a b z:=div_pos (P_pos k a b z ha hb hz) (Q_pos k a b z ha hb hz)

theorem f_reciprocal (k:ℕ) (a b z:ℝ) (ha:0<a) (hb:0<b) (hz:0<z):
    f k a b z⁻¹=(f k a b z)⁻¹:=by
  unfold f
  rw [reciprocal_Q k a b z hz,reciprocal_Q k a b z⁻¹ (inv_pos.mpr hz),inv_inv,inv_div,inv_pow]
  have hp:(P k a b z)≠0:=(P_pos k a b z ha hb hz).ne'
  have hp':(P k a b z⁻¹)≠0:=(P_pos k a b z⁻¹ ha hb (inv_pos.mpr hz)).ne'
  have hn:z^k≠0:=pow_ne_zero _ hz.ne'
  field_simp

theorem unit_fixed (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):f k a b 1=1:=by
  unfold f
  rw [reciprocal_Q k a b 1 zero_lt_one]
  simp [(P_pos k a b 1 ha hb zero_lt_one).ne']

theorem below_one_iff_above (k:ℕ) (a b z:ℝ) (ha:0<a) (hb:0<b) (hz:0<z):
    f k a b z=z ↔ f k a b z⁻¹=z⁻¹:=by
  rw [f_reciprocal k a b z ha hb hz]
  constructor
  · intro h; rw [h]
  · intro h; have hh:=congrArg Inv.inv h; simpa using hh

theorem full_fixed_phase (k:ℕ) (a b:ℝ) (ha:0<a) (hb:0<b):
    (initialSlope k a b≤0 → ∀ z:ℝ,0<z → (f k a b z=z ↔ z=1)) ∧
    (0 < initialSlope k a b → ∃ u:ℝ,1<u ∧ ∀ z:ℝ,0<z →
      (f k a b z=z ↔ z=1 ∨ z=u ∨ z=u⁻¹)):=by
  have hp:=fixed_above_one_phase k a b ha hb
  constructor
  · intro h z hz
    constructor
    · intro hf
      rcases lt_trichotomy z 1 with hlt|he|hgt
      · have hzi:1<z⁻¹:=one_lt_inv_iff₀.mpr ⟨hz,hlt⟩
        exact False.elim (hp.1 h ⟨z⁻¹,hzi,(below_one_iff_above k a b z ha hb hz).1 hf⟩)
      · exact he
      · exact False.elim (hp.1 h ⟨z,hgt,hf⟩)
    · intro he; subst z; exact unit_fixed k a b ha hb
  · intro h
    obtain ⟨u,hu,huniq⟩:=hp.2 h
    refine ⟨u,hu.1,?_⟩
    intro z hz
    constructor
    · intro hf
      rcases lt_trichotomy z 1 with hlt|he|hgt
      · have hzi:1<z⁻¹:=one_lt_inv_iff₀.mpr ⟨hz,hlt⟩
        have hei:=huniq z⁻¹ ⟨hzi,(below_one_iff_above k a b z ha hb hz).1 hf⟩
        have hh:=congrArg Inv.inv hei
        exact Or.inr (Or.inr (by simpa using hh))
      · exact Or.inl he
      · exact Or.inr (Or.inl (huniq z ⟨hgt,hf⟩))
    · rintro (he|he|he)
      · subst z; exact unit_fixed k a b ha hb
      · subst z; exact hu.2
      · subst z; exact (below_one_iff_above k a b u ha hb (zero_lt_one.trans hu.1)).1 hu.2
end Ising

#print axioms Ising.P_pos
#print axioms Ising.reciprocal_Q
#print axioms Ising.f_pos
#print axioms Ising.f_reciprocal
#print axioms Ising.unit_fixed
#print axioms Ising.below_one_iff_above
#print axioms Ising.full_fixed_phase
