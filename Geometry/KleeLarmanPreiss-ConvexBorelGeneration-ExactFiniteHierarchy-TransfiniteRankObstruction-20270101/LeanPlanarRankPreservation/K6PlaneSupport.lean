import K6PlaneConditional
namespace K6Plane
open Set Metric Classical
noncomputable section
abbrev Plane := ℝ×ℝ

def uCoord (swap : Bool) (z : Plane) : ℝ := if swap then z.2 else z.1
def vCoord (swap : Bool) (z : Plane) : ℝ := if swap then z.1 else z.2

theorem continuous_u (s : Bool) : Continuous (uCoord s) := by
  cases s
  · exact continuous_fst
  · exact continuous_snd
theorem continuous_v (s : Bool) : Continuous (vCoord s) := by
  cases s
  · exact continuous_snd
  · exact continuous_fst

theorem coord_inj (s : Bool) {x y : Plane} (hu : uCoord s x=uCoord s y) (hv : vCoord s x=vCoord s y) : x=y := by
  cases s <;> simp [uCoord,vCoord] at hu hv
  · exact Prod.ext hu hv
  · exact Prod.ext hv hu

theorem u_combo (s : Bool) (a b : ℝ) (x y : Plane) :
    uCoord s (a•x+b•y)=a*uCoord s x+b*uCoord s y := by cases s <;> rfl
theorem v_combo (s : Bool) (a b : ℝ) (x y : Plane) :
    vCoord s (a•x+b•y)=a*vCoord s x+b*vCoord s y := by cases s <;> rfl

def graphFace (K : Set Plane) (s : Bool) (p : ℝ×ℝ) : Set Plane :=
    {z∈K | vCoord s z=p.1*uCoord s z+p.2}

def Support (K : Set Plane) (s side : Bool) (p : ℝ×ℝ) : Prop :=
    (∀ z∈K, if side then vCoord s z≤p.1*uCoord s z+p.2 else p.1*uCoord s z+p.2≤vCoord s z) ∧
      ∃ x∈graphFace K s p,∃ y∈graphFace K s p,uCoord s x<uCoord s y

theorem graphFace_closed {K : Set Plane} (hK : IsClosed K) (s : Bool) (p : ℝ×ℝ) : IsClosed (graphFace K s p) :=
  hK.inter (isClosed_eq (continuous_v s) ((continuous_const.mul (continuous_u s)).add continuous_const))

theorem graphFace_convex {K : Set Plane} (hK : Convex ℝ K) (s : Bool) (p : ℝ×ℝ) : Convex ℝ (graphFace K s p) := by
  intro x hx y hy a b ha hb hab
  refine ⟨hK hx.1 hy.1 ha hb hab,?_⟩
  change vCoord s (a•x+b•y)=p.1*uCoord s (a•x+b•y)+p.2
  rw [u_combo,v_combo,hx.2,hy.2]
  linear_combination p.2*hab

theorem graphFace_extreme {K : Set Plane} {s side : Bool} {p : ℝ×ℝ} (h : Support K s side p) :
    IsExtreme ℝ K (graphFace K s p) := by
  refine ⟨fun _ hx => hx.1,?_⟩
  intro x hx y hy z hz hseg
  obtain ⟨a,b,ha,hb,hab,rfl⟩ := hseg
  have hZ := hz.2
  change vCoord s (a•x+b•y)=p.1*uCoord s (a•x+b•y)+p.2 at hZ
  rw [u_combo,v_combo] at hZ
  refine ⟨hx,?_⟩
  have hxI := h.1 x hx
  have hyI := h.1 y hy
  cases side <;> simp at hxI hyI
  · have H : a*(vCoord s x-(p.1*uCoord s x+p.2))+b*(vCoord s y-(p.1*uCoord s y+p.2))=0 := by
      linear_combination hZ-p.2*hab
    by_contra hn
    have H1 := mul_pos ha (sub_pos.mpr (lt_of_le_of_ne hxI (Ne.symm hn)))
    have H2 := mul_nonneg hb.le (sub_nonneg.mpr hyI)
    linarith
  · have H : a*((p.1*uCoord s x+p.2)-vCoord s x)+b*((p.1*uCoord s y+p.2)-vCoord s y)=0 := by
      linear_combination -hZ+p.2*hab
    by_contra hn
    have H1 := mul_pos ha (sub_pos.mpr (lt_of_le_of_ne hxI hn))
    have H2 := mul_nonneg hb.le (sub_nonneg.mpr hyI)
    linarith

theorem graphFace_line {K : Set Plane} (s : Bool) (p : ℝ×ℝ) :
    ∃ f : ℝ→ᵃ[ℝ] Plane,graphFace K s p⊆range f := by
  cases s
  · refine ⟨AffineMap.lineMap (0,p.2) (1,p.1+p.2),?_⟩
    intro z hz
    refine ⟨z.1,?_⟩
    have he := hz.2
    change z.2=p.1*z.1+p.2 at he
    rw [AffineMap.lineMap_apply_module]
    ext <;> simp [he,smul_eq_mul]; ring
  · refine ⟨AffineMap.lineMap (p.2,0) (p.1+p.2,1),?_⟩
    intro z hz
    refine ⟨z.2,?_⟩
    have he := hz.2
    change z.1=p.1*z.2+p.2 at he
    rw [AffineMap.lineMap_apply_module]
    ext <;> simp [he,smul_eq_mul]; ring

def projection (K : Set Plane) (s : Bool) (p : ℝ×ℝ) : Set ℝ := uCoord s '' graphFace K s p

theorem projection_convex {K : Set Plane} (hK : Convex ℝ K) (s : Bool) (p : ℝ×ℝ) : Convex ℝ (projection K s p) := by
  intro x hx y hy a b ha hb hab
  obtain ⟨u,hu,rfl⟩ := hx
  obtain ⟨v,hv,rfl⟩ := hy
  exact ⟨a•u+b•v,graphFace_convex hK s p hu hv ha hb hab,u_combo s a b u v⟩

theorem projection_interior_nonempty {K : Set Plane} (hK : Convex ℝ K) {s side : Bool} {p : ℝ×ℝ}
    (h : Support K s side p) : (interior (projection K s p)).Nonempty := by
  obtain ⟨x,hx,y,hy,hxy⟩ := h.2
  have hx' : uCoord s x∈projection K s p := ⟨x,hx,rfl⟩
  have hy' : uCoord s y∈projection K s p := ⟨y,hy,rfl⟩
  have hh : Ioo (uCoord s x) (uCoord s y)⊆projection K s p :=
    Ioo_subset_Icc_self.trans ((projection_convex hK s p).ordConnected.out hx' hy')
  exact (nonempty_Ioo.mpr hxy).mono (interior_maximal hh isOpen_Ioo)

theorem projection_agreement {K : Set Plane} {s side : Bool} {p q : ℝ×ℝ}
    (hp : Support K s side p) (hq : Support K s side q) {t : ℝ}
    (hpt : t∈projection K s p) (hqt : t∈projection K s q) :
    p.1*t+p.2=q.1*t+q.2 := by
  obtain ⟨x,hx,hxt⟩ := hpt
  obtain ⟨y,hy,hyt⟩ := hqt
  have hxp := hp.1 y hy.1
  have hyq := hq.1 x hx.1
  have h1 := hx.2
  have h2 := hy.2
  change vCoord s x=p.1*uCoord s x+p.2 at h1
  change vCoord s y=q.1*uCoord s y+q.2 at h2
  rw [hxt] at h1 hyq
  rw [hyt] at h2 hxp
  cases side <;> simp at hxp hyq <;> linarith

theorem distinct_projection_interiors {K : Set Plane} {s side : Bool} {p q : ℝ×ℝ}
    (hp : Support K s side p) (hq : Support K s side q) (hne : p≠q) :
    Disjoint (interior (projection K s p)) (interior (projection K s q)) := by
  rw [Set.disjoint_left]
  intro t ht ht'
  have ho : IsOpen (interior (projection K s p) ∩ interior (projection K s q)) := isOpen_interior.inter isOpen_interior
  obtain ⟨r,hr,hball⟩ := Metric.isOpen_iff.mp ho t ⟨ht,ht'⟩
  let t' := t+r/2
  have ht'' : t'∈ball t r := by
    rw [mem_ball,Real.dist_eq]
    dsimp [t']
    rw [show t+r/2-t=r/2 by ring,abs_of_pos (by positivity)]
    linarith
  have hh := hball ht''
  have h1 := projection_agreement hp hq (interior_subset ht) (interior_subset ht')
  have h2 := projection_agreement hp hq (interior_subset hh.1) (interior_subset hh.2)
  apply hne
  have hm : p.1=q.1 := by
    have H : (p.1-q.1)*(t'-t)=0 := by linear_combination h2-h1
    have H' : t'-t≠0 := by dsimp [t']; linarith
    exact sub_eq_zero.mp ((mul_eq_zero.mp H).resolve_right H')
  exact Prod.ext hm (by rw [hm] at h1; linarith)

theorem countable_supports {K : Set Plane} (hK : Convex ℝ K) (s side : Bool) : Countable {p : ℝ×ℝ // Support K s side p} := by
  apply Pairwise.countable_of_isOpen_disjoint (s:=fun p : {p : ℝ×ℝ // Support K s side p} => interior (projection K s p))
  · intro p q hne
    exact distinct_projection_interiors p.property q.property (fun he => hne (Subtype.ext he))
  · exact fun _ => isOpen_interior
  · exact fun p => projection_interior_nonempty hK p.property
end
end K6Plane

#print axioms K6Plane.Plane
#print axioms K6Plane.uCoord
#print axioms K6Plane.vCoord
#print axioms K6Plane.continuous_u
#print axioms K6Plane.continuous_v
#print axioms K6Plane.coord_inj
#print axioms K6Plane.u_combo
#print axioms K6Plane.v_combo
#print axioms K6Plane.graphFace
#print axioms K6Plane.Support
#print axioms K6Plane.graphFace_closed
#print axioms K6Plane.graphFace_convex
#print axioms K6Plane.graphFace_extreme
#print axioms K6Plane.graphFace_line
#print axioms K6Plane.projection
#print axioms K6Plane.projection_convex
#print axioms K6Plane.projection_interior_nonempty
#print axioms K6Plane.projection_agreement
#print axioms K6Plane.distinct_projection_interiors
#print axioms K6Plane.countable_supports
