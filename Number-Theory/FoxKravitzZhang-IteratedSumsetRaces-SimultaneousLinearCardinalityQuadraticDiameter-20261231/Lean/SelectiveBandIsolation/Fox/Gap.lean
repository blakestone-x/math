import Mathlib.Tactic
import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Nat.Sqrt

namespace Fox
open scoped Pointwise BigOperators
def shift (d : ℕ) (S : Finset ℕ) := S.image (d+·)
def interval (d : ℕ) := Finset.Icc 0 d

@[simp] theorem mem_interval {d x : ℕ} : x∈interval d ↔ x≤d := by simp [interval]
theorem mem_shift {d x : ℕ} {S : Finset ℕ} : x∈shift d S ↔ ∃ y∈S,d+y=x := by simp [shift]
@[simp] theorem card_shift (d : ℕ) (S : Finset ℕ) : (shift d S).card=S.card := by
  apply Finset.card_image_of_injective
  exact fun _ _ h => Nat.add_left_cancel h
@[simp] theorem card_interval (d : ℕ) : (interval d).card=d+1 := by simp [interval]
theorem shift_union (d : ℕ) (S T : Finset ℕ) : shift d (S∪T)=shift d S∪shift d T := by simp [shift,Finset.image_union]
theorem shift_add (d : ℕ) (S T : Finset ℕ) : shift d (S+T)=shift d S+T := by
  ext x
  simp only [mem_shift,Finset.mem_add]
  constructor
  · rintro ⟨_,⟨a,ha,b,hb,rfl⟩,rfl⟩
    exact ⟨d+a,⟨a,ha,rfl⟩,b,hb,by omega⟩
  · rintro ⟨_,⟨a,ha,rfl⟩,b,hb,rfl⟩
    exact ⟨a+b,⟨a,ha,b,hb,rfl⟩,by omega⟩
theorem interval_add (a b : ℕ) : interval a+interval b=interval (a+b) := by
  ext x; simp only [Finset.mem_add,mem_interval]
  constructor
  · rintro ⟨u,hu,v,hv,rfl⟩; omega
  · intro hx
    refine ⟨min x a,by omega,x-min x a,by omega,by omega⟩
def walk : List ℕ → Finset ℕ
| [] => {0}
| d::l => insert 0 (shift d (walk l))

@[simp] theorem zero_walk (l : List ℕ) : 0∈walk l := by cases l <;> simp [walk]
theorem walk_bound (l : List ℕ) : ∀ x∈walk l,x≤l.sum := by
  induction l with
  | nil => simp [walk]
  | cons d l ih =>
    intro x hx
    simp only [walk,Finset.mem_insert,mem_shift,List.sum_cons] at hx ⊢
    rcases hx with rfl | ⟨y,hy,rfl⟩
    · omega
    · have := ih y hy; omega
theorem walk_top (l : List ℕ) : l.sum∈walk l := by
  induction l with
  | nil => simp [walk]
  | cons d l ih =>
    simp only [List.sum_cons,walk,Finset.mem_insert,mem_shift]
    exact Or.inr ⟨l.sum,ih,rfl⟩
theorem walk_card_le (l : List ℕ) : (walk l).card≤l.length+1 := by
  induction l with
  | nil => simp [walk]
  | cons d l ih =>
    calc
      _ ≤ (shift d (walk l)).card+1 := Finset.card_insert_le _ _
      _ ≤ _ := by simp; omega

def dilate (h : ℕ) (S : Finset ℕ) := interval (h-1)+S
theorem mem_dilate {h x : ℕ} {S : Finset ℕ} : x∈dilate h S ↔ ∃ s∈S,s≤x ∧ x≤s+(h-1) := by
  simp only [dilate,Finset.mem_add,mem_interval]
  constructor
  · rintro ⟨a,ha,b,hb,rfl⟩; exact ⟨b,hb,by omega,by omega⟩
  · rintro ⟨s,hs,h1,h2⟩; exact ⟨x-s,by omega,s,hs,by omega⟩
theorem dilate_walk_cons (h d : ℕ) (l : List ℕ) :
    dilate h (walk (d::l))=interval (h-1)∪shift d (dilate h (walk l)) := by
  ext x
  simp only [mem_dilate,walk,Finset.mem_insert,mem_shift,Finset.mem_union,mem_interval]
  constructor
  · rintro ⟨s,rfl|⟨y,hy,rfl⟩,h1,h2⟩
    · exact Or.inl (by omega)
    · exact Or.inr ⟨x-d,⟨y,hy,by omega,by omega⟩,by omega⟩
  · rintro (hx|⟨v,⟨y,hy,h1,h2⟩,rfl⟩)
    · exact ⟨0,Or.inl rfl,by omega,by omega⟩
    · exact ⟨d+y,Or.inr ⟨y,hy,rfl⟩,by omega,by omega⟩
theorem dilate_inter (h d : ℕ) (l : List ℕ) :
    interval (h-1)∩shift d (dilate h (walk l))=Finset.Icc d (h-1) := by
  ext x; simp only [Finset.mem_inter,mem_interval,mem_shift,mem_dilate,Finset.mem_Icc]
  constructor
  · rintro ⟨hx,y,⟨s,hs,h1,h2⟩,rfl⟩; omega
  · rintro ⟨h1,h2⟩
    exact ⟨h2,x-d,⟨0,zero_walk _,by omega,by omega⟩,by omega⟩
theorem dilate_walk_card (h : ℕ) (hh : 0<h) (l : List ℕ) :
    (dilate h (walk l)).card=h+(l.map (min h)).sum := by
  induction l with
  | nil =>
    have he : dilate h (walk [])=interval (h-1) := by ext x; simp [mem_dilate,walk]
    rw [he]; simp; omega
  | cons d l ih =>
    rw [dilate_walk_cons]
    have hc := Finset.card_union_add_card_inter (interval (h-1)) (shift d (dilate h (walk l)))
    rw [dilate_inter,card_shift,card_interval,Nat.card_Icc,ih] at hc
    simp only [List.map_cons,List.sum_cons]
    omega

theorem dilate_walk_full (h : ℕ) (hh : 0<h) (l : List ℕ) (hd : ∀ d∈l,d≤h) :
    dilate h (walk l)=interval (l.sum+(h-1)) := by
  induction l with
  | nil => ext x; simp [mem_dilate,walk]
  | cons d l ih =>
    rw [dilate_walk_cons,ih (fun x hx => hd x (by simp [hx]))]
    have hd' := hd d (by simp)
    ext x; simp only [Finset.mem_union,mem_interval,mem_shift,List.sum_cons]
    constructor
    · rintro (hx|⟨y,hy,rfl⟩) <;> omega
    · intro hx
      by_cases hs : x≤h-1
      · exact Or.inl hs
      · exact Or.inr ⟨x-d,by omega,by omega⟩

#print axioms Fox.mem_interval
#print axioms Fox.mem_shift
#print axioms Fox.card_shift
#print axioms Fox.card_interval
#print axioms Fox.shift_union
#print axioms Fox.shift_add
#print axioms Fox.interval_add
#print axioms Fox.zero_walk
#print axioms Fox.walk_bound
#print axioms Fox.walk_top
#print axioms Fox.walk_card_le
#print axioms Fox.mem_dilate
#print axioms Fox.dilate_walk_cons
#print axioms Fox.dilate_inter
#print axioms Fox.dilate_walk_card
#print axioms Fox.dilate_walk_full

end Fox
