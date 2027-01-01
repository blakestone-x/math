import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.Algebra.Polynomial.Splits
import Mathlib.Algebra.Field.Subfield.Basic
import Mathlib.Tactic
namespace Kummer
noncomputable section
open Classical Polynomial
variable {K E : Type*} [Field K] [Field E] (φ : K→+*E)
/-- Power membership at a gcd follows from actual Bezout exponents in a subfield. -/
theorem pow_gcd_mem (S : Subfield E) {x : E} (hx : x≠0) {m r : ℕ}
    (hm : x^m∈S) (hr : x^r∈S) : x^(m.gcd r)∈S := by
  rw [←zpow_natCast,Nat.gcd_eq_gcd_ab,zpow_add₀ hx,zpow_mul,zpow_mul,zpow_natCast,zpow_natCast]
  exact S.mul_mem (S.zpow_mem hm _) (S.zpow_mem hr _)
/-- If X^m−1 splits in K, every mth root of unity in the extension belongs to K. -/
theorem unity_mem_range {m : ℕ} (hm : 0<m) (hs : ((X:K[X])^m-1).Splits) {z : E} (hz : z^m=1) : z∈φ.fieldRange := by
  have hp : ((X:K[X])^m-1)≠0 := by
    have hmon := monic_X_pow_sub_C (1:K) hm.ne'
    simpa using hmon.ne_zero
  apply RingHom.mem_fieldRange.mpr
  apply hs.mem_range_of_isRoot hp
  simp [Polynomial.IsRoot,hz]
/-- Quotient of two binomial roots is in the ground field. -/
theorem ratio_mem_range {m : ℕ} (hm : 0<m) (hs : ((X:K[X])^m-1).Splits) {β : K} {ξ z : E}
    (hξ : ξ^m=φ β) (hz : z^m=φ β) (hβ : β≠0) : z/ξ∈φ.fieldRange := by
  apply unity_mem_range φ hm hs
  rw [div_pow,hz,hξ]
  exact div_self ((_root_.map_ne_zero φ).mpr hβ)
/-- Product of roots of a nonzero ground-field polynomial lies in the ground field. -/
theorem root_prod_mem_range (f : K[X]) (hf : f≠0) (hs : (f.map φ).Splits) :
    (f.map φ).roots.prod∈φ.fieldRange := by
  have h0 := hs.coeff_zero_eq_leadingCoeff_mul_prod_roots
  rw [Polynomial.coeff_map,Polynomial.natDegree_map,Polynomial.leadingCoeff_map_of_injective φ.injective] at h0
  let a : K := (-1)^f.natDegree*f.leadingCoeff
  have ha : φ a≠0 := (_root_.map_ne_zero φ).mpr (mul_ne_zero (pow_ne_zero _ (neg_ne_zero.mpr one_ne_zero)) (leadingCoeff_ne_zero.mpr hf))
  have he : (f.map φ).roots.prod=φ (f.coeff 0/a) := by
    rw [map_div₀,eq_div_iff ha]
    unfold a
    rw [map_mul,map_pow,map_neg,map_one,mul_comm]
    exact h0.symm
  rw [he]
  exact φ.mem_fieldRange_self _
/-- Direct constant-term mechanism: any nonzero factor of the binomial forces the root raised to the factor degree into K. -/
theorem pow_factor_degree_mem {m : ℕ} (hm : 0<m) (hs : ((X:K[X])^m-1).Splits) {β : K} (hβ : β≠0)
    {ξ : E} (hξ : ξ^m=φ β) (f : K[X]) (hf : f≠0) (hfs : (f.map φ).Splits) (hfd : f∣(X:K[X])^m-C β) :
    ξ^f.natDegree∈φ.fieldRange := by
  have hξ0 : ξ≠0 := fun h=>((_root_.map_ne_zero φ).mpr hβ) (by rw [←hξ,h,zero_pow hm.ne'])
  let rs := (f.map φ).roots
  have hcard : rs.card=f.natDegree := by rw [←Polynomial.natDegree_map φ,hfs.natDegree_eq_card_roots]
  have hr : ∀ z∈rs,z^m=φ β := by
    intro z hz
    have hzroot : (f.map φ).IsRoot z := (mem_roots (map_ne_zero hf)).mp hz
    have hd : f.map φ ∣ (X:E[X])^m-C (φ β) := by
      simpa using map_dvd φ hfd
    obtain ⟨g,hg⟩ := hd
    have hh : ((X:E[X])^m-C (φ β)).IsRoot z := by
      unfold Polynomial.IsRoot at hzroot ⊢
      rw [hg,eval_mul,hzroot,zero_mul]
    simpa [Polynomial.IsRoot,sub_eq_zero] using hh
  have hdprod : (rs.map fun z=>z/ξ).prod∈φ.fieldRange := by
    apply φ.fieldRange.multiset_prod_mem
    intro y hy
    obtain ⟨z,hz,rfl⟩ := Multiset.mem_map.mp hy
    exact ratio_mem_range φ hm hs hξ (hr z hz) hβ
  have hdprod_eq : (rs.map fun z=>z/ξ).prod=rs.prod/ξ^f.natDegree := by
    rw [Multiset.prod_map_div]
    simp [hcard]
  have hprod : rs.prod∈φ.fieldRange := root_prod_mem_range φ f hf hfs
  have hrs : rs.prod≠0 := by
    apply Multiset.prod_ne_zero
    intro hz
    have hh := hr 0 hz
    rw [zero_pow hm.ne'] at hh
    exact ((_root_.map_ne_zero φ).mpr hβ) hh.symm
  rw [hdprod_eq] at hdprod
  have hh := φ.fieldRange.div_mem hprod hdprod
  have he : rs.prod/(rs.prod/ξ^f.natDegree)=ξ^f.natDegree := by field_simp [hrs,pow_ne_zero _ hξ0]
  rwa [he] at hh
/-- GCD version of the lemma, stronger in form and without needing Galois orbit counting. -/
theorem binomial_factor_power_gcd [IsAlgClosed E] (φ : K→+*E) {m : ℕ} (hm : 0<m) (hs : ((X:K[X])^m-1).Splits)
    {β : K} (hβ : β≠0) (f : K[X]) (hf : f≠0) (hfd : f∣(X:K[X])^m-C β) :
    ∃ γ : K,γ^(m/(m.gcd f.natDegree))=β := by
  obtain ⟨ξ,hξ⟩ := IsAlgClosed.exists_pow_nat_eq (φ β) hm
  have hξ0 : ξ≠0 := fun h=>((_root_.map_ne_zero φ).mpr hβ) (by rw [←hξ,h,zero_pow hm.ne'])
  have hr := pow_factor_degree_mem φ hm hs hβ hξ f hf (IsAlgClosed.splits _) hfd
  have hm' : ξ^m∈φ.fieldRange := by rw [hξ]; exact φ.mem_fieldRange_self _
  obtain ⟨γ,hγ⟩ := RingHom.mem_fieldRange.mp (pow_gcd_mem φ.fieldRange hξ0 hm' hr)
  refine ⟨γ,φ.injective ?_⟩
  rw [map_pow,hγ,←pow_mul,Nat.mul_div_cancel' (Nat.gcd_dvd_left m f.natDegree),hξ]
/-- Exact source Lemma 5: the rational degree ratio a/b forces a bth power. -/
theorem binomial_factor_power [IsAlgClosed E] (φ : K→+*E) {m a b : ℕ} (hm : 0<m) (ha : 0<a) (hab : a<b)
    (hcop : Nat.Coprime a b) (hs : ((X:K[X])^m-1).Splits) {β : K} (hβ : β≠0) (f : K[X]) (hf : f≠0)
    (hfd : f∣(X:K[X])^m-C β) (hdegree : f.natDegree*b=a*m) : ∃ γ : K,γ^b=β := by
  have hb : 0<b := ha.trans hab
  have hbdvd : b∣m := hcop.symm.dvd_of_dvd_mul_left (show b∣a*m from ⟨f.natDegree,by rw [←hdegree,mul_comm]⟩)
  obtain ⟨d,hd⟩ := hbdvd
  have hdpos : 0<d := by rw [hd] at hm; exact Nat.pos_of_mul_pos_left hm
  have hdeg : f.natDegree=a*d := by
    apply Nat.eq_of_mul_eq_mul_right hb
    rw [hdegree,hd]; ring
  obtain ⟨γ,hγ⟩ := binomial_factor_power_gcd φ hm hs hβ f hf hfd
  refine ⟨γ,?_⟩
  rw [hd,hdeg,Nat.gcd_mul_right,hcop.symm.gcd_eq_one,one_mul,Nat.mul_div_cancel _ hdpos] at hγ
  exact hγ
end
end Kummer

#print axioms Kummer.pow_gcd_mem
#print axioms Kummer.unity_mem_range
#print axioms Kummer.ratio_mem_range
#print axioms Kummer.root_prod_mem_range
#print axioms Kummer.pow_factor_degree_mem
#print axioms Kummer.binomial_factor_power_gcd
#print axioms Kummer.binomial_factor_power
