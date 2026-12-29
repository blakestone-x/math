import Augment
open scoped BigOperators Matrix
namespace TE
open Matrix
variable {R C : Type} [Fintype C] [DecidableEq C]

def branchMatrix (D : Matrix R C ℤ) : Matrix (R ⊕ Unit) (Unit ⊕ C) ℤ :=
  fromRows (augmented D) (fun _ => Pi.single (Sum.inl ()) 1)

omit [Fintype C] in
theorem branch_TU (D : Matrix R C ℤ) (h : Thin (normalized D)) : (branchMatrix D).IsTotallyUnimodular := by
  apply (thin_augmented_TU D h).fromRows_unitlike
  intro _ i
  exact ⟨Sum.inl (),1,rfl⟩

def pack (z : ℤ) (u : C → ℤ) : Unit ⊕ C → ℤ := Sum.elim (fun _ => z) u

def reconstruct (e z : ℤ) (u : C → ℤ) : Unit ⊕ C → ℤ := Sum.elim (fun _ => 2*z+e+∑ j,u j) (fun j => -u j)

def rowSum (x : Unit ⊕ C → ℤ) : ℤ := x (Sum.inl ()) + ∑ j, x (Sum.inr j)

omit [DecidableEq C] in
theorem reconstruct_rowsum (e z : ℤ) (u : C → ℤ) : rowSum (reconstruct e z u) = 2*z+e := by
  simp [rowSum,reconstruct,Finset.sum_neg_distrib]

omit [DecidableEq C] in
theorem branch_all (x : Unit ⊕ C → ℤ) : ∃ e z u, (e=0 ∨ e=1) ∧ reconstruct e z u=x := by
  refine ⟨rowSum x % 2,rowSum x / 2,fun j => -x (Sum.inr j),by omega,?_⟩
  funext i
  cases i with
  | inl j =>
    cases j
    change 2*(rowSum x / 2)+rowSum x%2+(∑ j,-x (Sum.inr j)) = x (Sum.inl ())
    rw [Finset.sum_neg_distrib]
    unfold rowSum
    omega
  | inr j => simp [reconstruct]

omit [DecidableEq C] in
theorem branch_unique {e z e' z' : ℤ} {u u' : C → ℤ} (he : e=0 ∨ e=1) (he' : e'=0 ∨ e'=1)
    (h : reconstruct e z u = reconstruct e' z' u') : e=e' ∧ z=z' ∧ u=u' := by
  have hsum := congrArg rowSum h
  rw [reconstruct_rowsum,reconstruct_rowsum] at hsum
  refine ⟨by omega,by omega,?_⟩
  funext j
  have hh := congrFun h (Sum.inr j)
  simp [reconstruct] at hh
  exact hh

theorem branch_row (D : Matrix R C ℤ) (e z : ℤ) (u : C → ℤ) (i : Unit ⊕ R) :
    (normalized D *ᵥ reconstruct e z u) i = 2*(branchMatrix D *ᵥ pack z u) i.swap+e := by
  classical
  simp only [Matrix.mulVec,dotProduct,Fintype.sum_sum_type]
  cases i with
  | inl j =>
    cases j
    simp [normalized,ones,reconstruct,branchMatrix,pack,Finset.sum_neg_distrib]
  | inr i =>
    change (∑ k : Unit, 1*(2*z+e+∑ j,u j)) + ∑ j, (1-2*D i j)*(-u j) =
      2*((∑ k : Unit, 1*z)+∑ j, D i j*u j)+e
    simp only [Fintype.sum_unique,one_mul]
    have he : ∑ j, (1-2*D i j)*(-u j) = -(∑ j,u j)+2*(∑ j,D i j*u j) := by
      rw [←Finset.sum_neg_distrib,Finset.mul_sum,←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro j _; ring
    rw [he]; ring

def satisfies (sense : Unit ⊕ R → Bool) (b : Unit ⊕ R → ℤ) (D : Matrix R C ℤ) (x : Unit ⊕ C → ℤ) : Prop :=
  ∀ i, if sense i then (normalized D *ᵥ x) i ≤ b i else b i ≤ (normalized D *ᵥ x) i

def branchRhs (sense : Unit ⊕ R → Bool) (b : Unit ⊕ R → ℤ) (e : ℤ) (i : R ⊕ Unit) : ℤ :=
  if sense i.swap then (b i.swap-e)/2 else (b i.swap-e+1)/2

def branchSatisfies (sense : Unit ⊕ R → Bool) (b : Unit ⊕ R → ℤ) (D : Matrix R C ℤ) (e z : ℤ) (u : C → ℤ) : Prop :=
  ∀ i, if sense i.swap then (branchMatrix D *ᵥ pack z u) i ≤ branchRhs sense b e i else branchRhs sense b e i ≤ (branchMatrix D *ᵥ pack z u) i

theorem branch_exact (sense : Unit ⊕ R → Bool) (b : Unit ⊕ R → ℤ) (D : Matrix R C ℤ) (e z : ℤ) (u : C → ℤ) :
    satisfies sense b D (reconstruct e z u) ↔ branchSatisfies sense b D e z u := by
  constructor
  · intro h i
    have hh := h i.swap
    rw [branch_row] at hh
    simp only [Sum.swap_swap] at hh
    unfold branchRhs
    cases hs : sense i.swap <;> simp [hs] at hh ⊢ <;> omega
  · intro h i
    rw [branch_row]
    have hh := h i.swap
    unfold branchRhs at hh
    simp only [Sum.swap_swap] at hh
    change (if sense i then (branchMatrix D *ᵥ pack z u) i.swap ≤ (if sense i then (b i-e)/2 else (b i-e+1)/2) else (if sense i then (b i-e)/2 else (b i-e+1)/2) ≤ (branchMatrix D *ᵥ pack z u) i.swap) at hh
    cases hs : sense i <;> simp [hs] at hh ⊢ <;> omega

theorem branch_feasible (sense : Unit ⊕ R → Bool) (b : Unit ⊕ R → ℤ) (D : Matrix R C ℤ) :
    (∃ x, satisfies sense b D x) ↔ ∃ e z u, (e=0 ∨ e=1) ∧ branchSatisfies sense b D e z u := by
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨e,z,u,he,hrec⟩ := branch_all x
    exact ⟨e,z,u,he,(branch_exact sense b D e z u).mp (hrec.symm ▸ hx)⟩
  · rintro ⟨e,z,u,_,h⟩
    exact ⟨reconstruct e z u,(branch_exact sense b D e z u).mpr h⟩

omit [DecidableEq C] in
theorem branch_objective (c : Unit ⊕ C → ℤ) (e z : ℤ) (u : C → ℤ) :
    ∑ i,c i*reconstruct e z u i = c (Sum.inl ())*(2*z+e)+∑ j,(c (Sum.inl ())-c (Sum.inr j))*u j := by
  rw [Fintype.sum_sum_type]
  simp only [Fintype.sum_unique,reconstruct,Sum.elim_inl,Sum.elim_inr]
  simp_rw [sub_mul]
  rw [Finset.sum_sub_distrib,← Finset.mul_sum]
  simp_rw [mul_neg, Finset.sum_neg_distrib]
  ring
end TE

#print axioms TE.branchMatrix
#print axioms TE.branch_TU
#print axioms TE.pack
#print axioms TE.reconstruct
#print axioms TE.rowSum
#print axioms TE.reconstruct_rowsum
#print axioms TE.branch_all
#print axioms TE.branch_unique
#print axioms TE.branch_row
#print axioms TE.satisfies
#print axioms TE.branchRhs
#print axioms TE.branchSatisfies
#print axioms TE.branch_exact
#print axioms TE.branch_feasible
#print axioms TE.branch_objective
