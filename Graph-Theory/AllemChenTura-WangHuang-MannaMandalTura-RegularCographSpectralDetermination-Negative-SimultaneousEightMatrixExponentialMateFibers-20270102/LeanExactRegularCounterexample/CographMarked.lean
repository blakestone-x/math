import CographP4
open scoped Matrix
namespace RegularCograph
theorem sum4 {α : Type*} [AddCommMonoid α] (f : Fin 4 → α) :
    ∑ i, f i = f 0 + f 1 + f 2 + f 3 := by
  simp [Fin.sum_univ_succ, add_assoc]
def commonCount (r : Bool) (x y : V) : Nat :=
  ∑ z : V, if adj r x z && adj r y z then 1 else 0
theorem local_common (b : Fin 4) (i j : Fin 12)
    (h : localAdj b i j = true) :
    (∑ z : Fin 12, if localAdj b i z && localAdj b j z then (1:Nat) else 0) =
      if b.val < 2 then 1 else 0 := by
  revert b i j
  decide
theorem local_common_prop (b : Fin 4) (i j : Fin 12) (h : localAdj b i j = true) :
    (∑ z : Fin 12, if localAdj b i z = true ∧ localAdj b j z = true then (1:Nat) else 0) =
      if b.val < 2 then 1 else 0 := by
  simpa only [Bool.and_eq_true] using local_common b i j h
theorem common_adj_count (r : Bool) (x y : V) (h : adj r x y = true) :
    commonCount r x y = if x.1 = y.1 then (if x.1.val < 2 then 13 else 12) else 4 := by
  rcases x with ⟨b,i⟩
  rcases y with ⟨c,j⟩
  unfold commonCount
  rw [Fintype.sum_prod_type, sum4]
  cases r <;> fin_cases b <;> fin_cases c <;>
    norm_num [adj, mateP, mateR, Fin.ext_iff, -Finset.sum_boole] at h <;>
    norm_num [adj,mateP,mateR,Fin.ext_iff,-Finset.sum_boole] <;>
    try simp only [local_common_prop _ _ _ h] <;> try norm_num
  all_goals
    first | (rw [local_sum]; try rw [local_sum]) | (intro z hz; simp [localAdj] at h hz ⊢; omega)
def marked (r : Bool) (x : V) : Prop :=
  ∃ y : V, adj r x y = true ∧ commonCount r x y = 13
theorem has_local_neighbor (b : Fin 4) (i : Fin 12) :
    ∃ j : Fin 12, localAdj b i j = true := by
  revert b i
  decide
theorem marked_iff (r : Bool) (x : V) : marked r x ↔ x.1.val < 2 := by
  constructor
  · rintro ⟨y,h,hy⟩
    rw [common_adj_count r x y h] at hy
    by_contra hb
    simp only [if_neg hb] at hy
    split at hy <;> omega
  · intro h
    obtain ⟨j,hj⟩ := has_local_neighbor x.1 x.2
    refine ⟨(x.1,j), ?_, ?_⟩
    · simpa [adj] using hj
    · rw [common_adj_count]
      · simp [h]
      · simpa [adj] using hj
theorem P_marked_constant (x y : V) (h : adj false x y = true) :
    marked false x ↔ marked false y := by
  rw [marked_iff,marked_iff]
  have hc := comp_of_adj false x y h
  change x.1.val / 2 = y.1.val / 2 at hc
  omega
theorem R_marked_different : ∃ x y : V, adj true x y = true ∧ marked true x ∧ ¬ marked true y := by
  refine ⟨(0,0),(2,0),by decide,?_,?_⟩
  · rw [marked_iff]; decide
  · rw [marked_iff]; decide
theorem commonCount_iso {r s : Bool} (e : graph r ≃g graph s) (x y : V) :
    commonCount r x y = commonCount s (e x) (e y) := by
  unfold commonCount
  conv_rhs => rw [← Equiv.sum_comp e.toEquiv]
  apply Finset.sum_congr rfl
  intro z hz
  have h1 : adj s (e x) (e z) = adj r x z := by
    apply Bool.eq_iff_iff.mpr
    exact e.map_rel_iff
  have h2 : adj s (e y) (e z) = adj r y z := by
    apply Bool.eq_iff_iff.mpr
    exact e.map_rel_iff
  simp [h1,h2]
theorem marked_iso {r s : Bool} (e : graph r ≃g graph s) (x : V) :
    marked r x ↔ marked s (e x) := by
  constructor
  · rintro ⟨y,h,hy⟩
    exact ⟨e y, e.map_rel_iff.mpr h, (commonCount_iso e x y).symm.trans hy⟩
  · rintro ⟨y,h,hy⟩
    refine ⟨e.symm y, ?_, ?_⟩
    · exact e.map_rel_iff.mp (by simpa using h)
    · simpa using (commonCount_iso e x (e.symm y)).trans (by simpa using hy)
theorem no_iso_PR : ¬ Nonempty (graph false ≃g graph true) := by
  rintro ⟨e⟩
  obtain ⟨x,y,h,hm,hn⟩ := R_marked_different
  have hp : adj false (e.symm x) (e.symm y) = true := e.symm.map_rel_iff.mpr h
  exact hn ((marked_iso e.symm y).mpr ((P_marked_constant _ _ hp).mp ((marked_iso e.symm x).mp hm)))
theorem no_iso_complements : ¬ Nonempty (G ≃g H) := by
  rintro ⟨e⟩
  apply no_iso_PR
  refine ⟨{ toEquiv := e.toEquiv, map_rel_iff' := ?_ }⟩
  intro x y
  by_cases h : x = y
  · subst y
    simp
  · have he : e x ≠ e y := fun hh => h (e.injective hh)
    have hh := e.map_rel_iff (a := x) (b := y)
    change (graph true)ᶜ.Adj (e x) (e y) ↔ (graph false)ᶜ.Adj x y at hh
    rw [SimpleGraph.compl_adj, SimpleGraph.compl_adj] at hh
    have hh' : (¬ (graph true).Adj (e x) (e y)) ↔ ¬ (graph false).Adj x y := by
      constructor
      · intro ha; exact (hh.mp ⟨he,ha⟩).2
      · intro ha; exact (hh.mpr ⟨h,ha⟩).2
    simpa using not_congr hh'
end RegularCograph
#print axioms RegularCograph.sum4
#print axioms RegularCograph.local_common
#print axioms RegularCograph.local_common_prop
#print axioms RegularCograph.common_adj_count
#print axioms RegularCograph.has_local_neighbor
#print axioms RegularCograph.marked_iff
#print axioms RegularCograph.P_marked_constant
#print axioms RegularCograph.R_marked_different
#print axioms RegularCograph.commonCount_iso
#print axioms RegularCograph.marked_iso
#print axioms RegularCograph.no_iso_PR
#print axioms RegularCograph.no_iso_complements
