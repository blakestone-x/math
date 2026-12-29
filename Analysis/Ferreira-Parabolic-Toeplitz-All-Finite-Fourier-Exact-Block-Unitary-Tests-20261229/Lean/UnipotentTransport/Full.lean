import Mathlib.Tactic
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.RingTheory.Nilpotent.Lemmas

namespace UnipotentTransportFormal

section Observed
variable {E F : Type*} [AddCommGroup E] [Module ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

def obs (T : Module.End ℝ E) (O : E →ₗ[ℝ] F) (x : E) (n : ℕ) : F :=
    O ((T^n) x)

theorem obs_diff (T : Module.End ℝ E) (O : E →ₗ[ℝ] F) (x : E) (n : ℕ) :
    obs T O ((T-1) x) n = obs T O x (n+1) - obs T O x n := by
  unfold obs
  simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub, pow_succ, Module.End.mul_apply]

theorem constant_diff (f : ℕ → F) (z : F) (h : ∀ n, f (n+1)-f n=z) :
    ∀ n, f n-f 0 = (n:ℝ) • z := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hn := h n
    rw [Nat.cast_succ, add_smul, one_smul]
    calc
      f (n+1)-f 0 = (f n-f 0)+(f (n+1)-f n) := by abel
      _ = (n:ℝ) • z+z := by rw [ih,hn]

theorem bounded_constant_diff (f : ℕ → F) (z : F) (C : ℝ)
    (h : ∀ n, f (n+1)-f n=z) (hb : ∀ n, ‖f n‖ ≤ C) :
    z=0 := by
  by_contra hn
  have hp : 0 < ‖z‖ := norm_pos_iff.mpr hn
  obtain ⟨n, hbig⟩ := exists_nat_gt (2*C/‖z‖)
  have hh := norm_sub_le (f n) (f 0)
  rw [constant_diff f z h n, norm_smul, Real.norm_of_nonneg (Nat.cast_nonneg n)] at hh
  have hstrict : 2*C < (n:ℝ)*‖z‖ := (div_lt_iff₀ hp).mp hbig
  linarith [hb n,hb 0]

theorem bounded_obs_nilpotent (T : Module.End ℝ E) (O : E →ₗ[ℝ] F)
    (k : ℕ) (x : E) (C : ℝ)
    (hk : ((T-1)^k) x=0) (hb : ∀ n, ‖obs T O x n‖≤C) :
    ∀ n, obs T O x n=obs T O x 0 := by
  induction k generalizing x C with
  | zero =>
    simp only [pow_zero, Module.End.one_apply] at hk
    simp [hk,obs]
  | succ k ih =>
    let y := (T-1) x
    have hy : ((T-1)^k) y=0 := by
      simpa only [pow_succ, Module.End.mul_apply] using hk
    have hby : ∀ n, ‖obs T O y n‖ ≤ 2*C := by
      intro n
      rw [show y=(T-1) x from rfl, obs_diff]
      exact (norm_sub_le _ _).trans (by linarith [hb (n+1),hb n])
    have hg := ih y (2*C) hy hby
    have hd : ∀ n, obs T O x (n+1)-obs T O x n=obs T O y 0 := by
      intro n
      rw [← obs_diff]
      exact hg n
    have hz := bounded_constant_diff _ _ C hd hb
    intro n
    have hh := constant_diff _ _ hd n
    rw [hz,smul_zero,sub_eq_zero] at hh
    exact hh
end Observed

section Ring
variable {A : Type*} [Ring A] [Algebra ℝ A]

def transport (a b : A) : Module.End ℝ A :=
  LinearMap.mulLeft ℝ a * LinearMap.mulRight ℝ b

theorem transport_apply (a b x : A) : transport a b x = a*x*b := by
  simp [transport, Module.End.mul_apply, mul_assoc]

theorem transport_powers (a b x : A) (n : ℕ) :
    (transport a b ^ n) x = a^n*x*b^n := by
  induction n with
  | zero => simp [Module.End.one_apply]
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply, transport_apply, ih,
      pow_succ',pow_succ]
    simp [mul_assoc]

theorem transport_unipotent (a b : A) (ha : IsNilpotent (a-1))
    (hb : IsNilpotent (b-1)) : IsNilpotent (transport a b-1) := by
  let L : Module.End ℝ A := LinearMap.mulLeft ℝ (a-1)
  let R : Module.End ℝ A := LinearMap.mulRight ℝ (b-1)
  have hL : IsNilpotent L := (LinearMap.isNilpotent_mulLeft_iff ℝ (a-1)).mpr ha
  have hR : IsNilpotent R := (LinearMap.isNilpotent_mulRight_iff ℝ (b-1)).mpr hb
  have hc : Commute L R := by
    show L*R=R*L
    ext x
    simp [L,R,Module.End.mul_apply,mul_assoc]
  have hLR : IsNilpotent (L*R) := hc.isNilpotent_mul_right hL
  have hcomm : Commute (L+R) (L*R) :=
    ((Commute.refl L).mul_right hc).add_left (hc.symm.mul_right (Commute.refl R))
  have hN := hcomm.isNilpotent_add (hc.isNilpotent_add hL hR) hLR
  have hEq : transport a b - 1 = L+R+L*R := by
    ext x
    simp only [LinearMap.sub_apply,transport_apply,Module.End.one_apply,
      LinearMap.add_apply,Module.End.mul_apply,L,R,LinearMap.mulLeft_apply,
      LinearMap.mulRight_apply]
    noncomm_ring
  exact hEq ▸ hN

omit [Algebra ℝ A] in
theorem inverse_unipotent (a b : A) (hab : a*b=1) (hba : b*a=1)
    (ha : IsNilpotent (a-1)) : IsNilpotent (b-1) := by
  have hcomm : Commute (a-1) (-b) := by
    show (a-1)*(-b)=(-b)*(a-1)
    simp [sub_mul,mul_sub,hab,hba]
    abel
  have h := hcomm.isNilpotent_mul_right ha
  have he : (a-1)*(-b)=b-1 := by simp [sub_mul,hab]
  rw [he] at h
  exact h
end Ring

section Matrices
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem bounded_matrix_transport (a b x : Matrix ι ι ℂ) (ha : IsNilpotent (a-1))
    (hb : IsNilpotent (b-1)) (C : ℝ)
    (hbound : ∀ n i j, ‖(a^n*x*b^n) i j‖ ≤ C) :
    ∀ n, a^n*x*b^n=x := by
  obtain ⟨k,hk⟩ := transport_unipotent a b ha hb
  intro n
  ext i j
  let O := Matrix.entryLinearMap ℝ ℂ i j
  have hobs : ∀ m, ‖obs (transport a b) O x m‖≤C := by
    intro m
    unfold obs
    rw [transport_powers]
    exact hbound m i j
  have hh : ((transport a b-1)^k) x=0 := by rw [hk]; rfl
  have h := bounded_obs_nilpotent (transport a b) O k x C hh hobs n
  unfold obs at h
  rw [transport_powers,transport_powers] at h
  simpa [O] using h

theorem exact_unipotent_intertwiner (a b bi x : Matrix ι ι ℂ)
    (ha : IsNilpotent (a-1)) (hb : IsNilpotent (b-1))
    (hbi : b*bi=1) (hib : bi*b=1) (C : ℝ)
    (hbound : ∀ n i j, ‖(a^n*x*bi^n) i j‖≤C) :
    (∀ n, a^n*x*bi^n=x) ∧ a*x=x*b := by
  have h := bounded_matrix_transport a bi x ha (inverse_unipotent b bi hbi hib hb) C hbound
  refine ⟨h, ?_⟩
  have h1 := h 1
  simp only [pow_one] at h1
  calc
    a*x = a*x*(bi*b) := by rw [hib,mul_one]
    _ = (a*x*bi)*b := by simp [mul_assoc]
    _ = x*b := by rw [h1]

end Matrices
end UnipotentTransportFormal

#print axioms UnipotentTransportFormal.obs_diff
#print axioms UnipotentTransportFormal.constant_diff
#print axioms UnipotentTransportFormal.bounded_constant_diff
#print axioms UnipotentTransportFormal.bounded_obs_nilpotent
#print axioms UnipotentTransportFormal.transport_apply
#print axioms UnipotentTransportFormal.transport_powers
#print axioms UnipotentTransportFormal.transport_unipotent
#print axioms UnipotentTransportFormal.inverse_unipotent
#print axioms UnipotentTransportFormal.bounded_matrix_transport
#print axioms UnipotentTransportFormal.exact_unipotent_intertwiner
