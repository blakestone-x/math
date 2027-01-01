import Open
noncomputable section
namespace KleeHexagon
open Set
theorem targetFinite_closed (v:HexArray) : IsClosed (targetFinite v) := by
  have H:targetFinite v=⋂ i:Fin 6,{x|dot (v i) x≤1}:=by ext x;simp [targetFinite]
  rw [H];exact isClosed_iInter fun i=>isClosed_le (dot_continuous _) continuous_const
theorem targetFinite_convex (v:HexArray) : Convex ℝ (targetFinite v) := by
  intro x hx y hy p q hp hq hpq i
  rw [dot_add_right,dot_smul_right,dot_smul_right]
  calc
    p*dot (v i) x+q*dot (v i) y≤p*1+q*1:=add_le_add (mul_le_mul_of_nonneg_left (hx i) hp) (mul_le_mul_of_nonneg_left (hy i) hq)
    _=1:=by simpa using hpq
theorem targetFinite_interior_zero (v:HexArray) : (0:V)∈interior (targetFinite v) := by
  let U:Set V:=⋂ i:Fin 6,{x|dot (v i) x<1}
  have hU:IsOpen U:=isOpen_iInter_of_finite fun i=>isOpen_lt (dot_continuous _) continuous_const
  have hsub:U⊆targetFinite v:=by intro x hx i;exact (mem_iInter.mp hx i).le
  exact interior_maximal hsub hU (mem_iInter.mpr fun i=>by simp)
theorem dot_halfspace_convex (a:V) : Convex ℝ {x|dot x a≤1} := by
  have H:{x:V|dot x a≤1}={x|dot a x≤1}:=by ext x; simp only [mem_setOf_eq,dot_comm]
  rw [H]
  intro x hx y hy p q hp hq hpq
  change dot a (p•x+q•y)≤1
  rw [dot_add_right,dot_smul_right,dot_smul_right]
  change dot a x≤1 at hx
  change dot a y≤1 at hy
  linarith [mul_le_mul_of_nonneg_left hx hp,mul_le_mul_of_nonneg_left hy hq]
theorem hull_dot_bound {v:HexArray} {x:V} (hx:x∈targetFinite v) :
    convexHull ℝ (Set.range (seqOf v))⊆{y|dot y x≤1} :=
  convexHull_min (by rintro _ ⟨j,rfl⟩; exact hx (hexIndex j)) (dot_halfspace_convex _)
theorem targetFinite_bounded {v:HexArray} (hv:v∈GoodHex) :
    ∃ M:ℝ,∀ x∈targetFinite v, x∈Set.Icc (-M,-M) (M,M) := by
  have H:=good_origin hv
  obtain ⟨eps,heps,hball⟩:=Metric.isOpen_iff.mp isOpen_interior _ H
  let t:=eps/2
  have ht:0<t:=by dsimp[t];positivity
  let e1:V:=(t,0)
  let e2:V:=(0,t)
  have h1:e1∈Metric.ball (0:V) eps := by
    rw [Metric.mem_ball,dist_zero_right]
    change ‖((t,0):V)‖<eps
    rw [Prod.norm_def,Real.norm_eq_abs,abs_of_pos ht,norm_zero,max_eq_left ht.le]
    dsimp [t];linarith
  have h2:e2∈Metric.ball (0:V) eps := by
    rw [Metric.mem_ball,dist_zero_right]
    change ‖((0,t):V)‖<eps
    rw [Prod.norm_def,norm_zero,Real.norm_eq_abs,abs_of_pos ht,max_eq_right ht.le]
    dsimp [t];linarith
  have h1n:-e1∈Metric.ball (0:V) eps := by simpa [Metric.mem_ball,dist_eq_norm] using h1
  have h2n:-e2∈Metric.ball (0:V) eps := by simpa [Metric.mem_ball,dist_eq_norm] using h2
  refine ⟨1/t,?_⟩
  intro x hx
  have H1:=hull_dot_bound hx (interior_subset (hball h1))
  have H2:=hull_dot_bound hx (interior_subset (hball h2))
  have H3:=hull_dot_bound hx (interior_subset (hball h1n))
  have H4:=hull_dot_bound hx (interior_subset (hball h2n))
  change dot e1 x≤1 at H1
  change dot e2 x≤1 at H2
  change dot (-e1) x≤1 at H3
  change dot (-e2) x≤1 at H4
  simp [e1,e2,dot] at H1 H2 H3 H4
  change (- (1/t)≤x.1 ∧ -(1/t)≤x.2) ∧ (x.1≤1/t ∧ x.2≤1/t)
  constructor <;> constructor
  · rw [← neg_div,div_le_iff₀ ht];nlinarith
  · rw [← neg_div,div_le_iff₀ ht];nlinarith
  · rw [le_div_iff₀ ht];nlinarith
  · rw [le_div_iff₀ ht];nlinarith
theorem targetFinite_compact {v:HexArray} (hv:v∈GoodHex) : IsCompact (targetFinite v) := by
  obtain ⟨M,H⟩:=targetFinite_bounded hv
  exact (isCompact_Icc : IsCompact (Set.Icc ((-M,-M):V) (M,M))).of_isClosed_subset (targetFinite_closed v) H
theorem targetFacet_genuine {v:HexArray} (hv:StrongNormals v) (i:Fin 6) :
    ∃ x:V, x∈targetFinite v ∧ dot (v i) x=1 ∧
      (∀ j,j≠i→dot (v j) x<1) ∧ ∃ t:ℝ,0<t ∧ x+t•perp (v i)∈targetFinite v ∧
        x-t•perp (v i)∈targetFinite v ∧ x+t•perp (v i)≠x-t•perp (v i) := by
  let x:V:=(dot (v i) (v i))⁻¹•v i
  obtain ⟨hx,hstrict⟩:=contact_point hv i
  have hmem:x∈targetFinite v:=by
    intro j
    by_cases hj:j=i
    · rw [hj];exact hx.le
    · exact (hstrict j hj).le
  obtain ⟨t,ht,hplus,hminus⟩:=tangent_moves hv i hx hstrict
  refine ⟨x,hmem,hx,hstrict,t,ht,hplus,hminus,?_⟩
  intro H
  have H1:=congrArg Prod.fst H
  have H2:=congrArg Prod.snd H
  simp [perp] at H1 H2
  have he1:(v i).1=0:=by
    have T: t*(v i).1=0:=by linarith
    exact (mul_eq_zero.mp T).resolve_left ht.ne'
  have he2:(v i).2=0:=by
    have T:t*(v i).2=0:=by linarith
    exact (mul_eq_zero.mp T).resolve_left ht.ne'
  have HH:0<dot (v i) (v i):=(hv i).1
  simp [dot,he1,he2] at HH
end KleeHexagon

#print axioms KleeHexagon.targetFinite_closed
#print axioms KleeHexagon.targetFinite_convex
#print axioms KleeHexagon.targetFinite_interior_zero
#print axioms KleeHexagon.dot_halfspace_convex
#print axioms KleeHexagon.hull_dot_bound
#print axioms KleeHexagon.targetFinite_bounded
#print axioms KleeHexagon.targetFinite_compact
#print axioms KleeHexagon.targetFacet_genuine
