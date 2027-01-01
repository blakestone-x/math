import K6PlaneLine
namespace K6Plane
open Set Classical
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

inductive OrdRank : ℕ → Set E → Prop
  | zero {C} : IsClosed C → OrdRank 0 C
  | union {n} {C : ℕ → Set E} : n%2=0 → Monotone C → (∀ j,OrdRank n (C j)) → OrdRank (n+1) (⋃ j,C j)
  | inter {n} {C : ℕ → Set E} : n%2=1 → Antitone C → (∀ j,OrdRank n (C j)) → OrdRank (n+1) (⋂ j,C j)

theorem rank_zero_closed {C : Set E} (h : K6.ConvRank 0 C) : IsClosed C := by
  cases h with | zero hc _ => exact hc

theorem rank_one_fsigma {C : Set E} (h : K6.ConvRank 1 C) : FSigma C := by
  cases h with
  | union _ _ h => exact ⟨_,fun j => rank_zero_closed (h j),rfl⟩
  | inter hp _ _ => omega

omit [NormedSpace ℝ E] in
theorem ord_zero_closed {C : Set E} (h : OrdRank 0 C) : IsClosed C := by cases h with | zero h => exact h

omit [NormedSpace ℝ E] in
theorem ord_one_fsigma {C : Set E} (h : OrdRank 1 C) : FSigma C := by
  cases h with
  | union _ _ h => exact ⟨_,fun j => ord_zero_closed (h j),rfl⟩
  | inter hp _ _ => omega

theorem ord_convex_rank_one [FiniteDimensional ℝ E] {C : Set E} (h : OrdRank 1 C) (hc : Convex ℝ C) :
    K6.ConvRank 1 C := fsigma_convex_rank_one (ord_one_fsigma h) hc

theorem rank_inter_pair {n : ℕ} {S T : Set E} (hS : K6.ConvRank n S) (hT : K6.ConvRank n T) :
    K6.ConvRank n (S∩T) := by
  induction n generalizing S T with
  | zero =>
    exact K6.ConvRank.zero ((rank_zero_closed hS).inter (rank_zero_closed hT)) ((K6.rank_convex hS).inter (K6.rank_convex hT))
  | succ n ih =>
    cases hS with
    | @union _ A hp hm hA =>
      cases hT with
      | @union _ B hp' hm' hB =>
        have he : (⋃ j,A j)∩(⋃ j,B j)=⋃ j,A j∩B j := by
          ext x
          simp only [mem_inter_iff,mem_iUnion]
          exact ⟨fun ⟨⟨i,hi⟩,⟨j,hj⟩⟩ => ⟨max i j,hm (le_max_left _ _) hi,hm' (le_max_right _ _) hj⟩,
            fun ⟨i,hi,hj⟩ => ⟨⟨i,hi⟩,⟨i,hj⟩⟩⟩
        rw [he]
        exact K6.ConvRank.union hp (fun i j hij => inter_subset_inter (hm hij) (hm' hij)) (fun j => ih (hA j) (hB j))
      | inter hp' _ _ => omega
    | @inter _ A hp hm hA =>
      cases hT with
      | union hp' _ _ => omega
      | @inter _ B hp' hm' hB =>
        have he : (⋂ j,A j)∩(⋂ j,B j)=⋂ j,A j∩B j := by
          ext x
          simp only [mem_inter_iff,mem_iInter]
          exact ⟨fun ⟨ha,hb⟩ i => ⟨ha i,hb i⟩,fun h => ⟨fun i => (h i).1,fun i => (h i).2⟩⟩
        rw [he]
        exact K6.ConvRank.inter hp (fun i j hij => inter_subset_inter (hm hij) (hm' hij)) (fun j => ih (hA j) (hB j))

def lift (K A : Set E) : Set E := (K\K.extremePoints ℝ)∪(A∩K)

theorem lift_subset (K A : Set E) : lift K A⊆K := union_subset diff_subset inter_subset_right

theorem lift_mono (K : Set E) : Monotone (lift K) := fun _ _ hab => union_subset_union_right _ (inter_subset_inter_left _ hab)

theorem lift_convex {K A : Set E} (hK : Convex ℝ K) : Convex ℝ (lift K A) := by
  intro x hx y hy a b ha hb hab
  have hxK := lift_subset K A hx
  have hyK := lift_subset K A hy
  by_cases haz:a=0
  · have hb1:b=1 := by linarith
    simpa [haz,hb1] using hy
  by_cases hbz:b=0
  · have ha1:a=1 := by linarith
    simpa [hbz,ha1] using hx
  by_cases he:x=y
  · subst y
    rw [← add_smul,hab,one_smul]
    exact hx
  left
  refine ⟨hK hxK hyK ha hb hab,?_⟩
  intro hex
  have hseg : a•x+b•y∈openSegment ℝ x y := ⟨a,b,lt_of_le_of_ne ha (Ne.symm haz),lt_of_le_of_ne hb (Ne.symm hbz),hab,rfl⟩
  obtain ⟨h1,h2⟩ := (mem_extremePoints.mp hex).2 x hxK y hyK hseg
  exact he (h1.trans h2.symm)

theorem lift_union (K : Set E) (A : ℕ → Set E) : lift K (⋃ j,A j)=⋃ j,lift K (A j) := by
  ext x
  simp only [lift,mem_union,mem_inter_iff,mem_iUnion]
  constructor
  · rintro (h|⟨⟨j,hj⟩,hK⟩)
    · exact ⟨0,Or.inl h⟩
    · exact ⟨j,Or.inr ⟨hj,hK⟩⟩
  · rintro ⟨j,h|⟨hj,hK⟩⟩
    · exact Or.inl h
    · exact Or.inr ⟨⟨j,hj⟩,hK⟩

theorem lift_inter (K : Set E) (A : ℕ → Set E) : lift K (⋂ j,A j)=⋂ j,lift K (A j) := by
  ext x
  simp only [lift,mem_union,mem_inter_iff,mem_iInter]
  constructor
  · rintro (h|⟨hA,hK⟩) j
    · exact Or.inl h
    · exact Or.inr ⟨hA j,hK⟩
  · intro h
    by_cases hn:x∈K\K.extremePoints ℝ
    · exact Or.inl hn
    · have h' : ∀ j,x∈A j ∧ x∈K := fun j => (h j).resolve_left hn
      exact Or.inr ⟨fun j => (h' j).1,(h' 0).2⟩

theorem lift_closed_fsigma [ProperSpace E] {K A : Set E} (hc : IsClosed K) (hv : Convex ℝ K) (hA : IsClosed A) :
    FSigma (lift K A) :=
  fsigma_pair_union (nonextreme_fsigma hc hv) (fsigma_closed (hA.inter hc))

theorem lift_rank [FiniteDimensional ℝ E] {K : Set E} (hc : IsClosed K) (hv : Convex ℝ K)
    {n : ℕ} {A : Set E} (hA : OrdRank n A) : K6.ConvRank (max n 1) (lift K A) := by
  induction hA with
  | zero hA => simpa using fsigma_convex_rank_one (lift_closed_fsigma hc hv hA) (lift_convex hv)
  | @union n A hn hm hA ih =>
    by_cases h0:n=0
    · subst n
      have hσ : FSigma (lift K (⋃ j,A j)) := by
        rw [lift_union]
        exact fsigma_union (fun j => lift_closed_fsigma hc hv (ord_zero_closed (hA j)))
      simpa using fsigma_convex_rank_one hσ (lift_convex hv)
    · have h1:1≤n := by omega
      rw [Nat.max_eq_left (by omega : 1≤n+1),lift_union]
      exact K6.ConvRank.union hn ((lift_mono K).comp hm) (fun j => by simpa [Nat.max_eq_left h1] using ih j)
  | @inter n A hn hm hA ih =>
    have h1:1≤n := by omega
    rw [Nat.max_eq_left (by omega : 1≤n+1),lift_inter]
    exact K6.ConvRank.inter hn ((lift_mono K).comp_antitone hm) (fun j => by simpa [Nat.max_eq_left h1] using ih j)

def faceConstraint (K C F : Set E) : Set E := (K\F)∪(C∩F)

theorem faceConstraint_convex {K C F : Set E} (hK : Convex ℝ K) (hC : Convex ℝ C)
    (hsub : C⊆K) (hF : IsExtreme ℝ K F) : Convex ℝ (faceConstraint K C F) := by
  intro x hx y hy a b ha hb hab
  have haux : faceConstraint K C F⊆K := union_subset diff_subset (inter_subset_left.trans hsub)
  have hxK := haux hx
  have hyK := haux hy
  by_cases haz:a=0
  · have hb1:b=1 := by linarith
    simpa [haz,hb1] using hy
  by_cases hbz:b=0
  · have ha1:a=1 := by linarith
    simpa [hbz,ha1] using hx
  by_cases hzF:a•x+b•y∈F
  · right
    have hseg : a•x+b•y∈openSegment ℝ x y := ⟨a,b,lt_of_le_of_ne ha (Ne.symm haz),lt_of_le_of_ne hb (Ne.symm hbz),hab,rfl⟩
    have hxF := hF.left_mem_of_mem_openSegment hxK hyK hzF hseg
    have hyF := hF.right_mem_of_mem_openSegment hxK hyK hzF hseg
    have hxC : x∈C := (hx.resolve_left (fun h => h.2 hxF)).1
    have hyC : y∈C := (hy.resolve_left (fun h => h.2 hyF)).1
    exact ⟨hC hxC hyC ha hb hab,hzF⟩
  · exact Or.inl ⟨hK hxK hyK ha hb hab,hzF⟩

theorem faceConstraint_rank [FiniteDimensional ℝ E] {K C F : Set E} (hcK : IsClosed K) (hK : Convex ℝ K)
    (hC : Convex ℝ C) (hsub : C⊆K) (hcF : IsClosed F) (hvF : Convex ℝ F) (hF : IsExtreme ℝ K F)
    {f : ℝ→ᵃ[ℝ] E} (hline : F⊆range f) : K6.ConvRank 1 (faceConstraint K C F) := by
  have hσ : FSigma (K\F) := by
    rw [diff_eq,inter_comm]
    exact fsigma_inter_closed (fsigma_open hcF.isOpen_compl) hcK
  have hσ' : FSigma (C∩F) := line_subset_fsigma (hC.inter hvF) (inter_subset_right.trans hline)
  exact fsigma_convex_rank_one (fsigma_pair_union hσ hσ') (faceConstraint_convex hK hC hsub hF)

theorem lift_face_identity {K C : Set E} {F : ℕ→Set E} (hsub : C⊆K)
    (hcover : ∀ x∈K, x∉C → x∉K.extremePoints ℝ → ∃ j,x∈F j) :
    C=lift K C ∩ (⋂ j,faceConstraint K C (F j)) := by
  apply Subset.antisymm
  · intro x hx
    refine ⟨Or.inr ⟨hx,hsub hx⟩,mem_iInter.mpr ?_⟩
    intro j
    by_cases h:x∈F j
    · exact Or.inr ⟨hx,h⟩
    · exact Or.inl ⟨hsub hx,h⟩
  · rintro x ⟨hx,hF⟩
    by_contra h
    have hxK := lift_subset K C hx
    have hxN : x∉K.extremePoints ℝ := (hx.resolve_right (fun hh => h hh.1)).2
    obtain ⟨j,hj⟩ := hcover x hxK h hxN
    have H := mem_iInter.mp hF j
    exact H.elim (fun hh => hh.2 hj) (fun hh => h hh.1)
end
end K6Plane

#print axioms K6Plane.OrdRank
#print axioms K6Plane.rank_zero_closed
#print axioms K6Plane.rank_one_fsigma
#print axioms K6Plane.ord_zero_closed
#print axioms K6Plane.ord_one_fsigma
#print axioms K6Plane.ord_convex_rank_one
#print axioms K6Plane.rank_inter_pair
#print axioms K6Plane.lift
#print axioms K6Plane.lift_subset
#print axioms K6Plane.lift_mono
#print axioms K6Plane.lift_convex
#print axioms K6Plane.lift_union
#print axioms K6Plane.lift_inter
#print axioms K6Plane.lift_closed_fsigma
#print axioms K6Plane.lift_rank
#print axioms K6Plane.faceConstraint
#print axioms K6Plane.faceConstraint_convex
#print axioms K6Plane.faceConstraint_rank
#print axioms K6Plane.lift_face_identity
