import Marked
import Mathlib.LinearAlgebra.Lagrange
open scoped BigOperators
namespace TransversalRanks
open Polynomial
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def recover (n : ℕ) (values : ℕ→ℚ) : Polynomial ℚ :=
  Lagrange.interpolate (Finset.range (n+1)) (fun i:ℕ=>(i+1:ℚ)) values
theorem recover_exact (n : ℕ) (p : Polynomial ℚ) (hd : p.natDegree≤n)
    (values : ℕ→ℚ) (hv : ∀ i∈Finset.range (n+1),values i=p.eval (i+1:ℚ)) :
    recover n values=p := by
  have hinj : Function.Injective (fun i : ℕ => (i+1:ℚ)) := by
    intro i j h
    have he : (i:ℚ)=j := by linarith
    exact_mod_cast he
  have hdeg : p.degree<((Finset.range (n+1)).card:WithBot ℕ) := by
    simp only [Finset.card_range]
    have hdn : p.natDegree<n+1 := by omega
    exact degree_le_natDegree.trans_lt (WithBot.coe_lt_coe.mpr hdn)
  unfold recover
  symm
  exact (Lagrange.eq_interpolate_iff values hinj.injOn).mp ⟨hdeg,fun i hi=>(hv i hi).symm⟩
theorem rankPoly_recover (H : Finset (Finset V)) :
    recover (Fintype.card V) (fun i=>(minFamily (twinHyper (fun _=>i+1) H)).card) =
      (rankPoly H).map (Nat.castRingHom ℚ) := by
  apply recover_exact
  · exact Polynomial.natDegree_map_le.trans (rankPoly_degree H)
  · intro i _
    have he : (i:ℚ)+1=(Nat.castRingHom ℚ) (i+1) := by simp
    rw [he,Polynomial.eval_map_apply,rankPoly_eval]
    rfl
noncomputable def rowPoly (H : Finset (Finset V)) (A : Finset V) (a : ℕ) : Polynomial ℚ :=
  ∑ T∈minFamily H,Polynomial.C ((a:ℚ)^(T∩A).card)*Polynomial.X^(T\A).card
noncomputable def columnPoly (H : Finset (Finset V)) (A : Finset V) (b : ℕ) : Polynomial ℚ :=
  ∑ T∈minFamily H,if (T\A).card=b then Polynomial.X^(T∩A).card else 0
theorem rowPoly_eval (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    (rowPoly H A a).eval (b:ℚ)=((minFamily (twinHyper (fun v=>if v∈A then a else b) H)).card:ℚ) := by
  rw [twin_count,rowPoly,Polynomial.eval_finset_sum,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro T _
  rw [Polynomial.eval_mul,Polynomial.eval_C,Polynomial.eval_pow,Polynomial.eval_X]
  have h1 : T.filter (fun v=>v∈A)=T∩A := by ext v; simp
  have h2 : T.filter (fun v=>v∉A)=T\A := by ext v; simp
  simp [Finset.prod_ite,h1,h2]
theorem rowPoly_degree (H : Finset (Finset V)) (A : Finset V) (a : ℕ) :
    (rowPoly H A a).natDegree≤Fintype.card V := by
  unfold rowPoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro T _
  exact (Polynomial.natDegree_C_mul_le _ _).trans ((Polynomial.natDegree_X_pow_le _).trans (Finset.card_le_univ _))
theorem columnPoly_degree (H : Finset (Finset V)) (A : Finset V) (b : ℕ) :
    (columnPoly H A b).natDegree≤Fintype.card V := by
  unfold columnPoly
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro T _
  split_ifs
  · exact (Polynomial.natDegree_X_pow_le _).trans (Finset.card_le_univ _)
  · simp
theorem row_coeff_eq_column_eval (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    (rowPoly H A a).coeff b=(columnPoly H A b).eval (a:ℚ) := by
  rw [rowPoly,columnPoly,Polynomial.finset_sum_coeff,Polynomial.eval_finset_sum]
  apply Finset.sum_congr rfl
  intro T _
  rw [Polynomial.coeff_C_mul,Polynomial.coeff_X_pow]
  split_ifs <;> simp_all
theorem column_coeff (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    (columnPoly H A b).coeff a = ((MvPolynomial.coeff (Finsupp.single true a+Finsupp.single false b) (markedPoly H A):ℕ):ℚ) := by
  rw [columnPoly,Polynomial.finset_sum_coeff,marked_coeff,Finset.card_filter,Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro T _
  by_cases h : (T\A).card=b
  · rw [if_pos h,Polynomial.coeff_X_pow]
    simp [h,eq_comm]
  · simp [h]
theorem rowPoly_recover (H : Finset (Finset V)) (A : Finset V) (a : ℕ) :
    recover (Fintype.card V) (fun j=>(minFamily (twinHyper (fun v=>if v∈A then a else j+1) H)).card)=rowPoly H A a := by
  apply recover_exact _ _ (rowPoly_degree H A a)
  intro j _
  simpa [Nat.cast_add,Nat.cast_one] using (rowPoly_eval H A a (j+1)).symm
theorem marked_coeff_recover (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    (recover (Fintype.card V) (fun i=>
      (recover (Fintype.card V) (fun j=>(minFamily (twinHyper (fun v=>if v∈A then i+1 else j+1) H)).card)).coeff b)).coeff a =
      ((MvPolynomial.coeff (Finsupp.single true a+Finsupp.single false b) (markedPoly H A):ℕ):ℚ) := by
  rw [← column_coeff H A a b]
  congr 1
  apply recover_exact _ _ (columnPoly_degree H A b)
  intro i _
  rw [rowPoly_recover,row_coeff_eq_column_eval]
  norm_cast
end TransversalRanks
#print axioms TransversalRanks.recover
#print axioms TransversalRanks.recover_exact
#print axioms TransversalRanks.rankPoly_recover
#print axioms TransversalRanks.rowPoly
#print axioms TransversalRanks.columnPoly
#print axioms TransversalRanks.rowPoly_eval
#print axioms TransversalRanks.rowPoly_degree
#print axioms TransversalRanks.columnPoly_degree
#print axioms TransversalRanks.row_coeff_eq_column_eval
#print axioms TransversalRanks.column_coeff
#print axioms TransversalRanks.rowPoly_recover
#print axioms TransversalRanks.marked_coeff_recover
