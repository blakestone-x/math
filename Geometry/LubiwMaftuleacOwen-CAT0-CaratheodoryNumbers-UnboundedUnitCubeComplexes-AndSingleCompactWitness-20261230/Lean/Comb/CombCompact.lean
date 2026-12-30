import CombHull
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
namespace Comb
set_option maxHeartbeats 0
def squareParams : Set (ℝ×ℝ) :=
  (Set.Icc 0 (Real.sqrt 2) ×ˢ Set.Icc 0 1) ∩
    ({p | p.1*Real.cos (Real.pi/2*p.2)≤1} ∩ {p | p.1*Real.sin (Real.pi/2*p.2)≤1})
abbrev Param := ↥squareParams
theorem squareParams_compact : IsCompact squareParams := by
  unfold squareParams
  apply (isCompact_Icc.prod isCompact_Icc).inter_right
  apply IsClosed.inter <;> apply isClosed_le <;> fun_prop
noncomputable instance : CompactSpace Param := isCompact_iff_compactSpace.mp squareParams_compact
def pr (p : Param) : ℝ := p.val.1
def pt (p : Param) : ℝ := p.val.2
theorem pr_nonneg (p : Param) : 0≤pr p := p.property.1.1.1
theorem pr_le (p : Param) : pr p≤Real.sqrt 2 := p.property.1.1.2
theorem pt_nonneg (p : Param) : 0≤pt p := p.property.1.2.1
theorem pt_le (p : Param) : pt p≤1 := p.property.1.2.2
def trunkDir (m : Nat) (i : Fin m) (t : ℝ) (h0 : 0≤t) (h1 : t≤1) : Dir m where
  anchor := (i.val:ℝ)+t
  height := 0
  anchor_nonneg := by positivity
  anchor_le := by
    have h : (i.val:ℝ)+1≤m := by exact_mod_cast (show i.val+1≤m by omega)
    linarith
  height_nonneg := le_rfl
  height_le := by norm_num
  spur := fun h=>False.elim (h rfl)
def branchDir (m : Nat) (i : Fin m) (t : ℝ) (h0 : 0≤t) (h1 : t≤1) : Dir m where
  anchor := (i.val+1:Nat)
  height := t
  anchor_nonneg := by positivity
  anchor_le := by exact_mod_cast (show i.val+1≤m by omega)
  height_nonneg := h0
  height_le := h1
  spur := fun _=>⟨i.val+1,by omega,by omega,rfl⟩
abbrev Edge (m : Nat) := Fin m ⊕ Fin m
def chartDir (m : Nat) (e : Edge m) (p : Param) : Dir m :=
  match e with
  | .inl i=>trunkDir m i (pt p) (pt_nonneg p) (pt_le p)
  | .inr i=>branchDir m i (pt p) (pt_nonneg p) (pt_le p)
theorem chartDir_dist (m : Nat) (e : Edge m) (p q : Param) :
    adist (chartDir m e p) (chartDir m e q)=|pt p-pt q| := by
  classical
  cases e with
  | inl i =>
    change adist (trunkDir m i (pt p) (pt_nonneg p) (pt_le p)) (trunkDir m i (pt q) (pt_nonneg q) (pt_le q))=_
    by_cases h:pt p=pt q
    · have he : chartDir m (Sum.inl i) p=chartDir m (Sum.inl i) q := Dir.ext (by simp [chartDir,trunkDir,h]) rfl
      change adist (chartDir m (Sum.inl i) p) (chartDir m (Sum.inl i) q)=_
      rw [he,adist_self,h,sub_self,abs_zero]
    · have hn : (i.val:ℝ)+pt p≠(i.val:ℝ)+pt q := fun he=>h (add_left_cancel he)
      simp only [adist,trunkDir,if_neg hn,zero_add]
      congr 1
      ring
  | inr i =>
    simp [chartDir,branchDir,adist]
open Classical in
noncomputable def conePoint {m : Nat} (r : ℝ) (_hr : 0≤r) (d : Dir m) : Point m :=
  if h:0<r then Point.ray r h d else Point.apex
theorem conePoint_dist {m : Nat} (r s : ℝ) (hr : 0≤r) (hs : 0≤s) (x y : Dir m) :
    dist (conePoint r hr x) (conePoint s hs y)=cdist r s (angle x y) := by
  classical
  by_cases h1:0<r <;> by_cases h2:0<s
  · rw [conePoint,conePoint,dif_pos h1,dif_pos h2,ray_dist]
  · have he : s=0 := le_antisymm (le_of_not_gt h2) hs
    subst s
    rw [conePoint,conePoint,dif_pos h1,dif_neg (by norm_num),dist_comm,dist_apex,cdist_symm,cdist_radius_zero _ _ hr]
    rfl
  · have he : r=0 := le_antisymm (le_of_not_gt h1) hr
    subst r
    rw [conePoint,conePoint,dif_neg (by norm_num),dif_pos h2,dist_apex,cdist_radius_zero _ _ hs]
    rfl
  · have he : r=0 := le_antisymm (le_of_not_gt h1) hr
    have he' : s=0 := le_antisymm (le_of_not_gt h2) hs
    subst r; subst s
    rw [conePoint,conePoint,dif_neg (by norm_num),dif_neg (by norm_num),dist_self,cdist_radius_zero _ _ le_rfl]
noncomputable def chart (m : Nat) (e : Edge m) (p : Param) : Point m :=
  conePoint (pr p) (pr_nonneg p) (chartDir m e p)
theorem chart_distance (m : Nat) (e : Edge m) (p q : Param) :
    dist (chart m e p) (chart m e q)=cdist (pr p) (pr q) (Real.pi/2*|pt p-pt q|) := by
  rw [chart,chart,conePoint_dist]
  unfold angle
  rw [chartDir_dist]
  have h : |pt p-pt q|≤1 := abs_le.mpr ⟨by linarith [pt_nonneg p,pt_le q],by linarith [pt_nonneg q,pt_le p]⟩
  rw [min_eq_right (by nlinarith [Real.pi_pos, mul_nonneg Real.pi_pos.le (sub_nonneg.mpr h)])]
theorem chart_continuous (m : Nat) (e : Edge m) : Continuous (chart m e) := by
  apply continuous_iff_continuous_dist.mpr
  simp only [chart_distance,cdist,pr,pt]
  fun_prop
noncomputable def Y (m : Nat) : Set (Point m) := ⋃ e : Edge m,Set.range (chart m e)
theorem Y_compact (m : Nat) : IsCompact (Y m) :=
  isCompact_iUnion (fun e=>isCompact_range (chart_continuous m e))
def unitParam (r t : ℝ) (hr0 : 0≤r) (hr1 : r≤1) (ht0 : 0≤t) (ht1 : t≤1) : Param := by
  have hsqrt : (1:ℝ)≤Real.sqrt 2 := by nlinarith [Real.sq_sqrt (show (0:ℝ)≤2 by norm_num),Real.sqrt_nonneg 2]
  refine ⟨(r,t),⟨⟨⟨hr0,hr1.trans hsqrt⟩,⟨ht0,ht1⟩⟩,?_⟩⟩
  exact ⟨(mul_le_mul_of_nonneg_left (Real.cos_le_one _) hr0).trans (by simpa using hr1),
    (mul_le_mul_of_nonneg_left (Real.sin_le_one _) hr0).trans (by simpa using hr1)⟩
theorem trunk_cover (m : Nat) (hm : 0<m) (x : ℝ) (h0 : 0≤x) (hmx : x≤m) :
    ∃ i:Fin m,∃ t:ℝ,0≤t ∧ t≤1 ∧ x=(i.val:ℝ)+t := by
  by_cases h:x=(m:ℝ)
  · refine ⟨⟨m-1,by omega⟩,1,by norm_num,le_rfl,?_⟩
    rw [h,Nat.cast_sub (by omega : 1≤m)]
    norm_num
  · let i : Fin m := ⟨Nat.floor x,(Nat.floor_lt h0).2 (lt_of_le_of_ne hmx h)⟩
    refine ⟨i,x-i.val,?_,?_,by ring⟩
    · exact sub_nonneg.mpr (Nat.floor_le h0)
    · have h := Nat.lt_floor_add_one x
      dsimp [i]
      linarith
theorem unit_radius_mem_Y (m : Nat) (hm : 0<m) (x : Point m) (hx : radius x≤1) : x∈Y m := by
  cases x with
  | apex =>
    let e : Edge m := Sum.inl ⟨0,hm⟩
    let p := unitParam 0 0 le_rfl (by norm_num) le_rfl (by norm_num)
    refine Set.mem_iUnion.mpr ⟨e,p,?_⟩
    unfold chart conePoint
    rw [dif_neg]
    norm_num [pr,p,unitParam]
  | ray r hr d =>
    change r≤1 at hx
    by_cases h:d.height=0
    · obtain ⟨i,t,h0,h1,he⟩ := trunk_cover m hm d.anchor d.anchor_nonneg d.anchor_le
      let p := unitParam r t hr.le hx h0 h1
      have hdir : chartDir m (Sum.inl i) p=d := Dir.ext (by exact he.symm) h.symm
      refine Set.mem_iUnion.mpr ⟨Sum.inl i,p,?_⟩
      unfold chart
      rw [hdir]
      change conePoint r hr.le d=Point.ray r hr d
      unfold conePoint
      rw [dif_pos hr]
    · obtain ⟨i,hi,him,he⟩ := d.spur h
      let k : Fin m := ⟨i-1,by omega⟩
      let p := unitParam r d.height hr.le hx d.height_nonneg d.height_le
      have hdir : chartDir m (Sum.inr k) p=d := by
        apply Dir.ext
        · change ((i-1+1:Nat):ℝ)=d.anchor
          rw [show i-1+1=i by omega,he]
        · rfl
      refine Set.mem_iUnion.mpr ⟨Sum.inr k,p,?_⟩
      unfold chart
      rw [hdir]
      change conePoint r hr.le d=Point.ray r hr d
      unfold conePoint
      rw [dif_pos hr]
abbrev YPoint (m : Nat) := ↥(Y m)
noncomputable instance (m : Nat) : CompactSpace (YPoint m) :=
  isCompact_iff_compactSpace.mp (Y_compact m)
noncomputable def ymark (m : Nat) (hm : 0<m) (i : Fin (m+1)) : YPoint m :=
  ⟨markPoint m i.val (by have:=i.isLt;omega),unit_radius_mem_Y m hm _ (by simp [markPoint,radius])⟩
noncomputable def ygen (m : Nat) (hm : 0<m) (i : Nat) (hi : i≤m) : YPoint m :=
  ⟨genPoint m i hi,unit_radius_mem_Y m hm _ (rad_le_one i)⟩
noncomputable def ymarks (m : Nat) (hm : 0<m) : Set (YPoint m) := Set.range (ymark m hm)
def GeoConvexY {m : Nat} (A : Set (YPoint m)) : Prop :=
  ∀ x∈A,∀ y∈A,∀ z,dist x z+dist z y=dist x y→z∈A
def geoHullY {m : Nat} (P : Set (YPoint m)) : Set (YPoint m) :=
  {x | ∀ A,GeoConvexY A→P⊆A→x∈A}
def closedGeoHullY {m : Nat} (P : Set (YPoint m)) : Set (YPoint m) :=
  {x | ∀ A,IsClosed A→GeoConvexY A→P⊆A→x∈A}
def sectY {m : Nat} (j : Nat) : Set (YPoint m) := Subtype.val ⁻¹' Sect j
theorem sectY_closed {m : Nat} (j : Nat) : IsClosed (sectY (m:=m) j) :=
  (sect_isClosed j).preimage continuous_subtype_val
theorem sectY_convex {m : Nat} (j : Nat) : GeoConvexY (sectY (m:=m) j) := by
  intro x hx y hy z hz
  exact sect_convex j x.val hx y.val hy z.val hz
theorem ymark_inj (m : Nat) (hm : 0<m) : Function.Injective (ymark m hm) := by
  intro i j h
  exact markPoint_inj m (congrArg Subtype.val h)
theorem yfinal_in_hull (m : Nat) (hm : 0<m) : ygen m hm m le_rfl∈geoHullY (ymarks m hm) := by
  intro A hA hsub
  have h (i : Nat) (hi : i≤m) : ygen m hm i hi∈A := by
    induction i with
    | zero =>
      have he : ygen m hm 0 hi=ymark m hm ⟨0,by omega⟩ := Subtype.ext (genPoint_zero m)
      rw [he]
      exact hsub ⟨⟨0,by omega⟩,rfl⟩
    | succ i ih =>
      exact hA _ (ih (by omega)) _ (hsub ⟨⟨i+1,by omega⟩,rfl⟩) _ (genPoint_next_between m i hi)
  exact h m le_rfl
theorem compact_comb_essential {m : Nat} (hm : 0<m) (S : Set (YPoint m))
    (hS : S⊆ymarks m hm) (hproper : S≠ymarks m hm) :
    ygen m hm m le_rfl∈geoHullY (ymarks m hm) ∧
    ∀ z∈closedGeoHullY S, rad m*Real.sqrt 2/2≤dist (ygen m hm m le_rfl) z := by
  refine ⟨yfinal_in_hull m hm,?_⟩
  classical
  have he : ∃ i : Fin (m+1),ymark m hm i∉S := by
    by_contra h
    push Not at h
    apply hproper
    apply Set.Subset.antisymm hS
    rintro x ⟨i,rfl⟩
    exact h i
  obtain ⟨j,hj⟩ := he
  have hsub : S⊆sectY j.val := by
    intro x hx
    obtain ⟨i,rfl⟩ := hS hx
    apply mark_in_sect_except
    intro hij
    have hd : i=j := Fin.ext hij
    exact hj (hd ▸ hx)
  intro z hz
  exact genPoint_distance_barrier m j.val (by have:=j.isLt;omega) z.val (hz _ (sectY_closed j.val) (sectY_convex j.val) hsub)
noncomputable def squareCoord (p : Param) : ℝ×ℝ := polar (pr p) (Real.pi/2*pt p)
def square : Set (ℝ×ℝ) := Set.Icc 0 1 ×ˢ Set.Icc 0 1
theorem squareCoord_mem (p : Param) : squareCoord p∈square := by
  have h0 : 0≤Real.pi/2*pt p := by positivity [pt_nonneg p]
  have h1 : Real.pi/2*pt p≤Real.pi/2 := by nlinarith [Real.pi_pos,pt_le p,mul_nonneg Real.pi_pos.le (sub_nonneg.mpr (pt_le p))]
  have hc := Real.cos_nonneg_of_mem_Icc (show Real.pi/2*pt p∈Set.Icc (-(Real.pi/2)) (Real.pi/2) from ⟨by linarith [Real.pi_pos],h1⟩)
  have hs := Real.sin_nonneg_of_nonneg_of_le_pi h0 (by linarith [Real.pi_pos])
  exact ⟨⟨mul_nonneg (pr_nonneg p) hc,p.property.2.1⟩,⟨mul_nonneg (pr_nonneg p) hs,p.property.2.2⟩⟩
theorem square_chart_distance (m : Nat) (e : Edge m) (p q : Param) :
    dist (chart m e p) (chart m e q)=edist2 (squareCoord p) (squareCoord q) := by
  rw [chart_distance,squareCoord,squareCoord,polar_dist]
  by_cases h:pt q≤pt p
  · rw [abs_of_nonneg (sub_nonneg.mpr h)]
    congr 1
    ring
  · rw [abs_of_nonpos (sub_nonpos.mpr (le_of_not_ge h))]
    rw [show Real.pi/2*(-(pt p-pt q))=-(Real.pi/2*pt p-Real.pi/2*pt q) by ring,cdist_neg]
theorem squareCoord_onto {z : ℝ×ℝ} (hz : z∈square) : ∃ p : Param,squareCoord p=z := by
  rcases z with ⟨x,y⟩
  have hx0 : 0≤x := hz.1.1
  have hx1 : x≤1 := hz.1.2
  have hy0 : 0≤y := hz.2.1
  have hy1 : y≤1 := hz.2.2
  by_cases h : x=0 ∧ y=0
  · rcases h with ⟨rfl,rfl⟩
    exact ⟨unitParam 0 0 le_rfl (by norm_num) le_rfl (by norm_num),by simp [squareCoord,polar,pr,pt,unitParam]⟩
  let r := norm2 x y
  have hr2 : r^2=x^2+y^2 := norm2_sq _ _
  have hr0 : 0≤r := norm2_nonneg _ _
  have hr : 0<r := by
    by_contra hnot
    have he : r=0 := le_antisymm (le_of_not_gt hnot) hr0
    apply h
    constructor <;> nlinarith
  have hxr : x≤r := by nlinarith
  have hdiv0 : 0≤x/r := div_nonneg hx0 hr0
  have hdiv1 : x/r≤1 := (div_le_one hr).2 hxr
  let a := Real.arccos (x/r)
  have ha0 : 0≤a := Real.arccos_nonneg _
  have ha1 : a≤Real.pi/2 := by
    rw [←Real.arccos_zero]
    exact Real.arccos_le_arccos hdiv0
  have hc : Real.cos a=x/r := Real.cos_arccos (by linarith) hdiv1
  have hs0 : 0≤Real.sin a := Real.sin_nonneg_of_nonneg_of_le_pi ha0 (by linarith [Real.pi_pos])
  have hcx : r*Real.cos a=x := by rw [hc]; field_simp
  have hsy : r*Real.sin a=y := by
    have htrig := Real.sin_sq_add_cos_sq a
    have he : (r*Real.sin a)^2+(r*Real.cos a)^2=r^2 := by
      linear_combination r^2*htrig
    rw [hcx] at he
    have hpos := mul_nonneg hr0 hs0
    nlinarith
  have hr1 : r≤Real.sqrt 2 := by
    have hsq := Real.sq_sqrt (show (0:ℝ)≤2 by norm_num)
    have hnon := Real.sqrt_nonneg 2
    nlinarith [mul_nonneg hx0 (sub_nonneg.mpr hx1),mul_nonneg hy0 (sub_nonneg.mpr hy1)]
  let t := a/(Real.pi/2)
  have ht0 : 0≤t := div_nonneg ha0 (by positivity)
  have ht1 : t≤1 := (div_le_one (by positivity)).2 ha1
  have hta : Real.pi/2*t=a := by dsimp [t]; field_simp [Real.pi_ne_zero]
  let p : Param := ⟨(r,t),⟨⟨⟨hr0,hr1⟩,⟨ht0,ht1⟩⟩,⟨by change r*Real.cos (Real.pi/2*t)≤1; rwa [hta,hcx],by change r*Real.sin (Real.pi/2*t)≤1; rwa [hta,hsy]⟩⟩⟩
  refine ⟨p,?_⟩
  change (r*Real.cos (Real.pi/2*t),r*Real.sin (Real.pi/2*t))=(x,y)
  rw [hta,hcx,hsy]
end Comb

#print axioms Comb.squareParams_compact
#print axioms Comb.pr_nonneg
#print axioms Comb.pr_le
#print axioms Comb.pt_nonneg
#print axioms Comb.pt_le
#print axioms Comb.chartDir_dist
#print axioms Comb.conePoint_dist
#print axioms Comb.chart_distance
#print axioms Comb.chart_continuous
#print axioms Comb.Y_compact
#print axioms Comb.trunk_cover
#print axioms Comb.unit_radius_mem_Y
#print axioms Comb.sectY_closed
#print axioms Comb.sectY_convex
#print axioms Comb.ymark_inj
#print axioms Comb.yfinal_in_hull
#print axioms Comb.compact_comb_essential
#print axioms Comb.squareCoord_mem
#print axioms Comb.square_chart_distance
#print axioms Comb.squareCoord_onto
