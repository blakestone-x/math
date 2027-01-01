import Trace
import Rank
import Mathlib.Algebra.MvPolynomial.Eval
open scoped BigOperators
namespace TransversalRanks
open MvPolynomial
variable {V : Type*} [Fintype V] [DecidableEq V]
noncomputable def markedExponent (T A : Finset V) : Bool→₀ℕ :=
  Finsupp.single true (T∩A).card + Finsupp.single false (T\A).card
noncomputable def markedPoly (H : Finset (Finset V)) (A : Finset V) : MvPolynomial Bool ℕ :=
  ∑ T∈minFamily H,monomial (markedExponent T A) 1
omit [Fintype V] in
theorem marked_monomial_eq (T A : Finset V) :
    monomial (markedExponent T A) (1:ℕ) = X true^(T∩A).card*X false^(T\A).card := by
  rw [markedExponent,monomial_add_single,← X_pow_eq_monomial]
theorem marked_eval (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    eval (fun z:Bool=>if z then a else b) (markedPoly H A)=
      (minFamily (twinHyper (fun v=>if v∈A then a else b) H)).card := by
  rw [markedPoly,map_sum,twin_count]
  apply Finset.sum_congr rfl
  intro T _
  rw [marked_monomial_eq,map_mul,map_pow,map_pow,eval_X,eval_X]
  have h1 : T.filter (fun v=>v∈A)=T∩A := by ext v; simp
  have h2 : T.filter (fun v=>v∉A)=T\A := by ext v; simp
  simp [Finset.prod_ite,h1,h2]
omit [Fintype V] in
theorem markedExponent_eq_iff (T A : Finset V) (a b : ℕ) :
    markedExponent T A=Finsupp.single true a+Finsupp.single false b ↔ (T∩A).card=a ∧ (T\A).card=b := by
  constructor
  · intro h
    exact ⟨by simpa [markedExponent] using congrFun (congrArg DFunLike.coe h) true,
      by simpa [markedExponent] using congrFun (congrArg DFunLike.coe h) false⟩
  · rintro ⟨h1,h2⟩; simp [markedExponent,h1,h2]
theorem marked_coeff (H : Finset (Finset V)) (A : Finset V) (a b : ℕ) :
    coeff (Finsupp.single true a+Finsupp.single false b) (markedPoly H A)=
      ((minFamily H).filter (fun T=>(T∩A).card=a ∧ (T\A).card=b)).card := by
  classical
  rw [markedPoly,coeff_sum,Finset.card_filter]
  apply Finset.sum_congr rfl
  intro T _
  rw [coeff_monomial]
  by_cases h : markedExponent T A=Finsupp.single true a+Finsupp.single false b
  · simp [h,(markedExponent_eq_iff T A a b).mp h]
  · have hh := fun he=>h ((markedExponent_eq_iff T A a b).mpr he)
    rw [if_neg h,if_neg hh]
omit [Fintype V] in
theorem required_size_iff (T A : Finset V) (k : ℕ) (hk : A.card≤k) :
    (T∩A).card=A.card ∧ (T\A).card=k-A.card ↔ A⊆T ∧ T.card=k := by
  constructor
  · rintro ⟨h1,h2⟩
    have he : T∩A=A := Finset.eq_of_subset_of_card_le Finset.inter_subset_right (by omega)
    have h := Finset.card_sdiff_add_card_inter T A
    exact ⟨by rw [← he]; exact Finset.inter_subset_left,by omega⟩
  · rintro ⟨hA,hT⟩
    rw [Finset.inter_eq_right.mpr hA,Finset.card_sdiff_of_subset hA,hT]
    exact ⟨rfl,rfl⟩
theorem marked_trace_coeff (H : Finset (Finset V)) (A B : Finset V) (k : ℕ) (hk : A.card≤k) :
    coeff (Finsupp.single true A.card+Finsupp.single false (k-A.card))
      (markedPoly (trace H (Finset.univ\B)) A)=
      ((minFamily H).filter (fun T=>A⊆T ∧ T.card=k ∧ Disjoint T B)).card := by
  rw [marked_coeff,trace_family]
  congr 1
  ext T
  simp only [Finset.mem_filter,required_size_iff T A k hk]
  have ht : T⊆Finset.univ\B ↔ Disjoint T B := by
    rw [Finset.disjoint_left]
    simp [Finset.subset_iff]
  rw [ht]
  tauto
end TransversalRanks
#print axioms TransversalRanks.markedExponent
#print axioms TransversalRanks.markedPoly
#print axioms TransversalRanks.marked_monomial_eq
#print axioms TransversalRanks.marked_eval
#print axioms TransversalRanks.markedExponent_eq_iff
#print axioms TransversalRanks.marked_coeff
#print axioms TransversalRanks.required_size_iff
#print axioms TransversalRanks.marked_trace_coeff
