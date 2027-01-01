import Tensor
noncomputable section
namespace Orthoscheme
def commensurable (a c d : ℝ) : Prop :=
  ∃ r s : ℚ, c=(r:ℝ)*a ∧ d=(s:ℝ)*a
theorem nonindependent_pair_ratio {a c : ℝ} (ha : a ≠ 0) (hc : c ≠ 0)
    (hi : ¬ LinearIndependent ℚ ![a,c]) : ∃ r : ℚ, c=(r:ℝ)*a := by
  rw [linearIndependent_fin2] at hi
  change ¬ (c≠0 ∧ ∀ r : ℚ, r•c≠a) at hi
  have h : ∃ r : ℚ, r•c=a := by
    by_contra! H
    exact hi ⟨hc,H⟩
  obtain ⟨r,hr⟩ := h
  have hr0 : r ≠ 0 := by intro he; rw [he,zero_smul] at hr; exact ha hr.symm
  refine ⟨r⁻¹,?_⟩
  rw [Rat.smul_def] at hr
  have hr0' : (r:ℝ)≠0 := by exact_mod_cast hr0
  rw [← hr]
  push_cast
  field_simp
theorem pair_span_range (a c : ℝ) : Set.range (![a,c] : Fin 2 → ℝ) = {a,c} := by
  ext x
  constructor
  · rintro ⟨i,rfl⟩
    fin_cases i <;> simp
  · intro h
    simp at h
    rcases h with rfl|rfl
    · exact ⟨0,rfl⟩
    · exact ⟨1,rfl⟩
theorem dehn_all_irrational_commensurable {a b c : ℝ}
    (ha : 0<a) (hb : 0<b) (hc : 0<c)
    (hz : dehnTensor a c (Real.sqrt (a^2+b^2+c^2))
      (Real.arctan (c/b)) (Real.arctan (a/b))
      (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))=0)
    (hnA : ¬ rationalPi (Real.arctan (c/b)))
    (hnC : ¬ rationalPi (Real.arctan (a/b)))
    (hnD : ¬ rationalPi (Real.arctan (b*Real.sqrt (a^2+b^2+c^2)/(a*c)))) :
    commensurable a c (Real.sqrt (a^2+b^2+c^2)) := by
  let d := Real.sqrt (a^2+b^2+c^2)
  let A := Real.arctan (c/b)
  let C := Real.arctan (a/b)
  let D := Real.arctan (b*d/(a*c))
  have hd0 : 0<d := Real.sqrt_pos.mpr (by positivity)
  change dehnTensor a c d A C D=0 at hz
  change ¬ rationalPi A at hnA
  change ¬ rationalPi C at hnC
  change ¬ rationalPi D at hnD
  change commensurable a c d
  by_cases hi : LinearIndependent ℚ ![a,c]
  · by_cases hspan : d ∈ Submodule.span ℚ ({a,c}:Set ℝ)
    · obtain ⟨p,q,hrel⟩ := Submodule.mem_span_pair.mp hspan
      have hrel' : d=(p:ℝ)*a+(q:ℝ)*c := by simpa [Rat.smul_def] using hrel.symm
      obtain ⟨hrA,hrC⟩ := rank_two_angles hi hrel' hz
      have hp : p≠0 := by intro he; apply hnA; simpa [he] using hrA
      have hq : q≠0 := by intro he; apply hnC; simpa [he] using hrC
      exact False.elim (hnA ((actual_orthoscheme_rank_two_rationality ha hb hc hp hq hrel' hrA hrC).1))
    · have hspan' : d ∉ Submodule.span ℚ (Set.range (![a,c] : Fin 2 → ℝ)) := by rwa [pair_span_range]
      have hi' : LinearIndependent ℚ (Fin.snoc ![a,c] d) := linearIndependent_finSnoc.mpr ⟨hi,hspan'⟩
      have he : Fin.snoc ![a,c] d = (![a,c,d] : Fin 3 → ℝ) := by ext i; fin_cases i <;> rfl
      rw [he] at hi'
      exact False.elim (hnA (independent_three_rational hi' hz).1)
  · obtain ⟨r,hr⟩ := nonindependent_pair_ratio ha.ne' hc.ne' hi
    by_cases h : LinearIndependent ℚ ![a,d]
    · exact False.elim (hnD (dependent_outer_diagonal_rational h hr hz))
    · obtain ⟨s,hs⟩ := nonindependent_pair_ratio ha.ne' hd0.ne' h
      exact ⟨r,s,hr,hs⟩
end Orthoscheme

#print axioms Orthoscheme.commensurable
#print axioms Orthoscheme.nonindependent_pair_ratio
#print axioms Orthoscheme.pair_span_range
#print axioms Orthoscheme.dehn_all_irrational_commensurable
