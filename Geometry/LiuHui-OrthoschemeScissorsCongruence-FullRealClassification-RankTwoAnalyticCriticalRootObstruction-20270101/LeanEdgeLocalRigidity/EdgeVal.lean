import CycloPrime
import Observation
noncomputable section
namespace Orthoscheme
theorem val_ratio_of_phase {v : AddValuation ℂ (WithTop ℝ)} {y z : ℂ} {m n : ℕ}
    (hy : y≠0) (hz : z≠0) (hm : 0<m) (hn : 0<n)
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1) :
    |val v z|=((m:ℝ)/n)*|val v y| ∧ (val v y=0 ↔ val v z=0) := by
  have H := val_root_one v hphase
  rw [val_mul v (pow_ne_zero _ hy) (pow_ne_zero _ hz),val_pow v hy,val_pow v hz] at H
  have hn' : (n:ℝ)≠0 := by exact_mod_cast hn.ne'
  have hm' : (m:ℝ)≠0 := by exact_mod_cast hm.ne'
  have H' : (n:ℝ)*val v z= -((m:ℝ)*val v y) := by linarith
  have H'' := congrArg abs H'
  simp only [abs_mul,abs_neg,abs_of_nonneg (Nat.cast_nonneg n : (0:ℝ)≤n),abs_of_nonneg (Nat.cast_nonneg m : (0:ℝ)≤m)] at H''
  constructor
  · apply (mul_left_inj' hn').mp
    field_simp
    nlinarith
  · constructor <;> intro h
    · rw [h,mul_zero,zero_add] at H
      exact (mul_eq_zero.mp H).resolve_left hn'
    · rw [h,mul_zero,add_zero] at H
      exact (mul_eq_zero.mp H).resolve_left hm'
theorem edge_sine_place_value {v : AddValuation ℂ (WithTop ℝ)} {x y z S:ℂ} {m n:ℕ}
    (_hx : x≠0) (hy : y≠0) (hz : z≠0) (hm:0<m) (hn:0<n) (hmn:m<n)
    (_hS : S=(2-csum x)/4)
    (hrel : 2+csum z=S*(2-csum y))
    (hphase : ∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1)
    (hvy : val v y≠0) :
    val v S=(1-(m:ℝ)/n)*|val v y| ∧ 0<val v S := by
  have ⟨H,H0⟩ := val_ratio_of_phase hy hz hm hn hphase (v:=v)
  have hvz : val v z≠0 := by intro hz0; exact hvy (H0.mpr hz0)
  obtain ⟨hny,hvy'⟩:=val_plus_minus v hy hvy (-1:ℂ) (by ring)
  obtain ⟨hnz,hvz'⟩:=val_plus_minus v hz hvz (1:ℂ) (by ring)
  simp only [neg_mul,one_mul,← sub_eq_add_neg] at hny hvy' hnz hvz'
  have hny' : 2-csum y≠0 := by simpa [csum,sub_add_eq_sub_sub] using hny
  have hnz' : 2+csum z≠0 := by simpa [csum,add_assoc] using hnz
  have hS0 : S≠0 := by intro h; rw [h,zero_mul] at hrel; exact hnz' hrel
  have E := congrArg (val v) hrel
  rw [val_mul v hS0 hny'] at E
  have heY : val v (2-csum y)=-|val v y| := by simpa [csum,sub_add_eq_sub_sub] using hvy'
  have heZ : val v (2+csum z)=-|val v z| := by simpa [csum,add_assoc] using hvz'
  rw [heY,heZ,H] at E
  have he : val v S=(1-(m:ℝ)/n)*|val v y| := by linarith
  refine ⟨he,?_⟩
  rw [he]
  apply mul_pos _ (abs_pos.mpr hvy)
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hm' : (m:ℝ)<n := by exact_mod_cast hmn
  exact sub_pos.mpr ((div_lt_one hn').mpr hm')
end Orthoscheme
#print axioms Orthoscheme.val_ratio_of_phase
#print axioms Orthoscheme.edge_sine_place_value
