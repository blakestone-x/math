import Embed
noncomputable section
namespace KleeHexagon
open Set
def StrictOrder (v:ℕ→V):Prop :=
    (∀ i,v (i+6)=v i) ∧ ∀ i a b:ℕ,0<a→a<b→b<6→0<orient (v i) (v (i+a)) (v (i+b))
theorem orient_translation (a b c x:V) : orient (a-x) (b-x) (c-x)=orient a b c := by simp [orient,cross]
theorem cross_translate (a b x:V) : cross (a-x) (b-x)=orient a b x := by simp [orient,cross];ring
theorem orient_continuous (a b:V) : Continuous (fun x:V=>orient a b x) := by unfold orient cross;fun_prop
theorem orient_combination (a b x y:V) (p q:ℝ) (h:p+q=1) :
    orient a b (p•x+q•y)=p*orient a b x+q*orient a b y := by
  simp [orient,cross]
  linear_combination ( (b.1-a.1)*a.2-(b.2-a.2)*a.1 )*h
theorem edge_halfspace_convex (a b:V) : Convex ℝ {x:V|0≤orient a b x} := by
  intro x hx y hy p q hp hq hpq
  change 0≤orient a b (p•x+q•y)
  rw [orient_combination a b x y p q hpq]
  exact add_nonneg (mul_nonneg hp hx) (mul_nonneg hq hy)
theorem all_vertices_edge_halfspace {v:ℕ→V} (h:StrictOrder v) (i n:ℕ) :
    0≤orient (v i) (v (i+1)) (v n) := by
  let k:ℕ:=(n%6+6-i%6)%6
  have hk:k<6:=Nat.mod_lt _ (by decide)
  have he:(i+k)%6=n%6:=by dsimp[k];omega
  have hv:v n=v (i+k):=by rw [period_mod h.1 n,period_mod h.1 (i+k),he]
  rw [hv]
  by_cases h0:k=0
  · simp [h0]
  by_cases h1:k=1
  · simp [h1]
  exact (h.2 i 1 k (by decide) (by omega) hk).le
theorem interior_edge_strict {v:ℕ→V} (h:StrictOrder v) {x:V}
    (hx:x∈interior (convexHull ℝ (Set.range v))) (i:ℕ) :
    0<orient (v i) (v (i+1)) x := by
  have hsub:convexHull ℝ (Set.range v)⊆{x:V|0≤orient (v i) (v (i+1)) x}:=
    convexHull_min (by rintro _ ⟨n,rfl⟩;exact all_vertices_edge_halfspace h i n) (edge_halfspace_convex _ _)
  have hx0:0≤orient (v i) (v (i+1)) x:=hsub (interior_subset hx)
  by_contra! H
  have he:orient (v i) (v (i+1)) x=0:=le_antisymm H hx0
  obtain ⟨eps,heps,hball⟩:=Metric.isOpen_iff.mp isOpen_interior x hx
  let d:V:=v i-v (i+2)
  let t:ℝ:=eps/(2*(‖d‖+1))
  have ht:0<t:=by dsimp[t];positivity
  have hy: x+t•d∈Metric.ball x eps := by
    rw [Metric.mem_ball,dist_eq_norm,add_sub_cancel_left,norm_smul,Real.norm_eq_abs,abs_of_pos ht]
    have hp:0<2*(‖d‖+1):=by positivity
    dsimp only [t]
    rw [div_mul_eq_mul_div,div_lt_iff₀ hp]
    nlinarith [norm_nonneg d]
  have hpos:=h.2 i 1 2 (by decide) (by decide) (by decide)
  have hy0:0≤orient (v i) (v (i+1)) (x+t•d):=hsub (interior_subset (hball hy))
  have hident:orient (v i) (v (i+1)) (x+t•d)=orient (v i) (v (i+1)) x-t*orient (v i) (v (i+1)) (v (i+2)) := by
    simp [d,orient,cross]
    ring
  rw [hident,he] at hy0
  nlinarith [mul_pos ht hpos]
theorem centered_order {v:ℕ→V} (h:StrictOrder v) {x:V}
    (hx:x∈interior (convexHull ℝ (Set.range v))) :
    CyclicHex (fun i=>v i-x) := by
  refine ⟨fun i=>by rw [h.1 i],?_,?_⟩
  · intro i a b ha hab hb
    rw [orient_translation]
    exact h.2 i a b ha hab hb
  · intro i
    rw [cross_translate]
    exact interior_edge_strict h hx i
def AffPositive (a b c x:V):Prop :=
    ∃ p q r:ℝ,0<p∧0<q∧0<r∧p+q+r=1∧p•a+q•b+r•c=x
theorem aff_positive_of_centered {a b c x:V} (h:PositiveTriangle (a-x) (b-x) (c-x)) :
    AffPositive a b c x := by
  obtain ⟨p,q,r,hp,hq,hr,hs,hv⟩:=h
  refine ⟨p,q,r,hp,hq,hr,hs,?_⟩
  apply Prod.ext
  · have H:=congrArg Prod.fst hv
    simp at H ⊢
    linear_combination H+x.1*hs
  · have H:=congrArg Prod.snd hv
    simp at H ⊢
    linear_combination H+x.2*hs
theorem aff_positive_mem_hull {a b c x:V} (h:AffPositive a b c x) :
    x∈convexHull ℝ ({a,b,c}:Set V) := by
  obtain ⟨p,q,r,hp,hq,hr,hs,hv⟩:=h
  rw [← hv]
  let w:Fin 3→ℝ:=![p,q,r]
  let z:Fin 3→V:=![a,b,c]
  have H := (convex_convexHull ℝ ({a,b,c}:Set V)).sum_mem (t:=Finset.univ) (w:=w) (z:=z)
  have H' : (∑ i:Fin 3,w i•z i)∈convexHull ℝ ({a,b,c}:Set V) := by
    apply H
    · intro i hi
      fin_cases i
      · exact hp.le
      · exact hq.le
      · exact hr.le
    · rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero]
      change p+(q+(r+0))=1
      linarith
    · intro i hi
      apply subset_convexHull ℝ
      fin_cases i
      · exact Set.mem_insert _ _
      · exact Set.mem_insert_of_mem _ (Set.mem_insert _ _)
      · exact Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero] at H'
  change p•a+(q•b+(r•c+0))∈_ at H'
  simpa only [add_zero,add_assoc] using H'
theorem strict_signs_mem_hull {a b c x:V} (h1:0<orient a b x) (h2:0<orient b c x) (h3:0<orient c a x) :
    x∈convexHull ℝ ({a,b,c}:Set V) := by
  apply aff_positive_mem_hull
  apply aff_positive_of_centered
  apply positive_triangle_of_cross <;> rwa [cross_translate]
theorem aff_positive_orientation {a b c x:V} (h:AffPositive a b c x) (hori:0<orient a b c) :
    0<orient a b x := by
  obtain ⟨p,q,r,hp,hq,hr,hs,hv⟩:=h
  have H : orient a b x=r*orient a b c := by
    have H1:=congrArg Prod.fst hv
    have H2:=congrArg Prod.snd hv
    simp at H1 H2
    simp [orient,cross]
    linear_combination -(b.1-a.1)*H2+(b.2-a.2)*H1+((b.1-a.1)*a.2-(b.2-a.2)*a.1)*hs
  rw [H];positivity
theorem aff_positive_cyclic {a b c x:V} (h:AffPositive a b c x) : AffPositive b c a x := by
  obtain ⟨p,q,r,hp,hq,hr,hs,hv⟩:=h
  exact ⟨q,r,p,hq,hr,hp,by linarith,by simpa only [add_assoc,add_left_comm,add_comm] using hv⟩
theorem aff_positive_interior_triangle {a b c x:V} (h:AffPositive a b c x) (ho:0<orient a b c) :
    x∈interior (convexHull ℝ ({a,b,c}:Set V)) := by
  let U:Set V := {y|0<orient a b y}∩{y|0<orient b c y}∩{y|0<orient c a y}
  have hU:IsOpen U := ((isOpen_lt continuous_const (orient_continuous a b)).inter (isOpen_lt continuous_const (orient_continuous b c))).inter (isOpen_lt continuous_const (orient_continuous c a))
  have hsub:U⊆convexHull ℝ ({a,b,c}:Set V):=by rintro y ⟨⟨h1,h2⟩,h3⟩;exact strict_signs_mem_hull h1 h2 h3
  have h1:=aff_positive_orientation h ho
  have h2:=aff_positive_orientation (aff_positive_cyclic h) (by rwa [← orient_cyclic])
  have h3:=aff_positive_orientation (aff_positive_cyclic (aff_positive_cyclic h)) (by rwa [orient_cyclic])
  exact interior_maximal hsub hU ⟨⟨h1,h2⟩,h3⟩
theorem translate_between {a b r x:V} (h:Between (a-x) (b-x) r) : Between a b (r+x) := by
  obtain ⟨t,ht,ht1,hr⟩:=h
  refine ⟨t,ht,ht1,?_⟩
  rw [hr]
  module
theorem literal_six_triangle_cover {v:ℕ→V} (h:StrictOrder v) {x:V}
    (hx:x∈interior (convexHull ℝ (Set.range v))) :
    ∃ i R,DiagonalApex v i R ∧
      x∈interior (convexHull ℝ ({v i,v (i+1),R}:Set V)) := by
  obtain ⟨i,r,⟨hr1,hr2⟩,hr⟩:=six_triangle_cover (centered_order h hx)
  let R:=r+x
  have hR1:Between (v (i+2)) (v (i+4)) R:=translate_between hr1
  have hR2:Between (v (i+3)) (v (i+5)) R:=translate_between hr2
  have hr':PositiveTriangle (v i-x) (v (i+1)-x) (R-x) := by simpa [R] using hr
  have hh:=aff_positive_of_centered hr'
  have ho:0<orient (v i) (v (i+1)) R:=by
    obtain ⟨t,ht,ht1,hR1⟩:=hR1
    rw [hR1,orient_combo_right]
    have H:=h.2 i 1 2 (by decide) (by decide) (by decide)
    have H':=h.2 i 1 4 (by decide) (by decide) (by decide)
    have Ht:0<1-t:=by linarith
    positivity
  exact ⟨i,R,⟨hR1,hR2⟩,aff_positive_interior_triangle hh ho⟩
theorem literal_universal_host {v:ℕ→V} (h:StrictOrder v)
    (hz:(0:V)∈interior (convexHull ℝ (Set.range v))) :
    ∃ A:V→ₗ[ℝ] W,∃ b:W,Function.Injective A ∧ b∈interior host ∧
      (Set.range (fun x=>b+A x))∩host=(fun x=>b+A x) '' target v := by
  apply universal_affine_host
  simpa only [sub_zero] using centered_order h hz
end KleeHexagon

#print axioms KleeHexagon.StrictOrder
#print axioms KleeHexagon.orient_translation
#print axioms KleeHexagon.cross_translate
#print axioms KleeHexagon.orient_continuous
#print axioms KleeHexagon.orient_combination
#print axioms KleeHexagon.edge_halfspace_convex
#print axioms KleeHexagon.all_vertices_edge_halfspace
#print axioms KleeHexagon.interior_edge_strict
#print axioms KleeHexagon.centered_order
#print axioms KleeHexagon.AffPositive
#print axioms KleeHexagon.aff_positive_of_centered
#print axioms KleeHexagon.aff_positive_mem_hull
#print axioms KleeHexagon.strict_signs_mem_hull
#print axioms KleeHexagon.aff_positive_orientation
#print axioms KleeHexagon.aff_positive_cyclic
#print axioms KleeHexagon.aff_positive_interior_triangle
#print axioms KleeHexagon.translate_between
#print axioms KleeHexagon.literal_six_triangle_cover
#print axioms KleeHexagon.literal_universal_host
