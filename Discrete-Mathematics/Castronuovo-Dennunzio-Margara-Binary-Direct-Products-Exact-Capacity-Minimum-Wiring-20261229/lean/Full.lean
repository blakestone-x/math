import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic

namespace BinaryChartFormal

variable {I : Type*}
abbrev Cube (I : Type*) := I → ZMod 2
noncomputable local instance : DecidableEq (Cube I) := Classical.decEq _

def allOne : Cube I := fun _ => 1

def flip (x : Cube I) : Cube I := x + allOne

theorem scalar_cases (x : ZMod 2) : x=0 ∨ x=1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem scalar_self_add (x : ZMod 2) : x+x=0 := by fin_cases x <;> decide

theorem cube_self_add (x : Cube I) : x+x=0 := by
  funext i
  exact scalar_self_add (x i)

theorem flip_involutive (x : Cube I) : flip (flip x) = x := by
  unfold flip
  rw [add_assoc,cube_self_add,add_zero]

theorem flip_ne (i : I) (x : Cube I) : flip x ≠ x := by
  intro h
  have hh := congrFun h i
  change x i+1=x i at hh
  have he : (1:ZMod 2)=0 := add_left_cancel (by simpa only [add_zero] using hh)
  exact one_ne_zero he

def repr (i : I) (x : Cube I) : Cube I := if x i=0 then x else flip x

theorem repr_chart (i : I) (x : Cube I) : repr i x i=0 := by
  unfold repr
  rcases scalar_cases (x i) with h|h
  · simp [h]
  · simp [h,flip,allOne]
    decide

theorem repr_of_chart (i : I) (x : Cube I) (h : x i=0) : repr i x=x := by simp [repr,h]

theorem repr_flip (i : I) (x : Cube I) : repr i (flip x)=repr i x := by
  rcases scalar_cases (x i) with h|h
  · have hf : flip x i=1 := by simp [flip,allOne,h]
    simp [repr,h,hf,flip_involutive]
  · have hf : flip x i=0 := by change x i+1=0; rw [h]; decide
    simp [repr,h,hf]

theorem repr_eq_iff (i : I) (x y : Cube I) :
    repr i x=repr i y ↔ x=y ∨ x=flip y := by
  constructor
  · unfold repr
    split <;> split <;> intro h
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inr (by rw [←h,flip_involutive])
    · exact Or.inl (by rw [←flip_involutive x,h,flip_involutive])
  · rintro (rfl|rfl)
    · rfl
    · exact repr_flip i y

noncomputable def swapFiber (x : Cube I) : Equiv.Perm (Cube I) := by
  classical
  exact Equiv.swap x (flip x)

noncomputable def wiring : Equiv.Perm (Cube I) := by
  classical
  exact Equiv.swap 0 (allOne : Cube I)

theorem swapFiber_apply (x y : Cube I) :
    swapFiber x y = if y=x then flip x else if y=flip x then x else y := by
  classical
  simp [swapFiber,Equiv.swap_apply_def,eq_comm]

theorem translation_conjugation (x y : Cube I) :
    x + wiring (x+y) = swapFiber x y := by
  classical
  have hzero : x+y=0 ↔ y=x := by
    constructor
    · intro h
      calc y = x+(x+y) := by rw [←add_assoc,cube_self_add,zero_add]
           _ = x := by rw [h,add_zero]
    · intro he
      rw [he]
      exact cube_self_add x
  have ht : x+y=allOne ↔ y=flip x := by
    constructor
    · intro h
      calc y = x+(x+y) := by rw [←add_assoc,cube_self_add,zero_add]
           _ = flip x := by rw [h,flip]
    · intro he
      rw [he,flip,←add_assoc,cube_self_add,zero_add]
  rw [swapFiber_apply]
  simp only [wiring,Equiv.swap_apply_def,hzero,ht]
  split
  · rfl
  · split
    · simp
    · rw [←add_assoc,cube_self_add,zero_add]

theorem swap_on_chart (i : I) (x y : Cube I) (hx : x i=0) :
    swapFiber x y = if repr i y=x then flip y else y := by
  classical
  rw [swapFiber_apply]
  have hrep : repr i y=x ↔ y=x ∨ y=flip x := by
    calc
      repr i y=x ↔ repr i y=repr i x := by rw [repr_of_chart i x hx]
      _ ↔ y=x ∨ y=flip x := repr_eq_iff i y x
  simp only [hrep]
  by_cases hy : y=x
  · subst y
    simp
  · by_cases hy' : y=flip x
    · simp [hy',flip_involutive]
    · simp [hy,hy']

noncomputable def applySwaps : List (Cube I) → Cube I → Cube I
  | [], y => y
  | x::xs, y => applySwaps xs (swapFiber x y)

theorem applySwaps_exact (i : I) (xs : List (Cube I)) (y : Cube I)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, x i=0) :
    applySwaps xs y = if repr i y ∈ xs then flip y else y := by
  classical
  induction xs generalizing y with
  | nil => simp [applySwaps]
  | cons x xs ih =>
    have hxi : x i=0 := hc x (by simp)
    have htail : ∀ z ∈ xs, z i=0 := fun z hz => hc z (List.mem_cons_of_mem _ hz)
    have hnodup := List.nodup_cons.mp hn
    rw [applySwaps, ih _ hnodup.2 htail,swap_on_chart i x y hxi]
    by_cases he : repr i y=x
    · have hm : repr i (flip y) ∉ xs := by rw [repr_flip,he]; exact hnodup.1
      simp [he,hm]
    · simp [he]

variable [DecidableEq I]

def reset (i : I) (x : Cube I) : Cube I := Function.update x i 0

def neighbor (i : I) (x : Cube I) : Cube I := reset i (flip x)

theorem reset_chart (i : I) (x : Cube I) : reset i x i=0 := by simp [reset]

theorem reset_of_chart (i : I) (x : Cube I) (hx : x i=0) : reset i x=x := by
  funext j
  by_cases h : j=i
  · subst j
    simp [reset,hx]
  · simp [reset,h]

theorem neighbor_other (i j : I) (x : Cube I) (h : j≠i) :
    neighbor i x j = x j+1 := by simp [neighbor,reset,h,flip,allOne]

theorem instruction_simulation (i : I) (xs : List (Cube I)) (y : Cube I)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, x i=0) (hy : y i=0) :
    reset i (applySwaps xs y) = if y ∈ xs then neighbor i y else y := by
  classical
  rw [applySwaps_exact i xs y hn hc,repr_of_chart i y hy]
  split <;> simp [neighbor,reset_of_chart i y hy]

omit [DecidableEq I] in
theorem normalize_chart (i j : I) (xs : List (Cube I)) (y : Cube I)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, x i=0) (hy : y i=0)
    (hsel : y ∈ xs ↔ y j ≠ 0) :
    applySwaps xs y = repr j y := by
  classical
  rw [applySwaps_exact i xs y hn hc,repr_of_chart i y hy,repr]
  by_cases h : y j=0 <;> simp_all

theorem normalized_instruction (i : I) (xs : List (Cube I)) (y : Cube I) :
    reset i (applySwaps xs y) i=0 := reset_chart i _


def basisBit (i : I) : Cube I := Function.update 0 i 1

theorem neighbor_shift (i : I) (x : Cube I) (hx : x i=0) :
    neighbor i x = flip (x+basisBit i) := by
  funext j
  by_cases h : j=i
  · subst j
    change (reset i (flip x)) i=(x+basisBit i) i+1
    simp [reset,basisBit,hx]
    decide
  · simp [neighbor,reset,basisBit,h,flip,allOne]

theorem repr_basis (j i : I) (hij : i≠j) (x : Cube I) :
    repr j (x+basisBit i) = repr j x+basisBit i := by
  have hj : (x+basisBit i) j=x j := by simp [basisBit,Ne.symm hij]
  unfold repr
  rw [hj]
  by_cases h : x j=0
  · simp [h]
  · simp [h,flip]
    abel

theorem actual_quotient_instruction (j i : I) (hij : i≠j)
    (xs : List (Cube I)) (y : Cube I)
    (hn : xs.Nodup) (hc : ∀ x ∈ xs, x i=0) (hy : y i=0) :
    repr j (reset i (applySwaps xs y)) =
      if y ∈ xs then repr j y+basisBit i else repr j y := by
  classical
  rw [instruction_simulation i xs y hn hc hy]
  by_cases h : y ∈ xs
  · simp [h,neighbor_shift i y hy,repr_flip,repr_basis j i hij y]
  · simp [h]

#print axioms neighbor_shift
#print axioms repr_basis
#print axioms actual_quotient_instruction
#print axioms scalar_cases
#print axioms scalar_self_add
#print axioms cube_self_add
#print axioms flip_involutive
#print axioms flip_ne
#print axioms repr_chart
#print axioms repr_of_chart
#print axioms repr_flip
#print axioms repr_eq_iff
#print axioms swapFiber_apply
#print axioms translation_conjugation
#print axioms swap_on_chart
#print axioms applySwaps_exact
#print axioms reset_chart
#print axioms reset_of_chart
#print axioms neighbor_other
#print axioms instruction_simulation
#print axioms normalize_chart
#print axioms normalized_instruction
end BinaryChartFormal
