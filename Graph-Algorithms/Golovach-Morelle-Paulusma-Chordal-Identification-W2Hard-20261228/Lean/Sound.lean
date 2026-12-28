import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Push

namespace ChordalId
open Finset
variable {U J B : Type*} [Fintype U] [DecidableEq U] [Fintype J] [DecidableEq J] [Fintype B] [DecidableEq B]

abbrev V (U J : Type*) (L : ℕ) := Option U ⊕ (J × Fin L × Fin 3)
def g {L : ℕ} : V U J L := Sum.inl none
def u {L : ℕ} (x : U) : V U J L := Sum.inl (some x)
def a {L : ℕ} (j : J) (l : Fin L) : V U J L := Sum.inr (j,l,0)
def b {L : ℕ} (j : J) (l : Fin L) : V U J L := Sum.inr (j,l,1)
def c {L : ℕ} (j : J) (l : Fin L) : V U J L := Sum.inr (j,l,2)

def Adj {L : ℕ} (S : J → Finset U) : V U J L → V U J L → Prop
| .inl x, .inl y => x ≠ y
| .inl none, .inr (_,_,i) => i ≠ 2
| .inr (_,_,i), .inl none => i ≠ 2
| .inl (some x), .inr (j,_,i) => i = 2 ∧ x ∈ S j
| .inr (j,_,i), .inl (some x) => i = 2 ∧ x ∈ S j
| .inr (j,l,i), .inr (j',l',i') => j = j' ∧ l = l' ∧ ((i = 2 ∧ i' ≠ 2) ∨ (i ≠ 2 ∧ i' = 2))

def QAdj {L : ℕ} (S : J → Finset U) (f : V U J L → B) (x y : B) : Prop :=
  x ≠ y ∧ ∃ v w, f v = x ∧ f w = y ∧ Adj S v w

def fiber {A : Type*} [Fintype A] (f : A → B) (y : B) : Finset A :=
  univ.filter (fun x => f x = y)
def touched {A : Type*} [Fintype A] (f : A → B) : Finset A :=
  univ.filter (fun x => 1 < (fiber f (f x)).card)
def cost {A : Type*} [Fintype A] (f : A → B) : ℕ :=
  ∑ y ∈ univ.image f, ((fiber f y).card - 1)

omit [Fintype B] in
theorem mem_fiber {A : Type*} [Fintype A] (f : A → B) (x : A) (y : B) :
  x ∈ fiber f y ↔ f x = y := by simp [fiber]

omit [Fintype B] in
theorem untouched_unique {A : Type*} [Fintype A] (f : A → B) {x y : A}
    (hx : x ∉ touched f) (h : f y = f x) : y = x := by
  classical
  have hc : (fiber f (f x)).card ≤ 1 := by simpa [touched] using hx
  exact Finset.card_le_one.mp hc y (by simpa [mem_fiber] using h) x (by simp [mem_fiber])

omit [Fintype B] in
theorem touched_bound {A : Type*} [Fintype A] (f : A → B) :
    (touched f).card ≤ 2 * cost f := by
  classical
  rw [Finset.card_eq_sum_card_fiberwise (f := f) (t := univ.image f) (fun x _ => mem_image_of_mem f (mem_univ x))]
  unfold cost
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro y hy
  by_cases h : 1 < (fiber f y).card
  · have hs : ((touched f).filter fun x => f x = y) ⊆ fiber f y := by
      intro x hx
      simp only [mem_filter] at hx
      simpa [mem_fiber] using hx.2
    have hh := card_le_card hs
    omega
  · have hz : (touched f).filter (fun x => f x = y) = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      simp only [mem_filter, touched, mem_univ, true_and] at hx
      rw [hx.2] at hx
      exact h hx.1
    simp [hz]

omit [Fintype B] in
theorem fiber_cost {A : Type*} [Fintype A] (f : A → B) (x : A) :
    (fiber f (f x)).card - 1 ≤ cost f := by
  classical
  exact single_le_sum (f := fun y => (fiber f y).card - 1)
    (fun _ _ => Nat.zero_le _) (mem_image_of_mem f (mem_univ x))

def NoC4 (R : B → B → Prop) : Prop :=
  ∀ w x y z, w ≠ x → w ≠ y → w ≠ z → x ≠ y → x ≠ z → y ≠ z →
    R w x → R x y → R y z → R z w → R w y ∨ R x z

omit [Fintype B] in
theorem untouched_triple {L : ℕ} (f : V U J L → B) (j : J) (h : (touched f).card < L) :
    ∃ l : Fin L, a j l ∉ touched f ∧ b j l ∉ touched f ∧ c j l ∉ touched f := by
  classical
  by_contra hn
  push Not at hn
  let pick : Fin L → V U J L := fun l => if a j l ∈ touched f then a j l
    else if b j l ∈ touched f then b j l else c j l
  have hm (l : Fin L) : pick l ∈ touched f := by
    dsimp [pick]
    split_ifs with ha hb
    · exact ha
    · exact hb
    · exact hn l ha hb
  have hp (l : Fin L) : ∃ i : Fin 3, pick l = Sum.inr (j,l,i) := by
    dsimp [pick]
    split_ifs <;> first | exact ⟨0,rfl⟩ | exact ⟨1,rfl⟩ | exact ⟨2,rfl⟩
  have hi : Function.Injective pick := by
    intro l l' he
    obtain ⟨i,hi⟩ := hp l
    obtain ⟨i',hi'⟩ := hp l'
    rw [hi,hi'] at he
    exact congrArg (fun t : J × Fin L × Fin 3 => t.2.1) (Sum.inr.inj he)
  have hcard := card_le_card (show univ.image pick ⊆ touched f from by
    intro v hv
    obtain ⟨l,_,rfl⟩ := mem_image.mp hv
    exact hm l)
  rw [card_image_of_injective _ hi, card_univ, Fintype.card_fin] at hcard
  omega

def extract {L : ℕ} (f : V U J L → B) : Finset U :=
  univ.filter (fun x => f (u x) = f g)

omit [Fintype B] in
theorem extract_size {L : ℕ} (f : V U J L → B) : (extract f).card ≤ cost f := by
  classical
  have hu : (extract f).image (u (J:=J) (L:=L)) ⊆ (fiber f (f g)).erase g := by
    intro x hx
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hx
    simp [u,g,mem_fiber]
    simpa [extract] using hv
  have hc := card_le_card hu
  rw [card_image_of_injective _ (by intro x y h; simpa [u] using h),
      card_erase_of_mem (show g ∈ fiber f (f g) by simp [mem_fiber])] at hc
  exact hc.trans (fiber_cost f g)

omit [Fintype B] in
theorem soundness {L k : ℕ} (S : J → Finset U) (f : V U J L → B)
    (hb : cost f ≤ k) (hL : 2*k < L) (hch : NoC4 (QAdj S f)) :
    (extract f).card ≤ k ∧ ∀ j, ∃ x ∈ extract f, x ∈ S j := by
  classical
  refine ⟨(extract_size f).trans hb, ?_⟩
  intro j
  obtain ⟨l,ha,hb',hc⟩ := untouched_triple f j (by have := touched_bound f; omega)
  have distinct (v w : V U J L) (hw : w ∉ touched f) (h : v ≠ w) : f v ≠ f w :=
    fun he => h (untouched_unique f hw he)
  have hga : f g ≠ f (a j l) := distinct _ _ ha (by simp [g,a])
  have hgb : f g ≠ f (b j l) := distinct _ _ hb' (by simp [g,b])
  have hgc : f g ≠ f (c j l) := distinct _ _ hc (by simp [g,c])
  have hab : f (a j l) ≠ f (b j l) := distinct _ _ hb' (by simp [a,b])
  have hac : f (a j l) ≠ f (c j l) := distinct _ _ hc (by simp [a,c])
  have hcb : f (c j l) ≠ f (b j l) := distinct _ _ hb' (by simp [c,b])
  have h1 : QAdj S f (f g) (f (a j l)) :=
    ⟨hga,g,a j l,rfl,rfl,by simp [Adj,g,a]⟩
  have h2 : QAdj S f (f (a j l)) (f (c j l)) :=
    ⟨hac,a j l,c j l,rfl,rfl,by simp [Adj,a,c]⟩
  have h3 : QAdj S f (f (c j l)) (f (b j l)) :=
    ⟨hcb,c j l,b j l,rfl,rfl,by simp [Adj,b,c]⟩
  have h4 : QAdj S f (f (b j l)) (f g) :=
    ⟨hgb.symm,b j l,g,rfl,rfl,by simp [Adj,b,g]⟩
  rcases hch _ _ _ _ hga hgc hgb hac hab hcb h1 h2 h3 h4 with h | h
  · obtain ⟨_,v,w,hv,hw,hvw⟩ := h
    have hw' := untouched_unique f hc hw
    subst w
    cases v with
    | inl o =>
      cases o with
      | none => simp [Adj,c] at hvw
      | some x =>
        exact ⟨x,by simp [extract,u,hv],by simpa [Adj,c] using hvw⟩
    | inr p =>
      obtain ⟨j',l',i'⟩ := p
      simp [Adj,c] at hvw
      obtain ⟨rfl,rfl,hi⟩ := hvw
      fin_cases i'
      · exact (hga (by simpa [a] using hv.symm)).elim
      · exact (hgb (by simpa [b] using hv.symm)).elim
      · exact (hi rfl).elim
  · obtain ⟨_,v,w,hv,hw,hvw⟩ := h
    have hv' := untouched_unique f ha hv
    have hw' := untouched_unique f hb' hw
    subst v; subst w
    simp [Adj,a,b] at hvw

#print axioms V
#print axioms g
#print axioms u
#print axioms a
#print axioms b
#print axioms c
#print axioms Adj
#print axioms QAdj
#print axioms fiber
#print axioms touched
#print axioms cost
#print axioms mem_fiber
#print axioms untouched_unique
#print axioms touched_bound
#print axioms fiber_cost
#print axioms NoC4
#print axioms untouched_triple
#print axioms extract
#print axioms extract_size
#print axioms soundness

end ChordalId
