import KeyBill

namespace Compact.Inside
open List Engine Jump
abbrev Real (f : Tail) := ∃ s, f=qty s

def want (T : Int) (t : Code) (f : Tail) :=
  ∃ s, f=qty s ∧ someRoute T (view T t) 0 s

theorem asBag (T : Int) (t : Code) (s : Bag) :
    want T t (qty s) ↔ someRoute T (view T t) 0 s := by
  refine ⟨?_,fun h => ⟨_,rfl,h⟩⟩
  rintro ⟨v,e,i,p,a,k⟩
  obtain ⟨X,_,u⟩ := demand p.2
  exact ⟨i,p,a,(u _ _).mpr (e.symm ▸ (u _ _).mp k : Fits (qty X) (qty s))⟩

def debit (f : Tail) (l m : Int) : Tail :=
  let v := f l-m
  fun t => if t ≤ l then f t-m else min (f t) v

theorem greedy {X S : Bag} {l : Int} {m : Nat}
    (p : Pay true (replicate m l) X S) : debit (qty X) l m = qty S := by
  funext t
  obtain ⟨u,z,h,e⟩ := pay_rem p t
  rw [constant_qty] at e
  have k (x : Int) (b : x ≤ t) := u x b
  have w := k t (by omega)
  rw [constant_qty] at w
  have := anti X z t h
  simp only [debit]
  split
  · split at w <;> split at e <;> omega
  · have a := k l (by omega)
    have := anti X z l
    rw [constant_qty,if_pos (Int.le_refl _)] at a
    split at w <;> split at e <;> omega

theorem payRoute (T : Int) (t : Code) (i : Nat) (B R S : Bag) (p : Pay true B R S) :
    useSide T false B R (someRoute T (view T t) i) ↔ want T t (qty S) := by
  rw [asBag,←(sameTree _ _).ok i 0,←enter]
  unfold someRoute
  refine exists_congr fun k => exists_congr fun z => and_congr_right fun _ => ?_
  obtain ⟨X,_,u⟩ := demand z.2
  simp only [grow,extend,Bool.false_eq_true,if_false,Run,u,paid_then]
  have e := all_future p X
  rw [pay_iff,pay_iff] at e
  exact e

def charge : Bag → Tail → Option Tail
| [],f => some f
| x::s,f => if f x ≥ 1 then charge s (debit f x 1) else none

theorem charged (s R : Bag) :
    (charge s (qty R)=none ∧ ¬Fits (qty s) (qty R)) ∨
     ∃ S, Pay true s R S ∧ charge s (qty R)=some (qty S) := by
  induction s generalizing R with
  | nil => exact .inr ⟨R,.done _,rfl⟩
  | cons x s ih =>
    rw [charge]
    split
    · next h =>
      obtain ⟨y,u,v,w⟩ := select (s:=R) (x:=x) (by omega)
      have d : Pay true (replicate 1 x) R u := .use v w.1 (fun _ => w) (.done _)
      rw [show debit (qty R) x 1=qty u from greedy d]
      rcases ih u with ⟨a,b⟩|⟨S,p,k⟩
      · exact .inl ⟨a,fun g => b ((Compact.advance v w).mp g)⟩
      · exact .inr ⟨S,.use v w.1 (fun _ => w) p,k⟩
    · next h =>
      refine .inl ⟨rfl,fun f => ?_⟩
      have := f x
      rw [qty,if_pos (Int.le_refl _)] at this
      have := nonneg s x;omega

def move (d : Bool) (T : Int) (B : Bag) (f : Tail) : Option Tail :=
  if d then some (fun t => qty (offers T B) t + f t) else charge B f

def via (T : Int) (t : Code) : Option Tail → Prop
| none => False
| some v => want T t v

theorem moved (d : Bool) (T : Int) (B R : Bag) (t : Code) (i : Nat) :
    (useSide T d B R (someRoute T (view T t) i) ↔ via T t (move d T B (qty R))) ∧
      ∀ f, move d T B (qty R)=some f → Real f := by
  cases d
  · simp only [move,Bool.false_eq_true,if_false]
    rcases charged B R with ⟨a,b⟩|⟨S,p,k⟩
    · rw [a]
      exact ⟨⟨fun ⟨_,h,_⟩ => b (necessary h),False.elim⟩,by simp⟩
    · rw [k];exact ⟨payRoute _ _ _ _ _ _ p,by rintro _ e;cases e;exact ⟨_,rfl⟩⟩
  · have e : (fun t => qty (offers T B) t + qty R t)=qty (offers T B++R) :=
      funext fun _ => (qplus ..).symm
    simp only [useSide,move,if_true,e,via,asBag]
    exact ⟨(sameTree _ _).ok i 0 _,by rintro _ h;cases h;exact ⟨_,rfl⟩⟩
end Compact.Inside
#print axioms Compact.Inside.moved
