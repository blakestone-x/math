import CertificateCore
open Polynomial
namespace CircuitCertificate
variable {p:ℕ} [Fact p.Prime]
theorem irred_of_coprime_divisors (P:(ZMod p)[X]) (hP:0<P.natDegree)
    (hsplit:P∣X^(p^P.natDegree)-X)
    (hcop:∀ e:ℕ,0<e→e<P.natDegree→e∣P.natDegree→IsCoprime P (X^(p^e)-X)) :
    Irreducible P := by
  obtain ⟨g,hg,hdiv⟩ := exists_irreducible_of_natDegree_pos hP
  have hP0 : P≠0 := by intro he; simp [he] at hP
  have hle := natDegree_le_of_dvd hdiv hP0
  have hgd : g.natDegree∣P.natDegree := by
    apply hg.natDegree_dvd_of_dvd_X_pow_card_pow_sub_X
    rw [Nat.card_eq_fintype_card,ZMod.card]
    exact hdiv.trans hsplit
  have hdeg : g.natDegree=P.natDegree := by
    apply le_antisymm hle
    by_contra! hlt
    obtain ⟨a,b,hab⟩ := hcop _ hg.natDegree_pos hlt hgd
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
#print axioms irred_of_coprime_divisors
end CircuitCertificate
