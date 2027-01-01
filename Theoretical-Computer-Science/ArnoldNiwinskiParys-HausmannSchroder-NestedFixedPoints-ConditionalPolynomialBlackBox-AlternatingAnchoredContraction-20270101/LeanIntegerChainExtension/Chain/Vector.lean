import Chain.Queries
namespace ChainExt
noncomputable section
open Classical
variable {I J : Type*} [Fintype I] {B : ℕ}
def queryGrid (B : ℕ) (x : I→ℝ) : Finset (Grid I B) := (breakpoints x).image (closest B x)
theorem queryGrid_card (B : ℕ) (x : I→ℝ) : (queryGrid B x).card≤Fintype.card I+1 :=
  Finset.card_image_le.trans (breakpoints_card x)
theorem query_ext_congr {f g : Grid I B→ℝ} (hf : Discrete f) (hg : Discrete g)
    {x : I→ℝ} (hx : Box B x) (he : ∀ z∈queryGrid B x,f z=g z) : ext f x=ext g x := by
  obtain ⟨s,hs,h1⟩ := (exact_breakpoint_min hf hx).2
  obtain ⟨t,ht,h2⟩ := (exact_breakpoint_min hg hx).2
  apply le_antisymm
  · rw [h2,←he _ (Finset.mem_image.mpr ⟨t,ht,rfl⟩)]
    exact (exact_breakpoint_min hf hx).1 t ht
  · rw [h1,he _ (Finset.mem_image.mpr ⟨s,hs,rfl⟩)]
    exact (exact_breakpoint_min hg hx).1 s hs
def extVec (f : Grid I B→J→ℝ) (x : I→ℝ) (j : J) : ℝ := ext (fun z=>f z j) x
theorem vector_queries {f : Grid I B→J→ℝ} (hf : ∀ j,Discrete (fun z=>f z j))
    {x : I→ℝ} (hx : Box B x) : ∃ C : Finset (Grid I B),C.card≤Fintype.card I+1 ∧
    (∀ g : Grid I B→J→ℝ,(∀ j,Discrete (fun z=>g z j))→(∀ z∈C,f z=g z)→extVec f x=extVec g x) := by
  refine ⟨queryGrid B x,queryGrid_card B x,?_⟩
  intro g hg he
  funext j
  exact query_ext_congr (hf j) (hg j) hx (fun z hz=>congrFun (he z hz) j)
theorem ext_bounds {f : Grid I B→ℝ} (hf : ∀ z,0≤f z∧f z≤B) {x : I→ℝ} (hx : Box B x) :
    0≤ext f x∧ext f x≤B := by
  obtain ⟨z,hz⟩ := ext_witness f x
  constructor
  · rw [←hz,score]
    exact add_nonneg (hf z).1 (radius_nonneg _ _)
  · let top : Grid I B := fun _=>⟨B,Nat.lt_succ_self _⟩
    have hr : radius x top=0 := by
      apply le_antisymm _ (radius_nonneg _ _)
      apply (radius_le_iff le_rfl).2
      intro i
      have hi : embed top i=B := rfl
      rw [hi]
      linarith [(hx i).2]
    have h := ext_le_score f x top
    unfold score at h
    rw [hr,add_zero] at h
    exact h.trans (hf top).2
/-- Common-denominator rational input and integer output give exact common-denominator extension. -/
theorem ext_grid_preserved {f : Grid I B→ℝ} (hf : Discrete f) (hfint : ∀ z,∃ a : ℤ,f z=a)
    {x : I→ℝ} (hx : Box B x) {Q : ℕ} (hgrid : ∀ i,∃ a : ℤ,(Q:ℝ)*x i=a) :
    ∃ a : ℤ,(Q:ℝ)*ext f x=a := by
  obtain ⟨s,hs,he⟩ := (exact_breakpoint_min hf hx).2
  obtain ⟨a,ha⟩ := hfint (closest B x s)
  rw [he,ha,mul_add]
  rcases Finset.mem_insert.mp hs with rfl|hs
  · refine ⟨(Q:ℤ)*a,?_⟩
    push_cast
    ring
  · obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp hs
    obtain ⟨b,hb⟩ := hgrid i
    refine ⟨(Q:ℤ)*a+b-(Q:ℤ)*(⌊x i⌋₊:ℤ),?_⟩
    unfold frac
    push_cast
    rw [mul_sub,hb]
    ring
theorem grid_vector_extension (f : Grid I B→Grid J B)
    (hf : ∀ j,Discrete (fun z=>(f z j).val)) :
    (∀ x,Box B x→Box B (extVec (fun z j=>(f z j).val) x)) ∧
    (∀ x y,(∀ i,x i≤y i)→∀ j,extVec (fun z j=>(f z j).val) x j≤extVec (fun z j=>(f z j).val) y j) ∧
    (∀ x y (e : ℝ),0≤e→(∀ i,|x i-y i|≤e)→∀ j,
      |extVec (fun z j=>(f z j).val) x j-extVec (fun z j=>(f z j).val) y j|≤e) ∧
    (∀ w,extVec (fun z j=>(f z j).val) (embed w)=embed (f w)) ∧
    (∀ x (Q : ℕ),Box B x→(∀ i,∃ a : ℤ,(Q:ℝ)*x i=a)→∀ j,
      ∃ a : ℤ,(Q:ℝ)*extVec (fun z j=>(f z j).val) x j=a) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · intro x hx j
    exact ext_bounds (fun z=>embed_box (f z) j) hx
  · intro x y h j
    exact ext_mono (fun z=>(f z j).val) h
  · intro x y e he h j
    exact ext_nonexpansive (fun z=>(f z j).val) he h
  · intro w
    funext j
    exact ext_grid_agrees (hf j) w
  · intro x Q hx h j
    exact ext_grid_preserved (hf j) (fun z=>⟨(f z j).val,by push_cast; rfl⟩) hx h
end
end ChainExt

#print axioms ChainExt.queryGrid
#print axioms ChainExt.queryGrid_card
#print axioms ChainExt.query_ext_congr
#print axioms ChainExt.extVec
#print axioms ChainExt.vector_queries
#print axioms ChainExt.ext_bounds
#print axioms ChainExt.ext_grid_preserved
#print axioms ChainExt.grid_vector_extension
