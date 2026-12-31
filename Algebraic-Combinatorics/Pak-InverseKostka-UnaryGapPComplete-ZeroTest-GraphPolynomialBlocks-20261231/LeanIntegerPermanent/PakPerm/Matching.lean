import PakPerm.Validity
namespace PakPerm
variable {I : Type*} [Fintype I] [DecidableEq I]
def rowSelected (f : I×I→Fin 4) (i : I) : ℕ := ∑ j, if f (i,j)=1 then 1 else 0
def columnSelected (f : I×I→Fin 4) (j : I) : ℕ := ∑ i, if f (i,j)=1 then 1 else 0
def rowUnused (D : I→I→ℤ) (f : I×I→Fin 4) (i : I) : ℕ := ∑ j, if D i j≠0 ∧ f (i,j)=0 then 1 else 0

theorem totalX_valid (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (i : I) :
    totalExp D f (x i) = rowUnused D f i := by
  classical
  unfold totalExp rowUnused
  rw [Finsupp.coe_finset_sum,Finset.sum_apply,Fintype.sum_prod_type]
  simp_rw [localX_valid D hD f hv]
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj
    simp [hj]
  · simp

theorem totalY_valid (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (j : I) :
    totalExp D f (y j) = columnSelected f j := by
  classical
  unfold totalExp columnSelected
  rw [Finsupp.coe_finset_sum,Finset.sum_apply,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [localY_valid D hD f hv]
  rw [Finset.sum_eq_single j]
  · simp
  · intro k _ hk
    simp [hk]
  · simp

omit [DecidableEq I] in
theorem row_split (D : I→I→ℤ) (f : I×I→Fin 4) (hv : valid D f) (i : I) :
    rowUnused D f i + rowSelected f i = degree D i := by
  unfold rowUnused rowSelected degree
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  have h := hv (i,j)
  by_cases hd : D i j=0
  · simp [hd,h.2 hd]
  · rcases h.1 with hh|hh <;> simp [hd,hh]

theorem exponent_iff_matching (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (hdeg : ∀ i, 0 < degree D i) (f : I×I→Fin 4) (hv : valid D f) :
    totalExp D f = target D ↔ (∀ i, rowSelected f i=1) ∧ (∀ j,columnSelected f j=1) := by
  constructor
  · intro h
    constructor
    · intro i
      have he := congrArg (fun a : Exp I => a (x i)) h
      change totalExp D f (x i) = target D (x i) at he
      rw [totalX_valid D hD f hv,target_eval] at he
      change rowUnused D f i = degree D i-1 at he
      have hs := row_split D f hv i
      have hd := hdeg i
      omega
    · intro j
      have he := congrArg (fun a : Exp I => a (y j)) h
      change totalExp D f (y j) = target D (y j) at he
      rw [totalY_valid D hD f hv,target_eval] at he
      exact he
  · rintro ⟨hr,hc⟩
    ext a
    cases a with
    | inl a =>
      cases a with
      | inl i =>
        change totalExp D f (x i) = target D (x i)
        rw [totalX_valid D hD f hv,target_eval]
        change rowUnused D f i = degree D i-1
        have hs := row_split D f hv i
        have hh := hr i
        omega
      | inr j =>
        change totalExp D f (y j) = target D (y j)
        rw [totalY_valid D hD f hv,target_eval]
        exact hc j
    | inr a =>
      change totalExp D f (z a) = target D (z a)
      rw [totalZ,target_eval]
      have h := (hv a).1
      change _ = if D a.1 a.2=1 then 1 else 0
      simp [h]

omit [DecidableEq I] in
theorem row_one_unique (f : I×I→Fin 4) (i : I) (h : rowSelected f i=1) :
    ∃! j, f (i,j)=1 := by
  unfold rowSelected at h
  rw [← Finset.card_filter] at h
  obtain ⟨j,hj⟩ := Finset.card_eq_one.mp h
  refine ⟨j,?_,?_⟩
  · have hh : j ∈ Finset.filter (fun j => f (i,j)=1) Finset.univ := by rw [hj]; simp
    exact (Finset.mem_filter.mp hh).2
  · intro k hk
    have hh : k ∈ Finset.filter (fun j => f (i,j)=1) Finset.univ := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hk⟩
    rw [hj,Finset.mem_singleton] at hh
    exact hh

omit [DecidableEq I] in
theorem column_one_unique (f : I×I→Fin 4) (j : I) (h : columnSelected f j=1) :
    ∃! i, f (i,j)=1 := by
  unfold columnSelected at h
  rw [← Finset.card_filter] at h
  obtain ⟨i,hi⟩ := Finset.card_eq_one.mp h
  refine ⟨i,?_,?_⟩
  · have hh : i ∈ Finset.filter (fun i => f (i,j)=1) Finset.univ := by rw [hi]; simp
    exact (Finset.mem_filter.mp hh).2
  · intro k hk
    have hh : k ∈ Finset.filter (fun i => f (i,j)=1) Finset.univ := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hk⟩
    rw [hi,Finset.mem_singleton] at hh
    exact hh

noncomputable def selection (f : I×I→Fin 4) (hr : ∀ i,rowSelected f i=1) (i : I) : I :=
  Classical.choose (row_one_unique f i (hr i))

omit [DecidableEq I] in
theorem selection_iff (f : I×I→Fin 4) (hr : ∀ i,rowSelected f i=1) (i j : I) :
    f (i,j)=1 ↔ j=selection f hr i := by
  have h := Classical.choose_spec (row_one_unique f i (hr i))
  exact ⟨h.2 j,fun he => he.symm ▸ h.1⟩

omit [DecidableEq I] in
theorem selection_bijective (f : I×I→Fin 4) (hr : ∀ i,rowSelected f i=1)
    (hc : ∀ j,columnSelected f j=1) : Function.Bijective (selection f hr) := by
  constructor
  · intro i k h
    have hi := (selection_iff f hr i _).2 rfl
    have hk := (selection_iff f hr k _).2 rfl
    obtain ⟨j,_,hj⟩ := column_one_unique f (selection f hr k) (hc _)
    rw [h] at hi
    exact (hj i hi).trans (hj k hk).symm
  · intro j
    obtain ⟨i,hi,_⟩ := column_one_unique f j (hc j)
    exact ⟨i,((selection_iff f hr i j).1 hi).symm⟩
end PakPerm

#print axioms PakPerm.rowSelected
#print axioms PakPerm.columnSelected
#print axioms PakPerm.rowUnused
#print axioms PakPerm.totalX_valid
#print axioms PakPerm.totalY_valid
#print axioms PakPerm.row_split
#print axioms PakPerm.exponent_iff_matching
#print axioms PakPerm.row_one_unique
#print axioms PakPerm.column_one_unique
#print axioms PakPerm.selection
#print axioms PakPerm.selection_iff
#print axioms PakPerm.selection_bijective
