import Weighted
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Card

open scoped BigOperators
namespace CloneChain
variable {I : Type*} [Fintype I] [DecidableEq I] (len : I → ℕ)

abbrev CloneOwner := Σ i, Fin (len i+1)

def completeOwners (T : Finset (CloneOwner len)) : Finset I :=
  Finset.univ.filter (fun i => ∀ j : Fin (len i+1), Sigma.mk i j ∈ T)

theorem mem_complete (T : Finset (CloneOwner len)) (i : I) :
    i ∈ completeOwners len T ↔ ∀ j : Fin (len i+1), Sigma.mk i j ∈ T := by
  simp [completeOwners]

def partialCount (T : Finset (CloneOwner len)) : ℕ :=
  (T.filter (fun c => c.1 ∉ completeOwners len T)).card

theorem complete_filter (T : Finset (CloneOwner len)) :
    T.filter (fun c => c.1 ∈ completeOwners len T) =
    (completeOwners len T).sigma (fun i => (Finset.univ : Finset (Fin (len i+1)))) := by
  ext c
  rcases c with ⟨i,j⟩
  simp only [Finset.mem_filter,Finset.mem_sigma,Finset.mem_univ,and_true]
  constructor
  · exact And.right
  · intro hc
    exact ⟨(mem_complete len T i).mp hc j,hc⟩

theorem clone_cardinality (T : Finset (CloneOwner len)) :
    T.card = (∑ i ∈ completeOwners len T, (len i+1)) + partialCount len T := by
  rw [← Finset.card_filter_add_card_filter_not (s := T) (p := fun c => c.1 ∈ completeOwners len T)]
  rw [complete_filter len T,Finset.card_sigma]
  simp [partialCount]

variable {A : Type*} [Fintype A] [DecidableEq A] (owner : A → I)

def ownerNode (x : Node (fun a => len (owner a))) : CloneOwner len :=
  ⟨owner x.val.1,⟨x.val.2, by have h := x.property; change x.val.2 ≤ len (owner x.val.1) at h; omega⟩⟩

def coalitionPresent (T : Finset (CloneOwner len)) (x : Node (fun a => len (owner a))) : Prop :=
  ownerNode len owner x ∈ T

omit [Fintype A] [DecidableEq A] in
theorem exact_owner_gate (T : Finset (CloneOwner len)) (a : A) :
    (∀ i (hi : i ≤ len (owner a)), coalitionPresent len owner T (nodeAt _ a i hi)) ↔
    owner a ∈ completeOwners len T := by
  rw [mem_complete]
  constructor
  · intro h j
    exact h j.val (by omega)
  · intro h i hi
    exact h ⟨i,by omega⟩

def OwnerFeasible (E : A → A → Prop) (S : Finset I) (π : Equiv.Perm A) : Prop :=
  (∀ a, π a = a ∨ E a (π a)) ∧ ∀ a, π a ≠ a → owner a ∈ S

omit [Fintype A] [DecidableEq A] in
theorem coalition_feasible_iff (E : A → A → Prop) (T : Finset (CloneOwner len))
    (π : Equiv.Perm A) :
    BaseFeasible E (coalitionPresent len owner T) π ↔
    OwnerFeasible owner E (completeOwners len T) π := by
  constructor
  · rintro ⟨hE,hp⟩
    exact ⟨hE,fun a ha => (exact_owner_gate len owner T a).mp (hp a ha)⟩
  · rintro ⟨hE,hp⟩
    exact ⟨hE,fun a ha => (exact_owner_gate len owner T a).mpr (hp a ha)⟩

def ownerValues (W : A → A → ℚ) (E : A → A → Prop) (S : Finset I) : Set ℚ :=
  {v | ∃ π, OwnerFeasible owner E S π ∧ baseUtility W π = v}

theorem complete_owner_values (W : A → A → ℚ) (E : A → A → Prop)
    (hE : ∀ a, ¬ E a a) (T : Finset (CloneOwner len)) :
    expandedValues W E (coalitionPresent len owner T) =
    ownerValues owner W E (completeOwners len T) := by
  rw [exact_attainable_values W E hE]
  ext v
  constructor
  · rintro ⟨π,hp,hv⟩
    exact ⟨π,(coalition_feasible_iff len owner E T π).mp hp,hv⟩
  · rintro ⟨π,hp,hv⟩
    exact ⟨π,(coalition_feasible_iff len owner E T π).mpr hp,hv⟩

-- In the weighted construction the original vertices are literally I × Fin 2.
-- Every expanded clone owns exactly one node in each of the two chains.
def widthTwoFiber (c : CloneOwner len) :=
  {x : Node (fun a : I × Fin 2 => len a.1) // ownerNode len Prod.fst x = c}

def widthTwoFiberEquiv (c : CloneOwner len) : widthTwoFiber len c ≃ Fin 2 where
  toFun x := x.val.val.1.2
  invFun j := ⟨nodeAt _ (c.1,j) c.2.val (by change c.2.val ≤ len c.1; have := c.2.isLt; omega), by
    rcases c with ⟨i,k⟩
    rfl⟩
  left_inv x := by
    apply Subtype.ext
    apply Subtype.ext
    have h1 := congrArg (fun c : CloneOwner len => c.1) x.property
    have h2 := congrArg (fun c : CloneOwner len => c.2.val) x.property
    change x.val.val.1.1 = c.1 at h1
    change x.val.val.2 = c.2.val at h2
    exact Prod.ext (Prod.ext h1.symm rfl) h2.symm
  right_inv j := rfl


end CloneChain

#print axioms CloneChain.CloneOwner
#print axioms CloneChain.completeOwners
#print axioms CloneChain.mem_complete
#print axioms CloneChain.partialCount
#print axioms CloneChain.complete_filter
#print axioms CloneChain.clone_cardinality
#print axioms CloneChain.ownerNode
#print axioms CloneChain.coalitionPresent
#print axioms CloneChain.exact_owner_gate
#print axioms CloneChain.OwnerFeasible
#print axioms CloneChain.coalition_feasible_iff
#print axioms CloneChain.ownerValues
#print axioms CloneChain.complete_owner_values
#print axioms CloneChain.widthTwoFiber
#print axioms CloneChain.widthTwoFiberEquiv
