import K6PlaneSupport
namespace K6Plane
open Set Classical
noncomputable section

def eU (s : Bool) : Plane := if s then (0,1) else (1,0)
def eV (s : Bool) : Plane := if s then (1,0) else (0,1)

theorem coord_decomposition (s : Bool) (z : Plane) :
    z=uCoord s z • eU s+vCoord s z • eV s := by cases s <;> ext <;> simp [uCoord,vCoord,eU,eV]

theorem linear_decomposition (f : StrongDual ℝ Plane) (s : Bool) (z : Plane) :
    f z=f (eU s)*uCoord s z+f (eV s)*vCoord s z := by
  conv_lhs => rw [coord_decomposition s z]
  simp [map_add,map_smul,smul_eq_mul,mul_comm]

theorem choose_nonzero_coeff (f : StrongDual ℝ Plane) (hf : f≠0) : ∃ s : Bool,f (eV s)≠0 := by
  by_cases h:f (eV false)=0
  · refine ⟨true,?_⟩
    intro h'
    apply hf
    apply ContinuousLinearMap.ext
    intro z
    change f z=0
    rw [linear_decomposition f false z,show eU false=eV true by rfl,h,h']
    ring
  · exact ⟨false,h⟩

theorem supporting_graph_exists {K : Set Plane} (hK : Convex ℝ K) (hI : (interior K).Nonempty)
    {x : Plane} (hx : x∈K) (hxI : x∉interior K) (hxE : x∉K.extremePoints ℝ) :
    ∃ (s side : Bool) (p : ℝ×ℝ), Support K s side p ∧ x∈graphFace K s p := by
  obtain ⟨f,hf,hmax⟩ := geometric_hahn_banach_of_nonempty_interior_point hK hxI hI
  obtain ⟨s,hs⟩ := choose_nonzero_coeff f hf
  let A := f (eU s)
  let B := f (eV s)
  let p : ℝ×ℝ := (-A/B,f x/B)
  have hB : B≠0 := hs
  have dev : ∀ z : Plane, vCoord s z-(p.1*uCoord s z+p.2)=(f z-f x)/B := by
    intro z
    rw [linear_decomposition f s z]
    change vCoord s z-((-A/B)*uCoord s z+f x/B)=(A*uCoord s z+B*vCoord s z-f x)/B
    field_simp [hB]; ring
  have hmem : ∀ z∈K, f z=f x → z∈graphFace K s p := by
    intro z hz he
    refine ⟨hz,?_⟩
    have H := dev z
    rw [he,sub_self,zero_div] at H
    exact sub_eq_zero.mp H
  have hnot : ¬∀ a∈K,∀ b∈K,x∈openSegment ℝ a b → a=x := fun h => hxE ((mem_extremePoints_iff_left).mpr ⟨hx,h⟩)
  push Not at hnot
  obtain ⟨a,ha,b,hb,hseg,hax⟩ := hnot
  obtain ⟨α,β,hα,hβ,hsum,heq⟩ := hseg
  have hab : a≠b := by
    intro he
    subst b
    exact hax (by rwa [← add_smul,hsum,one_smul] at heq)
  have hfEq : α*f a+β*f b=f x := by
    rw [← heq,map_add,map_smul,map_smul]
    rfl
  have hzero : α*(f x-f a)+β*(f x-f b)=0 := by
    linear_combination f x*hsum-hfEq
  have hfa : f a=f x := by
    by_contra hne
    have hh := mul_pos hα (sub_pos.mpr (lt_of_le_of_ne (hmax a ha) hne))
    have hh' := mul_nonneg hβ.le (sub_nonneg.mpr (hmax b hb))
    linarith
  have hfb : f b=f x := by
    by_contra hne
    have hh := mul_pos hβ (sub_pos.mpr (lt_of_le_of_ne (hmax b hb) hne))
    have hh' := mul_nonneg hα.le (sub_nonneg.mpr (hmax a ha))
    linarith
  have haF := hmem a ha hfa
  have hbF := hmem b hb hfb
  have hUne : uCoord s a≠uCoord s b := by
    intro he
    apply hab
    exact coord_inj s he (haF.2.trans ((congrArg (fun t => p.1*t+p.2) he).trans hbF.2.symm))
  let side := decide (0<B)
  refine ⟨s,side,p,⟨?_,?_⟩,hmem x hx rfl⟩
  · intro z hz
    have hle := sub_nonpos.mpr (hmax z hz)
    by_cases hpos : 0<B
    · have hside : side=true := by simp [side,hpos]
      rw [hside]
      change vCoord s z≤p.1*uCoord s z+p.2
      exact sub_nonpos.mp ((dev z).trans_le (div_nonpos_of_nonpos_of_nonneg hle hpos.le))
    · have hside : side=false := by simp [side,hpos]
      rw [hside]
      change p.1*uCoord s z+p.2≤vCoord s z
      exact sub_nonneg.mp ((div_nonneg_of_nonpos hle (le_of_not_gt hpos)).trans_eq (dev z).symm)
  · rcases lt_or_gt_of_ne hUne with hl|hr
    · exact ⟨a,haF,b,hbF,hl⟩
    · exact ⟨b,hbF,a,haF,hr⟩

def SupportIndex (K : Set Plane) := Σ s : Bool, Σ side : Bool,{p : ℝ×ℝ // Support K s side p}

def indexedFace (K : Set Plane) (i : SupportIndex K) : Set Plane :=
  graphFace K i.1 i.2.2.val

theorem support_index_countable {K : Set Plane} (hK : Convex ℝ K) : Countable (SupportIndex K) := by
  letI (s side : Bool) : Countable {p : ℝ×ℝ // Support K s side p} := countable_supports hK s side
  unfold SupportIndex
  infer_instance

theorem enumerable_faces {K : Set Plane} (hc : IsClosed K) (hv : Convex ℝ K) (hI : (interior K).Nonempty) :
    ∃ F : ℕ→Set Plane,
      (∀ j,IsClosed (F j) ∧ Convex ℝ (F j) ∧ IsExtreme ℝ K (F j) ∧ ∃ f : ℝ→ᵃ[ℝ] Plane,F j⊆range f) ∧
      ∀ x∈K,x∉interior K → x∉K.extremePoints ℝ → ∃ j,x∈F j := by
  letI : Countable (SupportIndex K) := support_index_countable hv
  by_cases hne:Nonempty (SupportIndex K)
  · letI := hne
    obtain ⟨f,hf⟩ := exists_surjective_nat (SupportIndex K)
    refine ⟨fun j => indexedFace K (f j),?_,?_⟩
    · intro j
      let i := f j
      exact ⟨graphFace_closed hc _ _,graphFace_convex hv _ _,graphFace_extreme i.2.2.property,graphFace_line _ _⟩
    · intro x hx hxI hxE
      obtain ⟨s,side,p,hp,hxF⟩ := supporting_graph_exists hv hI hx hxI hxE
      obtain ⟨j,hj⟩ := hf ⟨s,side,⟨p,hp⟩⟩
      refine ⟨j,?_⟩
      change x∈indexedFace K (f j)
      rw [hj]
      exact hxF
  · refine ⟨fun _ => ∅,fun j => ⟨isClosed_empty,convex_empty,?_,⟨0,empty_subset _⟩⟩,?_⟩
    · refine ⟨empty_subset _,?_⟩
      intro x hx y hy z hz
      exact False.elim hz
    · intro x hx hxI hxE
      obtain ⟨s,side,p,hp,_⟩ := supporting_graph_exists hv hI hx hxI hxE
      exact False.elim (hne ⟨⟨s,side,⟨p,hp⟩⟩⟩)

theorem planar_rank_preservation {n : ℕ} {C : Set Plane} (hOrd : OrdRank n C) (hC : Convex ℝ C)
    (hi : (interior C).Nonempty) : K6.ConvRank n C := by
  have hI : (interior (closure C)).Nonempty := hi.mono (interior_mono subset_closure)
  obtain ⟨F,hF,hcover⟩ := enumerable_faces isClosed_closure hC.closure hI
  exact planar_rank_from_faces hOrd hC hi hF hcover
end
end K6Plane

#print axioms K6Plane.eU
#print axioms K6Plane.eV
#print axioms K6Plane.coord_decomposition
#print axioms K6Plane.linear_decomposition
#print axioms K6Plane.choose_nonzero_coeff
#print axioms K6Plane.supporting_graph_exists
#print axioms K6Plane.SupportIndex
#print axioms K6Plane.indexedFace
#print axioms K6Plane.support_index_countable
#print axioms K6Plane.enumerable_faces
#print axioms K6Plane.planar_rank_preservation
