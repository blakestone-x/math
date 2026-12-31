import PakPerm.Matching
namespace PakPerm
open MvPolynomial
variable {I : Type*} [Fintype I] [DecidableEq I]

def permChoice (σ : Equiv.Perm I) (a : I×I) : Fin 4 := if σ a.1 = a.2 then 1 else 0
noncomputable def permanent (D : I→I→ℤ) : ℤ := ∑ σ : Equiv.Perm I, ∏ i, D i (σ i)

theorem permChoice_matching (σ : Equiv.Perm I) :
    (∀ i,rowSelected (permChoice σ) i=1) ∧ (∀ j,columnSelected (permChoice σ) j=1) := by
  constructor
  · intro i
    unfold rowSelected
    rw [Finset.sum_eq_single (σ i)]
    · simp [permChoice]
    · intro j _ hj
      simp [permChoice,hj.symm]
    · simp
  · intro j
    unfold columnSelected
    rw [Finset.sum_eq_single (σ.symm j)]
    · simp [permChoice]
    · intro i _ hi
      have hn : σ i≠j := fun h => hi ((σ.apply_eq_iff_eq_symm_apply).mp h)
      simp [permChoice,hn]
    · simp

omit [Fintype I] in
theorem permChoice_valid (D : I→I→ℤ) (σ : Equiv.Perm I)
    (h : ∀ i,D i (σ i)≠0) : valid D (permChoice σ) := by
  intro a
  constructor
  · unfold permChoice; split <;> simp
  · intro hd
    unfold permChoice
    have hn : σ a.1 ≠ a.2 := fun he => h a.1 (he.symm ▸ hd)
    simp [hn]

omit [Fintype I] [DecidableEq I] in
theorem localWeight_valid (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (a : I×I) :
    localWeight D a (f a) = if f a=1 then D a.1 a.2 else 1 := by
  have hd := hD a.1 a.2
  simp only [Finset.mem_insert,Finset.mem_singleton] at hd
  have h := hv a
  rcases hd with hd|hd|hd <;> rcases h.1 with h0|h1 <;> simp_all [localWeight]

theorem weight_matching (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (f : I×I→Fin 4) (hv : valid D f) (hr : ∀ i,rowSelected f i=1) :
    weight D f = ∏ i, D i (selection f hr i) := by
  classical
  unfold weight
  rw [Fintype.prod_prod_type]
  apply Finset.prod_congr rfl
  intro i _
  simp_rw [localWeight_valid D hD f hv, selection_iff f hr]
  rw [Finset.prod_eq_single (selection f hr i)]
  · simp
  · intro j _ hj
    simp [hj]
  · simp

omit [DecidableEq I] in
theorem selection_nonzero (D : I→I→ℤ) (f : I×I→Fin 4) (hv : valid D f)
    (hr : ∀ i,rowSelected f i=1) (i : I) : D i (selection f hr i) ≠ 0 := by
  intro hd
  have h0 := (hv (i,selection f hr i)).2 hd
  have h1 := (selection_iff f hr i _).2 rfl
  rw [h0] at h1
  contradiction

noncomputable def toPerm (f : I×I→Fin 4) (hr : ∀ i,rowSelected f i=1)
    (hc : ∀ j,columnSelected f j=1) : Equiv.Perm I :=
  Equiv.ofBijective (selection f hr) (selection_bijective f hr hc)

theorem permChoice_toPerm (D : I→I→ℤ) (f : I×I→Fin 4) (hv : valid D f)
    (hr : ∀ i,rowSelected f i=1) (hc : ∀ j,columnSelected f j=1) :
    permChoice (toPerm f hr hc) = f := by
  funext a
  unfold permChoice
  change (if selection f hr a.1 = a.2 then 1 else 0) = _
  by_cases h : f a=1
  · have hh := (selection_iff f hr a.1 a.2).1 h
    simp [hh,h]
  · have h0 : f a=0 := (hv a).1.resolve_right h
    have hn : selection f hr a.1 ≠ a.2 := fun he => h ((selection_iff f hr a.1 a.2).2 he.symm)
    simp [hn,h0]

theorem toPerm_permChoice (σ : Equiv.Perm I) :
    toPerm (permChoice σ) (permChoice_matching σ).1 (permChoice_matching σ).2 = σ := by
  ext i
  change selection (permChoice σ) (permChoice_matching σ).1 i = σ i
  symm
  apply (selection_iff (permChoice σ) (permChoice_matching σ).1 i (σ i)).1
  simp [permChoice]

theorem permChoice_weight (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (σ : Equiv.Perm I) (h : ∀ i,D i (σ i)≠0) :
    weight D (permChoice σ) = ∏ i,D i (σ i) := by
  rw [weight_matching D hD _ (permChoice_valid D σ h) (permChoice_matching σ).1]
  apply Finset.prod_congr rfl
  intro i _
  have he := congrArg (fun σ : Equiv.Perm I => σ i) (toPerm_permChoice σ)
  exact congrArg (D i) he

noncomputable def goodChoices (D : I→I→ℤ) : Finset (I×I→Fin 4) := by
  classical
  exact Finset.univ.filter (fun f => valid D f ∧ (∀ i,rowSelected f i=1) ∧ (∀ j,columnSelected f j=1))
noncomputable def goodPerms (D : I→I→ℤ) : Finset (Equiv.Perm I) :=
  Finset.univ.filter (fun σ => ∀ i,D i (σ i)≠0)

theorem goodChoices_mem (D : I→I→ℤ) (f : I×I→Fin 4) :
    f∈goodChoices D ↔ valid D f ∧ (∀ i,rowSelected f i=1) ∧ (∀ j,columnSelected f j=1) := by
  classical
  unfold goodChoices; simp

theorem goodPerms_mem (D : I→I→ℤ) (σ : Equiv.Perm I) :
    σ∈goodPerms D ↔ ∀ i,D i (σ i)≠0 := by
  classical
  unfold goodPerms; simp

theorem coefficient_eq_good (D : I→I→ℤ) (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ))
    (hdeg : ∀ i, 0 < degree D i) :
    coeff (target D) (graphPoly D) = ∑ f ∈ goodChoices D, weight D f := by
  classical
  rw [graph_expansion,goodChoices,Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro f _
  by_cases hw : weight D f = 0
  · simp [hw]
  · by_cases he : totalExp D f = target D
    · have hv := valid_of_nonzero D hD f he hw
      have hm := (exponent_iff_matching D hD hdeg f hv).1 he
      simp [he,hv,hm.1,hm.2]
    · have hn : ¬ (valid D f ∧ (∀ i,rowSelected f i=1) ∧ (∀ j,columnSelected f j=1)) :=
        fun h => he ((exponent_iff_matching D hD hdeg f h.1).2 h.2)
      simp [he,hn]

theorem permanent_eq_good (D : I→I→ℤ) :
    permanent D = ∑ σ ∈ goodPerms D, ∏ i,D i (σ i) := by
  classical
  unfold permanent goodPerms
  rw [Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro σ _
  by_cases h : ∀ i,D i (σ i)≠0
  · simp [h]
  · push Not at h
    obtain ⟨i,hi⟩ := h
    have hz : (∏ i, D i (σ i)) = 0 := Finset.prod_eq_zero (Finset.mem_univ i) hi
    simp [hz]

/-- Exact signed-unit permanent coefficient in the oriented loopless path-gadget graph. -/
theorem signed_permanent_graph_coefficient (D : I→I→ℤ)
    (hD : ∀ i j, D i j ∈ ({-1,0,1}:Finset ℤ)) (hdeg : ∀ i, 0<degree D i) :
    coeff (target D) (graphPoly D) = permanent D := by
  classical
  rw [coefficient_eq_good D hD hdeg,permanent_eq_good]
  let assign (f : I×I→Fin 4) (hf : f∈goodChoices D) : Equiv.Perm I :=
    toPerm f ((goodChoices_mem D f).1 hf).2.1 ((goodChoices_mem D f).1 hf).2.2
  let unassign (σ : Equiv.Perm I) (_ : σ∈goodPerms D) := permChoice σ
  refine Finset.sum_bij' assign unassign ?_ ?_ ?_ ?_ ?_
  · intro f hf
    exact (goodPerms_mem D _).2 (selection_nonzero D f ((goodChoices_mem D f).1 hf).1 ((goodChoices_mem D f).1 hf).2.1)
  · intro σ hσ
    exact (goodChoices_mem D _).2 ⟨permChoice_valid D σ ((goodPerms_mem D σ).1 hσ),(permChoice_matching σ)⟩
  · intro f hf
    exact permChoice_toPerm D f ((goodChoices_mem D f).1 hf).1 _ _
  · intro σ hσ
    exact toPerm_permChoice σ
  · intro f hf
    exact weight_matching D hD f ((goodChoices_mem D f).1 hf).1 ((goodChoices_mem D f).1 hf).2.1
end PakPerm

#print axioms PakPerm.permChoice
#print axioms PakPerm.permanent
#print axioms PakPerm.permChoice_matching
#print axioms PakPerm.permChoice_valid
#print axioms PakPerm.localWeight_valid
#print axioms PakPerm.weight_matching
#print axioms PakPerm.selection_nonzero
#print axioms PakPerm.toPerm
#print axioms PakPerm.permChoice_toPerm
#print axioms PakPerm.toPerm_permChoice
#print axioms PakPerm.permChoice_weight
#print axioms PakPerm.goodChoices
#print axioms PakPerm.goodPerms
#print axioms PakPerm.goodChoices_mem
#print axioms PakPerm.goodPerms_mem
#print axioms PakPerm.coefficient_eq_good
#print axioms PakPerm.permanent_eq_good
#print axioms PakPerm.signed_permanent_graph_coefficient
