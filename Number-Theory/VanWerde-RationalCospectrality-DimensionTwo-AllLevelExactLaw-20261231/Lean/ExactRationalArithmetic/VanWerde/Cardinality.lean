import VanWerde.Lattice
namespace VanWerde
open scoped BigOperators
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem eightfold_count (E F a : ι→ℕ) :
    ((Finset.univ : Finset (Fin 8)) ×ˢ CoordinateOptions E F a).card =
      8 * ∏ i, (if a i=0 then 1 else (if a i≤E i then 1 else 0)+(if a i≤F i then 1 else 0)) := by
  simp [Finset.card_product,exact_count_at_level]

theorem eightfold_total (E F : ι→ℕ) :
    ((Finset.univ:Finset (Fin 8)) ×ˢ ((Finset.univ:Finset ι).pi
      (fun i => Finset.Icc (-(F i:ℤ)) (E i:ℤ)))).card =
      8*∏ i,(1+E i+F i) := by
  rw [Finset.card_product,exact_total_count]
  simp

-- Actual cardinal statement when the classical Gaussian prime-factor
-- parameterization is furnished as a bijection.
theorem actual_count_with_factorization (E F a : ι→ℕ)
    (S : Type*) [Fintype S]
    (e : S ≃ ↑((Finset.univ:Finset (Fin 8)) ×ˢ CoordinateOptions E F a)) :
    Fintype.card S =
      8 * ∏ i, (if a i=0 then 1 else (if a i≤E i then 1 else 0)+(if a i≤F i then 1 else 0)) := by
  rw [Fintype.card_congr e,Fintype.card_coe,eightfold_count]

theorem actual_total_with_factorization (E F : ι→ℕ)
    (S : Type*) [Fintype S]
    (e : S ≃ ↑((Finset.univ:Finset (Fin 8)) ×ˢ ((Finset.univ:Finset ι).pi
      (fun i => Finset.Icc (-(F i:ℤ)) (E i:ℤ))))) :
    Fintype.card S = 8*∏ i,(1+E i+F i) := by
  rw [Fintype.card_congr e,Fintype.card_coe,eightfold_total]

end VanWerde

#print axioms VanWerde.eightfold_count
#print axioms VanWerde.eightfold_total
#print axioms VanWerde.actual_count_with_factorization
#print axioms VanWerde.actual_total_with_factorization
