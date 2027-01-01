import PadicCard
import GlobalOdd
import Mathlib.Analysis.SpecialFunctions.Log.Basic
noncomputable section
namespace Orthoscheme
def logNormValue {K:Type*} [NormedField K] (p:ℕ) (x:K) : WithTop ℝ := by
  classical
  exact if x=0 then ⊤ else ((-Real.log ‖x‖ / Real.log p:ℝ):WithTop ℝ)
theorem logNormValue_mono {K:Type*} [NormedField K] {p:ℕ} (hp:1<p) {x y:K}
    (hx:x≠0) (hy:y≠0) (h:‖x‖≤‖y‖) : logNormValue p y≤logNormValue p x := by
  classical
  rw [logNormValue,if_neg hy,logNormValue,if_neg hx]
  apply WithTop.coe_le_coe.mpr
  have hp' : (1:ℝ)<p := by exact_mod_cast hp
  have H := Real.log_le_log (norm_pos_iff.mpr hx) h
  exact div_le_div_of_nonneg_right (neg_le_neg H) (Real.log_pos hp').le
def logNormValuation {K:Type*} [NormedField K] (p:ℕ) (hp:1<p)
    (hNA:IsNonarchimedean (norm:K→ℝ)) : AddValuation K (WithTop ℝ) := by
  classical
  exact AddValuation.of (logNormValue p) (by simp [logNormValue]) (by simp [logNormValue]) (fun x y => by
    by_cases hx:x=0
    · simp [hx,logNormValue]
    by_cases hy:y=0
    · simp [hy,logNormValue]
    by_cases hxy:x+y=0
    · simp [hxy,logNormValue]
    have h := hNA x y
    rcases le_total ‖x‖ ‖y‖ with h1|h1
    · rw [max_eq_right h1] at h
      exact (min_le_right _ _).trans (logNormValue_mono hp hxy hy h)
    · rw [max_eq_left h1] at h
      exact (min_le_left _ _).trans (logNormValue_mono hp hxy hx h)) (fun x y => by
    by_cases hx:x=0
    · simp [hx,logNormValue]
    by_cases hy:y=0
    · simp [hy,logNormValue]
    rw [logNormValue,if_neg (mul_ne_zero hx hy),logNormValue,if_neg hx,logNormValue,if_neg hy,← WithTop.coe_add]
    congr 1
    rw [norm_mul,Real.log_mul (norm_pos_iff.mpr hx).ne' (norm_pos_iff.mpr hy).ne']
    ring)
theorem padic_algcl_norm_nat (p:ℕ) [Fact p.Prime] {n:ℕ} (hn:n≠0) :
    ‖(n:PadicAlgCl p)‖=(p:ℝ)^(-(padicValNat p n:ℤ)) := by
  rw [← map_natCast (algebraMap (Padic p) (PadicAlgCl p)),PadicAlgCl.norm_extends,
    show (n:Padic p)=((n:ℚ):Padic p) by norm_cast,Padic.eq_padicNorm,padicNorm.eq_zpow_of_nonzero (by exact_mod_cast hn)]
  push_cast
  rw [padicValRat.of_nat]
theorem normalized_places_exist : AllNormalizedPlaces := by
  classical
  intro p hp
  letI : Fact p.Prime := ⟨hp⟩
  obtain ⟨e⟩ := complex_padic_algcl_equiv p
  let v := logNormValuation p hp.one_lt (PadicAlgCl.isNonarchimedean p)
  let w := v.comap e.toRingHom
  refine ⟨w,?_⟩
  intro n hn
  have hp' : (1:ℝ)<p := by exact_mod_cast hp.one_lt
  have hlog := Real.log_pos hp'
  have hnorm := padic_algcl_norm_nat p hn
  change ((if e (n:ℂ)=0 then ⊤ else ((-Real.log ‖e (n:ℂ)‖ / Real.log p:ℝ):WithTop ℝ))).untop₀=_
  rw [map_natCast,if_neg (by exact_mod_cast hn),WithTop.untop₀_coe,hnorm,Real.log_zpow]
  simp only [Int.cast_neg,Int.cast_natCast]
  field_simp
end Orthoscheme
#print axioms Orthoscheme.logNormValue
#print axioms Orthoscheme.logNormValue_mono
#print axioms Orthoscheme.logNormValuation
#print axioms Orthoscheme.padic_algcl_norm_nat
#print axioms Orthoscheme.normalized_places_exist
