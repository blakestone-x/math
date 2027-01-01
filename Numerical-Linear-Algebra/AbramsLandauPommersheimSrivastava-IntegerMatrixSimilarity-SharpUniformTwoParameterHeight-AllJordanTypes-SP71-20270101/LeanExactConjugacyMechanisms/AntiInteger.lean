import AntiBlock
namespace SP71
open Matrix
variable {I : Type*} [Fintype I] [DecidableEq I]
def rowUnit (i:I) : Matrix Unit I ℚ := fun _ k=>if k=i then 1 else 0
theorem rowUnit_mul (i j:I) (C:Matrix I I ℚ) : (rowUnit i*C) () j=C i j := by
  simp [Matrix.mul_apply,rowUnit]
theorem anti_integer_bound (C:Matrix I I ℚ) (i j:I) (S:Matrix (Unit⊕I) (Unit⊕I) ℤ)
    (hc:C.det≠0) (hd:S.det≠0)
    (hs:antiA C*(S.map (Int.castRingHom ℚ))=(S.map (Int.castRingHom ℚ))*antiB C (rowUnit i)) :
    |C⁻¹ i j|≤|(S (Sum.inl ()) (Sum.inr j):ℚ)| := by
  let T:=S.map (Int.castRingHom ℚ)
  have hT : T.det≠0 := by
    change ((Int.castRingHom ℚ).mapMatrix S).det≠0
    rw [←RingHom.map_det]
    change (S.det:ℚ)≠0
    exact_mod_cast hd
  obtain ⟨_,hcorner,hu⟩:=anti_blocks C (rowUnit i) T hc hs hT
  rw [Matrix.det_unique] at hcorner
  have hnon : S (Sum.inl ()) (Sum.inl ())≠0 := by
    change (S (Sum.inl ()) (Sum.inl ()):ℚ)≠0 at hcorner
    exact_mod_cast hcorner
  have hentry := congrArg (fun M:Matrix Unit I ℚ => M () j) hu
  change T (Sum.inl ()) (Sum.inr j)=-(T.toBlocks₁₁*rowUnit i*C⁻¹) () j at hentry
  rw [Matrix.mul_assoc,Matrix.mul_apply,Finset.univ_unique,Finset.sum_singleton,rowUnit_mul] at hentry
  change (S (Sum.inl ()) (Sum.inr j):ℚ) = -((S (Sum.inl ()) (Sum.inl ()):ℚ)*C⁻¹ i j) at hentry
  rw [hentry,abs_neg,abs_mul]
  have hge : 1≤|(S (Sum.inl ()) (Sum.inl ()):ℚ)| := by
    exact_mod_cast (show 1≤|S (Sum.inl ()) (Sum.inl ())| from Int.add_one_le_iff.mpr (abs_pos.mpr hnon))
  simpa using mul_le_mul_of_nonneg_right hge (abs_nonneg (C⁻¹ i j))
end SP71

#print axioms SP71.rowUnit
#print axioms SP71.rowUnit_mul
#print axioms SP71.anti_integer_bound
