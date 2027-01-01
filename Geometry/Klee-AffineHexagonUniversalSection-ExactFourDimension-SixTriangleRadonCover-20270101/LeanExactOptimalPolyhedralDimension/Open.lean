import Charts
noncomputable section
namespace KleeHexagon
open Set MeasureTheory
def GoodHex : Set HexArray :=
    {v|StrongNormals v ∧ (∀ i:Fin 6,0<cross (v i) (v (i+1))) ∧
      ∀ i a b:Fin 6,0<a.val→a.val<b.val→0<orient (v i) (v (i+a)) (v (i+b))}
theorem isOpen_forall_finite {X I:Type*} [TopologicalSpace X] [Finite I] {P:I→X→Prop}
    (h:∀ i,IsOpen {x|P i x}) : IsOpen {x|∀ i,P i x} := by
  have H : {x|∀ i,P i x}=⋂ i,{x|P i x}:=by ext x;simp
  rw [H]
  exact isOpen_iInter_of_finite h
theorem strong_normals_open : IsOpen {v:HexArray|StrongNormals v} := by
  unfold StrongNormals
  apply isOpen_forall_finite
  intro i
  apply IsOpen.inter
  · exact isOpen_lt continuous_const (show Continuous (fun v:HexArray=>dot (v i) (v i)) from by unfold dot;fun_prop)
  · apply isOpen_forall_finite
    intro j
    by_cases h:j=i
    · simp [h]
    · simpa [h] using (isOpen_lt (by unfold dot;fun_prop : Continuous (fun v:HexArray=>dot (v j) (v i)))
          (by unfold dot;fun_prop : Continuous (fun v:HexArray=>dot (v i) (v i))))
theorem good_hex_open : IsOpen GoodHex := by
  unfold GoodHex
  apply IsOpen.inter strong_normals_open
  apply IsOpen.inter
  · apply isOpen_forall_finite
    intro i
    exact isOpen_lt continuous_const (show Continuous (fun v:HexArray=>cross (v i) (v (i+1))) from by unfold cross;fun_prop)
  · apply isOpen_forall_finite
    intro i
    apply isOpen_forall_finite
    intro a
    apply isOpen_forall_finite
    intro b
    by_cases ha:0<a.val
    · by_cases hb:a.val<b.val
      · simpa [ha,hb] using (isOpen_lt continuous_const (by unfold orient cross;fun_prop :
          Continuous (fun v:HexArray=>orient (v i) (v (i+a)) (v (i+b)))))
      · simp [ha,hb]
    · simp [ha]
def rationalHex : Fin 6→ℚ×ℚ := ![(2,0),(1,2),(-1,2),(-2,0),(-1,-2),(1,-2)]
def rationalCross (a b:ℚ×ℚ):ℚ:=a.1*b.2-a.2*b.1
def rationalDot (a b:ℚ×ℚ):ℚ:=a.1*b.1+a.2*b.2
def rationalOrient (a b c:ℚ×ℚ):ℚ:=rationalCross (b-a) (c-a)
def sampleHex:HexArray:=fun i=>((rationalHex i).1,(rationalHex i).2)
theorem rational_sample_strong : ∀ i:Fin 6,0<rationalDot (rationalHex i) (rationalHex i)∧
    ∀ j:Fin 6,j≠i→ rationalDot (rationalHex j) (rationalHex i)<rationalDot (rationalHex i) (rationalHex i) := by
  unfold rationalHex rationalDot
  decide +kernel
theorem rational_sample_edges : ∀ i:Fin 6,0<rationalCross (rationalHex i) (rationalHex (i+1)) := by
  unfold rationalHex rationalCross
  decide +kernel
theorem rational_sample_ccw : ∀ i a b:Fin 6,0<a.val→a.val<b.val→
    0<rationalOrient (rationalHex i) (rationalHex (i+a)) (rationalHex (i+b)) := by
  unfold rationalHex rationalOrient rationalCross
  decide +kernel
theorem sample_good : sampleHex∈GoodHex := by
  refine ⟨?_,?_,?_⟩
  · intro i
    obtain ⟨hi,H⟩:=rational_sample_strong i
    refine ⟨?_,?_⟩
    · unfold sampleHex dot rationalDot at *
      simp at *
      exact_mod_cast hi
    · intro j hj
      have H:=H j hj
      unfold sampleHex dot rationalDot at *
      simp at *
      exact_mod_cast H
  · intro i
    have H:=rational_sample_edges i
    unfold sampleHex cross rationalCross at *
    simp at H ⊢
    exact_mod_cast H
  · intro i a b ha hb
    have H:=rational_sample_ccw i a b ha hb
    unfold sampleHex orient cross rationalOrient rationalCross at *
    simp at H ⊢
    exact_mod_cast H
theorem good_hex_dim : dimH GoodHex=12 := by
  have H:=Real.dimH_of_nonempty_interior (s:=GoodHex) (by rw [good_hex_open.interior_eq];exact ⟨sampleHex,sample_good⟩)
  simpa [HexArray,V,Module.finrank_pi_fintype,Module.finrank_prod] using H
def hexIndex (n:ℕ):Fin 6:=⟨n%6,Nat.mod_lt _ (by decide)⟩
theorem hexIndex_add (n k:ℕ) : hexIndex (n+k)=hexIndex n+hexIndex k := by
  apply Fin.ext
  simp [hexIndex,Fin.add_def,Nat.add_mod]
theorem hexIndex_lt {n:ℕ} (hn:n<6) : (hexIndex n).val=n:=Nat.mod_eq_of_lt hn
def seqOf (v:HexArray) (n:ℕ):V:=v (hexIndex n)
theorem good_cyclic {v:HexArray} (h:v∈GoodHex) : CyclicHex (seqOf v) := by
  refine ⟨?_,?_,?_⟩
  · intro i
    unfold seqOf hexIndex
    congr 1
    apply Fin.ext
    simp
  · intro i a b ha hab hb
    have ha':a<6:=by omega
    have H:=h.2.2 (hexIndex i) (hexIndex a) (hexIndex b) (by rwa [hexIndex_lt ha']) (by rwa [hexIndex_lt ha',hexIndex_lt hb])
    simpa [seqOf,hexIndex_add] using H
  · intro i
    have H:=h.2.1 (hexIndex i)
    simpa [seqOf,hexIndex_add,show hexIndex 1=1 by rfl] using H
theorem good_strictOrder {v:HexArray} (h:v∈GoodHex) : StrictOrder (seqOf v) :=
  ⟨(good_cyclic h).period,(good_cyclic h).ccw⟩
theorem cyclic_origin_interior {v:ℕ→V} (h:CyclicHex v) :
    (0:V)∈interior (convexHull ℝ (Set.range v)) := by
  obtain ⟨i,R,hr,hp⟩:=six_triangle_cover h
  have ha:AffPositive (v i) (v (i+1)) R 0:=hp
  have ho:0<orient (v i) (v (i+1)) R:=by
    obtain ⟨t,ht,ht1,He⟩:=hr.1
    rw [He,orient_combo_right]
    have H:=h.ccw i 1 2 (by decide) (by decide) (by decide)
    have H':=h.ccw i 1 4 (by decide) (by decide) (by decide)
    have Ht:0<1-t:=by linarith
    positivity
  have htri:=aff_positive_interior_triangle ha ho
  have hR : R∈convexHull ℝ (Set.range v) := by
    obtain ⟨t,ht,ht1,rfl⟩:=hr.1
    apply convex_convexHull ℝ _ (subset_convexHull ℝ (Set.range v) (show v (i+2)∈Set.range v from ⟨i+2,rfl⟩))
        (subset_convexHull ℝ (Set.range v) (show v (i+4)∈Set.range v from ⟨i+4,rfl⟩))
    · linarith
    · exact ht.le
    · ring
  have hsub:({v i,v (i+1),R}:Set V)⊆convexHull ℝ (Set.range v):=by
    intro y hy
    simp at hy
    rcases hy with rfl|rfl|rfl
    · exact subset_convexHull ℝ _ ⟨i,rfl⟩
    · exact subset_convexHull ℝ _ ⟨i+1,rfl⟩
    · exact hR
  exact interior_mono (convexHull_min hsub (convex_convexHull ℝ _)) htri
theorem good_origin {v:HexArray} (h:v∈GoodHex) :
    (0:V)∈interior (convexHull ℝ (Set.range (seqOf v))) := cyclic_origin_interior (good_cyclic h)
theorem targetFinite_eq_target (v:HexArray) : targetFinite v=target (seqOf v) := by
  ext x
  constructor
  · intro h i
    exact h (hexIndex i)
  · intro h i
    have H:=h i.val
    change dot (v (hexIndex i.val)) x≤1 at H
    have he:hexIndex i.val=i:=Fin.ext (hexIndex_lt i.isLt)
    rwa [he] at H
theorem no_universal_3d {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) :
    ¬∀ v∈GoodHex,Realizable3 n c v := by
  intro H
  have hsub:GoodHex⊆chartUnion n c := by
    intro v hv
    exact realizable_in_chart_union n c hv.1 (H v hv)
  have hdim := (dimH_mono hsub).trans (chart_union_dim n c)
  rw [good_hex_dim] at hdim
  norm_num at hdim
theorem no_three_dimensional_affine_host {m:ℕ} (n:Fin m→H3) (c:Fin m→ℝ) :
    ∃ v:HexArray,StrictOrder (seqOf v) ∧ (0:V)∈interior (convexHull ℝ (Set.range (seqOf v))) ∧
      ¬∃ A:V→ₗ[ℝ]H3,∃ b:H3,Function.Injective A ∧
      (Set.range (fun x=>b+A x))∩host3 n c=(fun x=>b+A x) '' target (seqOf v) := by
  have H:=no_universal_3d n c
  push Not at H
  obtain ⟨v,hv,hN⟩:=H
  refine ⟨v,good_strictOrder hv,good_origin hv,?_⟩
  rintro ⟨A,b,hA,hsec⟩
  obtain ⟨p,hp⟩:=affineChart_representation A b
  apply hN
  refine ⟨p,?_⟩
  rw [targetFinite_eq_target]
  ext x
  change affineChart p x∈host3 n c ↔ x∈target (seqOf v)
  rw [hp]
  constructor
  · intro hx
    have H : b+A x∈(Set.range (fun x=>b+A x))∩host3 n c:=⟨⟨x,rfl⟩,hx⟩
    rw [hsec] at H
    obtain ⟨y,hy,he⟩:=H
    have H':y=x:=hA (add_left_cancel he)
    rwa [H'] at hy
  · intro hx
    have H : b+A x∈(fun x=>b+A x) '' target (seqOf v):=⟨x,hx,rfl⟩
    rw [← hsec] at H
    exact H.2
end KleeHexagon

#print axioms KleeHexagon.GoodHex
#print axioms KleeHexagon.isOpen_forall_finite
#print axioms KleeHexagon.strong_normals_open
#print axioms KleeHexagon.good_hex_open
#print axioms KleeHexagon.rationalHex
#print axioms KleeHexagon.rationalCross
#print axioms KleeHexagon.rationalDot
#print axioms KleeHexagon.rationalOrient
#print axioms KleeHexagon.sampleHex
#print axioms KleeHexagon.rational_sample_strong
#print axioms KleeHexagon.rational_sample_edges
#print axioms KleeHexagon.rational_sample_ccw
#print axioms KleeHexagon.sample_good
#print axioms KleeHexagon.good_hex_dim
#print axioms KleeHexagon.hexIndex
#print axioms KleeHexagon.hexIndex_add
#print axioms KleeHexagon.hexIndex_lt
#print axioms KleeHexagon.seqOf
#print axioms KleeHexagon.good_cyclic
#print axioms KleeHexagon.good_strictOrder
#print axioms KleeHexagon.cyclic_origin_interior
#print axioms KleeHexagon.good_origin
#print axioms KleeHexagon.targetFinite_eq_target
#print axioms KleeHexagon.no_universal_3d
#print axioms KleeHexagon.no_three_dimensional_affine_host
