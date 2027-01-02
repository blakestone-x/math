import Gram
open scoped BigOperators
namespace BapatWedge
variable {I : Type*} [Fintype I] [LinearOrder I]
theorem orderedWedge_self (w : I→Fin 3→ℂ) (a : Fin 3) : orderedWedge w a a=0 := by simp [orderedWedge,cWedge]
theorem rank3_coordinate_bound (z : Fin 3→ℂ) (W : Fin 3→Fin 3→ℂ)
    (hz : ∑ a,‖z a‖^2=1) (hdiag : W 2 2=0) :
  ‖∑ a,z a*W a 2‖^2 ≤ ∑ p∈(orderedPairs : Finset (Fin 3×Fin 3)),‖W p.1 p.2‖^2 := by
  have hs : (∑ a,z a*W a 2)=z 0*W 0 2+z 1*W 1 2 := by simp [Fin.sum_univ_three,hdiag]
  have hz' : ‖z 0‖^2+‖z 1‖^2≤1 := by
    rw [Fin.sum_univ_three] at hz
    nlinarith [sq_nonneg ‖z 2‖]
  have h1 : ‖z 0*W 0 2+z 1*W 1 2‖≤‖z 0‖*‖W 0 2‖+‖z 1‖*‖W 1 2‖ := by
    simpa [norm_mul] using norm_add_le (z 0*W 0 2) (z 1*W 1 2)
  have h2 : (‖z 0‖*‖W 0 2‖+‖z 1‖*‖W 1 2‖)^2 ≤
      (‖z 0‖^2+‖z 1‖^2)*(‖W 0 2‖^2+‖W 1 2‖^2) := by
    nlinarith [sq_nonneg (‖z 0‖*‖W 1 2‖-‖z 1‖*‖W 0 2‖)]
  have h3 := mul_le_mul_of_nonneg_right hz' (show 0≤‖W 0 2‖^2+‖W 1 2‖^2 by positivity)
  have H : (∑ p∈(orderedPairs : Finset (Fin 3×Fin 3)),‖W p.1 p.2‖^2)=
      ‖W 0 1‖^2+‖W 0 2‖^2+‖W 1 2‖^2 := by
    simp [orderedPairs,Finset.sum_filter,Fintype.sum_prod_type,Fin.sum_univ_three]
  rw [hs,H]
  have h1sq := (sq_le_sq₀ (norm_nonneg _) (by positivity)).mpr h1
  nlinarith [sq_nonneg ‖W 0 1‖]
theorem rank3_ordered_wedge_gini (z : Fin 3→ℂ) (w : I→Fin 3→ℂ)
    (hz : ∑ a,‖z a‖^2=1) (hn : ∀ i,cDot z (w i)=1)
    (horder : Monotone (fun i => (w i 2).re)) :
    ((∑ p : I×I,|(w p.1 2).re-(w p.2 2).re|)/2)^2 ≤
      ∑ p∈(orderedPairs : Finset (Fin 3×Fin 3)),‖orderedWedge w p.1 p.2‖^2 := by
  let Q := ∑ a : Fin 3,z a*orderedWedge w a 2
  have hQ := rank3_coordinate_bound z (orderedWedge w) hz (orderedWedge_self w 2)
  have hRe : Q.re=(∑ p : I×I,|(w p.1 2).re-(w p.2 2).re|)/2 := by
    dsimp [Q]
    rw [ordered_contraction z w hn 2]
    simp only [Complex.re_sum,Complex.sub_re]
    exact sorted_gini (fun i=>(w i 2).re) horder
  have hr : 0≤(∑ p : I×I,|(w p.1 2).re-(w p.2 2).re|)/2 := by positivity
  have hbound : Q.re≤‖Q‖ := (le_abs_self _).trans (Complex.abs_re_le_norm Q)
  rw [←hRe]
  exact ((sq_le_sq₀ (hRe.symm ▸ hr) (norm_nonneg _)).mpr hbound).trans hQ
end BapatWedge
#print axioms BapatWedge.orderedWedge_self
#print axioms BapatWedge.rank3_coordinate_bound
#print axioms BapatWedge.rank3_ordered_wedge_gini
