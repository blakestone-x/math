
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Card
import Mathlib.Data.List.Count
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

noncomputable section
namespace PositiveEuler

def bits (b : Bool) : ℕ := if b then 1 else 0

def crossing {V : Type*} (z : V → Bool) (v : V) (l : List V) : ℕ :=
  (l.filter fun u => z u != z v).length

def localOK {V : Type*} (out inn : V → List V) (z : V → Bool) (v : V) : Prop :=
  crossing z v (out v) = crossing z v (inn v) ∧ 0 < crossing z v (out v)

structure Digraph (V : Type*) where
  out : V → List V
  inn : V → List V
  agree : ∀ u v, v ∈ out u ↔ u ∈ inn v
  outNodup : ∀ v, (out v).Nodup
  inNodup : ∀ v, (inn v).Nodup
  noLoop : ∀ v, v ∉ out v
  noOpposite : ∀ u v, v ∈ out u → u ∉ out v

def feasible {V : Type*} (D : Digraph V) (z : V → Bool) : Prop :=
  ∀ v, localOK D.out D.inn z v

theorem crossing_one {V : Type*} (z : V → Bool) (v u : V) :
    crossing z v [u] = if z u = z v then 0 else 1 := by
  cases h : z u <;> cases h' : z v <;> simp [crossing,h,h']

theorem crossing_append {V : Type*} (z : V → Bool) (v : V) (l m : List V) :
    crossing z v (l ++ m) = crossing z v l + crossing z v m := by
  simp [crossing]

theorem crossing_cons {V : Type*} (z : V → Bool) (v u : V) (l : List V) :
    crossing z v (u::l) = (if z u = z v then 0 else 1) + crossing z v l := by
  rw [← List.singleton_append, crossing_append, crossing_one]

theorem bit_from_crossing {a b : Bool} (h : (if a = b then 0 else 1 : ℕ) > 0) :
    a = !b := by
  cases a <;> cases b <;> simp_all

theorem bit_equal_from_crossing {a b c : Bool}
    (h : (if a = c then 0 else 1 : ℕ) = (if b = c then 0 else 1)) : a = b := by
  cases a <;> cases b <;> cases c <;> simp_all

theorem local_one_iff {V : Type*} (z : V → Bool) (v a b : V) :
    (crossing z v [a] = crossing z v [b] ∧ 0 < crossing z v [a]) ↔
      z a = !z v ∧ z b = !z v := by
  rw [crossing_one,crossing_one]
  cases z a <;> cases z b <;> cases z v <;> decide

-- At balanced semi-degree 2, equality of crossing counts is the integer row equation.
theorem crossing_nil {V : Type*} (z : V → Bool) (v : V) : crossing z v [] = 0 := rfl

theorem local_two_iff {V : Type*} (z : V → Bool) (v a b c d : V) :
    (crossing z v [a,b] = crossing z v [c,d] ∧ 0 < crossing z v [a,b]) ↔
      bits (z a) + bits (z b) = bits (z c) + bits (z d) ∧
      (z a ≠ z v ∨ z b ≠ z v) := by
  simp only [crossing_cons,crossing_nil]
  cases z a <;> cases z b <;> cases z c <;> cases z d <;> cases z v <;> decide

theorem local_row_two {V : Type*} (z : V → Bool) (v a b c d : V) :
    localOK (fun _ => [a,b]) (fun _ => [c,d]) z v ↔
      bits (z a) + bits (z b) = bits (z c) + bits (z d) ∧
      (z a ≠ z v ∨ z b ≠ z v) := local_two_iff z v a b c d

end PositiveEuler
#print axioms PositiveEuler.crossing_one
#print axioms PositiveEuler.crossing_append
#print axioms PositiveEuler.crossing_cons
#print axioms PositiveEuler.bit_from_crossing
#print axioms PositiveEuler.bit_equal_from_crossing
#print axioms PositiveEuler.local_one_iff
#print axioms PositiveEuler.local_two_iff
#print axioms PositiveEuler.local_row_two

#print axioms PositiveEuler.crossing_nil

namespace PositiveEuler

def gadgetOut : Fin 12 → List (Fin 12) :=
  fun v => #v[[1,10],[2,3],[3,4],[11,0],[0,1],[6,10],[7,8],[8,9],[9,5],[5,6],[2,7],[4]][v.val]

def gadgetIn : Fin 12 → List (Fin 12) :=
  fun v => #v[[3,4],[0,4],[10,1],[1,2],[2,11],[8,9],[5,9],[10,6],[6,7],[7,8],[0,5],[3]][v.val]

def gadget : Digraph (Fin 12) where
  out := gadgetOut
  inn := gadgetIn
  agree := by intro u v; fin_cases u <;> fin_cases v <;> decide
  outNodup := by intro u; fin_cases u <;> decide
  inNodup := by intro u; fin_cases u <;> decide
  noLoop := by intro u; fin_cases u <;> decide
  noOpposite := by intro u v; fin_cases u <;> fin_cases v <;> decide

theorem gadget_degrees (v : Fin 12) : (gadget.out v).length = (if v=11 then 1 else 2) ∧
    (gadget.inn v).length = (if v=11 then 1 else 2) := by
  fin_cases v <;> decide

theorem bits_injective : Function.Injective bits := by
  intro a b h
  cases a <;> cases b <;> simp_all [bits]

theorem bits_double (a b c : Bool) (h : bits a + bits b = 2 * bits c) : a=c ∧ b=c := by
  cases a <;> cases b <;> cases c <;> simp_all [bits]

theorem bits_le_one (b : Bool) : bits b ≤ 1 := by
  cases b <;> decide

def gadgetColor (b : Bool) (v : Fin 12) : Bool :=
  if v = 0 ∨ v = 2 ∨ v = 5 ∨ v = 7 then !b else b

theorem gadget_nonroot_unique (z : Fin 12 → Bool) (h : ∀ v ≠ 11, localOK gadget.out gadget.inn z v) :
    z = gadgetColor (z 11) := by
  have h0 := (local_two_iff z 0 1 10 3 4).mp (h 0 (by decide))
  have e0 := h0.1
  have h1 := (local_two_iff z 1 2 3 0 4).mp (h 1 (by decide))
  have e1 := h1.1
  have h2 := (local_two_iff z 2 3 4 10 1).mp (h 2 (by decide))
  have e2 := h2.1
  have h3 := (local_two_iff z 3 11 0 1 2).mp (h 3 (by decide))
  have e3 := h3.1
  have h4 := (local_two_iff z 4 0 1 2 11).mp (h 4 (by decide))
  have e4 := h4.1
  have h5 := (local_two_iff z 5 6 10 8 9).mp (h 5 (by decide))
  have e5 := h5.1
  have h6 := (local_two_iff z 6 7 8 5 9).mp (h 6 (by decide))
  have e6 := h6.1
  have h7 := (local_two_iff z 7 8 9 10 6).mp (h 7 (by decide))
  have e7 := h7.1
  have h8 := (local_two_iff z 8 9 5 6 7).mp (h 8 (by decide))
  have e8 := h8.1
  have h9 := (local_two_iff z 9 5 6 7 8).mp (h 9 (by decide))
  have e9 := h9.1
  have h10 := (local_two_iff z 10 2 7 0 5).mp (h 10 (by decide))
  have e10 := h10.1
  have hroot : bits (z 4) = bits (z 3) := by omega
  have heq02 : bits (z 0) = bits (z 2) := by omega
  have heqP1 : bits (z 11) = bits (z 1) := by omega
  have heqV1 : bits (z 1) + bits (z 10) = 2 * bits (z 3) := by omega
  have heq13 : z 1 = z 3 := (bits_double _ _ _ heqV1).1
  have heq3V : z 3 = z 10 := (bits_double _ _ _ heqV1).2.symm
  have hx0 : z 0 = z 2 := bits_injective heq02
  have hp1 : z 11 = z 1 := bits_injective heqP1
  have hx34 : z 3 = z 4 := bits_injective hroot.symm
  have hy69 : z 6 = z 9 := bits_injective (by omega)
  have hy57 : z 5 = z 7 := bits_injective (by omega)
  have hy89 : z 8 = z 9 := bits_injective (by omega)
  have hyV6 : z 10 = z 6 := bits_injective (by omega)
  have hpx0 : z 0 = !(z 11) := by
    have hh := h0.2
    rw [← hp1,← heq3V,← heq13,← hp1] at hh
    cases hz : z 0 <;> cases hp : z 11 <;> simp [hz,hp] at hh ⊢
  have hpy5 : z 5 = !(z 11) := by
    have hh := h5.2
    rw [← hyV6,← heq3V,← heq13,← hp1] at hh
    cases hz : z 5 <;> cases hp : z 11 <;> simp [hz,hp] at hh ⊢
  funext v
  fin_cases v <;> simp [gadgetColor,hpx0,hpy5,← hx0,← hy57,← hp1,← heq13,← hx34,← heq3V,← hyV6,← hy69,hy89]

theorem gadgetColor_nonroot (b : Bool) :
    ∀ v ≠ (11 : Fin 12), localOK gadget.out gadget.inn (gadgetColor b) v := by
  intro v hv
  fin_cases v <;> cases b <;> first | contradiction | unfold localOK; decide

theorem gadgetColor_root_no_crossing (b : Bool) :
    crossing (gadgetColor b) 11 (gadget.out 11) = 0 ∧
      crossing (gadgetColor b) 11 (gadget.inn 11) = 0 := by
  cases b <;> decide

theorem gadgetColor_root (b : Bool) : gadgetColor b 11 = b := by
  simp [gadgetColor]

theorem gadget_unique_extension (b : Bool) :
    ∃! z : Fin 12 → Bool, z 11 = b ∧ ∀ v ≠ 11, localOK gadget.out gadget.inn z v := by
  refine ⟨gadgetColor b,⟨gadgetColor_root b,gadgetColor_nonroot b⟩,?_⟩
  intro z hz
  rw [gadget_nonroot_unique z hz.2,hz.1]

end PositiveEuler
#print axioms PositiveEuler.gadget_degrees
#print axioms PositiveEuler.bits_injective
#print axioms PositiveEuler.bits_le_one
#print axioms PositiveEuler.gadget_nonroot_unique
#print axioms PositiveEuler.gadgetColor_nonroot
#print axioms PositiveEuler.gadgetColor_root_no_crossing
#print axioms PositiveEuler.gadgetColor_root
#print axioms PositiveEuler.gadget_unique_extension

#print axioms PositiveEuler.bits_double
