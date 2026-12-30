import Exec
namespace PivotSupport
variable {A B : Type*} [LinearOrder A] [LinearOrder B] [Fintype A] [Fintype B]
variable [LinearOrder (Assignment A B)] [LinearOrder (Move A B)]

def LocalCheck (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (y : Assignment A B) : Bool :=
  decide (((Finset.univ : Finset (Move A B)).filter
      (fun m => @decide (ok y m) (decOK y m)=true)).card=0)

omit [LinearOrder A] [LinearOrder B] [LinearOrder (Assignment A B)] [LinearOrder (Move A B)] in
theorem localCheck_iff (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (y : Assignment A B) :
    LocalCheck ok decOK y=true ↔ LocalOptimum ok y := by
  classical
  unfold LocalCheck LocalOptimum
  rw [decide_eq_true_eq,Finset.card_eq_zero]
  constructor
  · intro h m hm
    have hx : m∈(Finset.univ : Finset (Move A B)).filter
        (fun m => @decide (ok y m) (decOK y m)=true) := by simp [hm]
    rw [h] at hx
    simp at hx
  · intro h
    apply Finset.eq_empty_iff_forall_notMem.mpr
    intro a ha
    exact h a (by simpa using ha)

def GoalStates (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) : Finset (Assignment A B) :=
  (ReachExec ok decOK S x d).filter (fun y => LocalCheck ok decOK y=true)

def FinishWithin (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) : Option (List (Move A B)) :=
  (Pick (GoalStates ok decOK S x d)).bind (Recover ok decOK S x d)

theorem finishWithin_sound (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) (l : List (Move A B))
    (h : FinishWithin ok decOK S x d=some l) :
    l.length ≤ d ∧ support l⊆S ∧ LegalPath ok x l ∧ LocalOptimum ok (endState x l) := by
  unfold FinishWithin at h
  cases hp : Pick (GoalStates ok decOK S x d) with
  | none => rw [hp] at h; cases h
  | some y =>
    rw [hp,Option.bind_some] at h
    obtain ⟨hl,hs,hlegal,he⟩ := recover_sound ok decOK S x d y l h
    have hopt := (localCheck_iff ok decOK y).mp (Finset.mem_filter.mp (pick_some_mem hp)).2
    exact ⟨hl,hs,hlegal,by rwa [he]⟩

theorem finishWithin_complete (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (S : Finset A)
    (x : Assignment A B) (d : ℕ) (y : Assignment A B)
    (hy : y∈ReachExec ok decOK S x d) (hopt : LocalOptimum ok y) :
    ∃ l, FinishWithin ok decOK S x d=some l := by
  have hne : (GoalStates ok decOK S x d).Nonempty :=
    ⟨y,Finset.mem_filter.mpr ⟨hy,(localCheck_iff ok decOK y).2 hopt⟩⟩
  unfold FinishWithin
  cases hp : Pick (GoalStates ok decOK S x d) with
  | none =>
    rw [pick_none_empty hp] at hne
    simp at hne
  | some z =>
    exact recover_complete ok decOK S x d z (Finset.mem_filter.mp (pick_some_mem hp)).1

def FinishOver (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (x : Assignment A B) (d : ℕ) :
    List (Finset A) → Option (List (Move A B))
  | [] => none
  | S::Ss => match FinishWithin ok decOK S x d with
    | some l => some l
    | none => FinishOver ok decOK x d Ss

theorem finishOver_sound (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (x : Assignment A B) (d : ℕ)
    (Ss : List (Finset A)) (l : List (Move A B)) (h : FinishOver ok decOK x d Ss=some l) :
    ∃ S∈Ss, l.length ≤ d ∧ support l⊆S ∧ LegalPath ok x l ∧ LocalOptimum ok (endState x l) := by
  induction Ss with
  | nil => cases h
  | cons S Ss ih =>
    rw [FinishOver] at h
    cases hp : FinishWithin ok decOK S x d with
    | none =>
      rw [hp] at h
      obtain ⟨T,hT,hl,hs,hlegal,hopt⟩ := ih h
      exact ⟨T,List.mem_cons_of_mem _ hT,hl,hs,hlegal,hopt⟩
    | some r =>
      rw [hp] at h
      injection h with he
      subst l
      exact ⟨S,List.mem_cons_self,finishWithin_sound ok decOK S x d r hp⟩

theorem finishOver_complete (ok : Assignment A B → Move A B → Prop)
    (decOK : ∀ x m, Decidable (ok x m)) (x : Assignment A B) (d : ℕ)
    (Ss : List (Finset A)) (S : Finset A) (hS : S∈Ss)
    (y : Assignment A B) (hy : y∈ReachExec ok decOK S x d) (hopt : LocalOptimum ok y) :
    ∃ l,FinishOver ok decOK x d Ss=some l := by
  induction Ss with
  | nil => cases hS
  | cons T Ts ih =>
    rw [FinishOver]
    cases hp : FinishWithin ok decOK T x d with
    | some l => exact ⟨l,rfl⟩
    | none =>
      rcases List.mem_cons.mp hS with h|h
      · subst T
        obtain ⟨l,hl⟩ := finishWithin_complete ok decOK S x d y hy hopt
        rw [hp] at hl
        cases hl
      · exact ih h

def PivotTest (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) (d : ℕ) : Option (List (Move A B)) :=
  let R := RootsExec ok decOK x
  if R.card ≤ (D+1)*d then FinishOver ok decOK x d (Supports N R d) else none

theorem pivotTest_sound (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) (d : ℕ) (l : List (Move A B))
    (h : PivotTest N D ok decOK x d=some l) :
    l.length ≤ d ∧ LegalPath ok x l ∧ LocalOptimum ok (endState x l) := by
  unfold PivotTest at h
  dsimp only at h
  split at h
  · obtain ⟨S,hS,hl,hs,hlegal,hopt⟩ := finishOver_sound ok decOK x d _ l h
    exact ⟨hl,hlegal,hopt⟩
  · cases h

theorem pivotTest_layer_complete (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (decOK : ∀ x m, Decidable (ok x m))
    (x : Assignment A B) (d : ℕ) (h : LayerTest N D ok x d) :
    ∃ l, PivotTest N D ok decOK x d=some l := by
  obtain ⟨hr,S,hS,y,hy,hopt⟩ := h
  unfold PivotTest
  dsimp only
  rw [rootsExec_eq,if_pos hr]
  rw [← reachExec_eq ok decOK S x d] at hy
  exact finishOver_complete ok decOK x d _ S hS y hy hopt

theorem pivotTest_exact (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : FeasibleDependency dom N F) (decOK : ∀ x m, Decidable (Improving dom F x m))
    (x : Assignment A B) (hx : Feasible dom x) (d : ℕ) :
    (∃ l, PivotTest N D (Improving dom F) decOK x d=some l) ↔ DepthFeasible (Improving dom F) x d := by
  constructor
  · rintro ⟨l,hl⟩
    exact ⟨l,pivotTest_sound N D _ decOK x d l hl⟩
  · intro h
    exact pivotTest_layer_complete N D _ decOK x d ((feasible_layer_test_exact N hN D hD dom F hlocal x hx d).mpr h)

#print axioms localCheck_iff
#print axioms finishWithin_sound
#print axioms finishWithin_complete
#print axioms finishOver_sound
#print axioms finishOver_complete
#print axioms pivotTest_sound
#print axioms pivotTest_layer_complete
#print axioms pivotTest_exact

end PivotSupport
