import EdgePrimeCandidate
import CubeCandidate
import PrimeArch
import IntegralityPlaces
noncomputable section
namespace Orthoscheme
open Complex Polynomial
theorem field_primitive_conjugate {K:Type*} [Field K] [NumberField K] {x:K} {N:ℕ}
    (hN:0<N) (hx:IsPrimitiveRoot x N) :
    ∃ σ:K→+*ℂ, σ x=Complex.exp (2*(Real.pi:ℂ)*I/N) := by
  let w := Complex.exp (2*(Real.pi:ℂ)*I/N)
  have hw : IsPrimitiveRoot w N := Complex.isPrimitiveRoot_exp N hN.ne'
  have hroot : aeval w (minpoly ℚ x)=0 := by
    rw [← cyclotomic_eq_minpoly_rat hx hN,cyclotomic_eq_minpoly_rat hw hN]
    exact minpoly.aeval ℚ w
  obtain ⟨σ,hσ⟩ := IntermediateField.exists_algHom_of_splits_of_aeval (F:=ℚ) (E:=K) (K:=ℂ)
    (fun y => ⟨Algebra.IsIntegral.isIntegral y, IsAlgClosed.splits _⟩) hroot
  exact ⟨σ.toRingHom,hσ⟩
theorem phase_sine_square_standard {N:ℕ} (_hN:0<N) :
    (2-csum (Complex.exp (2*(Real.pi:ℂ)*I/N)))/4=(Real.sin (Real.pi/N)^2:ℂ) := by
  rw [show 2*(Real.pi:ℂ)*I/N=(2*((Real.pi/N:ℝ):ℂ))*I by push_cast; ring,csum_exp,Complex.cos_two_mul]
  have H:=Complex.sin_sq_add_cos_sq ((Real.pi/N:ℝ):ℂ)
  rw [Complex.ofReal_sin]
  rw [show Complex.cos ((Real.pi/N:ℝ):ℂ)^2=1-Complex.sin ((Real.pi/N:ℝ):ℂ)^2 by linear_combination H]
  ring
theorem numberfield_edge_phase_rigidity {K:Type*} [Field K] [NumberField K]
    {x y z:K} {N m n:ℕ} {r:ℚ} (hN:2<N) (hx:IsPrimitiveRoot x N)
    (hy:y≠0) (hz:z≠0) (hr:0<r) (hr1:r<1) (hm:0<m) (hn:0<n) (hmn:r=(m:ℚ)/n)
    (hyrel:let S:K := (2-csum x)/4; csum y=2-4*(S-(r:K)^2)/(S*(1-(r:K)^2)))
    (hzrel:let S:K := (2-csum x)/4; csum z=4*(S-(r:K)^2)/(1-(r:K)^2)-2)
    (hphase:∃ k:ℕ,0<k ∧ (y^m*z^n)^k=1)
    (σ0:K→+*ℂ) (hyim:0<(σ0 y).im) (hzim:0<(σ0 z).im)
    (hplaces:AllNormalizedPlaces) :
    (∃ k:ℕ,0<k ∧ y^k=1) ∧ (∃ k:ℕ,0<k ∧ z^k=1) := by
  have hmn' : (r:ℝ)=(m:ℝ)/n := by simpa using congrArg (fun q:ℚ => (q:ℝ)) hmn
  have xprops : ∀ σ:K→+*ℂ, IsPrimitiveRoot (σ x) N ∧ σ x≠1 ∧ σ x≠-1 := by
    intro σ
    have hp : IsPrimitiveRoot (σ x) N := hx.map_of_injective σ.injective
    refine ⟨hp,?_,?_⟩
    · intro he
      have H := hp.dvd_of_pow_eq_one 1 (by rw [he,one_pow])
      have := Nat.le_of_dvd (by norm_num : 0<1) H
      omega
    · intro he
      have H := hp.dvd_of_pow_eq_one 2 (by rw [he]; norm_num)
      have := Nat.le_of_dvd (by norm_num : 0<2) H
      omega
  have phaseprops : ∀ σ:K→+*ℂ, 
      (let S:ℂ := (2-csum (σ x))/4; csum (σ y)=2-4*(S-(r:ℂ)^2)/(S*(1-(r:ℂ)^2))) ∧
      (let S:ℂ := (2-csum (σ x))/4; csum (σ z)=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2) ∧
      (∃ k:ℕ,0<k ∧ ((σ y)^m*(σ z)^n)^k=1) := by
    intro σ
    refine ⟨?_,?_,?_⟩
    · dsimp only at hyrel ⊢
      simpa [csum,map_ofNat] using congrArg σ hyrel
    · dsimp only at hzrel ⊢
      simpa [csum,map_ofNat] using congrArg σ hzrel
    · obtain ⟨k,hk,h⟩:=hphase
      exact ⟨k,hk,by simpa using congrArg σ h⟩
  have arch : ∀ σ:K→+*ℂ, ∃ S:ℝ, (S:ℂ)=(2-csum (σ x))/4 ∧ (r:ℝ)^2≤S ∧ ‖σ y‖=1 ∧ ‖σ z‖=1 := by
    intro σ
    obtain ⟨hPrim,hx1,hxm⟩:=xprops σ
    obtain ⟨hY,hZ,hP⟩:=phaseprops σ
    exact edge_root_phase_conjugate ⟨N,by omega,hPrim.pow_eq_one⟩ hx1 hxm hr hr1 hm hn hmn'
      ((map_ne_zero σ).mpr hy) ((map_ne_zero σ).mpr hz) hY hZ hP
  have finite : ∀ p:ℕ, p.Prime → ∀ v:AddValuation ℂ (WithTop ℝ), NormalizedPlace p v →
      ∀ σ:K→+*ℂ, val v (σ y)=0 ∧ val v (σ z)=0 := by
    intro p hp v hv σ
    obtain ⟨hPrim,hx1,hxm⟩:=xprops σ
    obtain ⟨hY,hZ,hP⟩:=phaseprops σ
    have hY0 : σ y≠0 := (map_ne_zero σ).mpr hy
    have hZ0 : σ z≠0 := (map_ne_zero σ).mpr hz
    have Hzero := (val_ratio_of_phase (v:=v) hY0 hZ0 hm hn hP).2
    suffices hYv : val v (σ y)=0 from ⟨hYv,Hzero.mp hYv⟩
    by_contra hYv
    let S:ℂ := (2-csum (σ x))/4
    have hcos : 2+csum (σ z)=S*(2-csum (σ y)) := by
      change csum (σ y)=2-4*(S-(r:ℂ)^2)/(S*(1-(r:ℂ)^2)) at hY
      change csum (σ z)=4*(S-(r:ℂ)^2)/(1-(r:ℂ)^2)-2 at hZ
      obtain ⟨T,hT,hbound,_,_⟩ := arch σ
      have hT0 : 0<T := (sq_pos_of_ne_zero (by exact_mod_cast hr.ne')).trans_le hbound
      have hS0 : S≠0 := by change (2-csum (σ x))/4≠0; rw [← hT]; exact_mod_cast hT0.ne'
      have hden : 1-(r:ℂ)^2≠0 := by exact_mod_cast (show (1:ℚ)-r^2≠0 by nlinarith)
      rw [hY,hZ]
      field_simp
      ring
    obtain ⟨hp2,hNp,hrp⟩:=edge_nonunit_forces_prime_candidate hp hv hN hPrim hY0 hZ0 hr hr1 hm hn hmn
      (rfl : S=(2-csum (σ x))/4) hcos hZ hP hYv
    by_cases hp3 : p=3
    · have hrhalf : r=1/2 := by rw [hrp,hp3]; norm_num
      have hnm : n=2*m := by
        rw [hrhalf] at hmn
        have H : (2:ℚ)*m=n := by field_simp at hmn; linarith
        exact_mod_cast H.symm
      obtain ⟨hY,hZ,hP⟩:=phaseprops σ0
      rw [hrhalf] at hY hZ
      push_cast at hY hZ
      obtain ⟨T,hT,hTr,hyn,hzn⟩:=arch σ0
      have hx3 : IsPrimitiveRoot (σ0 x) 3 := by rw [← hp3,← hNp]; exact (xprops σ0).1
      exact cube_candidate_impossible hx3 hyn hzn hyim hzim hm hnm hY hZ hP
    · have hp5 : 5≤p := by
        have := hp.two_le
        have h4 : p≠4 := by intro he; rw [he] at hp; norm_num at hp
        omega
      obtain ⟨σ',hσ'⟩:=field_primitive_conjugate (by omega : 0<N) hx
      obtain ⟨T,hT,hTr,_,_⟩:=arch σ'
      rw [hσ',phase_sine_square_standard (by omega : 0<N)] at hT
      have hT' : T=Real.sin (Real.pi/N)^2 := by exact_mod_cast hT
      rw [hT',hNp] at hTr
      have hrp' : (r:ℝ)=((p:ℝ)-1)/((p:ℝ)+1) := by rw [hrp]; push_cast [Nat.cast_sub (by omega : 1≤p)]; rfl
      exact prime_candidate_large_impossible hp5 hrp' hTr
  have integralY : IsIntegral ℤ y := numberfield_integral_from_places hplaces (fun p hp v hv σ => by
    rw [← val_coe v ((map_ne_zero σ).mpr hy),(finite p hp v hv σ).1,WithTop.coe_zero])
  have integralZ : IsIntegral ℤ z := numberfield_integral_from_places hplaces (fun p hp v hv σ => by
    rw [← val_coe v ((map_ne_zero σ).mpr hz),(finite p hp v hv σ).2,WithTop.coe_zero])
  constructor
  · obtain ⟨k,hk,h⟩:=NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ integralY (fun σ => (arch σ).choose_spec.2.2.1)
    exact ⟨k,hk,h⟩
  · obtain ⟨k,hk,h⟩:=NumberField.Embeddings.pow_eq_one_of_norm_eq_one K ℂ integralZ (fun σ => (arch σ).choose_spec.2.2.2)
    exact ⟨k,hk,h⟩
end Orthoscheme
#print axioms Orthoscheme.field_primitive_conjugate
#print axioms Orthoscheme.phase_sine_square_standard
#print axioms Orthoscheme.numberfield_edge_phase_rigidity
