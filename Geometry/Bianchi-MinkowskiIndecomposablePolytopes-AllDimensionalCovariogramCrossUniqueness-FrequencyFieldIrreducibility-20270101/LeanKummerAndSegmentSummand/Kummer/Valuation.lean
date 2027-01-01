import Kummer.Binomial
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.Algebra.Group.TypeTags.Basic
namespace Kummer
noncomputable section
open Classical Polynomial
variable {K : Type*} [Field K]
/-- A discrete valuation on the multiplicative group with value ±1 detects non-powers. -/
theorem no_power_of_simple_value (v : Kˣ→*Multiplicative ℤ) (β : Kˣ)
    (hv : (v β).toAdd=1∨(v β).toAdd= -1) {b : ℕ} (hb : 1<b) : ¬∃ γ : Kˣ,γ^b=β := by
  rintro ⟨γ,he⟩
  have h := congrArg (fun x : Kˣ=>(v x).toAdd) he
  change (v (γ^b)).toAdd=(v β).toAdd at h
  rw [map_pow,toAdd_pow,nsmul_eq_mul] at h
  rcases hv with h'|h' <;> rw [h'] at h
  all_goals
    by_cases hh : 0≤(v γ).toAdd
    · by_cases hz : (v γ).toAdd=0
      · simp [hz] at h
      · have hge : 1≤(v γ).toAdd := by omega
        nlinarith
    · have hle : (v γ).toAdd≤ -1 := by omega
      nlinarith
/-- A simple valuation at a coefficient ratio rules out every nontrivial binomial factor. -/
theorem irreducible_binomial_simple_value (v : Kˣ→*Multiplicative ℤ) (β : Kˣ)
    (hv : (v β).toAdd=1∨(v β).toAdd= -1) {m : ℕ} (hm : 0<m) (hs : ((X:K[X])^m-1).Splits) :
    Irreducible ((X:K[X])^m-C (β:K)) := by
  let p : K[X] := X^m-C (β:K)
  have hp : p.Monic := monic_X_pow_sub_C _ hm.ne'
  have hdeg : p.natDegree=m := natDegree_X_pow_sub_C
  have hp1 : p≠1 := by intro he; rw [he,natDegree_one] at hdeg; omega
  rw [←show p=(X:K[X])^m-C (β:K) from rfl,hp.irreducible_iff_lt_natDegree_lt hp1]
  intro f h1 h2 hfd
  have hf : f≠0 := h1.ne_zero
  obtain ⟨hpos,hle⟩ := Finset.mem_Ioc.mp h2
  have hlt : f.natDegree<m := hle.trans_lt (by rw [hdeg]; exact Nat.div_lt_self hm (by decide))
  obtain ⟨γ,hγ⟩ := binomial_factor_power_gcd (algebraMap K (AlgebraicClosure K)) hm hs β.ne_zero f hf hfd
  let g := m.gcd f.natDegree
  let b := m/g
  have hg : g≤f.natDegree := Nat.gcd_le_right _ hpos
  have hd : g*b=m := Nat.mul_div_cancel' (Nat.gcd_dvd_left m f.natDegree)
  have hb : 1<b := by
    by_contra! h
    have hh : g*b≤g*1 := Nat.mul_le_mul_left _ h
    rw [mul_one,hd] at hh
    omega
  have hg0 : γ≠0 := by intro he; rw [he,zero_pow (by omega : b≠0)] at hγ; exact β.ne_zero hγ.symm
  let γu : Kˣ := Units.mk0 γ hg0
  have hu : γu^b=β := by apply Units.ext; exact hγ
  exact no_power_of_simple_value v β hv hb ⟨γu,hu⟩
end
end Kummer

#print axioms Kummer.no_power_of_simple_value
#print axioms Kummer.irreducible_binomial_simple_value
