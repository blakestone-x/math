import K6PlaneCompact
namespace K6Plane
open Set Metric Classical
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

def truncated (K : Set E) (n : ℕ) : Set ((E×E)×ℝ) :=
  (((K∩closedBall 0 (n:ℝ)) ×ˢ (K∩closedBall 0 (n:ℝ))) ×ˢ Icc (1/(n+1:ℝ)) (1-1/(n+1:ℝ))) ∩
  {z | 1/(n+1:ℝ) ≤ dist z.1.1 z.1.2}

def nonextremePiece (K : Set E) (n : ℕ) : Set E :=
  (fun z : (E×E)×ℝ => z.2 • z.1.1 + (1-z.2) • z.1.2) '' truncated K n

omit [NormedSpace ℝ E] in
theorem compact_truncated [ProperSpace E] {K : Set E} (hK : IsClosed K) (n : ℕ) :
    IsCompact (truncated K n) := by
  apply IsCompact.inter_right
  · exact (((isCompact_closedBall 0 _).inter_left hK).prod ((isCompact_closedBall 0 _).inter_left hK)).prod isCompact_Icc
  · exact isClosed_le continuous_const (continuous_fst.fst.dist continuous_fst.snd)

theorem compact_nonextremePiece [ProperSpace E] {K : Set E} (hK : IsClosed K) (n : ℕ) :
    IsCompact (nonextremePiece K n) :=
  (compact_truncated hK n).image (by fun_prop)

theorem nonextremePiece_subset {K : Set E} (hK : Convex ℝ K) (n : ℕ) : nonextremePiece K n ⊆ K\K.extremePoints ℝ := by
  rintro x ⟨⟨⟨a,b⟩,t⟩,hz,rfl⟩
  have ha := hz.1.1.1.1
  have hb := hz.1.1.2.1
  have hlo : 0<(1/(n+1:ℝ)) := by positivity
  have ht : 0<t := hlo.trans_le hz.1.2.1
  have ht' : 0<1-t := by have := hz.1.2.2; linarith
  have hsum : t+(1-t)=1 := by ring
  have hseg : t•a+(1-t)•b ∈ openSegment ℝ a b := ⟨t,1-t,ht,ht',hsum,rfl⟩
  refine ⟨hK ha hb ht.le ht'.le hsum,?_⟩
  intro he
  obtain ⟨he1,he2⟩ := (mem_extremePoints.mp he).2 a ha b hb hseg
  have hne : a≠b := by intro h; subst b; have H := hz.2; change 1/(n+1:ℝ)≤dist a a at H; rw [dist_self] at H; linarith
  exact hne (he1.trans he2.symm)

theorem nonextreme_eq_union {K : Set E} (hK : Convex ℝ K) : K\K.extremePoints ℝ=⋃ n,nonextremePiece K n := by
  apply Subset.antisymm
  · rintro x ⟨hx,hne⟩
    have hn : ¬∀ a∈K,∀ b∈K,x∈openSegment ℝ a b → a=x := by
      intro h
      exact hne ((mem_extremePoints_iff_left).mpr ⟨hx,h⟩)
    push Not at hn
    obtain ⟨a,ha,b,hb,hseg,hax⟩ := hn
    obtain ⟨t,u,ht,hu,hs,hx'⟩ := hseg
    have hab : a≠b := by
      intro he
      subst b
      have he' : a=x := by rw [← hx',← add_smul,hs,one_smul]
      exact hax he'
    have hd : 0<dist a b := dist_pos.mpr hab
    obtain ⟨m,hm⟩ := exists_nat_one_div_lt (lt_min ht (lt_min hu hd))
    obtain ⟨j,hj⟩ := exists_nat_gt (max (dist a 0) (dist b 0))
    let n := max m j
    have hmn : (m:ℝ)≤n := by exact_mod_cast le_max_left m j
    have hinv : (1/(n+1:ℝ)) ≤ 1/(m+1:ℝ) := one_div_le_one_div_of_le (by positivity) (by linarith)
    have hinv' := hinv.trans_lt hm
    have hma : (1/(n+1:ℝ))≤t := hinv'.le.trans (min_le_left _ _)
    have hmb : (1/(n+1:ℝ))≤u := hinv'.le.trans ((min_le_right _ _).trans (min_le_left _ _))
    have hmd : (1/(n+1:ℝ))≤dist a b := hinv'.le.trans ((min_le_right _ _).trans (min_le_right _ _))
    have hjn : (j:ℝ)≤n := by exact_mod_cast le_max_right m j
    have hra : dist a 0≤n := (le_max_left _ _).trans (hj.le.trans hjn)
    have hrb : dist b 0≤n := (le_max_right _ _).trans (hj.le.trans hjn)
    have hu' : u=1-t := by linarith
    refine mem_iUnion.mpr ⟨n,⟨((a,b),t),?_,?_⟩⟩
    · exact ⟨⟨⟨⟨ha,hra⟩,⟨hb,hrb⟩⟩,⟨hma,by linarith⟩⟩,hmd⟩
    · simpa [hu'] using hx'
  · exact iUnion_subset (nonextremePiece_subset hK)

theorem nonextreme_fsigma [ProperSpace E] {K : Set E} (hc : IsClosed K) (hv : Convex ℝ K) : FSigma (K\K.extremePoints ℝ) :=
  ⟨nonextremePiece K,fun n => (compact_nonextremePiece hc n).isClosed,nonextreme_eq_union hv⟩
end
end K6Plane

#print axioms K6Plane.truncated
#print axioms K6Plane.nonextremePiece
#print axioms K6Plane.compact_truncated
#print axioms K6Plane.compact_nonextremePiece
#print axioms K6Plane.nonextremePiece_subset
#print axioms K6Plane.nonextreme_eq_union
#print axioms K6Plane.nonextreme_fsigma
