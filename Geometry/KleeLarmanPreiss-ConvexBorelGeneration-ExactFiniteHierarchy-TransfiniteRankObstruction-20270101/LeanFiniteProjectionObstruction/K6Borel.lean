import K6Cylinder
namespace K6
open Set Classical
noncomputable section
variable {X : Type*} [TopologicalSpace X]

/-- Sigma n is the usual Borel class Σ^0_(n+1). -/
def SigmaClass : ℕ → Set X → Prop
  | 0,s => IsOpen s
  | n+1,s => ∃ f : ℕ → Set X, (∀ j,SigmaClass n (f j)ᶜ) ∧ s=⋃ j,f j

def PiClass (n : ℕ) (s : Set X) : Prop := SigmaClass n sᶜ
def DeltaClass (n : ℕ) (s : Set X) : Prop := SigmaClass n s ∧ PiClass n s

theorem sigma_succ_iff {n : ℕ} {s : Set X} :
    SigmaClass (n+1) s ↔ ∃ f : ℕ → Set X,(∀ j,PiClass n (f j)) ∧ s=⋃ j,f j := Iff.rfl

theorem pi_succ_iff {n : ℕ} {s : Set X} :
    PiClass (n+1) s ↔ ∃ f : ℕ → Set X,(∀ j,SigmaClass n (f j)) ∧ s=⋂ j,f j := by
  constructor
  · intro h
    obtain ⟨f,hf,he⟩ := sigma_succ_iff.mp h
    refine ⟨fun j => (f j)ᶜ,hf,?_⟩
    rw [← compl_iUnion,← he,compl_compl]
  · rintro ⟨f,hf,he⟩
    apply sigma_succ_iff.mpr
    refine ⟨fun j => (f j)ᶜ,fun j => by simpa [PiClass] using hf j,?_⟩
    rw [he,compl_iInter]

theorem sigma_countUnion {n : ℕ} {S : ℕ → Set X} (h : ∀ j,SigmaClass n (S j)) :
    SigmaClass n (⋃ j,S j) := by
  cases n with
  | zero => exact isOpen_iUnion h
  | succ n =>
    have h' : ∀ j, ∃ f : ℕ → Set X,(∀ k,PiClass n (f k)) ∧ S j=⋃ k,f k :=
      fun j => sigma_succ_iff.mp (h j)
    choose T hT hEq using h'
    obtain ⟨f,hf⟩ := exists_surjective_nat (ℕ×ℕ)
    apply sigma_succ_iff.mpr
    refine ⟨fun j => T (f j).1 (f j).2,fun j => hT _ _,?_⟩
    ext x
    simp only [hEq,mem_iUnion]
    constructor
    · rintro ⟨i,j,hij⟩
      obtain ⟨k,hk⟩ := hf (i,j)
      exact ⟨k,by simpa [hk] using hij⟩
    · rintro ⟨i,hi⟩
      exact ⟨(f i).1,(f i).2,hi⟩

theorem sigma_union {n : ℕ} {s t : Set X} (hs : SigmaClass n s) (ht : SigmaClass n t) : SigmaClass n (s∪t) := by
  let f : ℕ → Set X := fun j => if j=0 then s else t
  have he : (⋃ j,f j)=s∪t := by
    ext x
    simp only [mem_iUnion,mem_union]
    constructor
    · rintro ⟨j,hj⟩
      by_cases h:j=0
      · exact Or.inl (by simpa [f,h] using hj)
      · exact Or.inr (by simpa [f,h] using hj)
    · rintro (h|h)
      · exact ⟨0,by simpa [f] using h⟩
      · exact ⟨1,by simpa [f] using h⟩
  rw [← he]
  exact sigma_countUnion (fun j => by dsimp [f]; split <;> assumption)

theorem pi_inter {n : ℕ} {s t : Set X} (hs : PiClass n s) (ht : PiClass n t) : PiClass n (s∩t) := by
  unfold PiClass at *
  rw [compl_inter]
  exact sigma_union hs ht

theorem sigma_inter {n : ℕ} {s t : Set X} (hs : SigmaClass n s) (ht : SigmaClass n t) : SigmaClass n (s∩t) := by
  cases n with
  | zero => exact IsOpen.inter hs ht
  | succ n =>
    obtain ⟨S,hS,rfl⟩ := sigma_succ_iff.mp hs
    obtain ⟨T,hT,rfl⟩ := sigma_succ_iff.mp ht
    obtain ⟨f,hf⟩ := exists_surjective_nat (ℕ×ℕ)
    apply sigma_succ_iff.mpr
    refine ⟨fun j => S (f j).1∩T (f j).2,fun j => pi_inter (hS _) (hT _),?_⟩
    ext x
    simp only [mem_inter_iff,mem_iUnion]
    constructor
    · rintro ⟨⟨i,hi⟩,⟨j,hj⟩⟩
      obtain ⟨k,hk⟩ := hf (i,j)
      exact ⟨k,by simpa [hk] using hi,by simpa [hk] using hj⟩
    · rintro ⟨k,h1,h2⟩
      exact ⟨⟨_,h1⟩,⟨_,h2⟩⟩

theorem pi_union {n : ℕ} {s t : Set X} (hs : PiClass n s) (ht : PiClass n t) : PiClass n (s∪t) := by
  unfold PiClass at *
  rw [compl_union]
  exact sigma_inter hs ht

theorem sigma_to_pi {n : ℕ} {s : Set X} (hs : SigmaClass n s) : PiClass (n+1) s :=
  pi_succ_iff.mpr ⟨fun _ => s,fun _ => hs,(iInter_const s).symm⟩

theorem pi_to_sigma {n : ℕ} {s : Set X} (hs : PiClass n s) : SigmaClass (n+1) s :=
  sigma_succ_iff.mpr ⟨fun _ => s,fun _ => hs,(iUnion_const s).symm⟩

theorem delta_compl {n : ℕ} {s : Set X} (h : DeltaClass n s) : DeltaClass n sᶜ :=
  ⟨h.2,by simpa [PiClass] using h.1⟩

theorem delta_union {n : ℕ} {s t : Set X} (hs : DeltaClass n s) (ht : DeltaClass n t) : DeltaClass n (s∪t) :=
  ⟨sigma_union hs.1 ht.1,pi_union hs.2 ht.2⟩

theorem delta_inter {n : ℕ} {s t : Set X} (hs : DeltaClass n s) (ht : DeltaClass n t) : DeltaClass n (s∩t) :=
  ⟨sigma_inter hs.1 ht.1,pi_inter hs.2 ht.2⟩

theorem delta_countUnion {n : ℕ} {S : ℕ → Set X} (h : ∀ j,DeltaClass n (S j)) :
    DeltaClass (n+1) (⋃ j,S j) :=
  ⟨sigma_succ_iff.mpr ⟨S,fun j => (h j).2,rfl⟩,sigma_to_pi (sigma_countUnion (fun j => (h j).1))⟩

theorem delta_countInter {n : ℕ} {S : ℕ → Set X} (h : ∀ j,DeltaClass n (S j)) :
    DeltaClass (n+1) (⋂ j,S j) := by
  have H := delta_compl (delta_countUnion (fun j => delta_compl (h j)))
  simpa only [compl_iUnion,compl_compl] using H

theorem delta_succ {n : ℕ} {s : Set X} (h : DeltaClass n s) : DeltaClass (n+1) s :=
  ⟨pi_to_sigma h.2,sigma_to_pi h.1⟩

theorem delta_closed [PerfectlyNormalSpace X] {s : Set X} (h : IsClosed s) : DeltaClass 1 s := by
  have hPi : PiClass 0 s := h.isOpen_compl
  exact ⟨pi_to_sigma hPi,pi_succ_iff.mpr (h.isGδ.eq_iInter_nat)⟩

theorem depth_implies_delta [PerfectlyNormalSpace X] {n : ℕ} {s : Set X} (h : Depth n s) :
    DeltaClass (n+1) s := by
  induction h with
  | closed h => exact delta_closed h
  | compl _ ih => exact delta_compl ih
  | union _ _ ih1 ih2 => exact delta_union ih1 ih2
  | inter _ _ ih1 ih2 => exact delta_inter ih1 ih2
  | countUnion _ ih => exact delta_countUnion ih
  | countInter _ ih => exact delta_countInter ih
  | lift _ ih => exact delta_succ ih

variable {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
variable [T2Space X] [CompactSpace X] [PerfectlyNormalSpace X]

/-- Actual finite Borel hierarchy bound, with zero-based indexing. -/
theorem finite_generation_Borel_projection (f : X → E) (hf : Continuous f) {n : ℕ} {C : Set (E×ℝ)}
    (h : ConvRank n C) : DeltaClass (2+4*n) {u | ∃ s∈Icc (0:ℝ) 1,(f u,s)∈C} := by
  have H := depth_implies_delta (finite_generation_projection f hf h)
  convert H using 1; omega
end
end K6

#print axioms K6.SigmaClass
#print axioms K6.PiClass
#print axioms K6.DeltaClass
#print axioms K6.sigma_succ_iff
#print axioms K6.pi_succ_iff
#print axioms K6.sigma_countUnion
#print axioms K6.sigma_union
#print axioms K6.pi_inter
#print axioms K6.sigma_inter
#print axioms K6.pi_union
#print axioms K6.sigma_to_pi
#print axioms K6.pi_to_sigma
#print axioms K6.delta_compl
#print axioms K6.delta_union
#print axioms K6.delta_inter
#print axioms K6.delta_countUnion
#print axioms K6.delta_countInter
#print axioms K6.delta_succ
#print axioms K6.delta_closed
#print axioms K6.depth_implies_delta
#print axioms K6.finite_generation_Borel_projection
