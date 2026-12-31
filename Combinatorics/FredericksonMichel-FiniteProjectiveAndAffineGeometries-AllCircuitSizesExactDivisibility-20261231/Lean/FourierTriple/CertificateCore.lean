import HamiltonLarge
import Mathlib.FieldTheory.Finite.Extension
import Mathlib.RingTheory.AdjoinRoot
open Polynomial
open scoped BigOperators
noncomputable section

namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime]

theorem irred_dvd_frobenius (g:(ZMod p)[X]) (hg:Irreducible g) :
    g ∣ X^(p^g.natDegree)-X := by
  letI : Fact (Irreducible g) := ⟨hg⟩
  letI : Module.Finite (ZMod p) (AdjoinRoot g) := Module.Finite.of_basis (AdjoinRoot.powerBasis hg.ne_zero).basis
  letI : Finite (AdjoinRoot g) := Module.finite_of_finite (ZMod p)
  letI : Fintype (AdjoinRoot g) := Fintype.ofFinite _
  have hc : Fintype.card (AdjoinRoot g)=p^g.natDegree := by
    rw [Module.card_eq_pow_finrank (K:=ZMod p), ZMod.card p]
    congr 1
    exact finrank_quotient_span_eq_natDegree
  rw [←AdjoinRoot.mk_eq_zero, map_sub,map_pow,AdjoinRoot.mk_X,←hc,FiniteField.pow_card,sub_self]
#print axioms irred_dvd_frobenius
theorem irred_of_coprime_small (P:(ZMod p)[X]) (hP:0<P.natDegree)
    (hcop:∀ e:ℕ,0<e→e<P.natDegree→IsCoprime P (X^(p^e)-X)) :
    Irreducible P := by
  obtain ⟨g,hg,hdiv⟩ := exists_irreducible_of_natDegree_pos hP
  have hP0 : P≠0 := by intro he; simp [he] at hP
  have hle := natDegree_le_of_dvd hdiv hP0
  have hdeg : g.natDegree=P.natDegree := by
    apply le_antisymm hle
    by_contra! hlt
    obtain ⟨a,b,hab⟩ := hcop _ hg.natDegree_pos hlt
    have hd : g∣1 := by
      rw [←hab]
      exact dvd_add (dvd_mul_of_dvd_right hdiv _) (dvd_mul_of_dvd_right (irred_dvd_frobenius g hg) _)
    exact hg.not_isUnit (isUnit_of_dvd_one hd)
  obtain ⟨u,hu⟩ := hdiv
  have hu0:u≠0 := by intro hz; apply hP0; simp [hu,hz]
  have hue : u.natDegree=0 := by
    rw [hu,natDegree_mul hg.ne_zero hu0] at hdeg
    omega
  have huU : IsUnit u := by
    rw [eq_C_of_natDegree_eq_zero hue]
    apply isUnit_C.mpr
    have hh : u.coeff 0=u.leadingCoeff := by rw [←coeff_natDegree,hue]
    simpa [hh,←leadingCoeff_eq_zero] using hu0
  rw [hu]
  exact (associated_mul_unit_right g u huU).irreducible hg
#print axioms irred_of_coprime_small
end CircuitCertificate
