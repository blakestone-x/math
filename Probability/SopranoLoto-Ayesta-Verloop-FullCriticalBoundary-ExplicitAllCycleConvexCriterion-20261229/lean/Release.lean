import Stack
namespace CycleReplay
variable {V : Type*} [DecidableEq V]

theorem release_cycle {E : V → V → Prop} {s : List V} {x y : V}
    (hn : s.Nodup) (hpath : s.IsChain (fun a b => E b a))
    (hx : s.head?=some x) (hxy : E x y) (hm : y∈s) :
    (advance s y).2.Nodup ∧
    (advance s y).2.IsChain (fun a b => E b a) ∧
    (advance s y).2.head?=some x ∧
    (advance s y).2.getLast?=some y ∧ E x y := by
  refine ⟨(advance_nodup s y hn).2,?_,?_,?_,hxy⟩
  · simpa [advance,hm] using hpath.take (s.idxOf y+1)
  · simp only [advance,hm,if_pos]
    cases s with
    | nil => contradiction
    | cons a s => simpa using hx
  · have hidx : s.idxOf y<s.length := List.idxOf_lt_length_iff.mpr hm
    have hle : s.idxOf y+1≤s.length := by omega
    simp only [advance,hm,if_pos,List.getLast?_eq_getElem?,List.length_take,Nat.min_eq_left hle]
    simp [List.getElem?_idxOf,hm]

theorem release_is_directed_cycle {E : V → V → Prop} {s : List V} {x y : V}
    (hn : s.Nodup) (hpath : s.IsChain (fun a b => E b a))
    (hx : s.head?=some x) (hxy : E x y) (hm : y∈s) :
    (advance s y).2.reverse.Nodup ∧ (advance s y).2.reverse.IsChain E ∧
    (advance s y).2.reverse.head?=some y ∧
    (advance s y).2.reverse.getLast?=some x ∧ E x y := by
  obtain ⟨hn,hp,hh,hl,he⟩ := release_cycle hn hpath hx hxy hm
  exact ⟨List.nodup_reverse.mpr hn,List.isChain_reverse.mpr hp,by simpa using hl,by simpa using hh,he⟩

def run : V → List V → State V
  | x,[] => init x
  | x,y::rest =>
    let S := init x
    runFrom S x (y::rest)
where runFrom (S : State V) (x : V) : List V → State V
  | [] => S
  | y::rest => runFrom (step S x y) y rest

theorem runFrom_inv (S : State V) (x : V) (h : Inv S x) (future : List V) :
    Inv (run.runFrom S x future) (future.getLastD x) := by
  induction future generalizing S x with
  | nil => exact h
  | cons y rest ih =>
    simp only [run.runFrom]
    have hlast : (y::rest).getLastD x=rest.getLastD y := by cases rest <;> rfl
    rw [hlast]
    exact ih (step S x y) y (step_inv h)

theorem run_inv (x : V) (future : List V) :
    Inv (run x future) (future.getLastD x) := by
  cases future with
  | nil => exact init_inv x
  | cons y rest => exact runFrom_inv (init x) x (init_inv x) (y::rest)

end CycleReplay

#print axioms CycleReplay.release_cycle
#print axioms CycleReplay.release_is_directed_cycle
#print axioms CycleReplay.runFrom_inv
#print axioms CycleReplay.run_inv
