import CombMetric
namespace Comb
set_option maxHeartbeats 0
theorem norm2_scale (x y c : ℝ) (hc : 0 ≤ c) : norm2 (c*x) (c*y)=c*norm2 x y := by
  unfold norm2
  rw [show (c*x)^2+(c*y)^2=c^2*(x^2+y^2) by ring,Real.sqrt_mul (sq_nonneg c),Real.sqrt_sq hc]
noncomputable def lerp2 (p q : ℝ×ℝ) (lmb : ℝ) : ℝ×ℝ :=
  ((1-lmb)*p.1+lmb*q.1,(1-lmb)*p.2+lmb*q.2)
theorem lerp2_between (p q : ℝ×ℝ) (lmb : ℝ) (h0 : 0 ≤ lmb) (h1 : lmb ≤ 1) :
    edist2 p (lerp2 p q lmb)+edist2 (lerp2 p q lmb) q=edist2 p q := by
  unfold edist2 lerp2
  change norm2 (p.1-((1-lmb)*p.1+lmb*q.1)) (p.2-((1-lmb)*p.2+lmb*q.2))+
    norm2 ((1-lmb)*p.1+lmb*q.1-q.1) ((1-lmb)*p.2+lmb*q.2-q.2)=_
  rw [show p.1-((1-lmb)*p.1+lmb*q.1)=lmb*(p.1-q.1) by ring,
      show p.2-((1-lmb)*p.2+lmb*q.2)=lmb*(p.2-q.2) by ring,
      show (1-lmb)*p.1+lmb*q.1-q.1=(1-lmb)*(p.1-q.1) by ring,
      show (1-lmb)*p.2+lmb*q.2-q.2=(1-lmb)*(p.2-q.2) by ring,
      norm2_scale _ _ _ h0,norm2_scale _ _ _ (sub_nonneg.mpr h1)]
  ring
theorem cdist_neg (r s θ : ℝ) : cdist r s (-θ)=cdist r s θ := by unfold cdist; rw [Real.cos_neg]
theorem cdist_crossing (r : ℝ) (hr : 0  <  r) :
    let t := r/(1+Real.sqrt 2*r)
    cdist r t (Real.pi/2)+cdist t 1 (Real.pi/4)=cdist r 1 (3*Real.pi/4) := by
  let t := r/(1+Real.sqrt 2*r)
  let lmb := r*Real.sqrt 2/(1+Real.sqrt 2*r)
  have hd : 0  <  1+Real.sqrt 2*r := by positivity
  have hsq : (Real.sqrt 2)^2=2 := Real.sq_sqrt (by norm_num)
  have hlmb0 : 0 ≤ lmb := div_nonneg (by positivity) hd.le
  have hlmb1 : lmb ≤ 1 := (div_le_iff₀ hd).2 (by ring_nf; linarith)
  have he : lerp2 (0,-r) (Real.sqrt 2/2,Real.sqrt 2/2) lmb=(t,0) := by
    apply Prod.ext
    · change (1-lmb)*0+lmb*(Real.sqrt 2/2)=t
      dsimp [lmb,t]
      field_simp [hd.ne']
      nlinarith
    · change (1-lmb)*(-r)+lmb*(Real.sqrt 2/2)=0
      dsimp [lmb,t]
      field_simp [hd.ne']
      nlinarith
  have hp : polar r (-Real.pi/2)=(0,-r) := by
    apply Prod.ext <;> simp [polar,show -Real.pi/2=-(Real.pi/2) by ring,Real.cos_neg,Real.sin_neg,Real.cos_pi_div_two,Real.sin_pi_div_two]
  have hq : polar 1 (Real.pi/4)=(Real.sqrt 2/2,Real.sqrt 2/2) := by
    apply Prod.ext <;> simp [polar,Real.cos_pi_div_four,Real.sin_pi_div_four]
  have ht : polar t 0=(t,0) := by simp [polar]
  have h := lerp2_between (0,-r) (Real.sqrt 2/2,Real.sqrt 2/2) lmb hlmb0 hlmb1
  rw [he,←hp,←hq,←ht,polar_dist,polar_dist,polar_dist] at h
  rw [show -Real.pi/2-0=-(Real.pi/2) by ring,show (0:ℝ)-Real.pi/4=-(Real.pi/4) by ring,
      show -Real.pi/2-Real.pi/4=-(3*Real.pi/4) by ring,cdist_neg,cdist_neg,cdist_neg] at h
  exact h
noncomputable def rad (i : Nat) : ℝ := 1/(1+(i:ℝ)*Real.sqrt 2)
theorem rad_pos (i : Nat) : 0  <  rad i := by unfold rad; positivity
theorem rad_le_one (i : Nat) : rad i ≤ 1 := by
  unfold rad
  apply (div_le_iff₀ (by positivity : 0 < 1+(i:ℝ)*Real.sqrt 2)).2
  nlinarith [mul_nonneg (Nat.cast_nonneg i) (Real.sqrt_nonneg 2)]
theorem rad_zero : rad 0=1 := by simp [rad]
theorem rad_succ (i : Nat) : rad (i+1)=rad i/(1+Real.sqrt 2*rad i) := by
  have h1 : 0  <  1+(i:ℝ)*Real.sqrt 2 := by positivity
  have h2 : 0  <  1+((i+1:Nat):ℝ)*Real.sqrt 2 := by positivity
  have h3 : 0  <  1+Real.sqrt 2*rad i := by have hp:=rad_pos i; positivity
  unfold rad
  push_cast
  field_simp
  ring
noncomputable def markPoint (m i : Nat) (hi : i ≤ m) : Point m :=
  Point.ray 1 (by norm_num) (marked m i hi)
noncomputable def genPoint (m i : Nat) (hi : i ≤ m) : Point m :=
  Point.ray (rad i) (rad_pos i) (spine m i hi)
theorem genPoint_zero (m : Nat) : genPoint m 0 (Nat.zero_le _)=markPoint m 0 (Nat.zero_le _) := by
  simp [genPoint,markPoint,marked,rad_zero]
theorem adist_spine_next (m i : Nat) (hi : i+1 ≤ m) :
    adist (spine m i (by omega)) (spine m (i+1) hi)=1 := by
  have hh : (i:ℝ) ≠ ((i+1:Nat):ℝ) := by push_cast; linarith
  simp only [adist,spine,if_neg hh]
  push_cast
  rw [show (i:ℝ)-((i:ℝ)+1)= -1 by ring]
  norm_num
theorem adist_spine_tooth (m i : Nat) (hi : i ≤ m) (hp : 1 ≤ i) :
    adist (spine m i hi) (tooth m i hi hp)=1/2 := by norm_num [adist,spine,tooth]
theorem adist_spine_tooth_next (m i : Nat) (hi : i+1 ≤ m) :
    adist (spine m i (by omega)) (tooth m (i+1) hi (by omega))=3/2 := by
  have hh : (i:ℝ) ≠ ((i+1:Nat):ℝ) := by push_cast; linarith
  simp only [adist,spine,tooth,if_neg hh]
  push_cast
  rw [show (i:ℝ)-((i:ℝ)+1)= -1 by ring]
  norm_num
theorem genPoint_next_between (m i : Nat) (hi : i+1 ≤ m) :
    MetricBetween (genPoint m i (by omega)) (genPoint m (i+1) hi) (markPoint m (i+1) hi) := by
  have h0 : (i+1:Nat) ≠ 0 := by omega
  unfold genPoint markPoint MetricBetween
  simp only [marked,dif_neg h0,ray_dist]
  have h1 := adist_spine_next m i hi
  have h2 := adist_spine_tooth m (i+1) hi (by omega)
  have h3 := adist_spine_tooth_next m i hi
  simp only [angle,h1,h2,h3]
  rw [min_eq_right (by linarith [Real.pi_pos] : Real.pi/2*1 ≤ Real.pi),
      min_eq_right (by linarith [Real.pi_pos] : Real.pi/2*(1/2) ≤ Real.pi),
      min_eq_right (by linarith [Real.pi_pos] : Real.pi/2*(3/2) ≤ Real.pi)]
  rw [show Real.pi/2*1=Real.pi/2 by ring,show Real.pi/2*(1/2)=Real.pi/4 by ring,
      show Real.pi/2*(3/2)=3*Real.pi/4 by ring,rad_succ]
  exact cdist_crossing (rad i) (rad_pos i)
theorem cdist_quarter_lower {r s θ : ℝ} (hr : 0  <  r) (hs : 0 ≤ s)
    (hθ : Real.pi/4 ≤ θ) (hθπ : θ ≤ Real.pi) : r*Real.sqrt 2/2 ≤ cdist r s θ := by
  have hcos := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity : 0 ≤ Real.pi/4) hθπ hθ
  rw [Real.cos_pi_div_four] at hcos
  have hmul := mul_le_mul_of_nonneg_left hcos (show 0 ≤ 2*r*s by positivity)
  have hsq := cdist_sq hr.le hs θ
  have hsqrt : Real.sqrt 2 ^ 2=2 := Real.sq_sqrt (by norm_num)
  have hEq : r^2+s^2-r*s*Real.sqrt 2=(s-r*Real.sqrt 2/2)^2+r^2/2 := by
    linear_combination -(r^2/4)*hsqrt
  have hl : r^2/2 ≤ cdist r s θ^2 := by nlinarith [sq_nonneg (s-r*Real.sqrt 2/2)]
  have hbound : (r*Real.sqrt 2/2)^2=r^2/2 := by
    linear_combination (r^2/4)*hsqrt
  by_contra h
  push Not at h
  have hpos1 : 0 < r*Real.sqrt 2/2 := by positivity
  have hpos2 : 0 < r*Real.sqrt 2/2+cdist r s θ := by linarith [cdist_nonneg r s θ]
  have hp := mul_pos (sub_pos.mpr h) hpos2
  nlinarith
theorem genPoint_distance_barrier (m j : Nat) (hj : j ≤ m) (z : Point m) (hz : z∈Sect j) :
    rad m*Real.sqrt 2/2 ≤ dist (genPoint m m le_rfl) z := by
  cases z with
  | apex =>
    rw [dist_comm,dist_apex]
    change rad m*Real.sqrt 2/2 ≤ rad m
    have hsqrt : Real.sqrt 2 ≤ 2 := by nlinarith [Real.sq_sqrt (show 0 ≤ (2:ℝ) by norm_num),Real.sqrt_nonneg 2]
    have h := mul_le_mul_of_nonneg_left hsqrt (rad_pos m).le
    linarith
  | ray s hs d =>
    change rad m*Real.sqrt 2/2 ≤ cdist (rad m) s (angle (spine m m le_rfl) d)
    apply cdist_quarter_lower (rad_pos m) hs.le _ (angle_le_pi _ _)
    have h := target_barrier_angle m j hj d hz
    exact le_min (by linarith [Real.pi_pos]) (by nlinarith [mul_nonneg Real.pi_pos.le (sub_nonneg.mpr h)])
def geoHull {m : Nat} (P : Set (Point m)) : Set (Point m) :=
  {x | ∀ A,GeoConvex A→P⊆A→x∈A}
def closedGeoHull {m : Nat} (P : Set (Point m)) : Set (Point m) :=
  {x | ∀ A,IsClosed A→GeoConvex A→P⊆A→x∈A}
theorem markPoint_anchor (m i : Nat) (hi : i≤m) : (direction (markPoint m i hi)).anchor=(i:ℝ) := by
  by_cases h:i=0
  · simp [markPoint,direction,marked,h,spine]
  · simp [markPoint,direction,marked,h,tooth]
theorem markPoint_inj (m : Nat) : Function.Injective (fun i:Fin (m+1)=>markPoint m i.val (by have:=i.isLt;omega)) := by
  intro i j h
  have ha := congrArg (fun p:Point m=>(direction p).anchor) h
  apply Fin.ext
  change (direction (markPoint m i.val (by have:=i.isLt;omega))).anchor=(direction (markPoint m j.val (by have:=j.isLt;omega))).anchor at ha
  rw [markPoint_anchor,markPoint_anchor] at ha
  exact_mod_cast ha
noncomputable def marks (m : Nat) : Set (Point m) := Set.range (fun i:Fin (m+1)=>markPoint m i.val (by have:=i.isLt;omega))
theorem final_in_hull (m : Nat) : genPoint m m le_rfl∈geoHull (marks m) := by
  intro A hA hsub
  have h (i : Nat) (hi : i ≤ m) : genPoint m i hi∈A := by
    induction i with
    | zero => rw [genPoint_zero]; exact hsub ⟨⟨0,by omega⟩,rfl⟩
    | succ i ih =>
      exact hA _ (ih (by omega)) _ (hsub ⟨⟨i+1,by omega⟩,rfl⟩) _ (genPoint_next_between m i hi)
  exact h m le_rfl
theorem mark_in_sect_except (m j : Nat) (i : Fin (m+1)) (hne : i.val ≠ j) :
    markPoint m i.val (by have:=i.isLt;omega)∈Sect j :=
  marked_mem_barrier m j i.val (by have:=i.isLt;omega) hne
theorem missing_mark_closed_hull (m j : Nat) (hj : j ≤ m)
    (S : Set (Point m)) (hS : S⊆marks m) (hmiss : markPoint m j hj∉S)
    (z : Point m) (hz : z∈closedGeoHull S) :
    1/(Real.sqrt 2*(1+(m:ℝ)*Real.sqrt 2)) ≤ dist (genPoint m m le_rfl) z := by
  have hsub : S⊆Sect j := by
    intro x hx
    obtain ⟨i,rfl⟩ := hS hx
    refine mark_in_sect_except m j i ?_
    intro he
    exact hmiss (he ▸ hx)
  have he := genPoint_distance_barrier m j hj z (hz _ (sect_isClosed j) (sect_convex j) hsub)
  have hs : 0  <  Real.sqrt 2 := by positivity
  have hm : 0  <  1+(m:ℝ)*Real.sqrt 2 := by positivity
  have hs2 : Real.sqrt 2^2=2 := Real.sq_sqrt (by norm_num)
  have heq : rad m*Real.sqrt 2/2=1/(Real.sqrt 2*(1+(m:ℝ)*Real.sqrt 2)) := by
    unfold rad
    field_simp
    nlinarith
  rwa [heq] at he
theorem comb_essential_all {m : Nat} (S : Set (Point m)) (hS : S⊆marks m) (hproper : S ≠ marks m) :
    genPoint m m le_rfl∈geoHull (marks m) ∧
    ∀ z∈closedGeoHull S, 1/(Real.sqrt 2*(1+(m:ℝ)*Real.sqrt 2)) ≤ dist (genPoint m m le_rfl) z := by
  refine ⟨final_in_hull m,?_⟩
  classical
  have hm : ∃ x∈marks m,x∉S := by
    by_contra h
    push Not at h
    exact hproper (Set.Subset.antisymm hS h)
  obtain ⟨x,hx,hnot⟩ := hm
  obtain ⟨i,rfl⟩ := hx
  exact missing_mark_closed_hull m i.val (by have:=i.isLt;omega) S hS hnot
end Comb
#print axioms Comb.norm2_scale
#print axioms Comb.lerp2_between
#print axioms Comb.cdist_neg
#print axioms Comb.cdist_crossing
#print axioms Comb.rad_pos
#print axioms Comb.rad_le_one
#print axioms Comb.rad_zero
#print axioms Comb.rad_succ
#print axioms Comb.genPoint_zero
#print axioms Comb.adist_spine_next
#print axioms Comb.adist_spine_tooth
#print axioms Comb.adist_spine_tooth_next
#print axioms Comb.genPoint_next_between
#print axioms Comb.cdist_quarter_lower
#print axioms Comb.genPoint_distance_barrier
#print axioms Comb.markPoint_anchor
#print axioms Comb.markPoint_inj
#print axioms Comb.final_in_hull
#print axioms Comb.mark_in_sect_except
#print axioms Comb.missing_mark_closed_hull
#print axioms Comb.comb_essential_all
