import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Finset.Sum
import Mathlib.Data.Finset.Prod
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace X3CGraph

abbrev Occ (m : ℕ) := Fin (3*m) × Fin 3
inductive V (m : ℕ) where
  | a : Fin (3*m) → V m
  | b : Fin (3*m) → V m
  | x : Fin (6*m) → V m
  | y : Fin (6*m) → V m
  | s : Occ m → V m
  | t : Occ m → V m
  deriving DecidableEq

variable {m : ℕ}
def Arc (elem : Occ m → Fin (3*m)) : V m → V m → Prop
  | .b i, .b j => j = finRotate (3*m) i
  | .x i, .x j => j = finRotate (6*m) i
  | .t i, .t j => j = (i.1, finRotate 3 i.2)
  | .a i, .s j => i = elem j
  | .s j, .a i => i = elem j
  | .y _, .s _ => True
  | .s _, .y _ => True
  | _, _ => False

def Present (A : Finset (Fin (3*m))) (X : Finset (Fin (6*m))) (T : Finset (Occ m)) :
    V m → Prop
  | .a i | .b i => i ∈ A
  | .x i | .y i => i ∈ X
  | .s i | .t i => i ∈ T

def Feasible (elem : Occ m → Fin (3*m)) (σ : Equiv.Perm (V m))
    (A : Finset (Fin (3*m))) (X : Finset (Fin (6*m))) (T : Finset (Occ m)) : Prop :=
  (∀ v, σ v = v ∨ Arc elem v (σ v)) ∧
  (∀ v, σ v ≠ v → Present A X T v)

theorem moved_image {α : Type*} (σ : Equiv.Perm α) (a : α) (ha : σ a ≠ a) :
    σ (σ a) ≠ σ a := fun h => ha (σ.injective h)

theorem cycle_closed_all (n : ℕ) (P : Fin n → Prop)
    (hclose : ∀ i, P i → P (finRotate n i)) (w : Fin n) (hw : P w) : ∀ j, P j := by
  cases n with
  | zero => exact Fin.elim0 w
  | succ n =>
    have hforward (i : ℕ) (hi : i ≤ n) (hwi : w.val ≤ i) : P ⟨i,by omega⟩ := by
      induction i with
      | zero =>
        have he : w = ⟨0,by omega⟩ := Fin.ext (by change w.val = 0; omega)
        simpa [he] using hw
      | succ i ih =>
        by_cases he : w.val = i+1
        · have hwe : w = ⟨i+1,by omega⟩ := Fin.ext he
          simpa [hwe] using hw
        · have hp := ih (by omega) (by omega)
          have hn := hclose ⟨i,by omega⟩ hp
          rw [finRotate_of_lt (show i<n by omega)] at hn
          exact hn
    have hlast : P (Fin.last n) := hforward n (by omega) (by have := w.isLt; omega)
    have hzero : P 0 := by simpa using hclose (Fin.last n) hlast
    intro j
    obtain ⟨i,hi⟩ := j
    induction i with
    | zero => exact hzero
    | succ i ih =>
      have hn := hclose ⟨i,by omega⟩ (ih (by omega))
      rw [finRotate_of_lt (show i<n by omega)] at hn
      exact hn

variable (elem : Occ m → Fin (3*m)) (σ : Equiv.Perm (V m))
variable (H : ∀ v, σ v = v ∨ Arc elem v (σ v))

include H in
theorem b_successor (i : Fin (3*m)) (hi : σ (.b i) ≠ .b i) :
    σ (.b i) = .b (finRotate (3*m) i) := by
  have h := (H (.b i)).resolve_left hi
  cases e : σ (.b i) <;> simp [Arc,e] at h ⊢
  exact h

include H in
theorem x_successor (i : Fin (6*m)) (hi : σ (.x i) ≠ .x i) :
    σ (.x i) = .x (finRotate (6*m) i) := by
  have h := (H (.x i)).resolve_left hi
  cases e : σ (.x i) <;> simp [Arc,e] at h ⊢
  exact h

include H in
theorem t_successor (i : Occ m) (hi : σ (.t i) ≠ .t i) :
    σ (.t i) = .t (i.1,finRotate 3 i.2) := by
  have h := (H (.t i)).resolve_left hi
  cases e : σ (.t i) <;> simp [Arc,e] at h ⊢
  exact h

include H in
theorem all_b_moved (i : Fin (3*m)) (hi : σ (.b i) ≠ .b i) :
    ∀ j, σ (.b j) ≠ .b j := by
  apply cycle_closed_all _ (fun j => σ (.b j) ≠ .b j) _ i hi
  intro j hj
  have hh := moved_image σ (.b j) hj
  rwa [b_successor elem σ H j hj] at hh

include H in
theorem all_x_moved (i : Fin (6*m)) (hi : σ (.x i) ≠ .x i) :
    ∀ j, σ (.x j) ≠ .x j := by
  apply cycle_closed_all _ (fun j => σ (.x j) ≠ .x j) _ i hi
  intro j hj
  have hh := moved_image σ (.x j) hj
  rwa [x_successor elem σ H j hj] at hh

include H in
theorem all_t_triple_moved (i : Occ m) (hi : σ (.t i) ≠ .t i) :
    ∀ j : Fin 3, σ (.t (i.1,j)) ≠ .t (i.1,j) := by
  apply cycle_closed_all _ (fun j => σ (.t (i.1,j)) ≠ .t (i.1,j)) _ i.2 hi
  intro j hj
  have hh := moved_image σ (.t (i.1,j)) hj
  rwa [t_successor elem σ H (i.1,j) hj] at hh

abbrev Left (m : ℕ) := Fin (3*m) ⊕ Fin (6*m)
def leftVertex : Left m → V m
  | .inl a => .a a
  | .inr y => .y y

theorem left_injective : Function.Injective (@leftVertex m) := by
  intro i j h
  cases i <;> cases j <;> simp_all [leftVertex]

def activeSet {B : Type*} [Fintype B] [DecidableEq B] (σ : Equiv.Perm (V m))
    (ctor : B → V m) : Finset B :=
  Finset.univ.filter (fun i => σ (ctor i) ≠ ctor i)

theorem mem_activeSet {B : Type*} [Fintype B] [DecidableEq B]
    (ctor : B → V m) (i : B) :
    i ∈ activeSet σ ctor ↔ σ (ctor i) ≠ ctor i := by
  simp [activeSet]

include H in
theorem left_image_right (i : Left m) (hi : σ (leftVertex i) ≠ leftVertex i) :
    ∃ j : Occ m, σ (leftVertex i) = .s j := by
  have h := (H (leftVertex i)).resolve_left hi
  cases i <;> simp [leftVertex] at h hi ⊢
  all_goals
    rename_i i
    cases e : σ _ <;> simp [Arc,e] at h ⊢
    exact ⟨_,_,rfl⟩

include H in
theorem right_preimage_left (j : Occ m) (hj : σ (.s j) ≠ .s j) :
    ∃ i : Left m, σ (leftVertex i) = .s j := by
  obtain ⟨v,hv⟩ := σ.surjective (.s j)
  have hm : σ v ≠ v := by
    intro e
    have he : v = .s j := e.symm.trans hv
    exact hj (by simpa [he] using hv)
  have h := (H v).resolve_left hm
  rw [hv] at h
  cases v <;> simp [Arc] at h
  · exact ⟨Sum.inl _, hv⟩
  · exact ⟨Sum.inr _, hv⟩

include H in
theorem left_right_card :
    (activeSet σ leftVertex).card = (activeSet σ V.s).card := by
  classical
  let f (i : Left m) (hi : i ∈ activeSet σ leftVertex) : Occ m :=
    Classical.choose (left_image_right elem σ H i ((mem_activeSet σ leftVertex i).mp hi))
  have hf (i : Left m) (hi : i ∈ activeSet σ leftVertex) :
      σ (leftVertex i) = .s (f i hi) :=
    Classical.choose_spec (left_image_right elem σ H i ((mem_activeSet σ leftVertex i).mp hi))
  apply Finset.card_bij f
  · intro i hi
    apply (mem_activeSet σ V.s _).mpr
    have hm := moved_image σ (leftVertex i) ((mem_activeSet σ leftVertex i).mp hi)
    rwa [hf i hi] at hm
  · intro i hi j hj he
    apply left_injective
    apply σ.injective
    rw [hf i hi,hf j hj,he]
  · intro j hj
    obtain ⟨i,hi⟩ := right_preimage_left elem σ H j ((mem_activeSet σ V.s j).mp hj)
    have hm : i ∈ activeSet σ leftVertex := by
      apply (mem_activeSet σ leftVertex i).mpr
      intro he
      have hh := he.symm.trans hi
      cases i <;> simp [leftVertex] at hh
    exact ⟨i,hm,V.s.inj ((hf i hm).symm.trans hi)⟩

theorem left_card_decomp :
    (activeSet σ leftVertex).card = (activeSet σ V.a).card+(activeSet σ V.y).card := by
  have he : activeSet σ leftVertex = (activeSet σ V.a).disjSum (activeSet σ V.y) := by
    ext i
    cases i
    · simp [mem_activeSet,leftVertex]
    · simp [mem_activeSet,leftVertex]
  rw [he,Finset.card_disjSum]

include H in
theorem bipartite_balance :
    (activeSet σ V.a).card+(activeSet σ V.y).card = (activeSet σ V.s).card := by
  rw [← left_card_decomp σ,left_right_card elem σ H]


def movedCount (σ : Equiv.Perm (V m)) : ℕ :=
  (activeSet σ V.a).card+(activeSet σ V.b).card+
  (activeSet σ V.x).card+(activeSet σ V.y).card+
  (activeSet σ V.s).card+(activeSet σ V.t).card

variable (A : Finset (Fin (3*m))) (X : Finset (Fin (6*m))) (T : Finset (Occ m))
variable (P : ∀ v, σ v ≠ v → Present A X T v)

theorem active_bound {B : Type*} [Fintype B] [DecidableEq B] (ctor : B → V m)
    (S : Finset B) (h : ∀ i, σ (ctor i) ≠ ctor i → i ∈ S) :
    activeSet σ ctor ⊆ S := fun i hi => h i ((mem_activeSet σ ctor i).mp hi)

include H P in
theorem b_count_bound :
    (activeSet σ V.b).card ≤ if A.card = 3*m then 3*m else 0 := by
  by_cases h : A.card = 3*m
  · simpa [h] using Finset.card_le_univ (s := activeSet σ V.b)
  · simp [h]
    by_contra hn
    obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.mpr hn
    have hm := all_b_moved elem σ H i ((mem_activeSet σ V.b i).mp hi)
    have hA : A = Finset.univ := by
      ext j
      simp only [Finset.mem_univ, iff_true]
      exact P (.b j) (hm j)
    exact h (by simp [hA])

include H P in
theorem x_count_bound :
    (activeSet σ V.x).card ≤ if X.card = 6*m then 6*m else 0 := by
  by_cases h : X.card = 6*m
  · simpa [h] using Finset.card_le_univ (s := activeSet σ V.x)
  · simp [h]
    by_contra hn
    obtain ⟨i,hi⟩ := Finset.nonempty_iff_ne_empty.mpr hn
    have hm := all_x_moved elem σ H i ((mem_activeSet σ V.x i).mp hi)
    have hX : X = Finset.univ := by
      ext j
      simp only [Finset.mem_univ, iff_true]
      exact P (.x j) (hm j)
    exact h (by simp [hX])

include H P in
theorem graph_count_bound :
    movedCount σ ≤ (if A.card=3*m then 3*m else 0)+
      (if X.card=6*m then 6*m else 0)+T.card+2*min (A.card+X.card) T.card := by
  have ha := Finset.card_le_card (active_bound σ V.a A (fun i h => P (.a i) h))
  have hy := Finset.card_le_card (active_bound σ V.y X (fun i h => P (.y i) h))
  have hs := Finset.card_le_card (active_bound σ V.s T (fun i h => P (.s i) h))
  have ht := Finset.card_le_card (active_bound σ V.t T (fun i h => P (.t i) h))
  have hb := b_count_bound elem σ H A X T P
  have hx := x_count_bound elem σ H A X T P
  have hbal := bipartite_balance elem σ H
  unfold movedCount
  omega


def ExactCover (elem : Occ m → Fin (3*m)) : Prop :=
  ∃ C : Finset (Fin (3*m)), C.card=m ∧
    ∀ e : Fin (3*m), ∃! j : Occ m, j.1 ∈ C ∧ elem j=e

include H in
theorem a_image_occ (i : Fin (3*m)) (hi : σ (.a i) ≠ .a i) :
    ∃ j : Occ m, σ (.a i) = .s j ∧ elem j = i := by
  have h := (H (.a i)).resolve_left hi
  cases e : σ (.a i) <;> simp [Arc,e] at h ⊢
  rename_i j
  exact h.symm

include H P in
theorem s_image_a_if_no_X (hX : X.card=0) (j : Occ m) (hj : σ (.s j) ≠ .s j) :
    σ (.s j) = .a (elem j) := by
  have h := (H (.s j)).resolve_left hj
  cases e : σ (.s j) <;> simp [Arc,e] at h ⊢
  · exact h
  · rename_i i
    have hm := moved_image σ (.s j) hj
    rw [e] at hm
    have hi : i ∈ X := P (.y i) hm
    have hzero := Finset.card_pos.mpr ⟨i,hi⟩
    omega

include H P in
theorem exceptional_equality_cover (hA : A.card=3*m) (hX : X.card=0)
    (hT : T.card=3*m) (hv : 12*m ≤ movedCount σ) : ExactCover elem := by
  have ha := Finset.card_le_card (active_bound σ V.a A (fun i h => P (.a i) h))
  have hy := Finset.card_le_card (active_bound σ V.y X (fun i h => P (.y i) h))
  have hxs := Finset.card_le_card (active_bound σ V.x X (fun i h => P (.x i) h))
  have hs := Finset.card_le_card (active_bound σ V.s T (fun i h => P (.s i) h))
  have ht := Finset.card_le_card (active_bound σ V.t T (fun i h => P (.t i) h))
  have hb := b_count_bound elem σ H A X T P
  rw [if_pos hA] at hb
  have hbal := bipartite_balance elem σ H
  unfold movedCount at hv
  have hac : (activeSet σ V.a).card = 3*m := by omega
  have hsc : (activeSet σ V.s).card = 3*m := by omega
  have htc : (activeSet σ V.t).card = 3*m := by omega
  have hAllA : activeSet σ V.a = Finset.univ := by
    apply Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
    simp [hac]
  have hAllS : activeSet σ V.s = T := by
    apply Finset.eq_of_subset_of_card_le (active_bound σ V.s T (fun i h => P (.s i) h))
    rw [hsc,hT]
  have hAllT : activeSet σ V.t = T := by
    apply Finset.eq_of_subset_of_card_le (active_bound σ V.t T (fun i h => P (.t i) h))
    rw [htc,hT]
  have hwhole (j : Occ m) (hj : j ∈ T) (k : Fin 3) : (j.1,k) ∈ T := by
    have hm : σ (.t j) ≠ .t j := by
      apply (mem_activeSet σ V.t j).mp
      rwa [hAllT]
    exact P (.t (j.1,k)) (all_t_triple_moved elem σ H j hm k)
  let C : Finset (Fin (3*m)) := Finset.univ.filter (fun i => (i, (0:Fin 3)) ∈ T)
  have hC (j : Occ m) : j ∈ T ↔ j.1 ∈ C := by
    simp only [C,Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · exact fun h => hwhole j h 0
    · intro h
      exact hwhole (j.1,0) h j.2
  have hProd : T = C ×ˢ (Finset.univ : Finset (Fin 3)) := by
    ext j
    simp [hC j]
  have hCc : C.card=m := by
    have hc := congrArg Finset.card hProd
    simp [Finset.card_product,hT] at hc
    omega
  refine ⟨C,hCc,?_⟩
  intro e
  have hae : σ (.a e) ≠ .a e := by
    apply (mem_activeSet σ V.a e).mp
    simp [hAllA]
  obtain ⟨j,hj,he⟩ := a_image_occ elem σ H e hae
  have hjT : j ∈ T := by
    have hm := moved_image σ (.a e) hae
    rw [hj] at hm
    exact P (.s j) hm
  refine ⟨j,⟨(hC j).mp hjT,he⟩,?_⟩
  intro k hk
  have hkT := (hC k).mpr hk.1
  have hkm : σ (.s k) ≠ .s k := by
    apply (mem_activeSet σ V.s k).mp
    rwa [hAllS]
  have hjm : σ (.s j) ≠ .s j := by
    apply (mem_activeSet σ V.s j).mp
    rwa [hAllS]
  apply V.s.inj
  apply σ.injective
  rw [s_image_a_if_no_X elem σ H A X T P hX k hkm,
      s_image_a_if_no_X elem σ H A X T P hX j hjm,hk.2,he]

include H P in
theorem exceptional_no_cover_bound (hN : ¬ExactCover elem) (hA : A.card=3*m)
    (hX : X.card=0) (hT : T.card=3*m) : movedCount σ < 12*m := by
  by_contra h
  exact hN (exceptional_equality_cover elem σ H A X T P hA hX hT (by omega))


end X3CGraph

#print axioms X3CGraph.Occ
#print axioms X3CGraph.V
#print axioms X3CGraph.Arc
#print axioms X3CGraph.Present
#print axioms X3CGraph.Feasible
#print axioms X3CGraph.moved_image
#print axioms X3CGraph.cycle_closed_all
#print axioms X3CGraph.b_successor
#print axioms X3CGraph.x_successor
#print axioms X3CGraph.t_successor
#print axioms X3CGraph.all_b_moved
#print axioms X3CGraph.all_x_moved
#print axioms X3CGraph.all_t_triple_moved
#print axioms X3CGraph.Left
#print axioms X3CGraph.leftVertex
#print axioms X3CGraph.left_injective
#print axioms X3CGraph.activeSet
#print axioms X3CGraph.mem_activeSet
#print axioms X3CGraph.left_image_right
#print axioms X3CGraph.right_preimage_left
#print axioms X3CGraph.left_right_card
#print axioms X3CGraph.left_card_decomp
#print axioms X3CGraph.bipartite_balance
#print axioms X3CGraph.movedCount
#print axioms X3CGraph.active_bound
#print axioms X3CGraph.b_count_bound
#print axioms X3CGraph.x_count_bound
#print axioms X3CGraph.graph_count_bound
#print axioms X3CGraph.ExactCover
#print axioms X3CGraph.a_image_occ
#print axioms X3CGraph.s_image_a_if_no_X
#print axioms X3CGraph.exceptional_equality_cover
#print axioms X3CGraph.exceptional_no_cover_bound
#print axioms X3CGraph.V.a
#print axioms X3CGraph.V.b
#print axioms X3CGraph.V.x
#print axioms X3CGraph.V.y
#print axioms X3CGraph.V.s
#print axioms X3CGraph.V.t
#print axioms X3CGraph.instDecidableEqV
