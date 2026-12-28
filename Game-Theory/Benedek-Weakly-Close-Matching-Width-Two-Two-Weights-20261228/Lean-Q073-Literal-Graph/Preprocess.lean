import Global

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

structure RawFormula (X J : Type*) where
  r : X → ℕ
  occur : (Σ x : X, Fin (r x)) ≃ J × Fin 3
  sign : ∀ x, Fin (r x) → Bool

abbrev Copy (F : RawFormula X J) := Σ x : X, Fin (F.r x)
abbrev Extra (F : RawFormula X J) := {y : Copy F // 2 ≤ F.r y.1}
abbrev NewClause (F : RawFormula X J) := J ⊕ Extra F

def RawFormula.sat (F : RawFormula X J) (a : X → Bool) :=
  ∀ j : J, ∃ i : Fin 3, let x := F.occur.symm (j,i)
    F.sign x.1 x.2 = a x.1

def prev (F : RawFormula X J) (y : Copy F) : Copy F :=
  ⟨y.1,(finRotate (F.r y.1)).symm y.2⟩

def next (F : RawFormula X J) (y : Copy F) : Copy F :=
  ⟨y.1,finRotate (F.r y.1) y.2⟩

omit [Fintype X] [Fintype J] in
theorem next_prev (F : RawFormula X J) (y : Copy F) : next F (prev F y) = y := by
  obtain ⟨x,j⟩ := y
  change (⟨x, (finRotate (F.r x)) ((finRotate (F.r x)).symm j)⟩ : Copy F) = ⟨x,j⟩
  rw [Equiv.apply_symm_apply]

omit [Fintype X] [Fintype J] in
theorem prev_next (F : RawFormula X J) (y : Copy F) : prev F (next F y) = y := by
  obtain ⟨x,j⟩ := y
  change (⟨x, (finRotate (F.r x)).symm ((finRotate (F.r x)) j)⟩ : Copy F) = ⟨x,j⟩
  rw [Equiv.symm_apply_apply]

def newR (F : RawFormula X J) (y : Copy F) : ℕ := if 2 ≤ F.r y.1 then 4 else 1

omit [Fintype X] [Fintype J] in
theorem newR_pos (F : RawFormula X J) (y : Copy F) : 0 < newR F y := by unfold newR; split <;> decide
omit [Fintype X] [Fintype J] in
theorem newR_le (F : RawFormula X J) (y : Copy F) : newR F y ≤ 4 := by unfold newR; split <;> decide

-- Original literal is slot 0; outgoing implication negative is slot 1;
-- incoming implication is repeated positively at slots 2 and 3.
def decodeSlot (F : RawFormula X J) (z : Σ y : Copy F, Fin (newR F y)) : NewClause F × Fin 3 :=
  if h : z.2.val = 0 then
    (Sum.inl (F.occur z.1).1,(F.occur z.1).2)
  else
    have he : 2 ≤ F.r z.1.1 := by
      have := z.2.isLt
      unfold newR at this
      split at this <;> omega
    if z.2.val = 1 then (Sum.inr ⟨z.1,he⟩,0)
    else if z.2.val = 2 then (Sum.inr ⟨prev F z.1,he⟩,1)
    else (Sum.inr ⟨prev F z.1,he⟩,2)

def encodeSlot (F : RawFormula X J) (z : NewClause F × Fin 3) : Σ y : Copy F, Fin (newR F y) :=
  match z.1 with
  | .inl j => ⟨F.occur.symm (j,z.2), ⟨0,newR_pos F _⟩⟩
  | .inr y =>
    if z.2.val = 0 then ⟨y.val,⟨1,by simp [newR,y.property]⟩⟩
    else if z.2.val = 1 then ⟨next F y.val,⟨2,by simp [newR,next,y.property]⟩⟩
    else ⟨next F y.val,⟨3,by simp [newR,next,y.property]⟩⟩

omit [Fintype X] [Fintype J] in
theorem decode_encode (F : RawFormula X J) (z : NewClause F × Fin 3) :
    decodeSlot F (encodeSlot F z) = z := by
  obtain ⟨j,i⟩ := z
  cases j with
  | inl j =>
    simp [encodeSlot,decodeSlot]
  | inr y =>
    fin_cases i <;> simp [encodeSlot,decodeSlot,prev_next]

omit [Fintype X] [Fintype J] in
theorem encode_decode (F : RawFormula X J) (z : Σ y : Copy F, Fin (newR F y)) :
    encodeSlot F (decodeSlot F z) = z := by
  obtain ⟨y,i⟩ := z
  have hi := i.isLt
  have hbound := newR_le F y
  have hval : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 := by omega
  obtain ⟨i,hi⟩ := i
  simp only at hval
  rcases hval with hv|hv|hv|hv <;> subst i <;>
    simp [decodeSlot,encodeSlot,next_prev] <;> (apply (Fin.heq_ext_iff ?_).2 <;> first | rfl | simp [newR])

def slotEquiv (F : RawFormula X J) : (Σ y : Copy F, Fin (newR F y)) ≃ NewClause F × Fin 3 :=
  ⟨decodeSlot F,encodeSlot F,encode_decode F,decode_encode F⟩

omit [Fintype X] [Fintype J] in
@[simp] theorem slot_symm (F : RawFormula X J) (z : NewClause F × Fin 3) : (slotEquiv F).symm z = encodeSlot F z := rfl

def newSign (F : RawFormula X J) (y : Copy F) (i : Fin (newR F y)) : Bool :=
  if i.val = 0 then F.sign y.1 y.2 else if i.val = 1 then false else true

def transform (F : RawFormula X J) : Formula (Copy F) (NewClause F) :=
  ⟨newR F,newR_pos F,newR_le F,slotEquiv F,newSign F⟩

omit [Fintype X] [Fintype J] in
theorem transformed_origin (F : RawFormula X J) (a : Copy F → Bool) (j : J) (i : Fin 3) :
  (let x := (transform F).occur.symm (Sum.inl j,i)
   (transform F).sign x.1 x.2 = a x.1) ↔
  (let x := F.occur.symm (j,i); F.sign x.1 x.2 = a x) := by
  change (newSign F (encodeSlot F (Sum.inl j,i)).1 (encodeSlot F (Sum.inl j,i)).2 = a (encodeSlot F (Sum.inl j,i)).1) ↔ _
  simp [encodeSlot,newSign]

omit [Fintype X] [Fintype J] in
theorem transformed_extra (F : RawFormula X J) (a : Copy F → Bool) (y : Extra F) :
    (∃ i : Fin 3, let x := (transform F).occur.symm (Sum.inr y,i)
      (transform F).sign x.1 x.2 = a x.1) ↔ (a y.val = false ∨ a (next F y.val) = true) := by
  change (∃ i : Fin 3, newSign F (encodeSlot F (Sum.inr y,i)).1 (encodeSlot F (Sum.inr y,i)).2 = a (encodeSlot F (Sum.inr y,i)).1) ↔ _
  constructor
  · rintro ⟨i,hi⟩
    fin_cases i <;> simp [encodeSlot,newSign] at hi <;> tauto
  · rintro (h|h)
    · refine ⟨0,?_⟩
      simp [encodeSlot,newSign,h]
    · refine ⟨1,?_⟩
      simp [encodeSlot,newSign,h]

omit [Fintype X] [Fintype J] in
theorem copy_constant (F : RawFormula X J) (a : Copy F → Bool) (x : X) (hr : 0 < F.r x)
    (h : ∀ y : Extra F, a y.val = false ∨ a (next F y.val) = true) :
    ∀ j : Fin (F.r x), a ⟨x,j⟩ = a ⟨x,⟨0,hr⟩⟩ := by
  by_cases hn : 2 ≤ F.r x
  · have hrot (j : Fin (F.r x)) : (if a ⟨x,j⟩ then 1 else 0 : ℕ) ≤
          if a ⟨x,finRotate (F.r x) j⟩ then 1 else 0 := by
      rcases h ⟨⟨x,j⟩,hn⟩ with h0|h1
      · simp [h0]
      · simp [next] at h1
        simp [h1]
        split <;> omega
    let f : Fin (F.r x) → ℕ := fun j => if a ⟨x,j⟩ then 1 else 0
    have hs : ∑ j, f (finRotate (F.r x) j) = ∑ j, f j := Equiv.sum_comp _ _
    have he (j : Fin (F.r x)) : f (finRotate (F.r x) j) = f j := by
      classical
      by_contra hd
      have hsum : ∑ k, f k < ∑ k, f (finRotate (F.r x) k) :=
        sum_lt_sum (fun k _ => hrot k) ⟨j,mem_univ _,by have := hrot j; change f j ≤ f (finRotate (F.r x) j) at this; omega⟩
      omega
    intro j
    have h' := rotate_constant hr f he j
    dsimp [f] at h'
    cases hj : a ⟨x,j⟩ <;> cases h0 : a ⟨x,⟨0,hr⟩⟩ <;> simp_all
  · intro j
    have he : j = ⟨0,hr⟩ := by apply Fin.ext; have := j.isLt; simp; omega
    rw [he]

omit [Fintype X] [Fintype J] in
theorem preprocessing_iff (F : RawFormula X J) :
    (∃ a, F.sat a) ↔ ∃ b, (transform F).sat b := by
  classical
  constructor
  · rintro ⟨a,ha⟩
    let b : Copy F → Bool := fun y => a y.1
    refine ⟨b,?_⟩
    intro j
    cases j with
    | inl j =>
      obtain ⟨i,hi⟩ := ha j
      exact ⟨i,(transformed_origin F b j i).mpr hi⟩
    | inr y =>
      apply (transformed_extra F b y).mpr
      dsimp [b,next]
      cases a y.val.1 <;> simp
  · rintro ⟨b,hb⟩
    have h (y : Extra F) := (transformed_extra F b y).mp (hb (Sum.inr y))
    let a : X → Bool := fun x => if hx : 0 < F.r x then b ⟨x,⟨0,hx⟩⟩ else false
    refine ⟨a,?_⟩
    intro j
    obtain ⟨i,hi⟩ := hb (Sum.inl j)
    have hi' := (transformed_origin F b j i).mp hi
    refine ⟨i,?_⟩
    dsimp at hi' ⊢
    let x := F.occur.symm (j,i)
    have hx : 0 < F.r x.1 := by have := x.2.isLt; omega
    have hc := copy_constant F b x.1 hx h x.2
    change F.sign x.1 x.2 = a x.1
    change F.sign x.1 x.2 = b x at hi'
    rw [hi']
    simp only [a,dif_pos hx]
    exact hc

theorem original_sat_matching (F : RawFormula X J) :
    (∃ a, F.sat a) ↔ ∃ M : Matching (transform F), M.maximal (transform F) ∧ M.fair (transform F) :=
  (preprocessing_iff F).trans (exact_reduction (transform F))

#print axioms RawFormula
#print axioms Copy
#print axioms Extra
#print axioms NewClause
#print axioms RawFormula.sat
#print axioms prev
#print axioms next
#print axioms next_prev
#print axioms prev_next
#print axioms newR
#print axioms newR_pos
#print axioms newR_le
#print axioms decodeSlot
#print axioms encodeSlot
#print axioms decode_encode
#print axioms encode_decode
#print axioms slotEquiv
#print axioms slot_symm
#print axioms newSign
#print axioms transform
#print axioms transformed_origin
#print axioms transformed_extra
#print axioms copy_constant
#print axioms preprocessing_iff
#print axioms original_sat_matching
#print axioms RawFormula.mk
#print axioms RawFormula.r
#print axioms RawFormula.occur
#print axioms RawFormula.sign

end Kidney
