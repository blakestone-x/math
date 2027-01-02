import LeafMoments
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
variable {V : Type*} [Fintype V] [DecidableEq V]

omit [DecidableEq V] in
theorem lap_sub (w : V→V→ℝ) (f h : V→ℝ) (a : V) :
    lap w (fun v=>f v-h v) a=lap w f a-lap w h a := by
  unfold lap
  rw [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro b _
  ring

omit [DecidableEq V] in
theorem lap_total_zero (w : V→V→ℝ) (hw : ∀ a b,w a b=w b a) (f : V→ℝ) :
    (∑ a,lap w f a)=0 := by
  have h:=lap_pair w hw (fun _=>1) f
  simpa [lap] using h

theorem dirichlet_kernel_zero (G : SimpleGraph V) [DecidableRel G.Adj] (hc:G.Connected)
    (y : V) (f : V→ℝ) (hy:f y=0) (hf:∀ a≠y,lap (graphWeight G) f a=0) :
    ∀ a,f a=0 := by
  have h1 (a : V) : f a*lap (graphWeight G) f a=0 := by
    by_cases ha:a=y
    · subst a; simp [hy]
    · rw [hf a ha,mul_zero]
  have hs := lap_total_zero (graphWeight G) (graphWeight_symm G) (fun a=>f a^2)
  simp_rw [lap_square,Finset.sum_sub_distrib,show ∀ a,2*f a*lap (graphWeight G) f a=0 by
    intro a; rw [mul_assoc,h1,mul_zero],Finset.sum_const_zero] at hs
  have hz : (∑ a : V,∑ b : V,graphWeight G a b*(f a-f b)^2)=0 := by linarith
  have hadj (a b : V) (hab:G.Adj a b) : f a=f b := by
    have hl : graphWeight G a b*(f a-f b)^2≤∑ v,graphWeight G a v*(f a-f v)^2 :=
      Finset.single_le_sum (fun v _=>mul_nonneg (graphWeight_nonneg G a v) (sq_nonneg (f a-f v))) (Finset.mem_univ b)
    have hh : (∑ v,graphWeight G a v*(f a-f v)^2)≤∑ u : V,∑ v : V,graphWeight G u v*(f u-f v)^2 :=
      Finset.single_le_sum (fun u _=>Finset.sum_nonneg (fun v _=>mul_nonneg (graphWeight_nonneg G u v) (sq_nonneg (f u-f v)))) (Finset.mem_univ a)
    rw [hz] at hh
    have hh' := hl.trans hh
    simp [graphWeight,hab] at hh'
    nlinarith
  have hreach {a b : V} (p : G.Walk a b) : f a=f b := by
    induction p with
    | nil=>rfl
    | cons hab p ih=>exact (hadj _ _ hab).trans ih
  intro a
  obtain ⟨p⟩:=hc a y
  exact (hreach p).trans hy

theorem dirichlet_unique (G : SimpleGraph V) [DecidableRel G.Adj] (hc:G.Connected)
    (y : V) (f h : V→ℝ) (hf:f y=0) (hh:h y=0)
    (he:∀ a≠y,lap (graphWeight G) f a=lap (graphWeight G) h a) :
    f=h := by
  have hz:=dirichlet_kernel_zero G hc y (fun a=>f a-h a) (by simp [hf,hh])
    (fun a ha=>by rw [lap_sub,he a ha,sub_self])
  funext a
  exact sub_eq_zero.mp (hz a)

def extendDirichlet (y : V) (f : {v : V // v≠y}→ℝ) (a : V) : ℝ :=
  if ha:a≠y then f ⟨a,ha⟩ else 0

omit [Fintype V] in
theorem extendDirichlet_root (y : V) (f : {v : V // v≠y}→ℝ) : extendDirichlet y f y=0 := by
  simp [extendDirichlet]

def dirichletMap (G : SimpleGraph V) [DecidableRel G.Adj] (y : V) :
    ({v : V // v≠y}→ℝ)→ₗ[ℝ]({v : V // v≠y}→ℝ) where
  toFun f a := lap (graphWeight G) (extendDirichlet y f) a.val
  map_add' f h := by
    ext a
    change lap (graphWeight G) (extendDirichlet y (f+h)) a.val=
      lap (graphWeight G) (extendDirichlet y f) a.val+lap (graphWeight G) (extendDirichlet y h) a.val
    unfold lap
    rw [← Finset.sum_add_distrib]
    have he (v : V) : extendDirichlet y (f+h) v=extendDirichlet y f v+extendDirichlet y h v := by
      by_cases hv:v=y
      · subst v; simp [extendDirichlet]
      · simp [extendDirichlet,hv]
    simp_rw [he]
    apply Finset.sum_congr rfl
    intro v _
    ring
  map_smul' r f := by
    ext a
    change lap (graphWeight G) (extendDirichlet y (r • f)) a.val=r*lap (graphWeight G) (extendDirichlet y f) a.val
    unfold lap
    rw [Finset.mul_sum]
    have he (v : V) : extendDirichlet y (r • f) v=r*extendDirichlet y f v := by
      by_cases hv:v=y
      · subst v; simp [extendDirichlet]
      · simp [extendDirichlet,hv]
    simp_rw [he]
    apply Finset.sum_congr rfl
    intro v _
    ring

theorem dirichletMap_injective (G : SimpleGraph V) [DecidableRel G.Adj] (hc:G.Connected) (y : V) :
    Function.Injective (dirichletMap G y) := by
  intro f h hfh
  have he : extendDirichlet y f=extendDirichlet y h := dirichlet_unique G hc y _ _
    (extendDirichlet_root _ _) (extendDirichlet_root _ _) (fun a ha=>congrFun hfh ⟨a,ha⟩)
  funext a
  have hh:=congrFun he a.val
  simpa [extendDirichlet,a.property] using hh

theorem dirichlet_solution_exists (G : SimpleGraph V) [DecidableRel G.Adj] (hc:G.Connected)
    (y : V) (r : V→ℝ) : ∃ f : V→ℝ,f y=0 ∧ ∀ a≠y,lap (graphWeight G) f a=r a := by
  classical
  have hs := LinearMap.injective_iff_surjective.mp (dirichletMap_injective G hc y)
  obtain ⟨f,hf⟩:=hs (fun a=>r a.val)
  exact ⟨extendDirichlet y f,extendDirichlet_root _ _,fun a ha=>congrFun hf ⟨a,ha⟩⟩

end TreeHit

#print axioms TreeHit.lap_sub
#print axioms TreeHit.lap_total_zero
#print axioms TreeHit.dirichlet_kernel_zero
#print axioms TreeHit.dirichlet_unique
#print axioms TreeHit.extendDirichlet
#print axioms TreeHit.extendDirichlet_root
#print axioms TreeHit.dirichletMap
#print axioms TreeHit.dirichletMap_injective
#print axioms TreeHit.dirichlet_solution_exists
