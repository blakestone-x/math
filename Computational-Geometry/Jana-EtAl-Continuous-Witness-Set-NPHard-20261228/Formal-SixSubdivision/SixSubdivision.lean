import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Powerset
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Tactic
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open scoped BigOperators
namespace SixSubdivision
variable {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V] [DecidableEq E]
def sourceIndep (a b : E → V) (S : Finset V) : Prop :=
  ∀ e, ¬ (a e ∈ S ∧ b e ∈ S)
def subAdj (a b : E → V) : (V ⊕ (E × Fin 6)) → (V ⊕ (E × Fin 6)) → Prop
  | .inl v, .inr (e,i) => (v = a e ∧ i = 0) ∨ (v = b e ∧ i = 5)
  | .inr (e,i), .inl v => (v = a e ∧ i = 0) ∨ (v = b e ∧ i = 5)
  | .inr (e,i), .inr (f,j) => e = f ∧ (i.val + 1 = j.val ∨ j.val + 1 = i.val)
  | .inl _, .inl _ => False
theorem subAdj_symm (a b : E → V) (x y : V ⊕ (E × Fin 6)) :
    subAdj a b x y ↔ subAdj a b y x := by
  cases x <;> cases y <;> simp [subAdj, eq_comm, or_comm, and_comm]
theorem subAdj_irrefl (a b : E → V) (x : V ⊕ (E × Fin 6)) :
    ¬ subAdj a b x x := by
  cases x <;> simp [subAdj]
def selection (S : Finset V) (P : E → Finset (Fin 6)) (x : V ⊕ (E × Fin 6)) : Prop :=
  match x with
  | .inl v => v ∈ S
  | .inr (e,i) => i ∈ P e
def independent (a b : E → V) (S : Finset V) (P : E → Finset (Fin 6)) : Prop :=
  ∀ x y, selection S P x → selection S P y → ¬ subAdj a b x y
def localPath (l r : Bool) (P : Finset (Fin 6)) : Prop :=
  (l = true → 0 ∉ P) ∧ (r = true → 5 ∉ P) ∧
    ∀ i j : Fin 6, i ∈ P → j ∈ P → ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val)
theorem independent_iff (a b : E → V) (S : Finset V) (P : E → Finset (Fin 6)) :
    independent a b S P ↔ ∀ e, localPath (decide (a e ∈ S)) (decide (b e ∈ S)) (P e) := by
  constructor
  · intro h e
    refine ⟨?_,?_,?_⟩
    · intro hl hm
      have ha : a e ∈ S := of_decide_eq_true hl
      exact h (.inl (a e)) (.inr (e,0)) ha hm (Or.inl ⟨rfl,rfl⟩)
    · intro hr hm
      have hb : b e ∈ S := of_decide_eq_true hr
      exact h (.inl (b e)) (.inr (e,5)) hb hm (Or.inr ⟨rfl,rfl⟩)
    · intro i j hi hj he
      exact h (.inr (e,i)) (.inr (e,j)) hi hj ⟨rfl,he⟩
  · intro h x y hx hy hxy
    cases x with
    | inl v =>
      cases y with
      | inl w => exact hxy
      | inr ei =>
        rcases ei with ⟨e,i⟩
        rcases hxy with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · exact (h e).1 (by simpa [selection] using hx) hy
        · exact (h e).2.1 (by simpa [selection] using hx) hy
    | inr ei =>
      rcases ei with ⟨e,i⟩
      cases y with
      | inl v =>
        rcases hxy with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
        · exact (h e).1 (by simpa [selection] using hy) hx
        · exact (h e).2.1 (by simpa [selection] using hy) hx
      | inr fj =>
        rcases fj with ⟨f,j⟩
        rcases hxy with ⟨rfl,hij⟩
        exact (h e).2.2 i j hx hy hij
def pathBound (l r : Bool) : ℕ := if l && r then 2 else 3
theorem path_upper (l r : Bool) (P : Finset (Fin 6)) (h : localPath l r P) :
    P.card ≤ pathBound l r := by
  have hc : P.card = ∑ i : Fin 6, if i ∈ P then 1 else 0 := by
    rw [← Finset.sum_filter]
    simp
  rw [hc]
  have h01 : ¬ (0 ∈ P ∧ 1 ∈ P) := fun hh => h.2.2 0 1 hh.1 hh.2 (by decide)
  have h12 : ¬ (1 ∈ P ∧ 2 ∈ P) := fun hh => h.2.2 1 2 hh.1 hh.2 (by decide)
  have h23 : ¬ (2 ∈ P ∧ 3 ∈ P) := fun hh => h.2.2 2 3 hh.1 hh.2 (by decide)
  have h34 : ¬ (3 ∈ P ∧ 4 ∈ P) := fun hh => h.2.2 3 4 hh.1 hh.2 (by decide)
  have h45 : ¬ (4 ∈ P ∧ 5 ∈ P) := fun hh => h.2.2 4 5 hh.1 hh.2 (by decide)
  have hl : l = true → 0 ∉ P := h.1
  have hr : r = true → 5 ∉ P := h.2.1
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, Fin.succ_zero_eq_one, Fin.succ_one_eq_two]
  change (if (0 : Fin 6) ∈ P then 1 else 0) +
    ((if (1 : Fin 6) ∈ P then 1 else 0) +
    ((if (2 : Fin 6) ∈ P then 1 else 0) +
    ((if (3 : Fin 6) ∈ P then 1 else 0) +
    ((if (4 : Fin 6) ∈ P then 1 else 0) +
    ((if (5 : Fin 6) ∈ P then 1 else 0) + 0))))) ≤ pathBound l r
  have hp (i j : Fin 6) (hh : ¬ (i ∈ P ∧ j ∈ P)) :
      (if i ∈ P then 1 else 0) + (if j ∈ P then 1 else 0) ≤ 1 := by
    by_cases hi : i ∈ P <;> by_cases hj : j ∈ P <;> simp_all
  have a01 := hp 0 1 h01
  have a12 := hp 1 2 h12
  have a23 := hp 2 3 h23
  have a34 := hp 3 4 h34
  have a45 := hp 4 5 h45
  cases l <;> cases r <;> simp only [pathBound, Bool.false_and, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
  · omega
  · omega
  · omega
  · rw [if_neg (hl rfl), if_neg (hr rfl)]
    omega
def pathWitness (l r : Bool) : Finset (Fin 6) :=
  if l then (if r then {1,3} else {1,3,5}) else {0,2,4}
theorem path_witness (l r : Bool) :
    localPath l r (pathWitness l r) ∧ (pathWitness l r).card = pathBound l r := by
  revert l r
  unfold localPath pathBound pathWitness
  decide
def bad (a b : E → V) (S : Finset V) : Finset E :=
  Finset.univ.filter (fun e => a e ∈ S ∧ b e ∈ S)
def repaired (a b : E → V) (S : Finset V) : Finset V := S \ (bad a b S).image a
theorem repaired_indep (a b : E → V) (S : Finset V) :
    sourceIndep a b (repaired a b S) := by
  intro e h
  have ha := Finset.mem_sdiff.mp h.1
  have hb := Finset.mem_sdiff.mp h.2
  apply ha.2
  apply Finset.mem_image.mpr
  exact ⟨e, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha.1,hb.1⟩,rfl⟩
theorem repair_card (a b : E → V) (S : Finset V) :
    S.card ≤ (repaired a b S).card + (bad a b S).card := by
  have hle := Finset.card_image_le (s := bad a b S) (f := a)
  have hs : (bad a b S).image a ⊆ S := by
    intro v hv
    rcases Finset.mem_image.mp hv with ⟨e,he,rfl⟩
    exact (Finset.mem_filter.mp he).2.1
  have hcard := Finset.card_sdiff_add_card_eq_card hs
  unfold repaired
  omega
def size (S : Finset V) (P : E → Finset (Fin 6)) : ℕ :=
  S.card + ∑ e, (P e).card
theorem local_bound_sum (a b : E → V) (S : Finset V) :
    (∑ e, pathBound (decide (a e ∈ S)) (decide (b e ∈ S))) +
      (bad a b S).card = 3 * Fintype.card E := by
  unfold bad
  rw [Finset.card_eq_sum_ones, Finset.sum_filter]
  -- combine the endpoint penalty with the path maximum
  rw [← Finset.sum_add_distrib]
  calc
    _ = ∑ _e : E, 3 := by
      apply Finset.sum_congr rfl
      intro e he
      by_cases ha : a e ∈ S <;> by_cases hb : b e ∈ S <;> simp [pathBound,ha,hb]
    _ = _ := by simp [mul_comm]
theorem upper_rounding (a b : E → V) (S : Finset V) (P : E → Finset (Fin 6))
    (h : independent a b S P) :
    sourceIndep a b (repaired a b S) ∧
      size S P ≤ (repaired a b S).card + 3 * Fintype.card E := by
  refine ⟨repaired_indep a b S, ?_⟩
  have hl := (independent_iff a b S P).mp h
  have hp := Finset.sum_le_sum (s := (Finset.univ : Finset E)) (fun e he => path_upper _ _ _ (hl e))
  have hs := repair_card a b S
  have hb := local_bound_sum a b S
  unfold size
  omega
theorem lower_extension (a b : E → V) (S : Finset V) (h : sourceIndep a b S) :
    ∃ P, independent a b S P ∧ size S P = S.card + 3 * Fintype.card E := by
  let P := fun e => pathWitness (decide (a e ∈ S)) (decide (b e ∈ S))
  refine ⟨P, (independent_iff a b S P).mpr (fun e => (path_witness _ _).1), ?_⟩
  unfold size
  congr 1
  calc
    ∑ e, (P e).card = ∑ _e : E, 3 := by
      apply Finset.sum_congr rfl
      intro e he
      unfold P
      rw [(path_witness _ _).2]
      by_cases ha : a e ∈ S <;> by_cases hb : b e ∈ S <;> simp_all [pathBound, sourceIndep]
    _ = _ := by simp [mul_comm]
theorem exact_alpha (a b : E → V) (Sstar : Finset V)
    (hi : sourceIndep a b Sstar)
    (hm : ∀ S, sourceIndep a b S → S.card ≤ Sstar.card) :
    (∃ S P, independent a b S P ∧ size S P = Sstar.card + 3 * Fintype.card E) ∧
    ∀ S P, independent a b S P → size S P ≤ Sstar.card + 3 * Fintype.card E := by
  constructor
  · obtain ⟨P,hp,hs⟩ := lower_extension a b Sstar hi
    exact ⟨Sstar,P,hp,hs⟩
  · intro S P h
    have hr := upper_rounding a b S P h
    exact hr.2.trans (Nat.add_le_add_right (hm _ hr.1) _)

def subdivisionGraph (a b : E → V) : SimpleGraph (V ⊕ (E × Fin 6)) where
  Adj := subAdj a b
  symm := fun _ _ h => (subAdj_symm a b _ _).mp h
  loopless := ⟨fun x => subAdj_irrefl a b x⟩

def sourceGraph (a b : E → V) (h : ∀ e, a e ≠ b e) : SimpleGraph V where
  Adj v w := ∃ e, (v = a e ∧ w = b e) ∨ (w = a e ∧ v = b e)
  symm := by
    intro v w hh
    rcases hh with ⟨e,he⟩
    exact ⟨e,he.symm⟩
  loopless := by
    constructor
    intro v hh
    rcases hh with ⟨e,he | he⟩
    · exact h e (he.1.symm.trans he.2)
    · exact h e (he.1.symm.trans he.2)
def graphIndependent {W : Type*} (G : SimpleGraph W) (T : Finset W) : Prop :=
  ∀ x ∈ T, ∀ y ∈ T, ¬ G.Adj x y
theorem sourceGraph_independent (a b : E → V) (h : ∀ e, a e ≠ b e) (S : Finset V) :
    graphIndependent (sourceGraph a b h) S ↔ sourceIndep a b S := by
  constructor
  · intro hh e hmem
    exact hh (a e) hmem.1 (b e) hmem.2 ⟨e,Or.inl ⟨rfl,rfl⟩⟩
  · intro hh v hv w hw hadj
    rcases hadj with ⟨e,⟨rfl,rfl⟩ | ⟨rfl,rfl⟩⟩
    · exact hh e ⟨hv,hw⟩
    · exact hh e ⟨hw,hv⟩
def setLift (S : Finset V) (P : E → Finset (Fin 6)) : Finset (V ⊕ (E × Fin 6)) :=
  Finset.univ.filter fun x =>
    (match x with
    | .inl v => decide (v ∈ S)
    | .inr (e,i) => decide (i ∈ P e)) = true
theorem mem_setLift (S : Finset V) (P : E → Finset (Fin 6)) (x) :
    x ∈ setLift S P ↔ selection S P x := by
  cases x <;> simp [setLift, selection]
theorem setLift_card (S : Finset V) (P : E → Finset (Fin 6)) :
    (setLift S P).card = size S P := by
  unfold setLift size
  rw [Finset.card_eq_sum_ones, Finset.sum_filter, Fintype.sum_sum_type, Fintype.sum_prod_type]
  simp only [decide_eq_true_eq]
  change (∑ v : V, if v ∈ S then 1 else 0) +
    (∑ e : E, ∑ i : Fin 6, if i ∈ P e then 1 else 0) =
      S.card + ∑ e, (P e).card
  rw [← Finset.sum_filter]
  simp
theorem setLift_independent (a b : E → V) (S : Finset V) (P : E → Finset (Fin 6)) :
    graphIndependent (subdivisionGraph a b) (setLift S P) ↔ independent a b S P := by
  simp only [graphIndependent, independent, mem_setLift, subdivisionGraph]
  tauto
def oldSet (T : Finset (V ⊕ (E × Fin 6))) : Finset V :=
  Finset.univ.filter fun v => Sum.inl v ∈ T
def internalSet (T : Finset (V ⊕ (E × Fin 6))) (e : E) : Finset (Fin 6) :=
  Finset.univ.filter fun i => Sum.inr (e,i) ∈ T
theorem every_setLift (T : Finset (V ⊕ (E × Fin 6))) :
    setLift (oldSet T) (internalSet T) = T := by
  ext x
  rw [mem_setLift]
  cases x <;> simp [selection, oldSet, internalSet]
theorem exact_graph_alpha (a b : E → V) (hne : ∀ e, a e ≠ b e)
    (Sstar : Finset V) (hi : graphIndependent (sourceGraph a b hne) Sstar)
    (hm : ∀ S, graphIndependent (sourceGraph a b hne) S → S.card ≤ Sstar.card) :
    (∃ T, graphIndependent (subdivisionGraph a b) T ∧ T.card = Sstar.card + 3 * Fintype.card E) ∧
    ∀ T, graphIndependent (subdivisionGraph a b) T → T.card ≤ Sstar.card + 3 * Fintype.card E := by
  have h := exact_alpha a b Sstar ((sourceGraph_independent a b hne Sstar).mp hi)
    (fun S hs => hm S ((sourceGraph_independent a b hne S).mpr hs))
  constructor
  · obtain ⟨S,P,hs,hsize⟩ := h.1
    exact ⟨setLift S P, (setLift_independent a b S P).mpr hs, (setLift_card S P).trans hsize⟩
  · intro T ht
    rw [← every_setLift T] at ht ⊢
    rw [setLift_card]
    exact h.2 _ _ ((setLift_independent _ _ _ _).mp ht)
end SixSubdivision

#print axioms SixSubdivision.sourceIndep
#print axioms SixSubdivision.subAdj
#print axioms SixSubdivision.subAdj_symm
#print axioms SixSubdivision.subAdj_irrefl
#print axioms SixSubdivision.selection
#print axioms SixSubdivision.independent
#print axioms SixSubdivision.localPath
#print axioms SixSubdivision.independent_iff
#print axioms SixSubdivision.pathBound
#print axioms SixSubdivision.path_upper
#print axioms SixSubdivision.pathWitness
#print axioms SixSubdivision.path_witness
#print axioms SixSubdivision.bad
#print axioms SixSubdivision.repaired
#print axioms SixSubdivision.repaired_indep
#print axioms SixSubdivision.repair_card
#print axioms SixSubdivision.size
#print axioms SixSubdivision.local_bound_sum
#print axioms SixSubdivision.upper_rounding
#print axioms SixSubdivision.lower_extension
#print axioms SixSubdivision.exact_alpha
#print axioms SixSubdivision.subdivisionGraph
#print axioms SixSubdivision.sourceGraph
#print axioms SixSubdivision.graphIndependent
#print axioms SixSubdivision.sourceGraph_independent
#print axioms SixSubdivision.setLift
#print axioms SixSubdivision.mem_setLift
#print axioms SixSubdivision.setLift_card
#print axioms SixSubdivision.setLift_independent
#print axioms SixSubdivision.oldSet
#print axioms SixSubdivision.internalSet
#print axioms SixSubdivision.every_setLift
#print axioms SixSubdivision.exact_graph_alpha
