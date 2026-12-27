import Mathlib.Data.Fin.Basic
import Mathlib.Data.Sigma.Order
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Order.Interval.Set.OrdConnected
import Mathlib.Tactic

noncomputable section
namespace SimpleInflation
variable {k r : ℕ} (l : Fin r → ℕ)
abbrev Leaf := Σ i : Fin r, Fin (l i)

def posLT (a b : Leaf l) : Prop :=
  a.1 < b.1 ∨ a.1 = b.1 ∧ a.2.val < b.2.val

def valLT (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i)))
    (a b : Leaf l) : Prop :=
  α a.1 < α b.1 ∨ a.1 = b.1 ∧ (τ a.1 a.2).val < (τ b.1 b.2).val

def Occurs (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) (x : Fin k → Leaf l) : Prop :=
  (∀ i j, i < j → posLT l (x i) (x j)) ∧
  (∀ i j, π i < π j ↔ valLT l α τ (x i) (x j))

-- Simplicity: every nonsingleton set of consecutive positions whose
-- image is consecutive in ranks is the entire permutation.
def Simple (π : Equiv.Perm (Fin k)) : Prop :=
  ∀ S : Set (Fin k), S.OrdConnected → (π '' S).OrdConnected →
    (∃ a ∈ S, ∃ b ∈ S, a ≠ b) → S = Set.univ

theorem pos_child_mono {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} {x : Fin k → Leaf l}
    (h : Occurs l π α τ x) : Monotone (fun i => (x i).1) := by
  intro i j hij
  rcases lt_or_eq_of_le hij with hh|rfl
  · rcases h.1 i j hh with hh|hh
    · exact hh.le
    · exact hh.1.le
  · exact le_rfl

theorem val_child_mono {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} {x : Fin k → Leaf l}
    (h : Occurs l π α τ x) : Monotone (fun i => α (x (π.symm i)).1) := by
  intro i j hij
  rcases lt_or_eq_of_le hij with hh|rfl
  · have hh' : π (π.symm i) < π (π.symm j) := by simpa using hh
    rcases (h.2 _ _).mp hh' with hh|hh
    · exact hh.le
    · exact le_of_eq (congrArg α hh.1)
  · exact le_rfl

theorem child_fiber_interval {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} {x : Fin k → Leaf l}
    (h : Occurs l π α τ x) (c : Fin r) :
    ({i : Fin k | (x i).1=c} : Set (Fin k)).OrdConnected := by
  constructor
  intro a ha b hb z hz
  have hmono := pos_child_mono l h
  apply le_antisymm
  · exact (hmono hz.2).trans hb.le
  · exact ha.ge.trans (hmono hz.1)

theorem child_rank_fiber_interval {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} {x : Fin k → Leaf l}
    (h : Occurs l π α τ x) (c : Fin r) :
    (π '' {i : Fin k | (x i).1=c}).OrdConnected := by
  constructor
  intro a ha b hb z hz
  obtain ⟨a',ha',rfl⟩ := ha
  obtain ⟨b',hb',rfl⟩ := hb
  refine ⟨π.symm z,?_,π.apply_symm_apply z⟩
  have hmono := val_child_mono l h
  have hlow := hmono hz.1
  have hhi := hmono hz.2
  simp only [Equiv.symm_apply_apply] at hlow hhi
  change (x a').1=c at ha'
  change (x b').1=c at hb'
  rw [ha'] at hlow
  rw [hb'] at hhi
  exact α.injective (le_antisymm hhi hlow)

theorem simple_child_dichotomy {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} {x : Fin k → Leaf l}
    (hs : Simple π) (h : Occurs l π α τ x) :
    Function.Injective (fun i => (x i).1) ∨ ∃ c, ∀ i, (x i).1=c := by
  classical
  by_cases hc : Function.Injective (fun i => (x i).1)
  · exact Or.inl hc
  · right
    unfold Function.Injective at hc
    push Not at hc
    obtain ⟨a,b,hab,hn⟩ := hc
    let c := (x a).1
    have hf := hs {i : Fin k | (x i).1=c}
      (child_fiber_interval l h c) (child_rank_fiber_interval l h c)
      ⟨a,rfl,b,hab.symm,hn⟩
    refine ⟨c,fun i => ?_⟩
    change i ∈ {i : Fin k | (x i).1=c}
    rw [hf]
    exact Set.mem_univ i


def Selector (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r)) :=
  {y : Fin k → Fin r // StrictMono y ∧ ∀ i j, π i < π j ↔ α (y i) < α (y j)}

def Cross (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :=
  {x : Fin k → Leaf l // Occurs l π α τ x ∧ Function.Injective (fun i => (x i).1)}

instance (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r)) :
    Fintype (Selector π α) := by
  unfold Selector
  exact Fintype.ofFinite _

instance (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Fintype (Cross l π α τ) := by
  unfold Cross Leaf
  exact Fintype.ofFinite _

def crossSelector {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    {τ : ∀ i, Equiv.Perm (Fin (l i))} (x : Cross l π α τ) : Selector π α := by
  refine ⟨fun i => (x.val i).1,?_,?_⟩
  · intro i j hij
    rcases x.property.1.1 i j hij with h|h
    · exact h
    · exact (hij.ne (x.property.2 h.1)).elim
  · intro i j
    constructor
    · intro hij
      rcases (x.property.1.2 i j).mp hij with h|h
      · exact h
      · exact (hij.ne (congrArg π (x.property.2 h.1))).elim
    · intro hij
      exact (x.property.1.2 i j).mpr (Or.inl hij)

def selectorCross {π : Equiv.Perm (Fin k)} {α : Equiv.Perm (Fin r)}
    (τ : ∀ i, Equiv.Perm (Fin (l i)))
    (y : Selector π α) (z : ∀ i, Fin (l (y.val i))) : Cross l π α τ := by
  refine ⟨fun i => ⟨y.val i,z i⟩,⟨?_,?_⟩,?_⟩
  · intro i j hij
    exact Or.inl (y.property.1 hij)
  · intro i j
    constructor
    · intro h
      exact Or.inl ((y.property.2 i j).mp h)
    · rintro (h|h)
      · exact (y.property.2 i j).mpr h
      · have he := y.property.1.injective h.1
        subst j
        exact (lt_irrefl _ h.2).elim
  · exact y.property.1.injective

def crossEquiv (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Cross l π α τ ≃ Σ y : Selector π α, ∀ i, Fin (l (y.val i)) where
  toFun x := ⟨crossSelector l x,fun i => (x.val i).2⟩
  invFun p := selectorCross l τ p.1 p.2
  left_inv x := by
    apply Subtype.ext
    funext i
    change (⟨(x.val i).1,(x.val i).2⟩ : Leaf l) = x.val i
    exact Sigma.eta _
  right_inv p := by
    rcases p with ⟨⟨y,hy⟩,z⟩
    rfl

theorem cross_count (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Fintype.card (Cross l π α τ) = ∑ y : Selector π α, ∏ i : Fin k, l (y.val i) := by
  classical
  rw [Fintype.card_congr (crossEquiv l π α τ),Fintype.card_sigma]
  simp [Fintype.card_pi]


def RootOcc (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :=
  {x : Fin k → Leaf l // Occurs l π α τ x}

instance (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) : Fintype (RootOcc l π α τ) := by
  unfold RootOcc Leaf
  exact Fintype.ofFinite _

def inChild {π : Equiv.Perm (Fin k)} (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) (c : Fin r) (y : Selector π (τ c)) :
    RootOcc l π α τ := by
  refine ⟨fun i => ⟨c,y.val i⟩,?_,?_⟩
  · intro i j hij
    exact Or.inr ⟨rfl,y.property.1 hij⟩
  · intro i j
    change π i < π j ↔ α c < α c ∨ c=c ∧ (τ c (y.val i)).val < (τ c (y.val j)).val
    simpa using y.property.2 i j

def joinOcc {π : Equiv.Perm (Fin k)} (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    (Cross l π α τ ⊕ Σ c : Fin r, Selector π (τ c)) → RootOcc l π α τ
  | Sum.inl x => ⟨x.val,x.property.1⟩
  | Sum.inr y => inChild l α τ y.1 y.2

theorem joinOcc_injective {π : Equiv.Perm (Fin k)} (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) (hk : 2 ≤ k) :
    Function.Injective (joinOcc (π:=π) l α τ) := by
  intro a b h
  cases a with
  | inl a =>
    cases b with
    | inl b =>
      congr 1
      have he := congrArg (fun o : RootOcc l π α τ => o.val) h
      exact Subtype.ext he
    | inr b =>
      have he := congrArg Subtype.val h
      have hfirst : ∀ i, (a.val i).1=b.1 := fun i =>
        congrArg (fun x : Fin k → Leaf l => (x i).1) he
      let i : Fin k := ⟨0,by omega⟩
      let j : Fin k := ⟨1,by omega⟩
      have hij := a.property.2 ((hfirst i).trans (hfirst j).symm)
      have hm := congrArg Fin.val hij
      exact (by simp [i,j] at hm : False).elim
  | inr a =>
    cases b with
    | inl b =>
      have he := congrArg Subtype.val h.symm
      have hfirst : ∀ i, (b.val i).1=a.1 := fun i =>
        congrArg (fun x : Fin k → Leaf l => (x i).1) he
      let i : Fin k := ⟨0,by omega⟩
      let j : Fin k := ⟨1,by omega⟩
      have hij := b.property.2 ((hfirst i).trans (hfirst j).symm)
      have hm := congrArg Fin.val hij
      exact (by simp [i,j] at hm : False).elim
    | inr b =>
      rcases a with ⟨c,y⟩
      rcases b with ⟨d,z⟩
      have he := congrArg Subtype.val h
      let i : Fin k := ⟨0,by omega⟩
      have hcd : c=d := congrArg (fun x : Fin k → Leaf l => (x i).1) he
      subst d
      have hyz : y=z := by
        apply Subtype.ext
        funext j
        apply Fin.ext
        exact congrArg (fun x : Fin k → Leaf l => (x j).2.val) he
      subst z
      rfl

theorem joinOcc_surjective {π : Equiv.Perm (Fin k)} (hs : Simple π)
    (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Function.Surjective (joinOcc (π:=π) l α τ) := by
  intro x
  rcases simple_child_dichotomy l hs x.property with hi|⟨c,hc⟩
  · exact ⟨Sum.inl ⟨x.val,x.property,hi⟩,rfl⟩
  · let y : Fin k → Fin (l c) := fun i =>
      cast (congrArg (fun d => Fin (l d)) (hc i)) (x.val i).2
    have hy : ∀ i, x.val i = (⟨c,y i⟩ : Leaf l) := by
      intro i
      exact Sigma.ext (hc i) (cast_heq _ _).symm
    have hsel : StrictMono y ∧ ∀ i j, π i < π j ↔ τ c (y i) < τ c (y j) := by
      constructor
      · intro i j hij
        have hp := x.property.1 i j hij
        rw [hy i,hy j] at hp
        simpa [posLT] using hp
      · intro i j
        have hp := x.property.2 i j
        rw [hy i,hy j] at hp
        simpa [valLT] using hp
    refine ⟨Sum.inr ⟨c,⟨y,hsel⟩⟩,?_⟩
    apply Subtype.ext
    funext i
    exact (hy i).symm

theorem root_occurrence_count {π : Equiv.Perm (Fin k)} (hs : Simple π) (hk : 2 ≤ k)
    (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Fintype.card (RootOcc l π α τ) =
      (∑ c : Fin r, Fintype.card (Selector π (τ c))) +
      ∑ y : Selector π α, ∏ i : Fin k, l (y.val i) := by
  classical
  let eq := Equiv.ofBijective (joinOcc (π:=π) l α τ)
    ⟨joinOcc_injective l α τ hk,joinOcc_surjective l hs α τ⟩
  rw [← Fintype.card_congr eq,Fintype.card_sum,Fintype.card_sigma,cross_count]
  exact Nat.add_comm _ _


def size : ℕ := ∑ i, l i

theorem lex_card : Fintype.card (Lex (Leaf l)) = size l := by
  rw [← Fintype.card_congr (toLex : Leaf l ≃ Lex (Leaf l))]
  simp [Leaf,size,Fintype.card_sigma]

def posRank : Leaf l ≃ Fin (size l) :=
  (toLex : Leaf l ≃ Lex (Leaf l)).trans
    (Fintype.orderIsoFinOfCardEq (Lex (Leaf l)) (lex_card l)).symm.toEquiv

theorem posRank_lt (a b : Leaf l) :
    posRank l a < posRank l b ↔ posLT l a b := by
  change (Fintype.orderIsoFinOfCardEq _ (lex_card l)).symm (toLex a) <
    (Fintype.orderIsoFinOfCardEq _ (lex_card l)).symm (toLex b) ↔ _
  rw [OrderIso.lt_iff_lt]
  change Sigma.Lex (· < ·) (fun _ => (· < ·)) a b ↔ _
  rw [Sigma.lex_iff,posLT]
  rcases a with ⟨i,x⟩
  rcases b with ⟨j,y⟩
  by_cases h : i=j
  · subst j
    simp
  · simp [h]

def valueLeaf (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Leaf l ≃ Leaf (fun i => l (α.symm i)) :=
  Equiv.sigmaCongr α (fun i => (τ i).trans (finCongr (by simp)))

theorem valueLeaf_posLT (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i)))
    (a b : Leaf l) :
    posLT (fun i => l (α.symm i)) (valueLeaf l α τ a) (valueLeaf l α τ b) ↔
      valLT l α τ a b := by
  rcases a with ⟨i,x⟩
  rcases b with ⟨j,y⟩
  change α i<α j ∨ α i=α j ∧
    ((finCongr (congrArg l (α.symm_apply_apply i).symm)) (τ i x)).val <
    ((finCongr (congrArg l (α.symm_apply_apply j).symm)) (τ j y)).val ↔
    α i<α j ∨ i=j ∧ (τ i x).val < (τ j y).val
  simp [finCongr_apply,α.injective.eq_iff]

def valRank (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Leaf l ≃ Fin (size l) :=
  (valueLeaf l α τ).trans ((posRank (fun i => l (α.symm i))).trans
      (finCongr (Equiv.sum_comp α.symm l)))

theorem valRank_lt (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i)))
    (a b : Leaf l) :
    valRank l α τ a < valRank l α τ b ↔ valLT l α τ a b := by
  simp only [valRank,Equiv.trans_apply,finCongr_apply,Fin.lt_def,Fin.val_cast]
  rw [← Fin.lt_def,posRank_lt,valueLeaf_posLT]

-- Actual ordinal permutation obtained by sorting the leaf positions and ranks.
def inflate (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Equiv.Perm (Fin (size l)) := (posRank l).symm.trans (valRank l α τ)

def rootSelectorEquiv (π : Equiv.Perm (Fin k)) (α : Equiv.Perm (Fin r))
    (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    RootOcc l π α τ ≃ Selector π (inflate l α τ) where
  toFun x := by
    refine ⟨fun i => posRank l (x.val i),?_,?_⟩
    · intro i j hij
      exact (posRank_lt l _ _).mpr (x.property.1 i j hij)
    · intro i j
      simp only [inflate,Equiv.trans_apply,Equiv.symm_apply_apply]
      exact (x.property.2 i j).trans (valRank_lt l α τ _ _).symm
  invFun y := by
    refine ⟨fun i => (posRank l).symm (y.val i),?_,?_⟩
    · intro i j hij
      apply (posRank_lt l _ _).mp
      simpa using y.property.1 hij
    · intro i j
      exact (y.property.2 i j).trans (valRank_lt l α τ _ _)
  left_inv x := by
    apply Subtype.ext
    funext i
    exact Equiv.symm_apply_apply _ _
  right_inv y := by
    apply Subtype.ext
    funext i
    exact Equiv.apply_symm_apply _ _

theorem inflation_occurrence_count {π : Equiv.Perm (Fin k)} (hs : Simple π) (hk : 2 ≤ k)
    (α : Equiv.Perm (Fin r)) (τ : ∀ i, Equiv.Perm (Fin (l i))) :
    Fintype.card (Selector π (inflate l α τ)) =
      (∑ c : Fin r, Fintype.card (Selector π (τ c))) +
      ∑ y : Selector π α, ∏ i : Fin k, l (y.val i) := by
  rw [← Fintype.card_congr (rootSelectorEquiv l π α τ)]
  exact root_occurrence_count l hs hk α τ


inductive Tree : Type
  | leaf : Tree
  | node (r : ℕ) (α : Equiv.Perm (Fin r)) (child : Fin r → Tree) : Tree

def Tree.eval : Tree → Σ n : ℕ, Equiv.Perm (Fin n)
  | .leaf => ⟨1,Equiv.refl _⟩
  | .node _ α child =>
      let data := fun i => (child i).eval
      ⟨size (fun i => (data i).1),inflate (fun i => (data i).1) α (fun i => (data i).2)⟩

def Tree.weight (π : Equiv.Perm (Fin k)) : Tree → ℕ
  | .leaf => 0
  | .node _ α child =>
      (∑ i, (child i).weight π) +
        ∑ y : Selector π α, ∏ i : Fin k, ((child (y.val i)).eval).1

theorem leaf_count (π : Equiv.Perm (Fin k)) (hk : 2 ≤ k) :
    Fintype.card (Selector π (Equiv.refl (Fin 1))) = 0 := by
  letI : IsEmpty (Selector π (Equiv.refl (Fin 1))) := ⟨fun y => by
    let i : Fin k := ⟨0,by omega⟩
    let j : Fin k := ⟨1,by omega⟩
    have hij : i<j := by exact Nat.zero_lt_succ 0
    have hh : y.val i < y.val j := y.property.1 hij
    exact (lt_irrefl _ (Subsingleton.elim (y.val j) (y.val i) ▸ hh))⟩
  exact Fintype.card_eq_zero


theorem Tree.occurrence_count (π : Equiv.Perm (Fin k)) (hs : Simple π) (hk : 2 ≤ k)
    (T : Tree) : Fintype.card (Selector π T.eval.2) = T.weight π := by
  induction T with
  | leaf =>
    exact leaf_count π hk
  | node r α child IH =>
    simp only [Tree.eval,Tree.weight]
    exact (inflation_occurrence_count (fun i : Fin r => (child i).eval.1) hs hk α
      (fun i => (child i).eval.2)).trans (by simp_rw [IH])


theorem simple_not_strictMono {π : Equiv.Perm (Fin k)} (hs : Simple π) (hk : 3 ≤ k) :
    ¬StrictMono π := by
  intro hm
  let a : Fin k := ⟨0,by omega⟩
  let b : Fin k := ⟨1,by omega⟩
  let c : Fin k := ⟨2,by omega⟩
  have hab : a<b := Nat.zero_lt_succ 0
  have hbc : b<c := Nat.succ_lt_succ (Nat.zero_lt_succ 0)
  have he : π '' Set.Icc a b = Set.Icc (π a) (π b) := by
    ext z
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨hm.monotone hx.1,hm.monotone hx.2⟩
    · intro hz
      refine ⟨π.symm z,⟨?_,?_⟩,π.apply_symm_apply z⟩
      · apply hm.le_iff_le.mp
        simpa using hz.1
      · apply hm.le_iff_le.mp
        simpa using hz.2
  have hu := hs (Set.Icc a b) Set.ordConnected_Icc
    (by rw [he]; exact Set.ordConnected_Icc)
    ⟨a,⟨le_rfl,hab.le⟩,b,⟨hab.le,le_rfl⟩,hab.ne⟩
  have hc : c ∈ Set.Icc a b := by rw [hu]; exact Set.mem_univ c
  exact (not_le_of_gt hbc) hc.2

theorem simple_not_strictAnti {π : Equiv.Perm (Fin k)} (hs : Simple π) (hk : 3 ≤ k) :
    ¬StrictAnti π := by
  intro hm
  let a : Fin k := ⟨0,by omega⟩
  let b : Fin k := ⟨1,by omega⟩
  let c : Fin k := ⟨2,by omega⟩
  have hab : a<b := Nat.zero_lt_succ 0
  have hbc : b<c := Nat.succ_lt_succ (Nat.zero_lt_succ 0)
  have he : π '' Set.Icc a b = Set.Icc (π b) (π a) := by
    ext z
    constructor
    · rintro ⟨x,hx,rfl⟩
      exact ⟨hm.antitone hx.2,hm.antitone hx.1⟩
    · intro hz
      refine ⟨π.symm z,⟨?_,?_⟩,π.apply_symm_apply z⟩
      · by_contra! h
        have hh := hm h
        rw [π.apply_symm_apply] at hh
        exact (not_lt_of_ge hz.2) hh
      · by_contra! h
        have hh := hm h
        rw [π.apply_symm_apply] at hh
        exact (not_lt_of_ge hz.1) hh
  have hu := hs (Set.Icc a b) Set.ordConnected_Icc
    (by rw [he]; exact Set.ordConnected_Icc)
    ⟨a,⟨le_rfl,hab.le⟩,b,⟨hab.le,le_rfl⟩,hab.ne⟩
  have hc : c ∈ Set.Icc a b := by rw [hu]; exact Set.mem_univ c
  exact (not_le_of_gt hbc) hc.2

theorem selector_empty_of_monotone {π : Equiv.Perm (Fin k)}
    (hs : Simple π) (hk : 3 ≤ k) (α : Equiv.Perm (Fin r))
    (hm : StrictMono α ∨ StrictAnti α) : IsEmpty (Selector π α) := by
  constructor
  intro y
  rcases hm with hm|hm
  · apply simple_not_strictMono hs hk
    intro i j hij
    exact (y.property.2 i j).mpr (hm (y.property.1 hij))
  · apply simple_not_strictAnti hs hk
    intro i j hij
    exact (y.property.2 j i).mpr (hm (y.property.1 hij))

def Tree.nonmonotoneWeight (π : Equiv.Perm (Fin k)) : Tree → ℕ
  | .leaf => 0
  | .node _ α child =>
      (∑ i, (child i).nonmonotoneWeight π) +
        if StrictMono α ∨ StrictAnti α then 0 else
          ∑ y : Selector π α, ∏ i : Fin k, ((child (y.val i)).eval).1

theorem Tree.weight_nonmonotone (π : Equiv.Perm (Fin k)) (hs : Simple π) (hk : 3 ≤ k)
    (T : Tree) : T.weight π = T.nonmonotoneWeight π := by
  classical
  induction T with
  | leaf => rfl
  | node r α child IH =>
    simp only [Tree.weight,Tree.nonmonotoneWeight]
    simp_rw [IH]
    split_ifs with h
    · rw [add_zero]
      have he := selector_empty_of_monotone hs hk α h
      apply add_eq_left.mpr
      exact Finset.sum_eq_zero (fun y _ => (he.false y).elim)
    · rfl

theorem Tree.simple_pattern_sum (π : Equiv.Perm (Fin k)) (hs : Simple π)
    (hk : 3 ≤ k) (T : Tree) :
    Fintype.card (Selector π T.eval.2) = T.nonmonotoneWeight π :=
  (Tree.occurrence_count π hs (by omega) T).trans (Tree.weight_nonmonotone π hs hk T)

end SimpleInflation

#print axioms SimpleInflation.pos_child_mono
#print axioms SimpleInflation.val_child_mono
#print axioms SimpleInflation.child_fiber_interval
#print axioms SimpleInflation.child_rank_fiber_interval
#print axioms SimpleInflation.simple_child_dichotomy
#print axioms SimpleInflation.cross_count
#print axioms SimpleInflation.joinOcc_injective
#print axioms SimpleInflation.joinOcc_surjective
#print axioms SimpleInflation.root_occurrence_count
#print axioms SimpleInflation.lex_card
#print axioms SimpleInflation.posRank_lt
#print axioms SimpleInflation.valueLeaf_posLT
#print axioms SimpleInflation.valRank_lt
#print axioms SimpleInflation.inflation_occurrence_count
#print axioms SimpleInflation.leaf_count
#print axioms SimpleInflation.Tree.occurrence_count
#print axioms SimpleInflation.simple_not_strictMono
#print axioms SimpleInflation.simple_not_strictAnti
#print axioms SimpleInflation.selector_empty_of_monotone
#print axioms SimpleInflation.Tree.weight_nonmonotone
#print axioms SimpleInflation.Tree.simple_pattern_sum
