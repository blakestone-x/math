import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
namespace MWS
noncomputable section
open Classical Finset
variable {F : Type*} [Field F] [Fintype F] {s : ℕ}
abbrev Vec (F : Type*) (s : ℕ) := Fin s→F
abbrev Mult (F : Type*) (s : ℕ) := Vec F s→ℕ
def dot (u v : Vec F s) : F := ∑ i,u i*v i
def basis (j : Fin s) : Vec F s := fun i=>if i=j then 1 else 0
def len (c : Mult F s) : ℕ := ∑ v,c v
def wt (c : Mult F s) (u : Vec F s) : ℕ := ∑ v,if dot u v=0 then 0 else c v
omit [Fintype F] in theorem dot_basis (u : Vec F s) (j : Fin s) : dot u (basis j)=u j := by
  unfold dot basis
  simp [mul_ite]
omit [Fintype F] in theorem basis_injective : Function.Injective (basis : Fin s→Vec F s) := by
  intro i j he
  by_contra h
  have hh := congrFun he i
  simp [basis,h] at hh
omit [Fintype F] in theorem basis_ne_zero (j : Fin s) : basis (F:=F) j≠0 := by
  intro he
  have hh := congrFun he j
  simp [basis] at hh
omit [Fintype F] in theorem dot_snoc (u v : Vec F s) (z a : F) :
    dot (Fin.snoc u z) (Fin.snoc v a)=dot u v+z*a := by
  unfold dot
  rw [Fin.sum_univ_castSucc]
  simp
omit [Fintype F] in theorem dot_zero (u : Vec F s) : dot u 0=0 := by simp [dot]
omit [Fintype F] in theorem dot_scale (u v : Vec F s) (a : F) : dot (fun i=>a*u i) v=a*dot u v := by
  simp [dot,Finset.mul_sum,mul_assoc]
omit [Field F] in theorem sum_snoc {A : Type*} [AddCommMonoid A] (f : Vec F (s+1)→A) :
    (∑ w,f w)=∑ a : F,∑ v : Vec F s,f (Fin.snoc v a) := by
  let e := Fin.snocEquiv (fun _ : Fin (s+1)=>F)
  calc
    _ = ∑ p : F×Vec F s,f (e p) := (e.sum_comp f).symm
    _ = _ := by rw [Fintype.sum_prod_type]; rfl
/-- Basis compensation as a literal additive multiplicity function. -/
def compensation (C : Fin s→ℕ) : Mult F s := fun v=>∑ j,if v=basis j then C j else 0
omit [Fintype F] in theorem compensation_basis (C : Fin s→ℕ) (j : Fin s) : compensation (F:=F) C (basis j)=C j := by
  unfold compensation
  have he : ∀ i : Fin s, ((basis (F:=F) j=basis i) ↔ j=i) := fun i=>basis_injective.eq_iff
  simp [he]
omit [Fintype F] in theorem compensation_zero (C : Fin s→ℕ) : compensation (F:=F) C 0=0 := by
  unfold compensation
  exact Finset.sum_eq_zero fun j _=>if_neg (Ne.symm (basis_ne_zero j))
theorem compensation_sum (C : Fin s→ℕ) : len (compensation (F:=F) C)=∑ j,C j := by
  unfold len compensation
  rw [Finset.sum_comm]
  simp

omit [Field F] in theorem len_add (c d : Mult F s) : len (fun v=>c v+d v)=len c+len d := by simp [len,Finset.sum_add_distrib]
theorem wt_add (c d : Mult F s) (u : Vec F s) : wt (fun v=>c v+d v) u=wt c u+wt d u := by
  unfold wt
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  split_ifs <;> simp
/-- Actual nonnegative removal and exact decomposition, not merely total length. -/
def remove (c : Mult F s) (C : Fin s→ℕ) : Mult F s := fun v=>c v-compensation C v
omit [Fintype F] in theorem compensation_le (c : Mult F s) (C : Fin s→ℕ) (h : ∀ j,C j≤c (basis j)) (v : Vec F s) :
    compensation C v≤c v := by
  by_cases h' : ∃ j,v=basis j
  · obtain ⟨j,rfl⟩ := h'
    rw [compensation_basis]
    exact h j
  · unfold compensation
    have he : (∑ j,if v=basis j then C j else 0)=0 := Finset.sum_eq_zero (fun j _=>if_neg (fun he=>h' ⟨j,he⟩))
    rw [he]
    exact Nat.zero_le _
omit [Fintype F] in theorem removed_add (c : Mult F s) (C : Fin s→ℕ) (h : ∀ j,C j≤c (basis j)) :
    (fun v=>remove c C v+compensation C v)=c := by
  funext v
  exact Nat.sub_add_cancel (compensation_le c C h v)
theorem removed_len (c : Mult F s) (C : Fin s→ℕ) (h : ∀ j,C j≤c (basis j)) :
    len (remove c C)+∑ j,C j=len c := by
  rw [←compensation_sum (F:=F) C,←len_add,removed_add c C h]
end
end MWS

#print axioms MWS.Vec
#print axioms MWS.Mult
#print axioms MWS.dot
#print axioms MWS.basis
#print axioms MWS.len
#print axioms MWS.wt
#print axioms MWS.dot_basis
#print axioms MWS.basis_injective
#print axioms MWS.basis_ne_zero
#print axioms MWS.dot_snoc
#print axioms MWS.dot_zero
#print axioms MWS.dot_scale
#print axioms MWS.sum_snoc
#print axioms MWS.compensation
#print axioms MWS.compensation_basis
#print axioms MWS.compensation_zero
#print axioms MWS.compensation_sum
#print axioms MWS.len_add
#print axioms MWS.wt_add
#print axioms MWS.remove
#print axioms MWS.compensation_le
#print axioms MWS.removed_add
#print axioms MWS.removed_len
