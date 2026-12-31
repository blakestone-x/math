import Tensor.Order
namespace Sharp
namespace Tensor
def directionEquiv : Direction ≃ Fin 4 where
  toFun | .V=>0 | .H=>1 | .R=>2 | .L=>3
  invFun i := if i.val=0 then .V else if i.val=1 then .H else if i.val=2 then .R else .L
  left_inv := by intro x; cases x <;> rfl
  right_inv := by intro x; fin_cases x <;> rfl
def stateEquiv : State ≃ Fin 3 where
  toFun | .prefix=>0 | .suffix=>1 | .failure=>2
  invFun i := if i.val=0 then .prefix else if i.val=1 then .suffix else .failure
  left_inv := by intro x; cases x <;> rfl
  right_inv := by intro x; fin_cases x <;> rfl
instance : Fintype Direction := Fintype.ofEquiv (Fin 4) directionEquiv.symm
instance : Fintype State := Fintype.ofEquiv (Fin 3) stateEquiv.symm
theorem direction_card : Fintype.card Direction=4 := by simpa using Fintype.card_congr directionEquiv
theorem state_card : Fintype.card State=3 := by simpa using Fintype.card_congr stateEquiv
def termEquiv : Term ≃ TermAlphabet where
  toFun
    | .scan dir β => .inl (directionEquiv dir,β)
    | .terminal dir => .inr (.inl (directionEquiv dir))
    | .block dir => .inr (.inr (.inl (directionEquiv dir)))
    | .clique => .inr (.inr (.inr 0))
    | .input => .inr (.inr (.inr 1))
    | .invert => .inr (.inr (.inr 2))
    | .output => .inr (.inr (.inr 3))
  invFun
    | .inl (dir,β) => .scan (directionEquiv.symm dir) β
    | .inr (.inl dir) => .terminal (directionEquiv.symm dir)
    | .inr (.inr (.inl dir)) => .block (directionEquiv.symm dir)
    | .inr (.inr (.inr i)) => if i.val=0 then .clique else if i.val=1 then .input else if i.val=2 then .invert else .output
  left_inv := by intro t; cases t <;> simp
  right_inv := by
    intro t
    rcases t with ⟨dir,β⟩ | (dir | dir | i)
    · simp
    · simp
    · simp
    · fin_cases i <;> rfl
instance : Fintype Term := Fintype.ofEquiv TermAlphabet termEquiv.symm
theorem literal_term_card : Fintype.card Term=140 := (Fintype.card_congr termEquiv).trans term_alphabet_card
def roleEquiv (k : ℕ) : Role k ≃ RoleAlphabet k where
  toFun
    | .cand z => .inl z
    | .first d z => .inr (.inl (directionEquiv d,z,false))
    | .second d z => .inr (.inl (directionEquiv d,z,true))
    | .validator d => .inr (.inr (directionEquiv d))
  invFun
    | .inl z => .cand z
    | .inr (.inl (d,z,s)) => if s then .second (directionEquiv.symm d) z else .first (directionEquiv.symm d) z
    | .inr (.inr d) => .validator (directionEquiv.symm d)
  left_inv := by intro r; cases r <;> simp
  right_inv := by
    intro r
    rcases r with z | ⟨d,z,s⟩ | d
    · rfl
    · cases s <;> simp
    · simp
instance (k : ℕ) : Fintype (Role k) := Fintype.ofEquiv (RoleAlphabet k) (roleEquiv k).symm
theorem literal_role_card (k : ℕ) : Fintype.card (Role k)=9*k+4 :=
  (Fintype.card_congr (roleEquiv k)).trans (role_alphabet_card k)
def localEquiv (b m : ℕ) : Local b m ≃ Fin b × Fin b × LocalPhase m where
  toFun x := (x.actual,x.proposed,x.phase)
  invFun x := ⟨x.1,x.2.1,x.2.2⟩
  left_inv := by intro x; cases x; rfl
  right_inv := by intro x; cases x; rfl
instance (b m : ℕ) : Fintype (Local b m) :=
  Fintype.ofEquiv (Fin b × Fin b × LocalPhase m) (localEquiv b m).symm
theorem literal_digit_card (b m : ℕ) : Fintype.card (Local b m)=b^2*(1+(m+2)*6) := by
  rw [Fintype.card_congr (localEquiv b m)]
  simp [LocalPhase,Stage,state_card]
  ring
def ambientEquiv (b d k : ℕ) : Ambient b d k ≃ (Fin (2*d)→Local b (2*d)) × Role k where
  toFun x := (x.digits,x.role)
  invFun x := ⟨x.1,x.2⟩
  left_inv := by intro x; cases x; rfl
  right_inv := by intro x; cases x; rfl
instance (b d k : ℕ) : Fintype (Ambient b d k) :=
  Fintype.ofEquiv ((Fin (2*d)→Local b (2*d)) × Role k) (ambientEquiv b d k).symm
theorem ambient_card (b d k : ℕ) : Fintype.card (Ambient b d k) =
    (b^2*(1+(2*d+2)*6))^(2*d)*(9*k+4) := by
  rw [Fintype.card_congr (ambientEquiv b d k)]
  simp [literal_digit_card,literal_role_card]
end Tensor
end Sharp

#print axioms Sharp.Tensor.directionEquiv
#print axioms Sharp.Tensor.stateEquiv
#print axioms Sharp.Tensor.direction_card
#print axioms Sharp.Tensor.state_card
#print axioms Sharp.Tensor.termEquiv
#print axioms Sharp.Tensor.literal_term_card
#print axioms Sharp.Tensor.roleEquiv
#print axioms Sharp.Tensor.literal_role_card
#print axioms Sharp.Tensor.localEquiv
#print axioms Sharp.Tensor.literal_digit_card
#print axioms Sharp.Tensor.ambientEquiv
#print axioms Sharp.Tensor.ambient_card
