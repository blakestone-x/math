import MWS.Core
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
def lifted (c : Mult F s) : Mult F (s+1) := fun v=>c (Fin.init v)
def digitPart (b : Fin s→F→ℕ) : Mult F (s+1) := fun v=>compensation (fun j=>b j (v (Fin.last s))) (Fin.init v)
def anchorPart (L : ℕ) : Mult F (s+1) := fun v=>if v=basis (Fin.last s) then L else 0

def extend (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ) : Mult F (s+1) :=
  fun v=>lifted (remove c C) v+digitPart b v+anchorPart L v
omit [Fintype F] in theorem basis_snoc_old (j : Fin s) : basis (F:=F) j.castSucc=Fin.snoc (basis j) 0 := by
  ext i
  refine Fin.lastCases ?_ (fun k=>?_) i
  · simp [basis,(Ne.symm (Fin.castSucc_ne_last j))]
  · simp [basis]
omit [Fintype F] in theorem basis_snoc_last : basis (F:=F) (Fin.last s)=Fin.snoc (0 : Vec F s) 1 := by
  ext i
  refine Fin.lastCases ?_ (fun k=>?_) i
  · simp [basis]
  · simp [basis]

omit [Field F] in theorem len_lifted (c : Mult F s) : len (lifted c)=Fintype.card F*len c := by
  unfold len
  rw [sum_snoc]
  simp [lifted]
theorem len_digit (b : Fin s→F→ℕ) : len (digitPart b)=∑ j,∑ a,b j a := by
  unfold len
  rw [sum_snoc]
  simp only [digitPart,Fin.init_snoc,Fin.snoc_last]
  change (∑ a : F,len (compensation (F:=F) (fun j=>b j a)))=∑ j,∑ a,b j a
  simp_rw [compensation_sum]
  rw [Finset.sum_comm]
theorem len_anchor (L : ℕ) : len (anchorPart (F:=F) (s:=s) L)=L := by simp [len,anchorPart]
theorem extend_length (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ)
    (hr : ∀ j,C j≤c (basis j)) (hb : ∀ j,∑ a,b j a=Fintype.card F*C j) :
    len (extend c C b L)=Fintype.card F*len c+L := by
  unfold extend
  rw [len_add,len_add,len_lifted,len_digit,len_anchor]
  simp_rw [hb,←Finset.mul_sum,←Nat.mul_add,removed_len c C hr]

omit [Fintype F] in theorem extend_basis_old (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ) (j : Fin s)
    (hr : C j≤c (basis j)) (hb : C j≤b j 0) : c (basis j)≤extend c C b L (basis j.castSucc) := by
  unfold extend lifted digitPart remove
  rw [basis_snoc_old,Fin.init_snoc,Fin.snoc_last,compensation_basis,compensation_basis]
  omega

omit [Fintype F] in theorem extend_basis_new (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ) :
    L≤extend c C b L (basis (Fin.last s)) := by simp [extend,anchorPart]

omit [Fintype F] in theorem extend_zero (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ) (hz : c 0=0) :
    extend c C b L 0=0 := by
  unfold extend lifted remove digitPart anchorPart
  have hi : Fin.init (0 : Vec F (s+1))=0 := rfl
  rw [hi,compensation_zero,compensation_zero,hz]
  simp [Ne.symm (basis_ne_zero (F:=F) (Fin.last s))]
/-- Sum of all values except one, exact natural arithmetic. -/
theorem sum_except {A : Type*} [Fintype A] (f : A→ℕ) (a0 : A) :
    (∑ a,if a=a0 then 0 else f a)= (∑ a,f a)-f a0 := by
  have hh : (∑ a,if a=a0 then 0 else f a)+(∑ a,if a=a0 then f a else 0)=∑ a,f a := by
    rw [←Finset.sum_add_distrib]
    exact Finset.sum_congr rfl (fun a _=>by split_ifs <;> simp)
  simp at hh
  omega

theorem wt_compensation (C : Fin s→ℕ) (u : Vec F s) :
    wt (compensation C) u=∑ j,if u j=0 then 0 else C j := by
  unfold wt compensation
  have he : ∀ v : Vec F s,(if dot u v=0 then 0 else ∑ j,if v=basis j then C j else 0)=
      ∑ j,if dot u v=0 then 0 else if v=basis j then C j else 0 := by
    intro v; split_ifs <;> simp
  simp_rw [he]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have he' : ∀ v : Vec F s,(if dot u v=0 then 0 else if v=basis j then C j else 0)=
      if v=basis j then (if u j=0 then 0 else C j) else 0 := by
    intro v
    by_cases h : v=basis j
    · subst v; simp [dot_basis]
    · simp [h]
  simp [he']

theorem wt_lift_old (c : Mult F s) (u : Vec F s) : wt (lifted c) (Fin.snoc u 0)=Fintype.card F*wt c u := by
  unfold wt
  rw [sum_snoc]
  simp [dot_snoc,lifted]

theorem wt_digit_old (b : Fin s→F→ℕ) (u : Vec F s) :
    wt (digitPart b) (Fin.snoc u 0)=∑ j,if u j=0 then 0 else ∑ a,b j a := by
  unfold wt
  rw [sum_snoc]
  simp only [digitPart,Fin.init_snoc,Fin.snoc_last,dot_snoc,zero_mul,add_zero]
  change (∑ a : F,wt (compensation (fun j=>b j a)) u)=_
  simp_rw [wt_compensation]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl (fun j _=>by split_ifs <;> simp)

theorem wt_anchor (L : ℕ) (u : Vec F s) (z : F) : wt (anchorPart L) (Fin.snoc u z)=if z=0 then 0 else L := by
  unfold wt anchorPart
  have he : ∀ v : Vec F (s+1),(if dot (Fin.snoc u z) v=0 then 0 else if v=basis (Fin.last s) then L else 0)=
      if v=basis (Fin.last s) then (if z=0 then 0 else L) else 0 := by
    intro v
    by_cases h : v=basis (F:=F) (Fin.last s)
    · subst v; simp [dot_basis]
    · simp [h]
  simp [he]

theorem extend_old_weight (c : Mult F s) (C : Fin s→ℕ) (b : Fin s→F→ℕ) (L : ℕ)
    (hr : ∀ j,C j≤c (basis j)) (hb : ∀ j,∑ a,b j a=Fintype.card F*C j) (u : Vec F s) :
    wt (extend c C b L) (Fin.snoc u 0)=Fintype.card F*wt c u := by
  unfold extend
  rw [wt_add,wt_add,wt_lift_old,wt_digit_old,wt_anchor]
  simp only [if_true,add_zero]
  simp_rw [hb]
  have hsum : (∑ j,if u j=0 then 0 else Fintype.card F*C j)=Fintype.card F*(∑ j,if u j=0 then 0 else C j) := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl (fun j _=>by split_ifs <;> simp)
  rw [hsum,←wt_compensation,←Nat.mul_add,←wt_add,removed_add c C hr]
end
end MWS

#print axioms MWS.lifted
#print axioms MWS.digitPart
#print axioms MWS.anchorPart
#print axioms MWS.extend
#print axioms MWS.basis_snoc_old
#print axioms MWS.basis_snoc_last
#print axioms MWS.len_lifted
#print axioms MWS.len_digit
#print axioms MWS.len_anchor
#print axioms MWS.extend_length
#print axioms MWS.extend_basis_old
#print axioms MWS.extend_basis_new
#print axioms MWS.extend_zero
#print axioms MWS.sum_except
#print axioms MWS.wt_compensation
#print axioms MWS.wt_lift_old
#print axioms MWS.wt_digit_old
#print axioms MWS.wt_anchor
#print axioms MWS.extend_old_weight
