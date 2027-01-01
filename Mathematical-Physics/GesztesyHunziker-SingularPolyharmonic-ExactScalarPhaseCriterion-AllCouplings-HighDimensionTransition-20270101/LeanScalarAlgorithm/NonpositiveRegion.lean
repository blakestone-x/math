import ScalarCriteria
namespace Polyharmonic
open Classical Complex Real Polynomial
noncomputable section
theorem offsetProduct_eq_channel (m n ell:ℕ) :
    offsetProduct (integerOffsets m n ell)=channelZeroProduct m n ell := by
  unfold offsetProduct integerOffsets channelZeroProduct
  rw [List.map_map]
  have H : (fun j:ℕ=>(integerOffset m n ell j:ℝ)/4)=radialOffset m n ell:=funext (offset_relate m n ell)
  change (List.map (fun j:ℕ=>(integerOffset m n ell j:ℝ)/4) (List.range m)).prod=_
  rw [H]
  rw [← List.prod_toFinset _ (List.nodup_range),List.toFinset_range]
theorem offsets_nonnegative_iff (m n ell:ℕ) :
    (∀ D∈integerOffsets m n ell,0≤D) ↔ (∀ j<m,0≤radialOffset m n ell j) := by
  constructor
  · intro h j hj
    have H:integerOffset m n ell j∈integerOffsets m n ell := List.mem_map.mpr ⟨j,List.mem_range.mpr hj,rfl⟩
    rw [← offset_relate]
    exact div_nonneg (by exact_mod_cast h _ H) (by norm_num)
  · intro h D hD
    obtain ⟨j,hj,rfl⟩:=List.mem_map.mp hD
    have H:=h j (List.mem_range.mp hj)
    rw [← offset_relate] at H
    exact_mod_cast (show 0≤(integerOffset m n ell j:ℝ) by linarith)
theorem scalar_nonpositive_channel (m n ell:ℕ) (c:ℝ) (hc:c≤0) :
    scalarPolynomialCriterion m (integerOffsets m n ell) c ↔ nonpositiveChannelGood m n ell c := by
  unfold scalarPolynomialCriterion lowCouplingCases
  have hz:0≤zeroRadius (integerOffsets m n ell):=abs_nonneg _
  constructor
  · rintro (h|⟨hpos,_⟩)
    · rcases h with ⟨_,hD,hprod⟩|⟨hp,_⟩|⟨hp,_⟩
      · exact ⟨(offsets_nonnegative_iff _ _ _).mp hD,by rwa [offsetProduct_eq_channel] at hprod⟩
      · exact False.elim ((not_lt_of_ge hc) hp)
      · exact False.elim ((not_lt_of_ge hc) hp)
    · exact False.elim ((not_lt_of_ge (hc.trans hz)) hpos)
  · rintro ⟨hD,hc'⟩
    exact Or.inl (Or.inl ⟨hc,(offsets_nonnegative_iff _ _ _).mpr hD,by rwa [offsetProduct_eq_channel]⟩)
theorem scalar_nonpositive_all_dimensions {m n:ℕ} (hm:0<m) (hn:2≤n) (c:ℝ) (hc:c≤0) :
    (∀ ell,scalarPolynomialCriterion m (integerOffsets m n ell) c)↔4*m≤n∧-Dproduct m n≤c := by
  rw [← nonpositive_region_exact hm hn c hc]
  exact forall_congr' (fun ell=>scalar_nonpositive_channel m n ell c hc)
end
end Polyharmonic

#print axioms Polyharmonic.offsetProduct_eq_channel
#print axioms Polyharmonic.offsets_nonnegative_iff
#print axioms Polyharmonic.scalar_nonpositive_channel
#print axioms Polyharmonic.scalar_nonpositive_all_dimensions
