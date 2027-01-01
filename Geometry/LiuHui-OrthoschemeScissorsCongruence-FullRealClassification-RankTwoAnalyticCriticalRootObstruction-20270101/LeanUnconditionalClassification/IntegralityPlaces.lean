import EdgeSinePlace
import Mathlib.FieldTheory.Extension
import Mathlib.FieldTheory.Minpoly.IsIntegrallyClosed
import Mathlib.Algebra.Polynomial.Splits
import Mathlib.NumberTheory.Niven
noncomputable section
namespace Orthoscheme
def valuationNonnegativeRing (v:AddValuation ℂ (WithTop ℝ)) : Subring ℂ where
  carrier := {x | 0≤v x}
  zero_mem' := by simp
  one_mem' := by simp
  add_mem' ha hb := v.map_le_add ha hb
  neg_mem' ha := by simpa using ha
  mul_mem' ha hb := by
    change 0≤v (_*_)
    rw [v.map_mul]
    exact add_nonneg ha hb
theorem rational_all_places_integer {q:ℚ} (hplaces:AllNormalizedPlaces)
    (h : ∀ p:ℕ, p.Prime → ∀ v:AddValuation ℂ (WithTop ℝ), NormalizedPlace p v → 0≤v (q:ℂ)) :
    ∃ a:ℤ, (a:ℚ)=q := by
  by_cases hq : q=0
  · exact ⟨0,by simp [hq]⟩
  let t:=|q|
  have ht : 0<t := abs_pos.mpr hq
  have hden : t.den=1 := by
    by_contra H
    obtain ⟨p,hp,hpdiv⟩:=Nat.exists_prime_and_dvd H
    obtain ⟨v,hv⟩:=hplaces p hp
    have ht0 : (t:ℂ)≠0 := by exact_mod_cast ht.ne'
    have hvt : 0≤v (t:ℂ) := by
      dsimp [t]
      rcases le_or_gt 0 q with hq|hq
      · rw [abs_of_nonneg hq]; exact h p hp v hv
      · rw [abs_of_neg hq,Rat.cast_neg,v.map_neg]; exact h p hp v hv
    rw [← val_coe v ht0] at hvt
    have hr : 0≤val v (t:ℂ) := by exact_mod_cast hvt
    rw [normalized_rat_value hv ht,padicValRat_def] at hr
    have hcop := t.reduced
    have hnum : ¬p∣t.num.natAbs := by
      intro hp'
      have H:=Nat.dvd_gcd hp' hpdiv
      rw [hcop.gcd_eq_one] at H
      have := Nat.le_of_dvd (by norm_num : 0<1) H
      have := hp.two_le
      omega
    letI : Fact p.Prime := ⟨hp⟩
    have hvnum : padicValInt p t.num=0 := by
      unfold padicValInt
      rw [padicValNat.eq_zero_of_not_dvd hnum]
    have hvden : 0<padicValNat p t.den := Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero t.den_pos.ne').mp hpdiv)
    rw [hvnum] at hr
    have hvden' : (0:ℝ)<padicValNat p t.den := by exact_mod_cast hvden
    have hI : (0:ℤ)≤(0:ℤ)-(padicValNat p t.den:ℤ) := by exact_mod_cast hr
    omega
  have htint : (t.num:ℚ)=t := by
    rw [← t.num_div_den,hden]
    norm_num
  rcases le_or_gt 0 q with hq'|hq'
  · refine ⟨t.num,?_⟩
    simpa [t,abs_of_nonneg hq'] using htint
  · refine ⟨-t.num,?_⟩
    push_cast
    rw [htint]
    simp [t,abs_of_neg hq']
theorem numberfield_integral_from_places {K:Type*} [Field K] [NumberField K] {x:K}
    (hplaces:AllNormalizedPlaces)
    (h : ∀ p:ℕ, p.Prime → ∀ v:AddValuation ℂ (WithTop ℝ), NormalizedPlace p v →
      ∀ σ:K→+*ℂ, 0≤v (σ x)) : IsIntegral ℤ x := by
  let P:=minpoly ℚ x
  have hP : P.Monic := minpoly.monic (Algebra.IsIntegral.isIntegral x)
  have hcoeff : ∀ i:ℕ, ∃ a:ℤ, (a:ℚ)=P.coeff i := by
    intro i
    apply rational_all_places_integer hplaces
    intro p hp v hv
    let R:=valuationNonnegativeRing v
    let Q:=P.map (algebraMap ℚ ℂ)
    have hQ : Q.Monic := hP.map _
    have hsplit : Q.Splits := IsAlgClosed.splits _
    have hroots : ∀ y∈Q.roots, y∈R.subtype.range := by
      intro y hy
      have hroot : y ∈ P.rootSet ℂ := by
        rw [Polynomial.mem_rootSet_of_ne hP.ne_zero]
        have HH := (Polynomial.mem_roots'.mp hy).2
        change Q.eval y=0 at HH
        rw [← Polynomial.eval_map_algebraMap]
        exact HH
      have H := Algebra.IsAlgebraic.range_eval_eq_rootSet_minpoly_of_splits ℂ (F:=ℚ) (K:=K)
        (fun _ => IsAlgClosed.splits _) x
      change _ = P.rootSet ℂ at H
      rw [← H] at hroot
      obtain ⟨σ,hσ⟩:=hroot
      exact ⟨⟨y,hσ ▸ h p hp v hv σ.toRingHom⟩,rfl⟩
    have hlifts := hsplit.mem_lift_of_roots_mem_range hQ R.subtype hroots
    obtain ⟨a,ha⟩ := (Polynomial.lifts_iff_coeff_lifts (f:=R.subtype) Q).mp hlifts i
    change (a:ℂ)=Q.coeff i at ha
    rw [Polynomial.coeff_map] at ha
    change (a:ℂ)=(P.coeff i:ℂ) at ha
    exact ha ▸ a.property
  have hPl : P ∈ Polynomial.lifts (algebraMap ℤ ℚ) := (Polynomial.lifts_iff_coeff_lifts P).mpr hcoeff
  obtain ⟨Pz,hPz⟩ := (Polynomial.mem_lifts P).mp hPl
  have hzM : Pz.Monic := by
    apply (Function.Injective.monic_map_iff (FaithfulSMul.algebraMap_injective ℤ ℚ)).mpr
    rw [hPz]
    exact hP
  refine ⟨Pz,hzM,?_⟩
  change Polynomial.aeval x Pz=0
  rw [← Polynomial.aeval_map_algebraMap ℚ,hPz]
  exact minpoly.aeval ℚ x
end Orthoscheme
#print axioms Orthoscheme.valuationNonnegativeRing
#print axioms Orthoscheme.rational_all_places_integer
#print axioms Orthoscheme.numberfield_integral_from_places
