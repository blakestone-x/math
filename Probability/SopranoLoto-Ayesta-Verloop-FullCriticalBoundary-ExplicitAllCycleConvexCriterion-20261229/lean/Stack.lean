import Mathlib.Data.List.Chain
import Mathlib.Data.List.Nodup
import Mathlib.Data.List.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace CycleReplay
variable {V : Type*} [DecidableEq V]

def advance (s : List V) (y : V) : List V × List V :=
  if y∈s then (s.drop (s.idxOf y),s.take (s.idxOf y+1)) else (y::s,[])

theorem advance_head (s : List V) (y : V) : (advance s y).1.head?=some y := by
  by_cases h : y∈s
  · simp [advance,h,List.head?_drop,List.getElem?_idxOf]
  · simp [advance,h]

theorem advance_nodup (s : List V) (y : V) (hn : s.Nodup) :
    (advance s y).1.Nodup ∧ (advance s y).2.Nodup := by
  by_cases h : y∈s
  · exact (by simpa [advance,h] using And.intro (hn.drop (i:=s.idxOf y)) (hn.take (i:=s.idxOf y+1)))
  · simp [advance,h,hn]

theorem advance_partition (s : List V) (y : V) :
    (advance s y).2 ++ (advance s y).1.tail=s := by
  by_cases h : y∈s
  · simp only [advance,h,if_pos]
    rw [List.tail_drop,List.take_append_drop]
  · simp [advance,h]

theorem step_count (s : List V) (y g : V) :
    (advance s y).2.count g+(advance s y).1.tail.count g = s.count g := by
  rw [←List.count_append,advance_partition]

theorem path_step {E : V→V→Prop} {s : List V} {x y : V}
    (hpath : s.IsChain (fun a b => E b a)) (hx : s.head?=some x) (hxy : E x y) :
    (advance s y).1.IsChain (fun a b => E b a) := by
  by_cases h : y∈s
  · simpa [advance,h] using hpath.drop (s.idxOf y)
  · cases s with
    | nil => simp at hx
    | cons a s =>
      have he : a=x := Option.some.inj hx
      subst a
      simp [advance,h,List.isChain_cons,hxy,hpath]

structure State (V : Type*) where
  stack : List V
  released : List V
  history : List V

def init (x : V) : State V := ⟨[x],[],[]⟩

def step (S : State V) (x y : V) : State V :=
  ⟨(advance S.stack y).1,S.released++(advance S.stack y).2,S.history++[x]⟩

def Inv (S : State V) (x : V) : Prop :=
  S.stack.head?=some x ∧ S.stack.Nodup ∧
    ∀ g, S.history.count g=S.released.count g+S.stack.tail.count g

theorem init_inv (x : V) : Inv (init x) x := by simp [Inv,init]

theorem step_inv {S : State V} {x y : V} (h : Inv S x) : Inv (step S x y) y := by
  refine ⟨advance_head S.stack y,(advance_nodup S.stack y h.2.1).1,?_⟩
  intro g
  have hc := step_count S.stack y g
  have hs : S.stack.count g=S.stack.tail.count g+(if x==g then 1 else 0) := by
    have hh := h.1
    cases he : S.stack with
    | nil => rw [he] at hh; contradiction
    | cons a s =>
      rw [he] at hh
      have he' : a=x := Option.some.inj hh
      subst a
      simp [List.count_cons]
  simp only [step,List.count_append,List.count_cons,List.count_nil]
  rw [h.2.2 g]
  omega

theorem delay_count {S : State V} {x : V} (h : Inv S x) (g : V) :
    S.released.count g ≤ S.history.count g ∧
      S.history.count g ≤ S.released.count g+1 := by
  have hc := h.2.2 g
  have ht := (List.nodup_iff_count_le_one.mp h.2.1.tail) g
  omega

theorem residual_size [Fintype V] {S : State V} {x : V} (h : Inv S x) :
    S.stack.tail.length ≤ Fintype.card V-1 := by
  have hs := h.2.1.length_le_card
  have hne : S.stack≠[] := by
    intro he
    have hh := h.1
    rw [he] at hh
    contradiction
  cases he : S.stack with
  | nil => contradiction
  | cons a s =>
    rw [he] at hs
    simp only [he,List.tail_cons,List.length_cons] at *
    omega

end CycleReplay

#print axioms CycleReplay.advance_head
#print axioms CycleReplay.advance_nodup
#print axioms CycleReplay.advance_partition
#print axioms CycleReplay.step_count
#print axioms CycleReplay.path_step
#print axioms CycleReplay.init_inv
#print axioms CycleReplay.step_inv
#print axioms CycleReplay.delay_count
#print axioms CycleReplay.residual_size
