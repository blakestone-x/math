import Chain.Radius
namespace ChainExt
noncomputable section
open Classical
variable {I : Type*} [Fintype I] {B : ℕ}
def score (f : Grid I B→ℝ) (x : I→ℝ) (z : Grid I B) : ℝ := f z+radius x z
def scoreSet (f : Grid I B→ℝ) (x : I→ℝ) : Finset ℝ := Finset.univ.image (score f x)
theorem scoreSet_nonempty (f : Grid I B→ℝ) (x : I→ℝ) : (scoreSet f x).Nonempty := by
  exact ⟨score f x (fun _=>0),Finset.mem_image.mpr ⟨_,Finset.mem_univ _,rfl⟩⟩
def ext (f : Grid I B→ℝ) (x : I→ℝ) : ℝ := (scoreSet f x).min' (scoreSet_nonempty f x)
theorem ext_le_score (f : Grid I B→ℝ) (x : I→ℝ) (z : Grid I B) : ext f x≤score f x z :=
  Finset.min'_le _ _ (Finset.mem_image.mpr ⟨_,Finset.mem_univ _,rfl⟩)
theorem ext_witness (f : Grid I B→ℝ) (x : I→ℝ) : ∃ z,score f x z=ext f x := by
  have h := Finset.min'_mem (scoreSet f x) (scoreSet_nonempty f x)
  obtain ⟨z,_,hz⟩ := Finset.mem_image.mp h
  exact ⟨z,hz⟩
theorem ext_compare (f : Grid I B→ℝ) {x y : I→ℝ} {e : ℝ} (he : 0≤e)
    (h : ∀ i,x i≤y i+e) : ext f x≤ext f y+e := by
  obtain ⟨z,hz⟩ := ext_witness f y
  have h1 := ext_le_score f x z
  unfold score at hz h1
  linarith [radius_compare (z:=z) he h]
theorem ext_mono (f : Grid I B→ℝ) {x y : I→ℝ} (h : ∀ i,x i≤y i) : ext f x≤ext f y := by
  simpa using ext_compare f (e:=0) le_rfl (fun i=>by simpa using h i)
theorem ext_nonexpansive (f : Grid I B→ℝ) {x y : I→ℝ} {e : ℝ} (he : 0≤e)
    (h : ∀ i,|x i-y i|≤e) : |ext f x-ext f y|≤e := by
  have h1 := ext_compare f (x:=x) (y:=y) he (fun i=>by linarith [(abs_le.mp (h i)).2])
  have h2 := ext_compare f (x:=y) (y:=x) he (fun i=>by linarith [(abs_le.mp (h i)).1])
  exact abs_le.mpr ⟨by linarith,by linarith⟩
theorem radius_grid_nat (w z : Grid I B) : ∃ e : ℕ, radius (embed w) z=e := by
  let S := insert 0 (Finset.univ.image fun i=>embed w i-embed z i)
  have hS : S.Nonempty := ⟨0,Finset.mem_insert_self _ _⟩
  obtain ⟨a,ha,he⟩ := Finset.exists_mem_eq_sup' hS id
  change radius (embed w) z=a at he
  rcases Finset.mem_insert.mp ha with h|h
  · exact ⟨0,by simpa [h] using he⟩
  · obtain ⟨i,_,hi⟩ := Finset.mem_image.mp h
    have hnon : 0≤embed w i-embed z i := by rw [hi,←he]; exact radius_nonneg _ _
    have hg : (z i).val≤(w i).val := by
      unfold embed at hnon
      exact_mod_cast (sub_nonneg.mp hnon)
    refine ⟨(w i).val-(z i).val,?_⟩
    rw [he,←hi,Nat.cast_sub hg]
    rfl
theorem ext_grid_agrees {f : Grid I B→ℝ} (hf : Discrete f) (w : Grid I B) :
    ext f (embed w)=f w := by
  apply le_antisymm
  · have h := ext_le_score f (embed w) w
    have hr : radius (embed w) w=0 := le_antisymm ((radius_le_iff le_rfl).2 (fun i=>by simp)) (radius_nonneg _ _)
    simpa [score,hr] using h
  · obtain ⟨z,hz⟩ := ext_witness f (embed w)
    obtain ⟨e,he⟩ := radius_grid_nat w z
    have h : ∀ i,(w i).val≤(z i).val+e := by
      intro i
      have hh := radius_ge (embed w) z i
      rw [he] at hh
      unfold embed at hh
      have hh' : ((w i).val:ℝ)≤(z i).val+e := by linarith
      exact_mod_cast hh'
    rw [←hz,score,he]
    exact hf z w e h
/-- The minimum at a radius is achieved at the smallest feasible grid point. -/
theorem ext_le_at_radius (f : Grid I B→ℝ) {x : I→ℝ} (hx : Box B x) {t : ℝ} (ht : 0≤t) :
    ext f x≤f (closest B x t)+t := by
  have hh := ext_le_score f x (closest B x t)
  unfold score at hh
  linarith [closest_feasible hx ht]
theorem radius_witness {f : Grid I B→ℝ} (hf : Discrete f) {x : I→ℝ} (hx : Box B x) :
    ∃ t : ℝ,0≤t ∧ ext f x=f (closest B x t)+t := by
  obtain ⟨z,hz⟩ := ext_witness f x
  let t := radius x z
  have ht : 0≤t := radius_nonneg _ _
  have hmin := (closest_iff hx ht z).mpr le_rfl
  refine ⟨t,ht,le_antisymm (ext_le_at_radius f hx ht) ?_⟩
  rw [←hz,score]
  exact add_le_add_left (discrete_mono hf hmin) _
end
end ChainExt

#print axioms ChainExt.score
#print axioms ChainExt.scoreSet
#print axioms ChainExt.scoreSet_nonempty
#print axioms ChainExt.ext
#print axioms ChainExt.ext_le_score
#print axioms ChainExt.ext_witness
#print axioms ChainExt.ext_compare
#print axioms ChainExt.ext_mono
#print axioms ChainExt.ext_nonexpansive
#print axioms ChainExt.radius_grid_nat
#print axioms ChainExt.ext_grid_agrees
#print axioms ChainExt.ext_le_at_radius
#print axioms ChainExt.radius_witness
