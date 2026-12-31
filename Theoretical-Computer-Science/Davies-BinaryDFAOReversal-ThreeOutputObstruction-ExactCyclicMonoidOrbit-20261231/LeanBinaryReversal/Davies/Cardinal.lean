import Davies.Final
open Equiv Equiv.Perm
namespace Davies
noncomputable section
set_option linter.unusedSectionVars false
variable {Q : Type*} [Fintype Q] [DecidableEq Q] [Nonempty Q]
def colorOrbit {k : ℕ} (a b : Q → Q) (τ : Q → Fin k) : Finset (Q → Fin k) := by
  classical
  exact
  Finset.univ.filter (reachable a b τ)
theorem card_orbit_lt {k : ℕ} (hk : 3 ≤ k) (a b : Q → Q) (τ : Q → Fin k) :
    (colorOrbit a b τ).card < k ^ Fintype.card Q := by
  classical
  obtain ⟨g,hg⟩ := binary_missing hk a b τ
  have hs : colorOrbit a b τ ⊂ Finset.univ := by
    apply Finset.ssubset_iff_subset_ne.mpr
    refine ⟨Finset.subset_univ _, ?_⟩
    intro he
    have hm : g ∈ colorOrbit a b τ := he ▸ Finset.mem_univ g
    exact hg ((Finset.mem_filter.mp (show g ∈ Finset.univ.filter (reachable a b τ) from hm)).2)
  have ht := Finset.card_lt_card hs
  simpa [Fintype.card_fun] using ht
theorem card_orbit_bound {k : ℕ} (hk : 3 ≤ k) (a b : Q → Q) (τ : Q → Fin k) :
    (colorOrbit a b τ).card ≤ k ^ Fintype.card Q - 1 := by
  have := card_orbit_lt hk a b τ
  omega
def colorAction {D : Type*} (a b : Q → Q) : List Bool → (Q → D) → Q → D
  | [], g => g
  | e :: w, g => colorAction a b w (g ∘ if e then b else a)
theorem act_append (a b : Q → Q) (u v : List Bool) :
    act a b (u ++ v) = act a b v ∘ act a b u := by
  induction u with
  | nil => rfl
  | cons e u ih => simp [act,ih,Function.comp_assoc]
theorem colorAction_reverse {D : Type*} (a b : Q → Q) (w : List Bool) (g : Q → D) :
    colorAction a b w g = g ∘ act a b w.reverse := by
  induction w generalizing g with
  | nil => rfl
  | cons e w ih =>
    simp only [colorAction,ih,List.reverse_cons,act_append,act,Function.comp_assoc]
    rfl
theorem reversal_evaluation {D : Type*} (a b : Q → Q) (w : List Bool) (τ : Q → D) (q : Q) :
    colorAction a b w τ q = τ (act a b w.reverse q) := by rw [colorAction_reverse]; rfl
theorem exactly_reachable {D : Type*} (a b : Q → Q) (τ g : Q → D) :
    (∃ w, colorAction a b w τ = g) ↔ reachable a b τ g := by
  constructor <;> rintro ⟨w,hw⟩
  · exact ⟨w.reverse,by simpa only [colorAction_reverse] using hw⟩
  · exact ⟨w.reverse,by rw [colorAction_reverse,List.reverse_reverse,hw]⟩
theorem accessible_distinguishes {D : Type*} (a b : Q → Q) (q : Q)
    (h : ∀ x : Q, ∃ w, act a b w q = x) (g g' : Q → D) (hne : g ≠ g') :
    ∃ w, colorAction a b w g q ≠ colorAction a b w g' q := by
  have he : ∃ x, g x ≠ g' x := by
    by_contra h'; push Not at h'; exact hne (funext h')
  obtain ⟨x,hx⟩ := he
  obtain ⟨w,hw⟩ := h x
  refine ⟨w.reverse,?_⟩
  simpa [reversal_evaluation,hw] using hx
end
end Davies

#print axioms Davies.colorOrbit
#print axioms Davies.card_orbit_lt
#print axioms Davies.card_orbit_bound
#print axioms Davies.colorAction
#print axioms Davies.act_append
#print axioms Davies.colorAction_reverse
#print axioms Davies.reversal_evaluation
#print axioms Davies.exactly_reachable
#print axioms Davies.accessible_distinguishes
