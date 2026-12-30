import Bound
namespace PivotSupport

variable {A B : Type*} [LinearOrder A] [DecidableEq B]

def DepthFeasible (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) (d : ℕ) : Prop :=
  ∃ l : List (Move A B), l.length ≤ d ∧ LegalPath ok x l ∧ LocalOptimum ok (endState x l)

def DepthTest [Fintype A] (N : A → Finset A) (D : ℕ)
    (ok : Assignment A B → Move A B → Prop) (x : Assignment A B) (d : ℕ) : Prop :=
  (InitialRoots ok x).card ≤ (D+1)*d ∧
    ∃ S∈Supports N (InitialRoots ok x) d,
      ∃ l : List (Move A B), l.length ≤ d ∧ support l⊆S ∧
        LegalPath ok x l ∧ LocalOptimum ok (endState x l)

omit [DecidableEq B] in
theorem depth_test_exact [Fintype A] (N : A → Finset A) (hN : SymmetricN N) (D : ℕ)
    (hD : ∀ a,(N a).card ≤ D) (ok : Assignment A B → Move A B → Prop)
    (hlocal : LocalDependency N ok) (x : Assignment A B) (d : ℕ) :
    DepthTest N D ok x d ↔ DepthFeasible ok x d := by
  constructor
  · rintro ⟨_,S,_,l,hl,_,hlegal,hopt⟩
    exact ⟨l,hl,hlegal,hopt⟩
  · rintro ⟨l,hl,hlegal,hopt⟩
    have hr := roots_card_bound hN D hD hlocal x l hopt
    refine ⟨hr.trans (Nat.mul_le_mul_left _ hl),support l,?_,l,hl,Finset.Subset.refl _,hlegal,hopt⟩
    apply (supports_exact N (InitialRoots ok x) d (support l)).2
    exact ⟨legal_support_rooted hN hlocal x l hlegal,(support_card l).trans hl⟩

omit [DecidableEq B] in
theorem restricted_path_preserved
    (x : Assignment A B) (l r : List (Move A B)) (S : Finset A)
    (hs : support (l++r)⊆S) (a : A) (ha : a∉S) : endState x l a=x a := by
  apply endState_unchanged
  intro hm
  exact ha (hs (by rw [support_append]; exact Finset.mem_union_left _ hm))

def Feasible (dom : A → Finset B) (x : Assignment A B) : Prop :=
  ∀ a, x a∈dom a

def Improving (dom : A → Finset B) (F : Assignment A B → ℚ)
    (x : Assignment A B) (m : Move A B) : Prop :=
  m.2∈dom m.1 ∧ m.2≠x m.1 ∧ F x < F (applyMove x m)

omit [DecidableEq B] in
theorem improving_preserves_feasible (dom : A → Finset B) (F : Assignment A B → ℚ)
    {x : Assignment A B} (hx : Feasible dom x) (m : Move A B) (hm : Improving dom F x m) :
    Feasible dom (applyMove x m) := by
  intro a
  by_cases h : a=m.1
  · rw [h]
    simpa [applyMove] using hm.1
  · rw [applyMove,Function.update_of_ne h]
    exact hx a

omit [DecidableEq B] in
theorem improving_path_feasible (dom : A → Finset B) (F : Assignment A B → ℚ)
    (x : Assignment A B) (l : List (Move A B)) (hx : Feasible dom x)
    (hl : LegalPath (Improving dom F) x l) :
    Feasible dom (endState x l) := by
  induction l generalizing x with
  | nil => exact hx
  | cons m l ih =>
    exact ih _ (improving_preserves_feasible dom F hx m hl.1) hl.2

def Restricted (dom : A → Finset B) (x : Assignment A B) (S : Finset A) :=
  { y : Assignment A B // Feasible dom y ∧ ∀ a∉S,y a=x a }

noncomputable instance [Fintype A] [Fintype B] (dom : A → Finset B) (x : Assignment A B) (S : Finset A) :
    Fintype (Restricted dom x S) := by
  unfold Restricted Assignment
  exact Fintype.ofFinite _

def restrictedEquiv (dom : A → Finset B) (x : Assignment A B) (hx : Feasible dom x) (S : Finset A) :
    Restricted dom x S ≃ ((a : S) → {b : B // b∈dom a.val}) where
  toFun := fun y a => ⟨y.val a.val,y.property.1 a.val⟩
  invFun := fun f =>
    ⟨fun a => if h : a∈S then (f ⟨a,h⟩).val else x a,by
      constructor
      · intro a
        dsimp only
        by_cases ha : a∈S
        · rw [dif_pos ha]
          exact (f ⟨a,ha⟩).property
        · rw [dif_neg ha]
          exact hx a
      · intro a ha
        simp [ha]⟩
  left_inv := by
    intro y
    apply Subtype.ext
    funext a
    dsimp
    by_cases ha : a∈S
    · rw [if_pos ha]
    · rw [if_neg ha]
      exact (y.property.2 a ha).symm
  right_inv := by
    intro f
    funext a
    apply Subtype.ext
    dsimp
    rw [if_pos a.property]

omit [DecidableEq B] in
theorem restricted_state_bound [Fintype A] [Fintype B] (dom : A → Finset B)
    (x : Assignment A B) (hx : Feasible dom x) (S : Finset A) (q : ℕ)
    (hq : ∀ a,(dom a).card ≤ q) :
    Fintype.card (Restricted dom x S) ≤ q^S.card := by
  rw [Fintype.card_congr (restrictedEquiv dom x hx S),Fintype.card_pi]
  calc
    _ ≤ ∏ a : S, q := by
      apply Finset.prod_le_prod'
      intro a _
      simpa using hq a.val
    _ = _ := by simp

omit [DecidableEq B] in
theorem finite_reachable_optimum [Fintype A] [Fintype B]
    (ok : Assignment A B → Move A B → Prop) (F : Assignment A B → ℚ)
    (hstrict : ∀ x m, ok x m → F x < F (applyMove x m)) (x : Assignment A B) :
    ∃ l : List (Move A B), LegalPath ok x l ∧ LocalOptimum ok (endState x l) := by
  classical
  let R := (Finset.univ : Finset (Assignment A B)).filter
    (fun y => ∃ l : List (Move A B),LegalPath ok x l ∧ endState x l=y)
  have hx : x∈R := by
    apply Finset.mem_filter.mpr
    exact ⟨Finset.mem_univ _,[],trivial,rfl⟩
  obtain ⟨y,hy,hmax⟩ := Finset.exists_max_image R F ⟨x,hx⟩
  obtain ⟨l,hl,he⟩ := (Finset.mem_filter.mp hy).2
  refine ⟨l,hl,?_⟩
  intro m hm
  have hy' : applyMove y m∈R := by
    apply Finset.mem_filter.mpr
    refine ⟨Finset.mem_univ _,l++[m],?_,?_⟩
    · exact (legalPath_append x l [m]).2 ⟨hl,hm,trivial⟩
    · rw [endState_append,he]
      rfl
  have hle := hmax _ hy'
  rw [← he] at hle
  exact (not_lt_of_ge hle) (hstrict _ _ hm)

omit [DecidableEq B] in
theorem nearest_depth_complete [Fintype A] [Fintype B] (N : A → Finset A)
    (hN : SymmetricN N) (D : ℕ) (hD : ∀ a,(N a).card ≤ D)
    (dom : A → Finset B) (F : Assignment A B → ℚ)
    (hlocal : LocalDependency N (Improving dom F)) (x : Assignment A B) :
    ∃ ell : ℕ, DepthTest N D (Improving dom F) x ell ∧
      (∀ d < ell,¬DepthTest N D (Improving dom F) x d) ∧
      (Supports N (InitialRoots (Improving dom F) x) ell).length ≤ Nat.choose ((2*D+2)*ell) ell := by
  classical
  obtain ⟨l,hl,hopt⟩ := finite_reachable_optimum (Improving dom F) F (fun x m h => h.2.2) x
  have he : ∃ d, DepthFeasible (Improving dom F) x d := ⟨l.length,l,le_rfl,hl,hopt⟩
  let ell := Nat.find he
  have htest := (depth_test_exact N hN D hD _ hlocal x ell).2 (Nat.find_spec he)
  refine ⟨ell,htest,?_ ,supports_binomial N _ D ell hD htest.1⟩
  intro d hd ht
  exact Nat.find_min' he ((depth_test_exact N hN D hD _ hlocal x d).1 ht) |> fun h => (not_le_of_gt hd) h

#print axioms depth_test_exact
#print axioms restricted_path_preserved
#print axioms improving_preserves_feasible
#print axioms improving_path_feasible
#print axioms restricted_state_bound
#print axioms finite_reachable_optimum
#print axioms nearest_depth_complete

end PivotSupport
