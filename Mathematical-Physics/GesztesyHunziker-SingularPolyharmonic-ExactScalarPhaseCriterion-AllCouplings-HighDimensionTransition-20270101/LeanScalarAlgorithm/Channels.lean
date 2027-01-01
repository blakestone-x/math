import OutsideHeight
namespace Polyharmonic
open Complex Real Polynomial
noncomputable section
def integerOffset (m n ell j:ℕ) : ℤ :=
  ((n:ℤ)+2*ell-2*m+4*j)^2-4*(m:ℤ)^2
def integerOffsets (m n ell:ℕ) : List ℤ :=
  (List.range m).map (integerOffset m n ell)
theorem integerOffsets_bound (m n ell:ℕ) : offsetBound m (integerOffsets m n ell) := by
  intro D hD
  obtain ⟨j,hj,rfl⟩:=List.mem_map.mp hD
  unfold integerOffset
  push_cast
  nlinarith [sq_nonneg ((n:ℝ)+2*ell-2*m+4*j)]
theorem integerOffsets_nonempty {m:ℕ} (hm:0<m) (n ell:ℕ) :
    integerOffsets m n ell≠[] := by
  intro H
  have HH: (integerOffsets m n ell).length=m := by simp [integerOffsets]
  rw [H] at HH
  simp at HH
  omega
def radialOffset (m n ell j:ℕ) : ℝ :=
  ((n:ℝ)/2+ell-m+2*j)^2-m^2
theorem offset_relate (m n ell j:ℕ) : (integerOffset m n ell j:ℝ)/4=radialOffset m n ell j := by
  unfold integerOffset radialOffset
  push_cast
  ring
def channelZeroProduct (m n ell:ℕ) : ℝ :=
  ∏ j∈Finset.range m,radialOffset m n ell j
def nonpositiveChannelGood (m n ell:ℕ) (c:ℝ) : Prop :=
  (∀ j<m,0≤radialOffset m n ell j) ∧ |c|≤channelZeroProduct m n ell
def Dproduct (m n:ℕ) : ℝ :=
  (4:ℝ)⁻¹^m * ∏ j∈Finset.range m,((n:ℝ)-4*m+4*j)*((n:ℝ)+4*j)
theorem channelZeroProduct_radial (m n:ℕ) : channelZeroProduct m n 0=Dproduct m n := by
  unfold channelZeroProduct Dproduct
  have H:(4:ℝ)⁻¹^m=∏ j∈Finset.range m,((4:ℝ)⁻¹) := by simp
  rw [H,← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro j _
  unfold radialOffset
  push_cast
  ring
theorem radialOffset_nonneg {m n ell j:ℕ} (hn:4*m≤n) : 0≤radialOffset m n ell j := by
  unfold radialOffset
  have H:(4*m:ℝ)≤n := by exact_mod_cast hn
  have hm:0≤(m:ℝ):=Nat.cast_nonneg _
  have hb:(m:ℝ)≤(n:ℝ)/2+ell-m+2*j := by linarith [Nat.cast_nonneg (α:=ℝ) ell,Nat.cast_nonneg (α:=ℝ) j]
  nlinarith [sq_nonneg ((n:ℝ)/2+ell-2*m+2*j)]
theorem angular_offset_ge {m n ell j:ℕ} (hn:4*m≤n) :
    radialOffset m n 0 j≤radialOffset m n ell j := by
  unfold radialOffset
  have H:(4*m:ℝ)≤n := by exact_mod_cast hn
  have hell:0≤(ell:ℝ):=Nat.cast_nonneg _
  have hj:0≤(j:ℝ):=Nat.cast_nonneg _
  have hm:0≤(m:ℝ):=Nat.cast_nonneg _
  simp only [Nat.cast_zero,add_zero]
  nlinarith [mul_nonneg hell (show 0≤(n:ℝ)/2-m+2*j by linarith),sq_nonneg (ell:ℝ)]
theorem angular_product_ge {m n ell:ℕ} (hn:4*m≤n) :
    channelZeroProduct m n 0≤channelZeroProduct m n ell := by
  unfold channelZeroProduct
  exact Finset.prod_le_prod (fun _ _=>radialOffset_nonneg hn) (fun _ _=>angular_offset_ge hn)
theorem nonpositive_all_channels {m n:ℕ} (hm:0<m) (hn:2≤n) (c:ℝ) :
    (∀ ell,nonpositiveChannelGood m n ell c) ↔ 4*m≤n ∧ |c|≤Dproduct m n := by
  constructor
  · intro h
    have Hn:4*m≤n := by
      by_contra H
      have Hneg:radialOffset m n 0 0<0 := by
        unfold radialOffset
        have h1:0<(n:ℝ)/2 := by
          have Hn:0<(n:ℝ):=by exact_mod_cast (show 0<n by omega)
          linarith
        have h2:(n:ℝ)/2<2*m := by
          have H':(n:ℝ)<4*(m:ℝ) := by exact_mod_cast (show n<4*m by omega)
          linarith
        simp only [Nat.cast_zero,add_zero,mul_zero]
        nlinarith [mul_pos h1 (sub_pos.mpr h2)]
      exact (not_le_of_gt Hneg) ((h 0).1 0 hm)
    refine ⟨Hn,?_⟩
    rw [← channelZeroProduct_radial]
    exact (h 0).2
  · rintro ⟨H,hc⟩ ell
    rw [← channelZeroProduct_radial] at hc
    exact ⟨fun _ _=>radialOffset_nonneg H,hc.trans (angular_product_ge H)⟩
theorem Dproduct_boundary (m:ℕ) (hm:0<m) : Dproduct m (4*m)=0 := by
  rw [← channelZeroProduct_radial]
  unfold channelZeroProduct
  apply Finset.prod_eq_zero (i:=0) (Finset.mem_range.mpr hm)
  unfold radialOffset
  push_cast
  ring
theorem Dproduct_positive {m n:ℕ} (hn:4*m<n) : 0<Dproduct m n := by
  rw [← channelZeroProduct_radial]
  unfold channelZeroProduct
  apply Finset.prod_pos
  intro i hi
  unfold radialOffset
  have H:(4*m:ℝ)<n := by exact_mod_cast hn
  have hm0:0≤(m:ℝ):=Nat.cast_nonneg _
  have hi0:0≤(i:ℝ):=Nat.cast_nonneg _
  have h1:(m:ℝ)<(n:ℝ)/2-m+2*i := by linarith
  have h2:0<(n:ℝ)/2-m+2*i := hm0.trans_lt h1
  simp only [Nat.cast_zero,add_zero]
  nlinarith [mul_pos (sub_pos.mpr h1) (show 0<(n:ℝ)/2-m+2*i+m by linarith)]
theorem nonpositive_region_exact {m n:ℕ} (hm:0<m) (hn:2≤n) (c:ℝ) (hc:c≤0) :
    (∀ ell,nonpositiveChannelGood m n ell c) ↔ 4*m≤n ∧ -Dproduct m n≤c := by
  rw [nonpositive_all_channels hm hn,abs_of_nonpos hc]
  exact and_congr Iff.rfl (by constructor <;> intro h <;> linarith)
theorem nonpositive_boundary_exact {m:ℕ} (hm:0<m) (hn:2≤4*m) (c:ℝ) (hc:c≤0) :
    (∀ ell,nonpositiveChannelGood m (4*m) ell c) ↔ c=0 := by
  rw [nonpositive_region_exact hm hn c hc,Dproduct_boundary m hm,neg_zero]
  simp
  constructor <;> intro h <;> linarith
end
end Polyharmonic

#print axioms Polyharmonic.integerOffset
#print axioms Polyharmonic.integerOffsets
#print axioms Polyharmonic.integerOffsets_bound
#print axioms Polyharmonic.integerOffsets_nonempty
#print axioms Polyharmonic.radialOffset
#print axioms Polyharmonic.offset_relate
#print axioms Polyharmonic.channelZeroProduct
#print axioms Polyharmonic.nonpositiveChannelGood
#print axioms Polyharmonic.Dproduct
#print axioms Polyharmonic.channelZeroProduct_radial
#print axioms Polyharmonic.radialOffset_nonneg
#print axioms Polyharmonic.angular_offset_ge
#print axioms Polyharmonic.angular_product_ge
#print axioms Polyharmonic.nonpositive_all_channels
#print axioms Polyharmonic.Dproduct_boundary
#print axioms Polyharmonic.Dproduct_positive
#print axioms Polyharmonic.nonpositive_region_exact
#print axioms Polyharmonic.nonpositive_boundary_exact
