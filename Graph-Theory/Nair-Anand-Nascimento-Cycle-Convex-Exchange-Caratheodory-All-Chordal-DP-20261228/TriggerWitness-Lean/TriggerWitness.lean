import Mathlib.Data.Finset.Lattice.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

set_option linter.unusedSectionVars false

namespace TriggerWitness
open Finset
noncomputable section
variable {V I : Type*} [DecidableEq V] [DecidableEq I] [Fintype I]

def restrict (b : V→Option I) (i : I) (T : Finset V) : Finset V :=
  T.filter (fun v=>b v=some i)

@[simp] theorem mem_restrict (b : V→Option I) (i : I) (T : Finset V) (v : V) :
    v∈restrict b i T ↔ v∈T ∧ b v=some i := by simp [restrict]

theorem restrict_mono (b : V→Option I) (i : I) : Monotone (restrict b i) := by
  intro A B h v hv
  exact (mem_restrict _ _ _ _).2 ⟨h ((mem_restrict _ _ _ _).1 hv).1,((mem_restrict _ _ _ _).1 hv).2⟩

theorem restrict_union (b : V→Option I) (i : I) (A B : Finset V) :
    restrict b i (A∪B)=restrict b i A∪restrict b i B := by
  ext v
  simp only [mem_restrict,mem_union]
  tauto

theorem restrict_erase (b : V→Option I) (i : I) (A : Finset V) (a : V) :
    restrict b i (A.erase a)=(restrict b i A).erase a := by
  ext v
  simp only [mem_restrict,mem_erase]
  tauto

theorem restrict_erase_other {b : V→Option I} {i : I} {A : Finset V} {a : V}
    (h : b a≠some i) : restrict b i (A.erase a)=restrict b i A := by
  rw [restrict_erase]
  exact erase_eq_of_notMem (fun ha=>h ((mem_restrict _ _ _ _).1 ha).2)

def active (b : V→Option I) (F : I→Finset V→Prop) (T : Finset V) : Finset I := by
  classical
  exact univ.filter (fun i=>F i (restrict b i T))

@[simp] theorem mem_active (b : V→Option I) (F : I→Finset V→Prop) (T : Finset V) (i : I) :
    i∈active b F T ↔ F i (restrict b i T) := by classical simp [active]

def Gate (C : Finset (Finset I)) (X : Finset I) : Prop := ∃ U∈C,U⊆X

def blockGate (b : V→Option I) (F : I→Finset V→Prop) (C : Finset (Finset I))
    (T : Finset V) : Prop := Gate C (active b F T)

def Resistant (K : Finset V→Prop) (P T : Finset V) : Prop :=
  K T ∧ Disjoint T P ∧ ∀ a∈T, ¬K (T.erase a∪P)

def Antichain (C : Finset (Finset I)) : Prop :=
  ∀ U∈C,∀ W∈C,W⊆U → W=U

def Supported (b : V→Option I) (U : Finset I) (T : Finset V) : Prop :=
  ∀ a∈T, ∃ i∈U,b a=some i

def Allowed (b : V→Option I) (F : I→Finset V→Prop) (C : Finset (Finset I))
    (P : Finset V) (U : Finset I) : Prop :=
  ∀ i∈U, ¬Gate C (U.erase i ∪ (active b F P \ U))

theorem active_mono {b : V→Option I} {F : I→Finset V→Prop}
    (hF : ∀ i,Monotone (F i)) : Monotone (active b F) := by
  intro A B h i hi
  apply (mem_active b F B i).2
  exact hF i (restrict_mono b i h) ((mem_active b F A i).1 hi)

theorem Gate_mono (C : Finset (Finset I)) : Monotone (Gate C) := by
  intro A B h ⟨U,hU,hsub⟩
  exact ⟨U,hU,hsub.trans h⟩

theorem resistant_is_minimal {K : Finset V→Prop} {P T : Finset V}
    (hK : Monotone K) (h : Resistant K P T) :
    K T ∧ ∀ a∈T,¬K (T.erase a) := by
  refine ⟨h.1,?_⟩
  intro a ha hk
  exact h.2.2 a ha (hK Finset.subset_union_left hk)

theorem supported_of_resistant {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V} {U : Finset I}
    (hF : ∀ i,Monotone (F i))
    (hT : Resistant (blockGate b F C) P T) (hU : U∈C)
    (hsub : U⊆active b F T) :
    Supported b U T := by
  intro a ha
  by_contra! hn
  apply hT.2.2 a ha
  refine ⟨U,hU,?_⟩
  intro i hi
  have hh : restrict b i (T.erase a)=restrict b i T := restrict_erase_other (hn i hi)
  have hp : i∈active b F (T.erase a) := by
    rw [mem_active,hh]
    exact (mem_active _ _ _ _).1 (hsub hi)
  exact active_mono hF Finset.subset_union_left hp

theorem supported_restrict_empty {b : V→Option I} {U : Finset I} {T : Finset V}
    (hS : Supported b U T) {i : I} (hi : i∉U) :
    restrict b i T=∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro a ha
  obtain ⟨hat,hb⟩ := (mem_restrict _ _ _ _).1 ha
  obtain ⟨j,hj,hbj⟩ := hS a hat
  have hj' : i=j := Option.some.inj (hb.symm.trans hbj)
  exact hi (hj' ▸ hj)

theorem restrict_disjoint {b : V→Option I} {A B : Finset V} (h : Disjoint A B) (i : I) :
    Disjoint (restrict b i A) (restrict b i B) := by
  exact Disjoint.mono (filter_subset _ _) (filter_subset _ _) h

-- Necessity: any sufficient active trigger gives local resistance.
theorem local_resistant_of_resistant {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V} {U : Finset I}
    (hF : ∀ i,Monotone (F i))
    (hT : Resistant (blockGate b F C) P T) (hU : U∈C)
    (hsub : U⊆active b F T) {i : I} (hi : i∈U) :
    Resistant (F i) (restrict b i P) (restrict b i T) := by
  refine ⟨(mem_active _ _ _ _).1 (hsub hi),restrict_disjoint hT.2.1 i,?_⟩
  intro a ha hh
  have hat := (mem_restrict _ _ _ _).1 ha
  apply hT.2.2 a hat.1
  refine ⟨U,hU,?_⟩
  intro j hj
  rw [mem_active,restrict_union,restrict_erase]
  by_cases hij : j=i
  · subst j
    exact hh
  · have hn : a∉restrict b j T := by
      intro ha'
      exact hij (Option.some.inj (((mem_restrict _ _ _ _).1 ha').2.symm.trans hat.2))
    rw [erase_eq_of_notMem hn]
    exact hF j Finset.subset_union_left ((mem_active _ _ _ _).1 (hsub hj))

theorem allowance_of_resistant {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V} {U : Finset I}
    (hF : ∀ i,Monotone (F i)) (hzero : ∀ i,¬F i ∅)
    (hT : Resistant (blockGate b F C) P T) (hU : U∈C)
    (hsub : U⊆active b F T) :
    Allowed b F C P U := by
  intro i hi hallow
  have hloc := local_resistant_of_resistant hF hT hU hsub hi
  have hne : (restrict b i T).Nonempty := by
    by_contra! h
    exact hzero i (h ▸ hloc.1)
  obtain ⟨a,ha⟩ := hne
  have hat := (mem_restrict _ _ _ _).1 ha
  apply hT.2.2 a hat.1
  apply Gate_mono C _ hallow
  intro j hj
  rcases mem_union.1 hj with hj|hj
  · obtain ⟨hne,hju⟩ := mem_erase.1 hj
    have hb : b a≠some j := fun h=>hne (Option.some.inj (h.symm.trans hat.2))
    rw [mem_active,restrict_union,restrict_erase_other hb]
    exact hF j Finset.subset_union_left ((mem_active _ _ _ _).1 (hsub hju))
  · exact active_mono hF Finset.subset_union_right ((mem_sdiff.1 hj).1)

theorem resistant_of_local {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V} {U : Finset I}
    (hU : U∈C) (hS : Supported b U T) (hdis : Disjoint T P)
    (hlocal : ∀ i∈U,Resistant (F i) (restrict b i P) (restrict b i T))
    (hallow : Allowed b F C P U) :
    Resistant (blockGate b F C) P T := by
  refine ⟨⟨U,hU,?_⟩,hdis,?_⟩
  · intro i hi
    exact (mem_active _ _ _ _).2 (hlocal i hi).1
  · intro a ha h
    obtain ⟨i,hi,hbi⟩ := hS a ha
    apply hallow i hi
    apply Gate_mono C _ h
    intro j hj
    rw [mem_active,restrict_union,restrict_erase] at hj
    by_cases hji : j=i
    · subst j
      exact False.elim ((hlocal i hi).2.2 a ((mem_restrict _ _ _ _).2 ⟨ha,hbi⟩) hj)
    · by_cases hju : j∈U
      · exact mem_union_left _ (mem_erase.2 ⟨hji,hju⟩)
      · have he := supported_restrict_empty hS hju
        rw [he,erase_empty,empty_union] at hj
        exact mem_union_right _ (mem_sdiff.2 ⟨(mem_active _ _ _ _).2 hj,hju⟩)

-- This is an exact block recurrence, not merely a necessary bound.
theorem resistant_iff_trigger {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V}
    (hF : ∀ i,Monotone (F i)) (hzero : ∀ i,¬F i ∅) :
    Resistant (blockGate b F C) P T ↔
      ∃ U∈C, Supported b U T ∧ Disjoint T P ∧
        (∀ i∈U,Resistant (F i) (restrict b i P) (restrict b i T)) ∧
        Allowed b F C P U := by
  constructor
  · intro h
    obtain ⟨U,hU,hsub⟩ := h.1
    exact ⟨U,hU,supported_of_resistant hF h hU hsub,h.2.1,
      fun i hi=>local_resistant_of_resistant hF h hU hsub hi,
      allowance_of_resistant hF hzero h hU hsub⟩
  · rintro ⟨U,hU,hS,hd,hl,ha⟩
    exact resistant_of_local hU hS hd hl ha

theorem empty_pivot_allowed {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {U : Finset I}
    (hC : Antichain C) (hzero : ∀ i,¬F i ∅) (hU : U∈C) :
    Allowed b F C ∅ U := by
  intro i hi h
  have he : active b F ∅=∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro j hj
    have hh := (mem_active _ _ _ _).1 hj
    exact hzero j (by simpa [restrict] using hh)
  rw [he,empty_sdiff,union_empty] at h
  obtain ⟨W,hW,hsub⟩ := h
  have hWU := hC U hU W hW (hsub.trans (erase_subset _ _))
  exact notMem_erase i _ (hsub (hWU ▸ hi))

theorem resistant_empty_iff {K : Finset V→Prop} {T : Finset V} :
    Resistant K ∅ T ↔ K T ∧ ∀ a∈T,¬K (T.erase a) := by
  simp [Resistant]

theorem minimal_iff_trigger {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {T : Finset V}
    (hC : Antichain C) (hF : ∀ i,Monotone (F i)) (hzero : ∀ i,¬F i ∅) :
    (blockGate b F C T ∧ ∀ a∈T,¬blockGate b F C (T.erase a)) ↔
      ∃ U∈C, Supported b U T ∧
        ∀ i∈U, F i (restrict b i T) ∧ ∀ a∈restrict b i T,¬F i ((restrict b i T).erase a) := by
  rw [←resistant_empty_iff,resistant_iff_trigger hF hzero]
  constructor
  · rintro ⟨U,hU,hS,_,hl,_⟩
    refine ⟨U,hU,hS,?_⟩
    intro i hi
    have h := hl i hi
    rw [show restrict b i ∅=∅ by simp [restrict],resistant_empty_iff] at h
    exact h
  · rintro ⟨U,hU,hS,hl⟩
    refine ⟨U,hU,hS,(by simp),?_,empty_pivot_allowed hC hzero hU⟩
    intro i hi
    rw [show restrict b i ∅=∅ by simp [restrict],resistant_empty_iff]
    exact hl i hi

def InDomain (b : V→Option I) (i : I) (W : Finset V) : Prop :=
  ∀ a∈W,b a=some i

theorem restriction_domain (b : V→Option I) (i : I) (T : Finset V) :
    InDomain b i (restrict b i T) := fun _a ha=>(mem_restrict _ _ _ _).1 ha |>.2

theorem domain_disjoint {b : V→Option I} {i j : I} {A B : Finset V}
    (hi : InDomain b i A) (hj : InDomain b j B) (hne : i≠j) :
    Disjoint A B := by
  rw [Finset.disjoint_left]
  intro a ha hb
  exact hne (Option.some.inj ((hi a ha).symm.trans (hj a hb)))

theorem supported_eq_union {b : V→Option I} {U : Finset I} {T : Finset V}
    (hS : Supported b U T) :
    U.biUnion (fun i=>restrict b i T)=T := by
  ext a
  rw [mem_biUnion]
  constructor
  · rintro ⟨i,hi,ha⟩
    exact (mem_restrict _ _ _ _).1 ha |>.1
  · intro ha
    obtain ⟨i,hi,hbi⟩ := hS a ha
    exact ⟨i,hi,(mem_restrict _ _ _ _).2 ⟨ha,hbi⟩⟩

theorem union_card_eq_sum {b : V→Option I} {U : Finset I} {W : I→Finset V}
    (hW : ∀ i∈U,InDomain b i (W i)) :
    (U.biUnion W).card=∑ i∈U,(W i).card := by
  apply Finset.card_biUnion
  intro i hi j hj hn
  exact domain_disjoint (hW i hi) (hW j hj) hn

theorem supported_card_eq_sum {b : V→Option I} {U : Finset I} {T : Finset V}
    (hS : Supported b U T) :
    T.card=∑ i∈U,(restrict b i T).card := by
  rw [←union_card_eq_sum (b:=b) (fun i _=>restriction_domain b i T),supported_eq_union hS]

theorem union_supported {b : V→Option I} {U : Finset I} {W : I→Finset V}
    (hW : ∀ i∈U,InDomain b i (W i)) :
    Supported b U (U.biUnion W) := by
  intro a ha
  obtain ⟨i,hi,ha'⟩ := mem_biUnion.1 ha
  exact ⟨i,hi,hW i hi a ha'⟩

theorem union_restrict_eq {b : V→Option I} {U : Finset I} {W : I→Finset V}
    (hW : ∀ i∈U,InDomain b i (W i)) {i : I} (hi : i∈U) :
    restrict b i (U.biUnion W)=W i := by
  ext a
  rw [mem_restrict,mem_biUnion]
  constructor
  · rintro ⟨⟨j,hj,haj⟩,hai⟩
    have hji : j=i := Option.some.inj ((hW j hj a haj).symm.trans hai)
    simpa [hji] using haj
  · intro ha
    exact ⟨⟨i,hi,ha⟩,hW i hi a ha⟩

theorem union_resistant {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P : Finset V} {U : Finset I} {W : I→Finset V}
    (hU : U∈C) (hW : ∀ i∈U,InDomain b i (W i))
    (hl : ∀ i∈U,Resistant (F i) (restrict b i P) (W i))
    (ha : Allowed b F C P U) :
    Resistant (blockGate b F C) P (U.biUnion W) := by
  apply resistant_of_local hU (union_supported hW) _ _ ha
  · rw [Finset.disjoint_left]
    intro a hat hap
    obtain ⟨i,hi,hai⟩ := mem_biUnion.1 hat
    exact Finset.disjoint_left.mp (hl i hi).2.1 hai ((mem_restrict _ _ _ _).2 ⟨hap,hW i hi a hai⟩)
  · intro i hi
    rw [union_restrict_eq hW hi]
    exact hl i hi

theorem union_minimal {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {U : Finset I} {W : I→Finset V}
    (hC : Antichain C) (hzero : ∀ i,¬F i ∅)
    (hU : U∈C) (hW : ∀ i∈U,InDomain b i (W i))
    (hl : ∀ i∈U,F i (W i) ∧ ∀ a∈W i,¬F i ((W i).erase a)) :
    blockGate b F C (U.biUnion W) ∧ ∀ a∈U.biUnion W,¬blockGate b F C ((U.biUnion W).erase a) := by
  apply resistant_empty_iff.mp
  apply union_resistant hU hW _ (empty_pivot_allowed hC hzero hU)
  intro i hi
  rw [show restrict b i ∅=∅ by simp [restrict],resistant_empty_iff]
  exact hl i hi

-- Exact cardinality reduction: every resistant witness is bounded by a
-- trigger sum of local upper bounds, and any attainable trigger sum is realized.
theorem resistant_card_upper {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P T : Finset V} {M : I→ℕ}
    (hF : ∀ i,Monotone (F i)) (hzero : ∀ i,¬F i ∅)
    (hM : ∀ i W,InDomain b i W → Resistant (F i) (restrict b i P) W → W.card≤M i)
    (h : Resistant (blockGate b F C) P T) :
    ∃ U∈C,Allowed b F C P U ∧ T.card≤∑ i∈U,M i := by
  obtain ⟨U,hU,hS,_,hl,ha⟩ := (resistant_iff_trigger hF hzero).mp h
  refine ⟨U,hU,ha,?_⟩
  rw [supported_card_eq_sum hS]
  exact Finset.sum_le_sum (fun i hi=>hM i _ (restriction_domain b i T) (hl i hi))

theorem resistant_card_attained {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P : Finset V} {U : Finset I} {M : I→ℕ}
    (hU : U∈C) (ha : Allowed b F C P U)
    (hM : ∀ i∈U,∃ W,InDomain b i W ∧ Resistant (F i) (restrict b i P) W ∧ W.card=M i) :
    ∃ T,Resistant (blockGate b F C) P T ∧ T.card=∑ i∈U,M i := by
  classical
  let W : I→Finset V := fun i=>if hi:i∈U then Classical.choose (hM i hi) else ∅
  have hW (i : I) (hi : i∈U) : InDomain b i (W i) ∧
      Resistant (F i) (restrict b i P) (W i) ∧ (W i).card=M i := by
    simpa [W,hi] using Classical.choose_spec (hM i hi)
  refine ⟨U.biUnion W,union_resistant hU (fun i hi=>(hW i hi).1)
    (fun i hi=>(hW i hi).2.1) ha,?_⟩
  rw [union_card_eq_sum (fun i hi=>(hW i hi).1)]
  exact Finset.sum_congr rfl (fun i hi=>(hW i hi).2.2)

theorem singleton_active_iff {b : V→Option I} {F : I→Finset V→Prop} {r : I→V}
    (hr : ∀ i,b (r i)=some i) (hzero : ∀ i,¬F i ∅)
    (hone : ∀ i a,F i {a} ↔ a=r i) (p : V) (i : I) :
    i∈active b F {p} ↔ p=r i := by
  rw [mem_active]
  by_cases hp : b p=some i
  · have h : restrict b i {p}={p} := by ext a; by_cases ha:a=p <;> simp [mem_restrict,ha,hp]
    rw [h,hone]
  · have h : restrict b i {p}=∅ := by ext a; by_cases ha:a=p <;> simp [mem_restrict,ha,hp]
    rw [h]
    constructor
    · exact fun hh=>False.elim (hzero i hh)
    · intro he
      exact False.elim (hp (he ▸ hr i))

theorem singleton_active_none {b : V→Option I} {F : I→Finset V→Prop} {r : I→V}
    (hr : ∀ i,b (r i)=some i) (hzero : ∀ i,¬F i ∅)
    (hone : ∀ i a,F i {a} ↔ a=r i) {p : V} (hp : ∀ i,p≠r i) :
    active b F {p}=∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro i hi
  exact hp i ((singleton_active_iff hr hzero hone p i).1 hi)

theorem singleton_active_root {b : V→Option I} {F : I→Finset V→Prop} {r : I→V}
    (hr : ∀ i,b (r i)=some i) (hzero : ∀ i,¬F i ∅)
    (hone : ∀ i a,F i {a} ↔ a=r i) (j : I) :
    active b F {r j}={j} := by
  ext i
  rw [singleton_active_iff hr hzero hone,mem_singleton]
  constructor
  · intro h
    have hh := congrArg b h
    rw [hr j,hr i] at hh
    exact (Option.some.inj hh).symm
  · rintro rfl
    rfl

theorem singleton_allow_unused_root {b : V→Option I} {F : I→Finset V→Prop}
    {r : I→V} {C : Finset (Finset I)} {U : Finset I}
    (hr : ∀ i,b (r i)=some i) (hzero : ∀ i,¬F i ∅)
    (hone : ∀ i a,F i {a} ↔ a=r i) {j : I} (hj : j∉U) :
    Allowed b F C {r j} U ↔ ∀ i∈U,¬Gate C (U.erase i∪{j}) := by
  unfold Allowed
  rw [singleton_active_root hr hzero hone j]
  have hh : ({j}:Finset I) \ U={j} := by ext i; simp; aesop
  rw [hh]

theorem singleton_allow_no_extra_root {b : V→Option I} {F : I→Finset V→Prop}
    {r : I→V} {C : Finset (Finset I)} {U : Finset I} {p : V}
    (hr : ∀ i,b (r i)=some i) (hzero : ∀ i,¬F i ∅)
    (hone : ∀ i a,F i {a} ↔ a=r i) (hC : Antichain C) (hU : U∈C)
    (hp : ∀ i∉U,p≠r i) :
    Allowed b F C {p} U := by
  have hh : active b F {p} \ U=∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro i hi
    obtain ⟨ha,hn⟩ := mem_sdiff.1 hi
    exact hp i hn ((singleton_active_iff hr hzero hone p i).1 ha)
  intro i hi h
  rw [hh,union_empty] at h
  obtain ⟨W,hW,hsub⟩ := h
  have hWU := hC U hU W hW (hsub.trans (erase_subset _ _))
  exact notMem_erase i _ (hsub (hWU ▸ hi))

def vertexGate (v : V) (b : V→Option I) (F : I→Finset V→Prop) (T : Finset V) : Prop :=
  v∈T ∨ ∃ i,i∈active b F T

theorem vertexGate_empty {v : V} {b : V→Option I} {F : I→Finset V→Prop}
    (hzero : ∀ i,¬F i ∅) : ¬vertexGate v b F ∅ := by
  rintro (h|⟨i,hi⟩)
  · simp at h
  · have hh := (mem_active _ _ _ _).1 hi
    exact hzero i (by simpa [restrict] using hh)

theorem vertex_resistant_pivot_self {v : V} {b : V→Option I} {F : I→Finset V→Prop}
    (hzero : ∀ i,¬F i ∅) {P T : Finset V} (hp : v∈P) :
    ¬Resistant (vertexGate v b F) P T := by
  intro h
  have ht : T.Nonempty := by
    by_contra! he
    exact vertexGate_empty hzero (he ▸ h.1)
  obtain ⟨a,ha⟩ := ht
  exact h.2.2 a ha (Or.inl (mem_union_right _ hp))

theorem vertex_resistant_iff {v : V} {b : V→Option I} {F : I→Finset V→Prop}
    {P T : Finset V} (hv : b v=none) (hF : ∀ i,Monotone (F i))
    (hp : v∉P) (hP : active b F P=∅) :
    Resistant (vertexGate v b F) P T ↔
      T={v} ∨ ∃ i,InDomain b i T ∧ Resistant (F i) (restrict b i P) T := by
  constructor
  · intro h
    by_cases hvt : v∈T
    · left
      apply Finset.eq_singleton_iff_unique_mem.2
      refine ⟨hvt,?_⟩
      intro a ha
      by_contra hne
      exact h.2.2 a ha (Or.inl (mem_union_left _ (mem_erase.2 ⟨Ne.symm hne,hvt⟩)))
    · right
      obtain ⟨i,hi⟩ := h.1.resolve_left hvt
      have hdom : InDomain b i T := by
        intro a ha
        by_contra hn
        have hh : i∈active b F (T.erase a) := by
          rw [mem_active,restrict_erase_other hn]
          exact (mem_active _ _ _ _).1 hi
        exact h.2.2 a ha (Or.inr ⟨i,active_mono hF subset_union_left hh⟩)
      have he : restrict b i T=T := by
        ext a
        simp only [mem_restrict]
        exact ⟨fun h=>h.1,fun ha=>⟨ha,hdom a ha⟩⟩
      refine ⟨i,hdom,?_,Disjoint.mono_right (filter_subset _ _) h.2.1,?_⟩
      · rwa [mem_active,he] at hi
      · intro a ha hf
        apply h.2.2 a ha
        right
        refine ⟨i,?_⟩
        rw [mem_active,restrict_union,restrict_erase,he]
        exact hf
  · rintro (rfl|⟨i,hdom,hl⟩)
    · refine ⟨Or.inl (by simp),by simpa using hp,?_⟩
      intro a ha h
      have he := mem_singleton.mp ha
      subst a
      simp [vertexGate,hp,hP] at h
    · have he : restrict b i T=T := by
        ext a
        rw [mem_restrict]
        exact ⟨fun h=>h.1,fun ha=>⟨ha,hdom a ha⟩⟩
      have hvt : v∉T := by
        intro hh
        have hh' := hdom v hh
        rw [hv] at hh'
        contradiction
      refine ⟨Or.inr ⟨i,(mem_active _ _ _ _).2 (he.symm ▸ hl.1)⟩,?_,?_⟩
      · rw [Finset.disjoint_left]
        intro a ha hap
        exact Finset.disjoint_left.mp hl.2.1 ha ((mem_restrict _ _ _ _).2 ⟨hap,hdom a ha⟩)
      · intro a ha h
        rcases h with hv'|⟨j,hj⟩
        · exact (mem_union.1 hv').elim (fun hh=>hvt (mem_erase.1 hh).2) hp
        · rw [mem_active,restrict_union,restrict_erase] at hj
          by_cases hij : j=i
          · subst j
            rw [he] at hj
            exact hl.2.2 a ha hj
          · have hres : restrict b j T=∅ := by
              apply eq_empty_iff_forall_notMem.2
              intro x hx
              obtain ⟨hxt,hxj⟩ := (mem_restrict _ _ _ _).1 hx
              exact hij (Option.some.inj (hxj.symm.trans (hdom x hxt)))
            rw [hres,erase_empty,empty_union] at hj
            have hh := (mem_active b F P j).2 hj
            rw [hP] at hh
            exact notMem_empty j hh

theorem vertex_singleton_active_empty {b : V→Option I} {F : I→Finset V→Prop}
    (hzero : ∀ i,¬F i ∅) (hone : ∀ i a,¬F i {a}) (p : V) :
    active b F {p}=∅ := by
  apply eq_empty_iff_forall_notMem.2
  intro i hi
  rw [mem_active] at hi
  by_cases hb : b p=some i
  · have he : restrict b i {p}={p} := by ext a; by_cases ha:a=p <;> simp [mem_restrict,ha,hb]
    exact hone i p (he ▸ hi)
  · have he : restrict b i {p}=∅ := by ext a; by_cases ha:a=p <;> simp [mem_restrict,ha,hb]
    exact hzero i (he ▸ hi)

theorem vertex_singleton_resistant_iff {v p : V} {b : V→Option I} {F : I→Finset V→Prop}
    {T : Finset V} (hv : b v=none) (hvp : v≠p) (hF : ∀ i,Monotone (F i))
    (hzero : ∀ i,¬F i ∅) (hone : ∀ i a,¬F i {a}) :
    Resistant (vertexGate v b F) {p} T ↔
      T={v} ∨ ∃ i,InDomain b i T ∧ Resistant (F i) (restrict b i {p}) T :=
  vertex_resistant_iff hv hF (by simpa using hvp) (vertex_singleton_active_empty hzero hone p)

-- Option scores represent impossible subproblems by none.  The following
-- exact threshold recurrence packages both the upper and witness directions.
def ScoreCorrect (b : V→Option I) (F : I→Finset V→Prop) (P : Finset V)
    (M : I→Option ℕ) : Prop :=
  (∀ i W,InDomain b i W → Resistant (F i) (restrict b i P) W →
      ∃ n,M i=some n ∧ W.card≤n) ∧
  (∀ i n,M i=some n → ∃ W,InDomain b i W ∧
      Resistant (F i) (restrict b i P) W ∧ W.card=n)

theorem block_score_threshold_iff {b : V→Option I} {F : I→Finset V→Prop}
    {C : Finset (Finset I)} {P : Finset V} {M : I→Option ℕ} (k : ℕ)
    (hF : ∀ i,Monotone (F i)) (hzero : ∀ i,¬F i ∅)
    (hM : ScoreCorrect b F P M) :
    (∃ T,Resistant (blockGate b F C) P T ∧ k≤T.card) ↔
      ∃ U∈C, Allowed b F C P U ∧ (∀ i∈U,(M i).isSome) ∧
        k≤∑ i∈U,(M i).getD 0 := by
  constructor
  · rintro ⟨T,hT,hk⟩
    obtain ⟨U,hU,hS,_,hl,ha⟩ := (resistant_iff_trigger hF hzero).mp hT
    refine ⟨U,hU,ha,?_,?_⟩
    · intro i hi
      obtain ⟨n,hn,_⟩ := hM.1 i _ (restriction_domain b i T) (hl i hi)
      simp [hn]
    · rw [supported_card_eq_sum hS] at hk
      refine hk.trans (Finset.sum_le_sum ?_)
      intro i hi
      obtain ⟨n,hn,hc⟩ := hM.1 i _ (restriction_domain b i T) (hl i hi)
      simpa [hn] using hc
  · rintro ⟨U,hU,ha,hfeas,hk⟩
    have hAtt : ∀ i∈U,∃ W,InDomain b i W ∧
        Resistant (F i) (restrict b i P) W ∧ W.card=(M i).getD 0 := by
      intro i hi
      cases he : M i with
      | none => have h := hfeas i hi; simp [he] at h
      | some n => simpa [he] using hM.2 i n he
    obtain ⟨T,hT,hc⟩ := resistant_card_attained hU ha hAtt
    exact ⟨T,hT,hc ▸ hk⟩

theorem vertex_score_threshold_iff {v : V} {b : V→Option I} {F : I→Finset V→Prop}
    {P : Finset V} {M : I→Option ℕ} (k : ℕ)
    (hv : b v=none) (hF : ∀ i,Monotone (F i)) (hp : v∉P)
    (hP : active b F P=∅) (hM : ScoreCorrect b F P M) :
    (∃ T,Resistant (vertexGate v b F) P T ∧ k≤T.card) ↔
      k≤1 ∨ ∃ i n,M i=some n ∧ k≤n := by
  constructor
  · rintro ⟨T,hT,hk⟩
    rcases (vertex_resistant_iff hv hF hp hP).mp hT with rfl|⟨i,hd,hl⟩
    · exact Or.inl (by simpa using hk)
    · obtain ⟨n,hn,hc⟩ := hM.1 i T hd hl
      exact Or.inr ⟨i,n,hn,hk.trans hc⟩
  · rintro (hk|⟨i,n,hn,hk⟩)
    · exact ⟨{v},(vertex_resistant_iff hv hF hp hP).2 (Or.inl rfl),by simpa using hk⟩
    · obtain ⟨W,hd,hl,hc⟩ := hM.2 i n hn
      exact ⟨W,(vertex_resistant_iff hv hF hp hP).2 (Or.inr ⟨i,hd,hl⟩),hc ▸ hk⟩

#print axioms mem_restrict
#print axioms restrict_mono
#print axioms restrict_union
#print axioms restrict_erase
#print axioms restrict_erase_other
#print axioms mem_active
#print axioms active_mono
#print axioms Gate_mono
#print axioms resistant_is_minimal
#print axioms supported_of_resistant
#print axioms supported_restrict_empty
#print axioms restrict_disjoint
#print axioms local_resistant_of_resistant
#print axioms allowance_of_resistant
#print axioms resistant_of_local
#print axioms resistant_iff_trigger
#print axioms empty_pivot_allowed
#print axioms resistant_empty_iff
#print axioms minimal_iff_trigger
#print axioms restriction_domain
#print axioms domain_disjoint
#print axioms supported_eq_union
#print axioms union_card_eq_sum
#print axioms supported_card_eq_sum
#print axioms union_supported
#print axioms union_restrict_eq
#print axioms union_resistant
#print axioms union_minimal
#print axioms resistant_card_upper
#print axioms resistant_card_attained
#print axioms singleton_active_iff
#print axioms singleton_active_none
#print axioms singleton_active_root
#print axioms singleton_allow_unused_root
#print axioms singleton_allow_no_extra_root
#print axioms vertexGate_empty
#print axioms vertex_resistant_pivot_self
#print axioms vertex_resistant_iff
#print axioms vertex_singleton_active_empty
#print axioms vertex_singleton_resistant_iff
#print axioms block_score_threshold_iff
#print axioms vertex_score_threshold_iff

end
end TriggerWitness

