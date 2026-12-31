import Dickson.Final
namespace Dickson
set_option linter.unusedSectionVars false
open Polynomial
variable {F : Type*} [Field F] [Fintype F]

noncomputable def poly (a k : F) : ℕ → F[X]
| 0 => C (2-k)
| 1 => X
| n+2 => X*poly a k (n+1)-C a*poly a k n

theorem source_poly_eval (a k x : F) (n : ℕ) : (poly a k n).eval x=D a k x n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [poly,D]
  | one => simp [poly,D]
  | more n ih₀ ih₁ => simp [poly,D,ih₀,ih₁]

noncomputable def modPoly (F : Type*) [Field F] [Fintype F] : F[X] := X^Fintype.card F-X

theorem modPoly_monic : (modPoly F).Monic := by
  unfold modPoly
  apply Polynomial.monic_X_pow_sub
  simp [Fintype.one_lt_card]

theorem modPoly_eval (x : F) : (modPoly F).eval x=0 := by simp [modPoly,FiniteField.pow_card]

theorem modPoly_degree : (modPoly F).degree=Fintype.card F := by
  have h : (modPoly F).natDegree=Fintype.card F := FiniteField.X_pow_card_sub_X_natDegree_eq F (show 1<Fintype.card F from Fintype.one_lt_card)
  rw [Polynomial.degree_eq_natDegree (modPoly_monic (F:=F)).ne_zero,h]

theorem modPoly_remainder_eval (p : F[X]) (x : F) :
    (p %ₘ modPoly F).eval x=p.eval x := by
  have h := Polynomial.eval₂_modByMonic_eq_self_of_root (f := RingHom.id F) (p := p)
    (q := modPoly F) (x := x) (by simpa using modPoly_eval x)
  simpa using h

theorem source_remainder_iff (p q : F[X]) :
    p %ₘ modPoly F=q %ₘ modPoly F ↔ ∀ x : F,p.eval x=q.eval x := by
  constructor
  · intro h x
    rw [←modPoly_remainder_eval p x,←modPoly_remainder_eval q x,h]
  · intro h
    let d := p %ₘ modPoly F-q %ₘ modPoly F
    have hdeg : d.degree<Fintype.card F := by
      have h1 := Polynomial.degree_modByMonic_lt (p:=p) (q:=modPoly F) modPoly_monic
      have h2 := Polynomial.degree_modByMonic_lt (p:=q) (q:=modPoly F) modPoly_monic
      rw [modPoly_degree] at h1 h2
      exact (Polynomial.degree_sub_le _ _).trans_lt (max_lt h1 h2)
    by_contra he
    have hd : d≠0 := sub_ne_zero.mpr he
    classical
    have hroot : ∀ x : F,x∈d.roots := by
      intro x
      rw [Polynomial.mem_roots hd]
      change d.eval x=0
      simp [d,modPoly_remainder_eval,h x]
    have hsub : (Finset.univ : Finset F)⊆d.roots.toFinset := by
      intro x _; exact Multiset.mem_toFinset.mpr (hroot x)
    have hc := Finset.card_le_card hsub
    rw [Finset.card_univ] at hc
    have hbound := (Multiset.toFinset_card_le d.roots).trans d.card_roots'
    have hle : Fintype.card F≤d.natDegree := hc.trans hbound
    rw [Polynomial.degree_eq_natDegree hd] at hdeg
    exact (not_lt_of_ge (by exact_mod_cast hle)) hdeg

theorem source_poly_period (p : ℕ) [Fact p.Prime] [CharP F p] (a k : F) (ha : a≠0) (t : ℕ) :
    (∀ n≥1,poly a k (n+t) %ₘ modPoly F=poly a k n %ₘ modPoly F) ↔ exactPeriod p a k∣t := by
  rw [←source_exact_period_positive_index p a k ha t]
  constructor
  · intro h x n hn
    simpa only [source_poly_eval] using (source_remainder_iff _ _).mp (h n hn) x
  · intro h n hn
    apply (source_remainder_iff _ _).mpr
    intro x
    simpa only [source_poly_eval] using h x n hn


#print axioms Dickson.source_poly_eval
#print axioms Dickson.modPoly_monic
#print axioms Dickson.modPoly_eval
#print axioms Dickson.modPoly_degree
#print axioms Dickson.modPoly_remainder_eval
#print axioms Dickson.source_remainder_iff
#print axioms Dickson.source_poly_period

end Dickson
