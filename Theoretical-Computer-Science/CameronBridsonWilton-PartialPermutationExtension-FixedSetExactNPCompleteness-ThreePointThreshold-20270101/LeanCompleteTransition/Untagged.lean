import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
namespace Cameron
open Equiv
inductive Untagged (n:ℕ) where
  | one
  | star (i:Fin n)
  | chord (i j:Fin n)
  deriving DecidableEq
namespace Untagged
variable {n:ℕ}
def valid : Untagged n → Prop
  | one => True
  | star _ => True
  | chord i j => i<j
def X (i:Fin n) : Equiv.Perm (Option (Fin n)) := Equiv.swap none (some i)
def perm : Untagged n → Equiv.Perm (Option (Fin n))
  | one => 1
  | star i => X i
  | chord i j => X i * X j
@[simp] theorem X_none (i:Fin n) : X i none=some i := by simp [X]
@[simp] theorem X_some (i j:Fin n) : X i (some j)=if j=i then none else some j := by
  by_cases h:j=i <;> simp [X,Equiv.swap_apply_def,h,Ne.symm]
theorem chord_none (i j:Fin n) (h:i≠j) : perm (chord i j) none=some j := by
  simp [perm,Equiv.Perm.mul_apply,X_some,Ne.symm h]
theorem chord_some (i j k:Fin n) (h:i≠j) :
    perm (chord i j) (some k) = if k=j then some i else if k=i then none else some k := by
  by_cases hkj:k=j <;> by_cases hki:k=i <;> simp [perm,Equiv.Perm.mul_apply,X_some,hkj,hki,h] at *
theorem star_perm_apply_none (i:Fin n) : perm (star i) none=some i := X_none i
theorem star_perm_apply_some (i j:Fin n) : perm (star i) (some j)=if j=i then none else some j := X_some i j
@[simp] theorem one_perm_apply (x:Option (Fin n)) : perm one x=x := rfl
theorem perm_injective_valid {a b:Untagged n} (ha:valid a) (hb:valid b) (h:perm a=perm b) : a=b := by
  cases a with
  | one =>
      cases b with
      | one => rfl
      | star j =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [star_perm_apply_none] at H
      | chord i j =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [chord_none i j (ne_of_lt hb)] at H
  | star i =>
      cases b with
      | one =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [star_perm_apply_none] at H
      | star j =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [star_perm_apply_none] at H
          subst j
          rfl
      | chord j k =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [star_perm_apply_none,chord_none j k (ne_of_lt hb)] at H
          subst k
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some i)) h
          simp [star_perm_apply_some,chord_some j i i (ne_of_lt hb)] at H
  | chord i j =>
      cases b with
      | one =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [chord_none i j (ne_of_lt ha)] at H
      | star k =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [chord_none i j (ne_of_lt ha),star_perm_apply_none] at H
          subst k
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some j)) h
          simp [chord_some i j j (ne_of_lt ha),star_perm_apply_some] at H
      | chord k l =>
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
          simp [chord_none i j (ne_of_lt ha),chord_none k l (ne_of_lt hb)] at H
          subst l
          have H:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some j)) h
          simp [chord_some i j j (ne_of_lt ha),chord_some k j j (ne_of_lt hb)] at H
          subst k
          rfl
def Table (a b c:Untagged n) : Prop :=
  (a=one∧b=c) ∨ (b=one∧a=c) ∨
  (∃ i,a=star i∧b=star i∧c=one) ∨
  (∃ i j,i<j∧a=star i∧b=star j∧c=chord i j) ∨
  (∃ i j,i<j∧a=star i∧b=chord i j∧c=star j) ∨
  (∃ i j,i<j∧a=chord i j∧b=star j∧c=star i) ∨
  (∃ i j k,i<j∧j<k∧a=chord i j∧b=chord j k∧c=chord i k)
theorem table_sound {a b c:Untagged n} (h:Table a b c) : perm a*perm b=perm c := by
  rcases h with h|h|h|h|h|h|h
  · rcases h with ⟨rfl,rfl⟩; simp [perm]
  · rcases h with ⟨rfl,rfl⟩; simp [perm]
  · rcases h with ⟨i,rfl,rfl,rfl⟩; simp [perm,X,Equiv.swap_mul_self]
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩; rfl
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩; simp [perm,←mul_assoc,X,Equiv.swap_mul_self]
  · rcases h with ⟨i,j,_,rfl,rfl,rfl⟩; simp [perm,mul_assoc,X,Equiv.swap_mul_self]
  · rcases h with ⟨i,j,k,_,_,rfl,rfl,rfl⟩
    simp only [perm]
    calc
      (X i*X j)*(X j*X k)=X i*(X j*X j)*X k := by simp only [mul_assoc]
      _=X i*X k := by simp [X,Equiv.swap_mul_self]

theorem perm_star_square (i:Fin n) : perm (star i)*perm (star i)=perm one := by simp [perm,X,Equiv.swap_mul_self]
theorem star_star_complete {i j:Fin n} {c:Untagged n} (hc:valid c)
    (h:perm (star i)*perm (star j)=perm c) : Table (star i) (star j) c := by
  by_cases hij:i=j
  · subst j
    have h' : perm one=perm c := (perm_star_square i).symm.trans h
    have he := perm_injective_valid (show valid one from trivial) hc h'
    subst c
    exact Or.inr (Or.inr (Or.inl ⟨i,rfl,rfl,rfl⟩))
  · have H0:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
    have H1:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some j)) h
    simp [Equiv.Perm.mul_apply,star_perm_apply_none,star_perm_apply_some,Ne.symm hij] at H0 H1
    cases c with
    | one => simp at H0
    | star k =>
        simp [star_perm_apply_none] at H0
        subst k
        simp [star_perm_apply_some] at H1
    | chord k l =>
        have hkl:k<l:=hc
        simp [chord_none k l (ne_of_lt hkl)] at H0
        subst l
        simp [chord_some k j j (ne_of_lt hkl)] at H1
        subst k
        exact Or.inr (Or.inr (Or.inr (Or.inl ⟨i,j,hkl,rfl,rfl,rfl⟩)))
theorem star_chord_complete {i j k:Fin n} (hjk:j<k) {c:Untagged n} (hc:valid c)
    (h:perm (star i)*perm (chord j k)=perm c) : Table (star i) (chord j k) c := by
  by_cases hij:i=j
  · subst i
    have hh : perm (star j)*perm (chord j k)=perm (star k) := by simp [perm,←mul_assoc,X,Equiv.swap_mul_self]
    have he:=perm_injective_valid (show valid (star k) from trivial) hc (hh.symm.trans h)
    subst c
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨j,k,hjk,rfl,rfl,rfl⟩))))
  have H0:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
  have H1:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some k)) h
  have H2:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some j)) h
  by_cases hik:i=k
  · subst i
    simp [Equiv.Perm.mul_apply,chord_none j k (ne_of_lt hjk),star_perm_apply_some] at H0
    simp [Equiv.Perm.mul_apply,chord_some j k k (ne_of_lt hjk),star_perm_apply_some,ne_of_lt hjk] at H1
    cases c with
    | one => simp [ne_of_lt hjk] at H1
    | star l => simp [star_perm_apply_none] at H0
    | chord l m => simp [chord_none l m (ne_of_lt (show l<m from hc))] at H0
  · simp [Equiv.Perm.mul_apply,chord_none j k (ne_of_lt hjk),star_perm_apply_some,(Ne.symm hik)] at H0
    simp [Equiv.Perm.mul_apply,chord_some j k k (ne_of_lt hjk),star_perm_apply_some,(Ne.symm hij)] at H1
    simp [Equiv.Perm.mul_apply,chord_some j k j (ne_of_lt hjk),star_perm_apply_none,ne_of_lt hjk] at H2
    cases c with
    | one => simp at H0
    | star l =>
        simp [star_perm_apply_none] at H0
        subst l
        simp [star_perm_apply_some] at H1
    | chord l m =>
        have hlm : l<m := hc
        simp [chord_none l m (ne_of_lt hlm)] at H0
        subst m
        simp [chord_some l k k (ne_of_lt hlm)] at H1
        subst l
        simp [chord_some j k j (ne_of_lt hjk),ne_of_lt hjk] at H2
theorem chord_star_complete {i j k:Fin n} (hij:i<j) {c:Untagged n} (hc:valid c)
    (h:perm (chord i j)*perm (star k)=perm c) : Table (chord i j) (star k) c := by
  by_cases hjk:j=k
  · subst k
    have hh : perm (chord i j)*perm (star j)=perm (star i) := by simp [perm,mul_assoc,X,Equiv.swap_mul_self]
    have he:=perm_injective_valid (show valid (star i) from trivial) hc (hh.symm.trans h)
    subst c
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨i,j,hij,rfl,rfl,rfl⟩)))))
  have H0:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
  have H1:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some k)) h
  have H2:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some j)) h
  simp [Equiv.Perm.mul_apply,star_perm_apply_some,chord_none i j (ne_of_lt hij)] at H1
  by_cases hik:i=k
  · subst k
    simp [Equiv.Perm.mul_apply,chord_some i j i (ne_of_lt hij),star_perm_apply_none,ne_of_lt hij] at H0
    cases c with
    | one => simp [ne_of_gt hij] at H1
    | star l => simp [star_perm_apply_none] at H0
    | chord l m => simp [chord_none l m (ne_of_lt (show l<m from hc))] at H0
  · simp [Equiv.Perm.mul_apply,chord_some i j k (ne_of_lt hij),star_perm_apply_none,(Ne.symm hjk),(Ne.symm hik)] at H0
    simp [Equiv.Perm.mul_apply,star_perm_apply_some,hjk,chord_some i j j (ne_of_lt hij)] at H2
    cases c with
    | one => simp at H0
    | star l =>
        simp [star_perm_apply_none] at H0
        subst l
        simp [star_perm_apply_some] at H1
    | chord l m =>
        have hlm:l<m:=hc
        simp [chord_none l m (ne_of_lt hlm)] at H0
        subst m
        simp [chord_some l k k (ne_of_lt hlm)] at H1
        subst l
        simp [chord_some j k j (ne_of_lt hlm),ne_of_lt hlm] at H2

theorem chord_chord_complete {i j k l:Fin n} (hij:i<j) (hkl:k<l) {c:Untagged n} (hc:valid c)
    (h:perm (chord i j)*perm (chord k l)=perm c) : Table (chord i j) (chord k l) c := by
  by_cases hjk:j=k
  · subst k
    have hh : perm (chord i j)*perm (chord j l)=perm (chord i l) := by
      simp only [perm]
      calc
        (X i*X j)*(X j*X l)=X i*(X j*X j)*X l := by simp only [mul_assoc]
        _=X i*X l := by simp [X,Equiv.swap_mul_self]
    have he:=perm_injective_valid (show valid (chord i l) from lt_trans hij hkl) hc (hh.symm.trans h)
    subst c
    exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr ⟨i,j,l,hij,hkl,rfl,rfl,rfl⟩)))))
  have H0:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p none) h
  have H1:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some l)) h
  have H2:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some k)) h
  simp [Equiv.Perm.mul_apply,chord_none k l (ne_of_lt hkl),chord_some i j l (ne_of_lt hij)] at H0
  simp [Equiv.Perm.mul_apply,chord_some k l l (ne_of_lt hkl),chord_some i j k (ne_of_lt hij),Ne.symm hjk] at H1
  simp [Equiv.Perm.mul_apply,chord_some k l k (ne_of_lt hkl),ne_of_lt hkl,chord_none i j (ne_of_lt hij)] at H2
  by_cases hli:l=i
  · subst l
    simp [ne_of_lt hij] at H0
    simp [ne_of_lt hkl,ne_of_lt hkl,Ne.symm hjk] at H1
    cases c with
    | one => simp [ne_of_lt hkl] at H1
    | star u => simp [star_perm_apply_none] at H0
    | chord u v => simp [chord_none u v (ne_of_lt (show u<v from hc))] at H0
  · by_cases hlj:l=j
    · subst l
      simp at H0
      by_cases hki:k=i
      · subst k
        simp at H1
        cases c with
        | one => simp at H0
        | star u =>
            simp [star_perm_apply_none] at H0
            subst u
            simp [star_perm_apply_some,ne_of_gt hij] at H1
        | chord u v =>
            have huv:u<v:=hc
            simp [chord_none u v (ne_of_lt huv)] at H0
            subst v
            simp [chord_some u i j (ne_of_lt huv),ne_of_gt hij] at H1
            simp [ne_of_gt (lt_trans huv hij)] at H1
      · simp [hki] at H1
        cases c with
        | one => simp at H0
        | star u =>
            simp [star_perm_apply_none] at H0
            subst u
            simp [star_perm_apply_some,ne_of_gt hij] at H1
            exact (hjk H1.symm).elim
        | chord u v =>
            have huv:u<v:=hc
            simp [chord_none u v (ne_of_lt huv)] at H0
            subst v
            have H3:=congrArg (fun p:Equiv.Perm (Option (Fin n))=>p (some i)) h
            simp [Equiv.Perm.mul_apply,chord_some k j i (ne_of_lt hkl),chord_some i j i (ne_of_lt hij),chord_some u i i (ne_of_lt huv),ne_of_lt hij,(Ne.symm hki)] at H3
    · simp [hli,hlj] at H0
      by_cases hki:k=i
      · subst k
        simp at H1
        cases c with
        | one => simp at H0
        | star u =>
            simp [star_perm_apply_none] at H0
            subst u
            simp [star_perm_apply_some,ne_of_lt hkl] at H2
            exact (hij.ne H2.symm).elim
        | chord u v =>
            have huv:u<v:=hc
            simp [chord_none u v (ne_of_lt huv)] at H0
            subst v
            simp [chord_some u l l (ne_of_lt huv)] at H1
      · simp [hki] at H1
        cases c with
        | one => simp at H0
        | star u =>
            simp [star_perm_apply_none] at H0
            subst u
            simp [star_perm_apply_some] at H1
        | chord u v =>
            have huv:u<v:=hc
            simp [chord_none u v (ne_of_lt huv)] at H0
            subst v
            simp [chord_some u l l (ne_of_lt huv)] at H1
            subst u
            simp [chord_some k l k (ne_of_lt hkl),ne_of_lt hkl] at H2
theorem table_complete {a b c:Untagged n} (ha:valid a) (hb:valid b) (hc:valid c)
    (h:perm a*perm b=perm c) : Table a b c := by
  cases a with
  | one =>
      have he:perm b=perm c:=by simpa [perm] using h
      exact Or.inl ⟨rfl,perm_injective_valid hb hc he⟩
  | star i =>
      cases b with
      | one =>
          have he:perm (star i)=perm c:=by simpa [perm] using h
          exact Or.inr (Or.inl ⟨rfl,perm_injective_valid ha hc he⟩)
      | star j => exact star_star_complete hc h
      | chord j k => exact star_chord_complete hb hc h
  | chord i j =>
      cases b with
      | one =>
          have he:perm (chord i j)=perm c:=by simpa [perm] using h
          exact Or.inr (Or.inl ⟨rfl,perm_injective_valid ha hc he⟩)
      | star k => exact chord_star_complete ha hc h
      | chord k l => exact chord_chord_complete ha hb hc h
theorem exact_table {a b c:Untagged n} (ha:valid a) (hb:valid b) (hc:valid c) :
    perm a*perm b=perm c ↔ Table a b c := ⟨table_complete ha hb hc,table_sound⟩
end Untagged
end Cameron

#print axioms Cameron.Untagged
#print axioms Cameron.Untagged.valid
#print axioms Cameron.Untagged.X
#print axioms Cameron.Untagged.perm
#print axioms Cameron.Untagged.X_none
#print axioms Cameron.Untagged.X_some
#print axioms Cameron.Untagged.chord_none
#print axioms Cameron.Untagged.chord_some
#print axioms Cameron.Untagged.star_perm_apply_none
#print axioms Cameron.Untagged.star_perm_apply_some
#print axioms Cameron.Untagged.one_perm_apply
#print axioms Cameron.Untagged.perm_injective_valid
#print axioms Cameron.Untagged.Table
#print axioms Cameron.Untagged.table_sound
#print axioms Cameron.Untagged.perm_star_square
#print axioms Cameron.Untagged.star_star_complete
#print axioms Cameron.Untagged.star_chord_complete
#print axioms Cameron.Untagged.chord_star_complete
#print axioms Cameron.Untagged.chord_chord_complete
#print axioms Cameron.Untagged.table_complete
#print axioms Cameron.Untagged.exact_table
