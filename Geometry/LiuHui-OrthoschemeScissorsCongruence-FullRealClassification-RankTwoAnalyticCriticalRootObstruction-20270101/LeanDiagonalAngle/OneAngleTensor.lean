import Classify
import RankOne
import QuadraticIdentities
import DiagRigidity
noncomputable section
namespace Orthoscheme
open scoped TensorProduct
open Complex
theorem two_term_tensor_angles {a c A C : ℝ} (ha : 0<a) (hc : 0<c)
    (hz : a⊗ₜ[ℚ] angleClass A+c⊗ₜ[ℚ] angleClass C=0) :
    (rationalPi A ∧ rationalPi C) ∨
    ∃ r:ℚ, 0<r ∧ a=(r:ℝ)*c ∧ rationalPi ((r:ℝ)*A+C) := by
  by_cases hi : LinearIndependent ℚ ![c,a]
  · left
    obtain ⟨f,hf⟩ := exists_coordinate ![c,a] hi (0:Fin 2)
    obtain ⟨g,hg⟩ := exists_coordinate ![c,a] hi (1:Fin 2)
    have hf0:=hf 0; have hf1:=hf 1
    have hg0:=hg 0; have hg1:=hg 1
    norm_num at hf0 hf1 hg0 hg1
    have h1:=congrArg (contract f) hz
    have h2:=congrArg (contract g) hz
    simp [contract,hf0,hf1] at h1
    simp [contract,hg0,hg1] at h2
    exact ⟨(angleClass_zero_iff A).mp h2,(angleClass_zero_iff C).mp h1⟩
  · right
    obtain ⟨r,hr⟩ := nonindependent_pair_ratio hc.ne' ha.ne' hi
    have hr' : 0<r := by
      have H : (0:ℝ)<r := pos_of_mul_pos_left (hr ▸ ha) hc.le
      exact_mod_cast H
    refine ⟨r,hr',hr,?_⟩
    obtain ⟨f,hf⟩ := singleton_coordinate hc.ne'
    have ha' : a=r•c := by simpa [Rat.smul_def] using hr
    have h1:=congrArg (contract f) hz
    have hfa : f a=r := by rw [ha',map_smul,hf,smul_eq_mul,mul_one]
    simp [contract,hfa,hf] at h1
    apply (angleClass_zero_iff _).mp
    rw [← Rat.smul_def,map_add,map_smul,h1]
theorem positive_rat_phase_relation {r : ℚ} (hr : 0<r) {A C : ℝ}
    (h : rationalPi ((r:ℝ)*A+C)) :
    ∃ m n : ℕ, 0<m ∧ 0<n ∧ (r:ℝ)=(m:ℝ)/n ∧
      ∃ k : ℕ, 0<k ∧ (Complex.exp ((A:ℂ)*I)^m*Complex.exp ((C:ℂ)*I)^n)^k=1 := by
  have hrn : 0<r.num := Rat.num_pos.mpr hr
  let m := r.num.toNat
  let n := r.den
  have hm : 0<m := by dsimp [m]; omega
  have hn : 0<n := r.den_pos
  have he : (r:ℝ)=(m:ℝ)/n := by
    have H : ((r.num:ℝ))/r.den=(r:ℝ) := by exact_mod_cast r.num_div_den
    have Hm : (m:ℝ)=(r.num:ℝ) := by
      have he : (m:ℤ)=r.num := Int.toNat_of_nonneg hrn.le
      exact_mod_cast he
    rw [Hm,H]
  refine ⟨m,n,hm,hn,he,?_⟩
  have hrat : rationalPi ((m:ℝ)*A+(n:ℝ)*C) := by
    obtain ⟨q,hq⟩:=h
    refine ⟨n*q,?_⟩
    push_cast
    have hn0 : (n:ℝ)≠0 := by exact_mod_cast hn.ne'
    rw [he] at hq
    field_simp at hq
    linear_combination hq
  have H:=rationalPi_phase _ hrat
  have E : Complex.exp ((A:ℂ)*I)^m*Complex.exp ((C:ℂ)*I)^n =
      Complex.exp ((((m:ℝ)*A+(n:ℝ)*C:ℝ):ℂ)*I) := by
    rw [← Complex.exp_nat_mul,← Complex.exp_nat_mul,← Complex.exp_add]
    congr 1
    push_cast
    ring
  rw [E]
  exact H
end Orthoscheme
#print axioms Orthoscheme.two_term_tensor_angles
#print axioms Orthoscheme.positive_rat_phase_relation
