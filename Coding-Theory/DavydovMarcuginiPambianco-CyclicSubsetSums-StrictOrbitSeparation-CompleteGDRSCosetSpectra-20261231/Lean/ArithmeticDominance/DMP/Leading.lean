import DMP.Ramanujan
namespace DMP
open Finset

def Diff (g a b d:ℕ) : Prop :=
  ∃ p r:ℕ, Nat.Prime p ∧ 1≤r ∧ d=p^r ∧ d∣g ∧ ¬(d∣a ↔ d∣b)

theorem gcd_of_bits (g a b:ℕ)
    (h:∀ p r, Nat.Prime p → 1≤r → p^r∣g → (p^r∣a ↔ p^r∣b)) :
    a.gcd g=b.gcd g := by
  apply Nat.dvd_antisymm
  · apply Nat.dvd_gcd
    · apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
      intro p r hp hd
      by_cases hr:r=0
      · subst r; simp
      · exact (h p r hp (by omega) (dvd_trans hd (Nat.gcd_dvd_right _ _))).mp
          (dvd_trans hd (Nat.gcd_dvd_left _ _))
    · exact Nat.gcd_dvd_right _ _
  · apply Nat.dvd_gcd
    · apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
      intro p r hp hd
      by_cases hr:r=0
      · subst r; simp
      · exact (h p r hp (by omega) (dvd_trans hd (Nat.gcd_dvd_right _ _))).mpr
          (dvd_trans hd (Nat.gcd_dvd_left _ _))
    · exact Nat.gcd_dvd_right _ _

theorem bits_of_gcd (g a b d:ℕ) (h:a.gcd g=b.gcd g) (hd:d∣g) :
    d∣a ↔ d∣b := by
  constructor
  · intro ha; exact dvd_trans (h ▸ Nat.dvd_gcd ha hd) (Nat.gcd_dvd_left _ _)
  · intro hb; exact dvd_trans (h.symm ▸ Nat.dvd_gcd hb hd) (Nat.gcd_dvd_left _ _)

theorem diff_exists (g a b:ℕ) (h:a.gcd g≠b.gcd g) : ∃ d, Diff g a b d := by
  classical
  by_contra hn
  apply h
  apply gcd_of_bits
  intro p r hp hr hd
  by_contra hdiff
  exact hn ⟨p^r,p,r,hp,hr,rfl,hd,hdiff⟩

theorem pp_congr_bits (p r a b:ℕ) (h1:p^r∣a↔p^r∣b) (h2:p^(r-1)∣a↔p^(r-1)∣b) :
    pp p r a=pp p r b := by unfold pp; simp [h1,h2]

theorem ram_of_bits (d a b:ℕ)
    (h:∀ p r, Nat.Prime p → 1≤r → p^r∣d → (p^r∣a↔p^r∣b)) :
    ram d a=ram d b := by
  unfold ram
  apply Finset.prod_congr rfl
  intro p hp
  have hp' := factor_mem d p hp
  apply pp_congr_bits
  · exact h p _ hp'.1 hp'.2.1 hp'.2.2
  · by_cases hr:d.factorization p-1=0
    · rw [hr,pow_zero]; simp
    · exact h p _ hp'.1 (by omega) (dvd_trans (Nat.pow_dvd_pow p (by omega)) hp'.2.2)

theorem ram_gcd (g d a b:ℕ) (hd:d∣g) (h:a.gcd g=b.gcd g) :
    ram d a=ram d b := by
  exact ram_of_bits d a b (fun p r _ _ hpd => bits_of_gcd g a b _ h (dvd_trans hpd hd))

theorem ram_before (g a b d0 d:ℕ) (hd:d∣g) (hdpos:0<d) (hlt:d<d0)
    (hmin:∀ e<d0, ¬Diff g a b e) : ram d a=ram d b := by
  apply ram_of_bits
  intro p r hp hr hpd
  by_contra hdiff
  exact hmin (p^r) (lt_of_le_of_lt (Nat.le_of_dvd hdpos hpd) hlt)
    ⟨p,r,hp,hr,rfl,dvd_trans hpd hd,hdiff⟩

def bit (d a:ℕ) : ℚ := if d∣a then 1 else 0

theorem leading_diff (g a b d0:ℕ) (h:Diff g a b d0)
    (hmin:∀ e<d0, ¬Diff g a b e) :
    ram d0 a-ram d0 b=(d0:ℚ)*(bit d0 a-bit d0 b) ∧
      (bit d0 a-bit d0 b=1 ∨ bit d0 a-bit d0 b= -1) := by
  obtain ⟨p,r,hp,hr,rfl,hd,hdiff⟩:=h
  have hprev : p^(r-1)∣a↔p^(r-1)∣b := by
    by_cases h0:r-1=0
    · rw [h0,pow_zero]; simp
    · by_contra hh
      exact hmin _ (Nat.pow_lt_pow_right hp.one_lt (by omega))
        ⟨p,r-1,hp,by omega,rfl,dvd_trans (Nat.pow_dvd_pow p (by omega)) hd,hh⟩
  rw [ram_primepow p r a hp hr,ram_primepow p r b hp hr]
  have hdiv : p^(r-1)∣p^r := Nat.pow_dvd_pow p (by omega)
  by_cases ha:p^r∣a <;> by_cases hb:p^r∣b
  · exact False.elim (hdiff (by simp [ha,hb]))
  · have hap:=dvd_trans hdiv ha
    have hbp:=hprev.mp hap
    simp [pp,bit,ha,hb,hbp]
  · have hbp:=dvd_trans hdiv hb
    have hap:=hprev.mpr hbp
    simp [pp,bit,ha,hb,hap]
    ring
  · exact False.elim (hdiff (by simp [ha,hb]))

end DMP

#print axioms DMP.gcd_of_bits
#print axioms DMP.bits_of_gcd
#print axioms DMP.diff_exists
#print axioms DMP.pp_congr_bits
#print axioms DMP.ram_of_bits
#print axioms DMP.ram_gcd
#print axioms DMP.ram_before
#print axioms DMP.leading_diff
