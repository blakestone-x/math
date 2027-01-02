import FirstEquator
noncomputable section
namespace ZCap
open Set Submodule
open scoped BigOperators Classical
variable {V : Type*} [AddCommGroup V] [Module ℝ V]
variable {ι κ : Type*} [Fintype ι] [Fintype κ]

def vertexSet (a : ι→V) (w : ι→ℝ) : Set V :=
    Set.range (fun c : ι→Bool=>∑ j,(if c j then w j else -w j) • a j)

theorem vertexSet_finite (a : ι→V) (w : ι→ℝ) : (vertexSet a w).Finite :=
  Set.finite_range _

theorem vertexSet_subset (a : ι→V) (w : ι→ℝ) (hw:∀j,0≤w j) :
    vertexSet a w⊆zonotope a w := by
  rintro _ ⟨c,rfl⟩
  apply (zonotope_mem_iff _ _ _).mpr
  refine ⟨fun j=>if c j then w j else -w j,?_,rfl⟩
  intro j
  change |if c j then w j else -w j|≤w j
  split <;> simp [abs_of_nonneg (hw j)]

theorem signApex_vertexSet (a : ι→V) (w : ι→ℝ) (f : Module.Dual ℝ V) :
    signApex a w f∈vertexSet a w := by
  classical
  refine ⟨fun j=>decide (0≤f (a j)),?_⟩
  unfold signApex
  simp

def capApexSet (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) : Set V :=
  {x |∃ f : Module.Dual ℝ V,supportSum b s f<supportSum a w f ∧ x=signApex a w f}

theorem capApexSet_finite (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) :
    (capApexSet a b w s).Finite := (vertexSet_finite a w).subset (by
      rintro _ ⟨f,_,rfl⟩
      exact signApex_vertexSet a w f)

theorem capApexSet_subset (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ) (hw:∀j,0≤w j) :
    capApexSet a b w s⊆zonotope a w \ zonotope b s := by
  rintro _ ⟨f,hf,rfl⟩
  refine ⟨signApex_mem a w hw f,?_⟩
  intro h
  have hh:=zonotope_support_upper b s f _ h
  rw [signApex_support] at hh
  linarith

theorem apex_unique_in_gap (a : ι→V) (b : κ→V) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k)
    (he:∀i (f : Module.Dual ℝ V),f (a i)=0→supportSum a w f=supportSum b s f)
    (p : V) (hp:p∈capApexSet a b w s) (f : Module.Dual ℝ V) (hf:supportSum b s f<f p) :
    p=signApex a w f := by
  classical
  obtain ⟨g,hg,rfl⟩:=hp
  let p:=signApex a w g
  change supportSum b s f<f p at hf
  have hgp : g p=supportSum a w g:=signApex_support a w g
  have hpA : p∈zonotope a w:=signApex_mem a w hw g
  have hfn (i : ι) : f (a i)≠0 := by
    intro hz
    have hbound:=zonotope_support_upper a w f p hpA
    rw [he i f hz] at hbound
    linarith
  have hgn (i : ι) : g (a i)≠0:=fun hz=>ne_of_lt hg (he i g hz).symm
  have hsign (i : ι) : (0≤f (a i)) ↔ (0≤g (a i)) := by
    constructor <;> intro h <;> by_contra! hn
    all_goals
      let h' : Module.Dual ℝ V:=|g (a i)| • f+|f (a i)| • g
      have hzero : h' (a i)=0 := by
        simp only [h',LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul]
        by_cases hfpos:0≤f (a i)
        · have hgneg : g (a i)≤0 := by linarith
          rw [abs_of_nonpos hgneg,abs_of_nonneg hfpos]
          ring
        · have hfneg : f (a i)<0 := lt_of_not_ge hfpos
          have hgpos : 0≤g (a i) := by linarith
          rw [abs_of_nonneg hgpos,abs_of_nonpos hfneg.le]
          ring
      obtain ⟨y,hy,hyh⟩:=zonotope_support_attained b s hs h'
      have hfy:=zonotope_support_upper b s f y hy
      have hgy:=zonotope_support_upper b s g y hy
      have hfy' : f y<f p:=hfy.trans_lt hf
      have hgy' : g y<g p:=by rw [hgp]; exact hgy.trans_lt hg
      have hgpos:=abs_pos.mpr (hgn i)
      have hfpos:=abs_pos.mpr (hfn i)
      have hsum := add_lt_add (mul_lt_mul_of_pos_left hfy' hgpos) (mul_lt_mul_of_pos_left hgy' hfpos)
      have hhbound:=zonotope_support_upper a w h' p hpA
      rw [he i h' hzero,← hyh] at hhbound
      simp only [h',LinearMap.add_apply,LinearMap.smul_apply,smul_eq_mul] at hhbound
      linarith
  change signApex a w g=signApex a w f
  unfold signApex
  apply Finset.sum_congr rfl
  intro i _
  by_cases hf':0≤f (a i)
  · simp [hf',(hsign i).mp hf']
  · have hg' : ¬0≤g (a i):=fun h=>hf' ((hsign i).mpr h)
    simp [hf',hg']

section Normed
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem zonotope_eq_convexHull_vertices (a : ι→E) (w : ι→ℝ) (hw:∀j,0≤w j) :
    zonotope a w=convexHull ℝ (vertexSet a w) := by
  apply Set.Subset.antisymm
  · intro x hx
    by_contra hnot
    obtain ⟨f,t,hf,hfx⟩:=geometric_hahn_banach_closed_point (convex_convexHull ℝ _)
      ((vertexSet_finite a w).isCompact_convexHull ℝ).isClosed hnot
    let p:=signApex a w f.toLinearMap
    have hp : p∈convexHull ℝ (vertexSet a w):=subset_convexHull ℝ _ (signApex_vertexSet _ _ _)
    have hfp : f p=supportSum a w f.toLinearMap:=signApex_support _ _ _
    have hbound:=zonotope_support_upper a w f.toLinearMap x hx
    change f x≤supportSum a w f.toLinearMap at hbound
    linarith [hf p hp]
  · exact convexHull_min (vertexSet_subset a w hw) (zonotope_convex a w)

theorem equator_zonotope_subset (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) (ha:Submodule.span ℝ (Set.range a)=⊤)
    (hd:2≤Module.finrank ℝ E)
    (he:∀i (f : Module.Dual ℝ E),f (a i)=0→supportSum a w f=supportSum b s f) :
    zonotope b s⊆zonotope a w := by
  intro x hx
  by_contra hnot
  obtain ⟨f,t,hf,hfx⟩:=geometric_hahn_banach_closed_point (zonotope_convex a w) (zonotope_compact a w).isClosed hnot
  obtain ⟨y,hy,hfy⟩:=zonotope_support_attained a w hw f.toLinearMap
  have hbound:=zonotope_support_upper b s f.toLinearMap x hx
  have hdom:=equator_support_dominates a b w s hs ha hd he f.toLinearMap
  change f x≤supportSum b s f.toLinearMap at hbound
  change f y=supportSum a w f.toLinearMap at hfy
  linarith [hf y hy]

theorem cap_zonotope_equator_sufficient (a : ι→E) (b : κ→E) (w : ι→ℝ) (s : κ→ℝ)
    (hw:∀j,0≤w j) (hs:∀k,0≤s k) (ha:Submodule.span ℝ (Set.range a)=⊤)
    (hd:2≤Module.finrank ℝ E)
    (he:∀i (f : Module.Dual ℝ E),f (a i)=0→supportSum a w f=supportSum b s f) :
    IsCapBody (zonotope a w) (zonotope b s) := by
  let A:=zonotope a w
  let B:=zonotope b s
  let X:=capApexSet a b w s
  have hsub : B⊆A:=equator_zonotope_subset a b w s hw hs ha hd he
  have hX : X⊆A \ B:=capApexSet_subset a b w s hw
  have hfinite : X.Finite:=capApexSet_finite a b w s
  have hHull : convexHull ℝ (B∪X)=convexHull ℝ (vertexSet b s∪X) := by
    apply Set.Subset.antisymm
    · apply convexHull_min _ (convex_convexHull ℝ _)
      intro x hx
      rcases hx with hx|hx
      · have h := convexHull_mono (𝕜:=ℝ) (show vertexSet b s⊆vertexSet b s∪X from Set.subset_union_left)
        exact h (zonotope_eq_convexHull_vertices b s hs ▸ hx)
      · exact subset_convexHull ℝ _ (Or.inr hx)
    · apply convexHull_mono
      exact Set.union_subset_union (vertexSet_subset b s hs) le_rfl
  have hclosed : IsClosed (convexHull ℝ (B∪X)) := by
    rw [hHull]
    exact ((vertexSet_finite b s).union hfinite).isCompact_convexHull ℝ |>.isClosed
  refine ⟨X,hX,?_,?_⟩
  · apply Set.Subset.antisymm
    · intro x hx
      by_contra hnot
      obtain ⟨f,t,hf,hfx⟩:=geometric_hahn_banach_closed_point (convex_convexHull ℝ _) hclosed hnot
      have hbound:=zonotope_support_upper a w f.toLinearMap x hx
      obtain ⟨y,hy,hfy⟩:=zonotope_support_attained b s hs f.toLinearMap
      have hy' : y∈convexHull ℝ (B∪X):=subset_convexHull ℝ _ (Or.inl hy)
      have hgt : supportSum b s f.toLinearMap<supportSum a w f.toLinearMap := by
        change f x≤supportSum a w f.toLinearMap at hbound
        change f y=supportSum b s f.toLinearMap at hfy
        linarith [hf y hy']
      let p:=signApex a w f.toLinearMap
      have hp : p∈X:=⟨f.toLinearMap,hgt,rfl⟩
      have hp' : p∈convexHull ℝ (B∪X):=subset_convexHull ℝ _ (Or.inr hp)
      have hfp : f p=supportSum a w f.toLinearMap:=signApex_support _ _ _
      change f x≤supportSum a w f.toLinearMap at hbound
      linarith [hf p hp']
    · apply convexHull_min _ (zonotope_convex a w)
      exact Set.union_subset hsub (fun x hx=>(hX hx).1)
  · intro p hp q hq hpq
    by_contra hn
    have hdj : Disjoint B (segment ℝ p q) := by
      rw [Set.disjoint_iff_inter_eq_empty,Set.inter_comm]
      exact Set.not_nonempty_iff_eq_empty.mp hn
    have hcompact : IsCompact (segment ℝ p q) := by
      rw [segment_eq_image]
      exact isCompact_Icc.image (by fun_prop)
    obtain ⟨f,u,v,hfu,huv,hfv⟩:=geometric_hahn_banach_closed_compact
      (zonotope_convex b s) (zonotope_compact b s).isClosed (convex_segment p q) hcompact hdj
    obtain ⟨y,hy,hfy⟩:=zonotope_support_attained b s hs f.toLinearMap
    have hfy' : f y=supportSum b s f.toLinearMap:=hfy
    have hfp : supportSum b s f.toLinearMap<f p:=by linarith [hfu y hy,hfv p (left_mem_segment ℝ p q)]
    have hfq : supportSum b s f.toLinearMap<f q:=by linarith [hfu y hy,hfv q (right_mem_segment ℝ p q)]
    exact hpq ((apex_unique_in_gap a b w s hw hs he p hp f.toLinearMap hfp).trans
      (apex_unique_in_gap a b w s hw hs he q hq f.toLinearMap hfq).symm)

end Normed
end ZCap

#print axioms ZCap.vertexSet
#print axioms ZCap.vertexSet_finite
#print axioms ZCap.vertexSet_subset
#print axioms ZCap.signApex_vertexSet
#print axioms ZCap.capApexSet
#print axioms ZCap.capApexSet_finite
#print axioms ZCap.capApexSet_subset
#print axioms ZCap.apex_unique_in_gap
#print axioms ZCap.zonotope_eq_convexHull_vertices
#print axioms ZCap.equator_zonotope_subset
#print axioms ZCap.cap_zonotope_equator_sufficient
