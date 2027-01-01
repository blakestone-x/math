import LeakageIdentity
namespace BosonicTwoUse
open Matrix Finset
noncomputable def matrixLeak (w:Fin 3→ℝ) (Q:Matrix (Fin 3) (Fin 2) ℝ) : ℝ :=
  ∑ j:Fin 2,sqNorm (projection w (fun i=>Q i j))
noncomputable def computedTwoUseLeak (t r a b s:ℝ) : ℝ :=
  sqNorm (fun i=>((H t r a b s).submatrix occ3 occ0) i 0)-
  sqNorm (fun i=>((H t r a b s).transpose.submatrix occ3 occ0) i 0)+
  matrixLeak (nullVector (a*t) (b*r)) ((H t r a b s).submatrix occ2 occ1)-
  matrixLeak (nullVector (a*r) (-b*t)) ((H t r a b s).transpose.submatrix occ2 occ1)
theorem computedTwoUseLeak_eq (t r a b s:ℝ) : computedTwoUseLeak t r a b s=totalLeakage t r a b s := by
  rw [computedTwoUseLeak,receiver3_H,discarded3_H,receiver2_H,discarded2_H]
  rfl
theorem actual_receiver2_orthogonal_complement (t r a b s:ℝ) (ht:0<t) (ha:0<a) (hs:s≠0) (v:Fin 3→ℝ) :
    ((G t r a b s).submatrix occ2 occ1).transpose.mulVec v=0↔
      ∃ c:ℝ,v=c•nullVector (a*t) (b*r) := by
  rw [receiver2_G]
  exact blockG_transpose_kernel _ _ _ (mul_ne_zero ha.ne' ht.ne') hs v
theorem actual_discarded2_orthogonal_complement (t r a b s:ℝ) (hr:0<r) (ha:0<a) (hs:s≠0) (v:Fin 3→ℝ) :
    ((G t r a b s).transpose.submatrix occ2 occ1).transpose.mulVec v=0↔
      ∃ c:ℝ,v=c•nullVector (a*r) (-b*t) := by
  rw [discarded2_G]
  exact blockG_transpose_kernel _ _ _ (mul_ne_zero ha.ne' hr.ne') hs v
theorem actual_receiver2_full_opposite_support (t r a b s:ℝ) (ht:0<t) (ha:0<a) (hs:s≠0) (v:Fin 2→ℝ)
    (h:((G t r a b s).submatrix occ2 occ1).mulVec v=0) : v=0 := by
  rw [receiver2_G] at h
  exact blockG_kernel_zero _ _ _ (mul_ne_zero ha.ne' ht.ne') hs v h
theorem actual_discarded2_full_opposite_support (t r a b s:ℝ) (hr:0<r) (ha:0<a) (hs:s≠0) (v:Fin 2→ℝ)
    (h:((G t r a b s).transpose.submatrix occ2 occ1).mulVec v=0) : v=0 := by
  rw [discarded2_G] at h
  exact blockG_kernel_zero _ _ _ (mul_ne_zero ha.ne' hr.ne') hs v h
theorem actual_two_use_single_photon_positive (τ:ℝ) (ht:0<τ) (hτ:τ<1/2) :
    0<computedTwoUseLeak (beamT τ) (beamR τ) (beamA τ) (beamB τ) beamS := by
  rw [computedTwoUseLeak_eq]
  exact two_use_single_photon_positive τ ht hτ
end BosonicTwoUse

#print axioms BosonicTwoUse.matrixLeak
#print axioms BosonicTwoUse.computedTwoUseLeak
#print axioms BosonicTwoUse.computedTwoUseLeak_eq
#print axioms BosonicTwoUse.actual_receiver2_orthogonal_complement
#print axioms BosonicTwoUse.actual_discarded2_orthogonal_complement
#print axioms BosonicTwoUse.actual_receiver2_full_opposite_support
#print axioms BosonicTwoUse.actual_discarded2_full_opposite_support
#print axioms BosonicTwoUse.actual_two_use_single_photon_positive
