import Span
import Tournament

namespace FixedInversion
open Finset
open scoped BigOperators
variable {V : Type*} [Fintype V] [LinearOrder V]

def flipSum (L : List (Finset V)) : Flip V := (L.map clique).sum

def seqSubmodule (p : ℕ) : Submodule (ZMod 2) (Flip V) where
  carrier := {f | ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ flipSum L=f}
  zero_mem' := ⟨[],by simp [flipSum]⟩
  add_mem' := by
    intro a b ha hb
    obtain ⟨L,hL,rfl⟩ := ha
    obtain ⟨M,hM,rfl⟩ := hb
    refine ⟨L++M,?_,by simp [flipSum]⟩
    intro S hS
    rcases List.mem_append.mp hS with h|h
    · exact hL S h
    · exact hM S h
  smul_mem' := by
    intro a b hb
    have h : a=0 ∨ a=1 := by fin_cases a <;> (first | exact Or.inl rfl | exact Or.inr rfl)
    rcases h with rfl|rfl
    · rw [zero_smul]
      exact ⟨[],by simp [flipSum]⟩
    · rwa [one_smul]

omit [Fintype V] in
theorem span_sequence (p : ℕ) (f : Flip V) (hf : f ∈ pspan p) :
    ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ flipSum L=f := by
  have h : pspan (V:=V) p ≤ seqSubmodule p := by
    apply Submodule.span_le.mpr
    intro x hx
    obtain ⟨S,hS,rfl⟩ := hx
    exact ⟨[S],by simp [hS,flipSum]⟩
  exact h hf

structure Directed (V : Type*) where
  arc : V→V→Bool
  loopless : ∀ x, arc x x=false

def edgeOf (x y : V) (h : x≠y) : Edge V :=
  if h' : x<y then ⟨(x,y),h'⟩ else ⟨(y,x),lt_of_le_of_ne (le_of_not_gt h') (Ne.symm h)⟩

omit [Fintype V] in
theorem edgeOf_symm (x y : V) (h : x≠y) : edgeOf x y h = edgeOf y x (Ne.symm h) := by
  unfold edgeOf
  split_ifs <;> first | rfl | (exfalso; order)

omit [Fintype V] in
theorem edgeOf_sorted (e : Edge V) : edgeOf e.val.1 e.val.2 (ne_of_lt e.property) = e := by
  simp [edgeOf,e.property]

def Directed.applyFlip (D : Directed V) (f : Flip V) : Directed V where
  arc x y := if h : x=y then false else
    if f (edgeOf x y h)=1 then D.arc y x else D.arc x y
  loopless := by intro x; simp

def Directed.invert (D : Directed V) (S : Finset V) : Directed V where
  arc x y := if x∈S ∧ y∈S then D.arc y x else D.arc x y
  loopless := by intro x; split <;> exact D.loopless x

def Directed.execute (D : Directed V) : List (Finset V)→Directed V
| [] => D
| S::L => (D.invert S).execute L

omit [Fintype V] [LinearOrder V] in
theorem directed_ext (D T : Directed V) (h : ∀ x y, D.arc x y=T.arc x y) : D=T := by
  cases D; cases T
  congr
  funext x y
  exact h x y

omit [Fintype V] in
theorem apply_zero (D : Directed V) : D.applyFlip 0=D := by
  apply directed_ext
  intro x y
  by_cases h : x=y
  · subst y; simp [Directed.applyFlip,D.loopless]
  · simp [Directed.applyFlip,h]

omit [Fintype V] in
theorem apply_add (D : Directed V) (f g : Flip V) :
    (D.applyFlip f).applyFlip g=D.applyFlip (f+g) := by
  apply directed_ext
  intro x y
  by_cases h : x=y
  · subst y; simp [Directed.applyFlip]
  · have h' := Ne.symm h
    have he := edgeOf_symm x y h
    simp only [Directed.applyFlip,h,h',←he,Pi.add_apply]
    let e := edgeOf x y h
    change (if g e=1 then (if f e=1 then D.arc x y else D.arc y x)
      else (if f e=1 then D.arc y x else D.arc x y)) =
      (if f e+g e=1 then D.arc y x else D.arc x y)
    have hf : f e=0 ∨ f e=1 := by generalize f e = a; fin_cases a <;> (first | exact Or.inl rfl | exact Or.inr rfl)
    have hg : g e=0 ∨ g e=1 := by generalize g e = a; fin_cases a <;> (first | exact Or.inl rfl | exact Or.inr rfl)
    rcases hf with hf|hf <;> rcases hg with hg|hg <;> simp [hf,hg,show (1+1:ZMod 2)=0 by decide]

omit [Fintype V] in
theorem clique_edge (S : Finset V) (x y : V) (h : x≠y) :
    clique S (edgeOf x y h)=1 ↔ x∈S ∧ y∈S := by
  unfold edgeOf
  split_ifs <;> by_cases hx : x∈S <;> by_cases hy : y∈S <;> simp [clique,ind,hx,hy]

omit [Fintype V] in
theorem apply_clique (D : Directed V) (S : Finset V) : D.applyFlip (clique S)=D.invert S := by
  apply directed_ext
  intro x y
  by_cases h : x=y
  · subst y; simp [Directed.applyFlip,Directed.invert,D.loopless]
  · simp [Directed.applyFlip,Directed.invert,h,clique_edge]

omit [Fintype V] in
theorem execute_flip (D : Directed V) (L : List (Finset V)) :
    D.execute L=D.applyFlip (flipSum L) := by
  induction L generalizing D with
  | nil => exact (apply_zero D).symm
  | cons S L ih =>
    change (D.invert S).execute L = D.applyFlip (flipSum (S::L))
    rw [ih,←apply_clique,apply_add]
    rfl

def Compatible (D T : Directed V) :=
  ∀ x y, (D.arc x y=T.arc x y ∧ D.arc y x=T.arc y x) ∨
         (D.arc x y=T.arc y x ∧ D.arc y x=T.arc x y)

def desiredFlip (D T : Directed V) : Flip V := fun e =>
  if D.arc e.val.1 e.val.2=T.arc e.val.1 e.val.2 then 0 else 1

omit [Fintype V] in
theorem compatible_apply (D T : Directed V) (h : Compatible D T) :
    D.applyFlip (desiredFlip D T)=T := by
  apply directed_ext
  intro x y
  by_cases he : x=y
  · subst y; simp [Directed.applyFlip,T.loopless]
  · simp only [Directed.applyFlip,he,desiredFlip]
    have hx := h x y
    unfold edgeOf
    split_ifs <;> rcases hx with ⟨h1,h2⟩|⟨h1,h2⟩ <;> simp_all

omit [Fintype V] in
theorem inactive_toggle (D : Directed V) (f : Flip V) (e0 : Edge V)
    (h0 : D.arc e0.val.1 e0.val.2=D.arc e0.val.2 e0.val.1) (a : ZMod 2) :
    D.applyFlip (f+a • basisUnit e0)=D.applyFlip f := by
  apply directed_ext
  intro x y
  by_cases h : x=y
  · subst y; simp [Directed.applyFlip]
  · simp only [Directed.applyFlip,h,Pi.add_apply,Pi.smul_apply,basisUnit]
    by_cases he : e0=edgeOf x y h
    · have hxy : D.arc x y=D.arc y x := by
        rw [he] at h0
        unfold edgeOf at h0
        split_ifs at h0 <;> tauto
      simp [he,hxy]
    · simp [he]

theorem basis_sum (e0 : Edge V) : ∑ e, (basisUnit e0) e = 1 := by
  simp [basisUnit]

theorem even_target_reachable (D T : Directed V) (p : ℕ) (hp : 2≤p) (hpe : p%2=0)
    (hn : p+2≤Fintype.card V) (hc : Compatible D T) (hpar : ∑ e, desiredFlip D T e=0) :
    ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ D.execute L=T := by
  obtain ⟨L,hL,hf⟩ := span_sequence p _ (even_span p hp hpe hn (desiredFlip D T) hpar)
  exact ⟨L,hL,by rw [execute_flip,hf,compatible_apply D T hc]⟩

theorem inactive_target_reachable (D T : Directed V) (p : ℕ) (hp : 2≤p) (hpe : p%2=0)
    (hn : p+2≤Fintype.card V) (hc : Compatible D T) (e0 : Edge V)
    (h0 : D.arc e0.val.1 e0.val.2=D.arc e0.val.2 e0.val.1) :
    ∃ L : List (Finset V), (∀ S ∈ L, S.card=p) ∧ D.execute L=T := by
  let f := desiredFlip D T
  let a := ∑ e, f e
  have hpar : ∑ e, (f+a • basisUnit e0) e = 0 := by
    simp only [Pi.add_apply,Pi.smul_apply,sum_add_distrib,smul_eq_mul,←mul_sum,basis_sum,mul_one]
    change a+a=0
    rw [←two_mul,show (2:ZMod 2)=0 by decide,zero_mul]
  obtain ⟨L,hL,hf⟩ := span_sequence p _ (even_span p hp hpe hn _ hpar)
  refine ⟨L,hL,?_⟩
  rw [execute_flip,hf,inactive_toggle D f e0 h0 a]
  exact compatible_apply D T hc

#print axioms flipSum
#print axioms seqSubmodule
#print axioms span_sequence
#print axioms Directed
#print axioms edgeOf
#print axioms edgeOf_symm
#print axioms edgeOf_sorted
#print axioms Directed.applyFlip
#print axioms Directed.invert
#print axioms Directed.execute
#print axioms directed_ext
#print axioms apply_zero
#print axioms apply_add
#print axioms clique_edge
#print axioms apply_clique
#print axioms execute_flip
#print axioms Compatible
#print axioms desiredFlip
#print axioms compatible_apply
#print axioms inactive_toggle
#print axioms basis_sum
#print axioms even_target_reachable
#print axioms inactive_target_reachable
#print axioms Directed.mk
#print axioms Directed.arc
#print axioms Directed.loopless

end FixedInversion
