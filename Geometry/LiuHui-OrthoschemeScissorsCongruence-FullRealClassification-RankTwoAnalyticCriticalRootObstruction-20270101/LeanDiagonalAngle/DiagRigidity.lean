import DiagIntegral
import Mobius
noncomputable section
namespace Orthoscheme
theorem diagonal_squared_phase_rigidity {x y z : ℂ} {m n : ℕ} {t : ℚ}
    (hx : x≠0) (hm : 0<m) (hn : 0<n) (ht : |(t:ℝ)|<1)
    (hd : 1+(t:ℂ)*x^2≠0) (hmap : y^2=(x^2+(t:ℂ))/(1+(t:ℂ)*x^2))
    (hz : ∃ k : ℕ, 0<k ∧ z^k=1) (hr : ∃ k : ℕ, 0<k ∧ (x^m*y^n)^k=1)
    (hcos : 2*csum z = -sdiff x*sdiff y) :
    (∃ k : ℕ, 0<k ∧ x^k=1) ∧ (∃ k : ℕ, 0<k ∧ y^k=1) := by
  obtain ⟨q,f,hq,hxq,hyq,hf⟩ := diagonal_phase_parameter hx hm hn hr
  have hqi := diagonal_laurent_integral hq hm hn hf hz (by simpa only [hxq,hyq] using hcos)
  let S : Set ℂ := {q,f,z}
  let K := IntermediateField.adjoin ℚ S
  letI : Finite S := (show S.Finite by simp [S]).to_subtype
  haveI : FiniteDimensional ℚ K := IntermediateField.finiteDimensional_adjoin (fun v hv => by
    have h : v=q ∨ v=f ∨ v=z := by simpa [S] using hv
    rcases h with rfl|rfl|rfl
    · exact hqi.tower_top
    · exact (root_phase_integral hf).1.tower_top
    · exact (root_phase_integral hz).1.tower_top)
  letI : NumberField K := ⟨⟩
  let q' : K := ⟨q,IntermediateField.subset_adjoin ℚ S (show q∈S by simp [S])⟩
  let f' : K := ⟨f,IntermediateField.subset_adjoin ℚ S (show f∈S by simp [S])⟩
  let x' : K := q'^n
  let y' : K := f'*q'^(-(m:ℤ))
  have hqi' : IsIntegral ℤ q' := by
    apply (isIntegral_algebraMap_iff (FaithfulSMul.algebraMap_injective K ℂ)).mp
    exact hqi
  have hx' : (x':ℂ)=x := by exact hxq.symm
  have hy' : (y':ℂ)=y := by exact hyq.symm
  have hden : 1+(t:K)*x'^2≠0 := by
    intro H
    have H' := congrArg (fun v : K => (v:ℂ)) H
    push_cast at H'
    exact hd (by simpa only [hx'] using H')
  have hmap' : y'^2=(x'^2+t)/(1+t*x'^2) := by
    apply Subtype.ext
    change (y':ℂ)^2=( (x':ℂ)^2+(t:ℂ))/(1+(t:ℂ)*(x':ℂ)^2)
    rw [hx',hy']
    exact hmap
  have hf' : ∃ k : ℕ,0<k ∧ f'^k=1 := by
    obtain ⟨k,hk,he⟩ := hf
    exact ⟨k,hk,Subtype.ext he⟩
  have hr' : ∃ k : ℕ,0<k ∧ (x'^m*y'^n)^k=1 := by
    obtain ⟨k,hk,he⟩ := hr
    refine ⟨k,hk,Subtype.ext ?_⟩
    change ((x':ℂ)^m*(y':ℂ)^n)^k=1
    rwa [hx',hy']
  have hnorm : ∀ σ:K→+*ℂ, ‖σ q'‖=1 := by
    intro σ
    have hden' : 1+(t:ℂ)*(σ x')^2≠0 := by simpa using (map_ne_zero σ).mpr hden
    have hmap'' : (σ y')^2=((σ x')^2+(t:ℂ))/(1+(t:ℂ)*(σ x')^2) := by simpa using congrArg σ hmap'
    have hr'' : ∃ k : ℕ,0<k ∧ (((σ x')^2)^m*((σ y')^2)^n)^k=1 := by
      obtain ⟨k,hk,he⟩ := hr'
      refine ⟨k,hk,?_⟩
      rw [pow_right_comm (σ x') 2 m,pow_right_comm (σ y') 2 n,← mul_pow,pow_right_comm _ 2 k]
      have H : ((σ x')^m*(σ y')^n)^k=1 := by simpa using congrArg σ he
      rw [H,one_pow]
    have N := (mobius_phase_norm_one ht hden' hmap'' hm hn hr'').1
    change ‖(σ (q'^n))^2‖=1 at N
    rw [norm_pow,map_pow,norm_pow] at N
    have N' : ‖σ q'‖^n=1 := by
      have hnon : 0≤‖σ q'‖^n := by positivity
      nlinarith
    clear N
    by_contra H
    rcases lt_or_gt_of_ne H with H|H
    · have := pow_lt_one₀ (norm_nonneg (σ q')) H hn.ne'
      linarith
    · have := one_lt_pow₀ H hn.ne'
      linarith
  obtain ⟨k,hk,H⟩ := NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ hqi' hnorm
  have hqroot : q^k=1 := congrArg Subtype.val H
  constructor
  · refine ⟨k,hk,?_⟩
    rw [hxq,pow_right_comm,hqroot,one_pow]
  · obtain ⟨l,hl,hlf⟩ := hf
    refine ⟨k*l,Nat.mul_pos hk hl,?_⟩
    rw [hyq,mul_pow,pow_mul,pow_right_comm f k l,hlf,one_pow,one_mul]
    rw [zpow_neg,zpow_natCast,inv_pow,pow_mul,pow_right_comm q m k,hqroot,one_pow,one_pow,inv_one]
end Orthoscheme
#print axioms Orthoscheme.diagonal_squared_phase_rigidity
