import ProjectiveTiling
import Mathlib.NumberTheory.JacobiSum.Basic
namespace GaussBounds
open scoped BigOperators
open Finset
variable {F Q Ξ : Type*} [Field F] [Fintype F] [DecidableEq F]
variable [AddCommGroup Q] [Fintype Q] [DecidableEq Q] [Fintype Ξ]
variable (D : FourierTriple.DualSystem (G := Q) (Ξ := Ξ))
include D in
/-- Exact density main-term estimate on any nonzero affine quotient fiber.
    All nontrivial powers of the multiplicative character are required to
    be nontrivial, i.e. it has exact order k. -/
theorem coset_density_bound_zero
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c : F) (hc : c ≠ 0) (π : F →+ Q)  :
    |(k:ℝ)*((cosetFiber χ c π 0).card:ℝ) - (((fiber π 0).erase 0).card:ℝ)| ≤
      ((k-1:ℕ):ℝ) * Real.sqrt (Fintype.card F) := by
  classical
  letI : NeZero k := ⟨hk.ne'⟩
  let z : Fin k := 0
  let f : Fin k → ℂ := fun j => mulCoeff χ c j * ∑ x ∈ fiber π 0, (χ^(j:ℕ)) x
  have hz : f z = (((fiber π 0).erase 0).card : ℂ) := by
    change mulCoeff χ c (0:ℕ) * ∑ x ∈ fiber π 0, (χ ^ (0:ℕ)) x = _
    simp only [mulCoeff,pow_zero,one_mul]
    have hzmem : (0:F)∈ fiber π 0 := by simp [fiber]
    have he := Finset.sum_erase_add (fiber π 0) (fun x:F=>(1:MulChar F ℂ) x) hzmem
    simp only [MulChar.map_zero,add_zero] at he
    rw [←he]
    calc
      _ = ∑ x ∈ (fiber π 0).erase 0, (1:ℂ) := by
        apply Finset.sum_congr rfl
        intro x hx
        exact MulChar.one_apply (isUnit_iff_ne_zero.mpr (Finset.mem_erase.mp hx).1)
      _ = _ := by simp
  have htotal : ∑ j, f j = (k : ℂ) * ((cosetFiber χ c π 0).card : ℂ) :=
    (coset_fiber_expansion χ k hk hχ c hc π 0).symm
  have hsep : (∑ j ∈ Finset.univ.erase z, f j) + (((fiber π 0).erase 0).card : ℂ) =
      (k:ℂ)*((cosetFiber χ c π 0).card:ℂ) := by
    rw [←hz,←htotal]
    exact Finset.sum_erase_add Finset.univ f (Finset.mem_univ z)
  have herr : ‖(k:ℂ)*((cosetFiber χ c π 0).card:ℂ) - (((fiber π 0).erase 0).card:ℂ)‖ ≤
      ((k-1:ℕ):ℝ) * Real.sqrt (Fintype.card F) := by
    rw [←hsep,add_sub_cancel_right]
    calc
      _ ≤ ∑ j ∈ Finset.univ.erase z, ‖f j‖ := norm_sum_le _ _
      _ ≤ ∑ j ∈ Finset.univ.erase z, Real.sqrt (Fintype.card F) := by
        apply Finset.sum_le_sum
        intro j hj
        have hne : (j:ℕ) ≠ 0 := by
          intro hh
          exact (Finset.mem_erase.mp hj).1 (Fin.ext hh)
        simp only [f,norm_mul,mulCoeff_norm χ c hc,one_mul]
        exact fiber_sum_norm_bound D _ (horder j hne) π 0
      _ = _ := by simp [Finset.card_erase_of_mem (Finset.mem_univ z), nsmul_eq_mul]
  exact_mod_cast herr

#print axioms coset_density_bound_zero

omit [DecidableEq F] in
theorem jacobi_conj (α β : MulChar F ℂ) :
    jacobiSum α⁻¹ β⁻¹ = (starRingEnd ℂ) (jacobiSum α β) := by
  simp only [jacobiSum,map_sum,map_mul,mulChar_inv_conj]
#print axioms jacobi_conj

omit [DecidableEq F] in
theorem jacobi_norm_bound (α β : MulChar F ℂ) (h: α≠1 ∨ β≠1) :
    ‖jacobiSum α β‖ ≤ Real.sqrt (Fintype.card F) := by
  have hcard : (1:ℝ)≤Real.sqrt (Fintype.card F) := by
    have hh : (1:ℝ)≤Fintype.card F := by exact_mod_cast (show 1≤Fintype.card F from Nat.le_of_lt Fintype.one_lt_card)
    simpa using Real.sqrt_le_sqrt hh
  by_cases ha : α=1
  · subst α
    rw [jacobiSum_one_nontrivial (h.resolve_left (not_not.mpr rfl))]
    simpa using hcard
  by_cases hb : β=1
  · subst β
    rw [jacobiSum_comm,jacobiSum_one_nontrivial ha]
    simpa using hcard
  by_cases hab : α*β=1
  · have hinv : β=α⁻¹ := by
      calc
        β = α⁻¹*(α*β) := by rw [←mul_assoc,inv_mul_cancel,one_mul]
        _ = α⁻¹ := by rw [hab,mul_one]
    rw [hinv,jacobiSum_nontrivial_inv ha,norm_neg,mulChar_norm_unit α (-1) (neg_ne_zero.mpr one_ne_zero)]
    exact hcard
  have hc : ringChar ℂ≠ringChar F := by rw [ringChar.eq_zero]; exact Ne.symm (CharP.ringChar_ne_zero_of_finite F)
  have hnorm := jacobiSum_mul_jacobiSum_inv hc ha hb hab
  rw [jacobi_conj,Complex.mul_conj] at hnorm
  have hnormR : Complex.normSq (jacobiSum α β)=Fintype.card F := by exact_mod_cast hnorm
  rw [Complex.normSq_eq_norm_sq] at hnormR
  have hh := congrArg Real.sqrt hnormR
  rw [Real.sqrt_sq_eq_abs,abs_of_nonneg (norm_nonneg _)] at hh
  exact hh.le
#print axioms jacobi_norm_bound

noncomputable def jacobiPairSet (χ : MulChar F ℂ) (c d:F) : Finset F := by
  classical exact Finset.univ.filter (fun t => (t≠0 ∧ χ t=χ c) ∧ (1-t≠0 ∧ χ (1-t)=χ d))

theorem jacobi_pair_expansion (χ : MulChar F ℂ) (k:ℕ) (hk:0<k) (hχ:χ^k=1)
    (c d:F) (hc:c≠0) (hd:d≠0) :
    (k:ℂ)^2*(jacobiPairSet χ c d).card =
      ∑ i:Fin k, ∑ j:Fin k, mulCoeff χ c i * mulCoeff χ d j *
        jacobiSum (χ^(i:ℕ)) (χ^(j:ℕ)) := by
  classical
  calc
    _ = (k:ℂ)^2 * ∑ t:F, mulIndicator χ c t * mulIndicator χ d (1-t) := by
      congr 1
      simp only [jacobiPairSet,Finset.card_filter,mulIndicator]
      rw [Nat.cast_sum]
      apply Finset.sum_congr rfl
      intro t ht
      split_ifs <;> simp_all
    _ = ∑ t:F,(∑ i:Fin k,mulCoeff χ c i*(χ^(i:ℕ)) t)*
        (∑ j:Fin k,mulCoeff χ d j*(χ^(j:ℕ)) (1-t)) := by
      simp_rw [multiplicative_indicator_expansion χ k hk hχ c hc,
        multiplicative_indicator_expansion χ k hk hχ d hd,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro t ht
      ring
    _ = _ := by
      simp_rw [Finset.sum_mul_sum]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro j hj
      simp only [jacobiSum,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro t ht
      ring
#print axioms jacobi_pair_expansion

theorem jacobi_pair_density (χ : MulChar F ℂ) (k:ℕ) (hk:0<k) (hχ:χ^k=1)
    (horder:∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1) (c d:F) (hc:c≠0) (hd:d≠0) :
    |(k:ℝ)^2*(jacobiPairSet χ c d).card - ((Fintype.card F:ℝ)-2)| ≤
      ((k^2-1:ℕ):ℝ)*Real.sqrt (Fintype.card F) := by
  classical
  letI : NeZero k := ⟨hk.ne'⟩
  let z : Fin k × Fin k := (0,0)
  let f : Fin k × Fin k → ℂ := fun ij => mulCoeff χ c ij.1 * mulCoeff χ d ij.2 *
    jacobiSum (χ^(ij.1:ℕ)) (χ^(ij.2:ℕ))
  have hz : f z=(Fintype.card F:ℂ)-2 := by
    simp [f,z,mulCoeff,jacobiSum_one_one]
  have ht : ∑ ij,f ij=(k:ℂ)^2*(jacobiPairSet χ c d).card := by
    rw [Fintype.sum_prod_type]
    exact (jacobi_pair_expansion χ k hk hχ c d hc hd).symm
  have he : (∑ ij ∈ Finset.univ.erase z,f ij)+((Fintype.card F:ℂ)-2) =
      (k:ℂ)^2*(jacobiPairSet χ c d).card := by
    rw [←hz,←ht]
    exact Finset.sum_erase_add Finset.univ f (Finset.mem_univ z)
  have hnorm : ‖(k:ℂ)^2*(jacobiPairSet χ c d).card - ((Fintype.card F:ℂ)-2)‖ ≤
      ((k^2-1:ℕ):ℝ)*Real.sqrt (Fintype.card F) := by
    rw [←he,add_sub_cancel_right]
    calc
      _ ≤ ∑ ij∈Finset.univ.erase z,‖f ij‖ := norm_sum_le _ _
      _ ≤ ∑ _∈Finset.univ.erase z,Real.sqrt (Fintype.card F) := by
        apply Finset.sum_le_sum
        intro ij hij
        simp only [f,norm_mul,mulCoeff_norm χ c hc,mulCoeff_norm χ d hd,one_mul]
        apply jacobi_norm_bound
        by_contra! h
        have h1 : (ij.1:ℕ)=0 := by by_contra hn; exact (horder _ hn) h.1
        have h2 : (ij.2:ℕ)=0 := by by_contra hn; exact (horder _ hn) h.2
        exact (Finset.mem_erase.mp hij).1 (Prod.ext (Fin.ext h1) (Fin.ext h2))
      _ = _ := by simp [Finset.card_erase_of_mem (Finset.mem_univ z),nsmul_eq_mul,pow_two]
  exact_mod_cast hnorm
#print axioms jacobi_pair_density

include D in
theorem jacobi_pair_completion (χ : MulChar F ℂ) (k:ℕ) (hk:0<k) (hχ:χ^k=1)
    (horder:∀ j:Fin k, (j:ℕ)≠0 → χ^(j:ℕ)≠1)
    (c d s:F) (hc:c≠0) (hd:d≠0) (hs:s≠0) (π:F→+Q) (hπ:Function.Surjective π)
    (hthreshold :
      (Fintype.card F:ℝ)-2-(k:ℝ)^2*Fintype.card π.ker >
        (k:ℝ)^2*Real.sqrt (Fintype.card F) ∨
      (Fintype.card F:ℝ)-2-(k:ℝ)*Fintype.card π.ker >
        2*(k:ℝ)^2*Real.sqrt (Fintype.card F)) :
    ∃ y:F, y≠0 ∧ χ y=χ c ∧ s-y≠0 ∧ χ (s-y)=χ d ∧ π y≠0 := by
  classical
  let P := jacobiPairSet χ (c/s) (d/s)
  let B := P.filter (fun t=>π (s*t)=0)
  have hP := jacobi_pair_density χ k hk hχ horder (c/s) (d/s) (div_ne_zero hc hs) (div_ne_zero hd hs)
  have hkR : (0:ℝ)<k := by exact_mod_cast hk
  have hk2 : ((k^2-1:ℕ):ℝ)≤(k:ℝ)^2 := by exact_mod_cast Nat.sub_le (k^2) 1
  have hlo : (Fintype.card F:ℝ)-2 ≤ (k:ℝ)^2*P.card+(k:ℝ)^2*Real.sqrt (Fintype.card F) := by
    have hh := (abs_le.mp hP).1
    change -(((k^2-1:ℕ):ℝ)*Real.sqrt (Fintype.card F))≤(k:ℝ)^2*P.card-((Fintype.card F:ℝ)-2) at hh
    linarith [mul_le_mul_of_nonneg_right hk2 (Real.sqrt_nonneg (Fintype.card F:ℝ))]
  have hmap := fun t (ht:t∈P) => by
    have h := Finset.mem_filter.mp ht
    exact h.2
  have hBnd : B.card ≤ (cosetFiber χ c π 0).card := by
    apply Finset.card_le_card_of_injOn (fun t:F=>s*t)
    · intro t ht
      change t∈B at ht
      obtain ⟨ht,htπ⟩ := Finset.mem_filter.mp ht
      have h := hmap t ht
      have ht0 : t≠0 := h.1.1
      have hχt : χ t=χ (c/s) := h.1.2
      change s*t∈cosetFiber χ c π 0
      simp only [cosetFiber,fiber,Finset.mem_filter,Finset.mem_univ,true_and]
      refine ⟨htπ,mul_ne_zero hs ht0,?_⟩
      rw [map_mul,hχt,←map_mul]
      congr 1
      field_simp
    · intro u hu v hv he
      exact mul_left_cancel₀ hs he
  have hW : B.card≤Fintype.card π.ker := by
    apply hBnd.trans
    rw [←fiber_card_eq_kernel π hπ 0]
    apply Finset.card_le_card
    intro x hx
    simp only [cosetFiber,Finset.mem_filter] at hx
    exact hx.1
  have hBfine : (B.card:ℝ)≤(Fintype.card π.ker:ℝ)/(k:ℝ)+Real.sqrt (Fintype.card F) := by
    have hb := (abs_le.mp (coset_density_bound_zero D χ k hk hχ horder c hc π)).2
    have hh := Finset.card_le_card (Finset.erase_subset 0 (fiber π 0))
    rw [fiber_card_eq_kernel π hπ 0] at hh
    have hkle : ((k-1:ℕ):ℝ)≤k := by exact_mod_cast Nat.sub_le k 1
    have hb' : (k:ℝ)*(B.card:ℝ)≤Fintype.card π.ker+(k:ℝ)*Real.sqrt (Fintype.card F) := by
      nlinarith [mul_le_mul_of_nonneg_left (show (B.card:ℝ)≤(cosetFiber χ c π 0).card by exact_mod_cast hBnd) hkR.le,
        show (((fiber π 0).erase 0).card:ℝ)≤Fintype.card π.ker by exact_mod_cast hh,
        mul_le_mul_of_nonneg_right hkle (Real.sqrt_nonneg (Fintype.card F:ℝ))]
    have hX : ((B.card:ℝ)-Real.sqrt (Fintype.card F))≤(Fintype.card π.ker:ℝ)/(k:ℝ) := by
      rw [le_div_iff₀ hkR]
      nlinarith
    linarith
  have hlt : B.card<P.card := by
    by_contra! h
    have hh : (P.card:ℝ)≤B.card := by exact_mod_cast h
    have hsqpos : (0:ℝ)<(k:ℝ)^2 := by positivity
    rcases hthreshold with ht|ht
    · nlinarith [mul_le_mul_of_nonneg_left (hh.trans (show (B.card:ℝ)≤Fintype.card π.ker by exact_mod_cast hW)) hsqpos.le]
    · have hpp := mul_le_mul_of_nonneg_left (hh.trans hBfine) hsqpos.le
      have hdiv : (k:ℝ)^2*((Fintype.card π.ker:ℝ)/(k:ℝ))=(k:ℝ)*Fintype.card π.ker := by
        field_simp
      rw [mul_add,hdiv] at hpp
      nlinarith
  obtain ⟨t,ht,hnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  have htχ := hmap t ht
  obtain ⟨⟨ht0,htc⟩,⟨ht1,htd⟩⟩ := htχ
  have hnotπ : π (s*t)≠0 := fun hp=>hnot (Finset.mem_filter.mpr ⟨ht,hp⟩)
  refine ⟨s*t,mul_ne_zero hs ht0,?_,?_,?_,hnotπ⟩
  · rw [map_mul,htc,←map_mul]
    congr 1
    field_simp
  · rw [show s-s*t=s*(1-t) by ring]
    exact mul_ne_zero hs ht1
  · rw [show s-s*t=s*(1-t) by ring,map_mul,htd,←map_mul]
    congr 1
    field_simp
#print axioms jacobi_pair_completion
#print axioms jacobiPairSet
end GaussBounds
