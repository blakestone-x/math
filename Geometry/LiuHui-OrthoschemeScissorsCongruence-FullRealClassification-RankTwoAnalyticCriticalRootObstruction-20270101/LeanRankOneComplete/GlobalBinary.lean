import BinaryNormalized
noncomputable section
namespace Orthoscheme
open scoped Nat
theorem gcd_power_two_of_no_odd {g : ℕ} (hg : g≠0)
    (h : ∀ p : ℕ, p.Prime → 3≤p → ¬p∣g) :
    g=2^(padicValNat 2 g) := by
  have H : ordCompl[2] g=1 := by
    apply Nat.eq_one_iff_not_exists_prime_dvd.mpr
    intro p hp hdiv
    by_cases he : p=2
    · subst p; exact Nat.not_dvd_ordCompl Nat.prime_two hg hdiv
    · have hp3 : 3≤p := by have := hp.two_le; omega
      exact h p hp hp3 (dvd_trans hdiv (Nat.ordCompl_dvd g 2))
  have he := pow_two_oddpart g
  rw [H,mul_one] at he
  exact he.symm
theorem val_two_gcd {c d : ℕ} (hc : c≠0) (hd : d≠0) :
    padicValNat 2 (Nat.gcd c d)=min (padicValNat 2 c) (padicValNat 2 d) := by
  have h := congrArg (fun f : ℕ →₀ ℕ => f 2) (Nat.factorization_gcd hc hd)
  simpa [Nat.factorization_def _ Nat.prime_two] using h
theorem oddpart_contradiction_of_odd {n a : ℕ} (ha : 0<a) (hn : n%2=1) (hgt : a^2<n)
    (hdiv : ordCompl[2] n ∣ a^2) : False := by
  have h : ordCompl[2] n=n := (Nat.ordCompl_eq_self_iff_zero_or_not_dvd n Nat.prime_two).mpr (Or.inr (by omega))
  rw [h] at hdiv
  have H := Nat.le_of_dvd (Nat.pow_pos ha : 0<a^2) hdiv
  omega
theorem ratio_from_oddpart_case {a c d : ℕ} (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hodd : ordCompl[2] (d^2-c^2) ∣ a^2)
    (hval : padicValNat 2 (d^2-c^2) ≤ 2*padicValNat 2 a+2) :
    rationalPi (Real.arctan ((a:ℝ)/Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2))) := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  have hgt : a^2<d^2-c^2 := by omega
  have hd' : (a:ℝ)^2+(c:ℝ)^2<(d:ℝ)^2 := by exact_mod_cast hd
  have ha' : (0:ℝ)<a := by exact_mod_cast ha
  let B:=Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2)
  have hB : 0<B := Real.sqrt_pos.mpr (by linarith)
  have hB2 : B^2=(d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2 := Real.sq_sqrt (by linarith)
  have he := oddpart_ratio_classification ha hgt hodd hval
  have hcd2 : c^2≤d^2 := Nat.pow_le_pow_left hcd.le _
  rw [Nat.cast_sub hcd2,Nat.cast_pow,Nat.cast_pow] at he
  have H : (a:ℝ)^2+B^2=(d:ℝ)^2-(c:ℝ)^2 := by rw [hB2]; ring
  apply gamma_rational_from_ratio ha' hB
  rw [H]
  exact he
theorem g1_size_when_a_odd {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2) (haodd : a%2=1) (hdeven : 2∣d)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a d) c=1) :
    Nat.gcd a d>1 ∧ ∃ p : ℕ, p.Prime ∧ 3≤p ∧ p∣Nat.gcd a d ∧
      p∣d/Nat.gcd a d-a/Nat.gcd a d ∧ Nat.gcd a d>d/Nat.gcd a d := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  let g:=Nat.gcd a d
  have hg : 0<g := Nat.gcd_pos_of_pos_left _ ha
  have hg1 : 1<g := by
    by_contra! H
    have he : g=1 := by omega
    have hcommon : ∀ p, p.Prime → 3≤p → ¬p∣Nat.gcd a d := by
      intro p hp hp3 hdiv
      change p∣g at hdiv; rw [he] at hdiv
      have H:=Nat.le_of_dvd (by norm_num : 0<1) hdiv; omega
    have hod := no_odd_common_divisor_oddpart_bound hc ha (by simpa [add_comm] using hd)
      (integer_slice_swap hangle) hplaces hcommon
    have hpar : a%2≠d%2 := by omega
    exact oddpart_contradiction_of_odd hc (opposite_parity_difference_sq_odd hpar had) (by omega : c^2<d^2-a^2) hod
  obtain ⟨p,hp,hpg⟩ := Nat.exists_prime_and_dvd hg1.ne'
  have hpne : p≠2 := by
    intro H; subst p
    have H' := dvd_trans hpg (Nat.gcd_dvd_left a d)
    omega
  have hp3 : 3≤p := by have := hp.two_le; omega
  letI : Fact p.Prime := ⟨hp⟩
  obtain ⟨hh,hsize⟩ := common_odd_prime_size ha hc hd hangle hplaces hprim hp3 hpg
  exact ⟨hg1,p,hp,hp3,hpg,hh,hsize⟩
theorem binary_equal_exception_impossible {a : ℕ} (ha : 0<a) (haodd : a%2=1)
    (hd : a^2+4^2<20^2) (hangle : integerSliceAngleCondition a 4 20)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a 20) 4=1) : False := by
  obtain ⟨hg1,p,hp,hp3,hpg,hh,hsize⟩ := g1_size_when_a_odd ha (by norm_num : 0<4) hd haodd (by norm_num : 2∣20) hangle hplaces hprim
  have ha20 : a<20 := (lengths_lt_diagonal ha (by norm_num : 0<4) hd).1
  have hgdiv : Nat.gcd a 20∣20 := Nat.gcd_dvd_right _ _
  have hgodd : ¬2∣Nat.gcd a 20 := by
    intro h
    have H := dvd_trans h (Nat.gcd_dvd_left a 20)
    omega
  have hg5 : Nat.gcd a 20=5 := by
    have hgle : Nat.gcd a 20≤20 := Nat.le_of_dvd (by norm_num) hgdiv
    have hcheck : ∀ g : Fin 21, g.val∣20 → ¬2∣g.val → 1<g.val → g.val=5 := by decide
    exact hcheck ⟨Nat.gcd a 20,by omega⟩ hgdiv hgodd hg1
  have hp5 : p=5 := by
    rw [hg5] at hpg
    have H := (Nat.Prime.dvd_iff_not_coprime hp).mp hpg
    exact (Nat.prime_dvd_prime_iff_eq hp (by norm_num : Nat.Prime 5)).mp hpg
  have hA : a=5 ∨ a=15 := by
    have H := Nat.gcd_dvd_left a 20
    rw [hg5] at H
    obtain ⟨k,hk⟩ := H
    omega
  rw [hg5,hp5] at hh
  rcases hA with H|H <;> rw [H] at hh <;> norm_num at hh
theorem primitive_integer_zero_forces_rational_angle_or_impossible {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hplaces : AllNormalizedPlaces) (hprim : Nat.gcd (Nat.gcd a d) c=1)
    (hcommon : ∀ p, p.Prime → 3≤p → ¬p∣Nat.gcd c d) :
    rationalPi (Real.arctan ((a:ℝ)/Real.sqrt ((d:ℝ)^2-(a:ℝ)^2-(c:ℝ)^2))) := by
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  have hd0 : 0<d := lt_trans ha had
  have hod := no_odd_common_divisor_oddpart_bound ha hc hd hangle hplaces hcommon
  have hpar : c%2=d%2 := by
    by_contra H
    exact oddpart_contradiction_of_odd ha (opposite_parity_difference_sq_odd H hcd) (by omega : a^2<d^2-c^2) hod
  obtain ⟨v,hv⟩ := hplaces 2 Nat.prime_two
  by_cases hce : 2∣c
  · have hde : 2∣d := by omega
    have haodd : a%2=1 := by
      by_contra H
      have hae : 2∣a := by omega
      have H' := Nat.dvd_gcd (Nat.dvd_gcd hae hde) hce
      rw [hprim] at H'; norm_num at H'
    by_cases hunequal : padicValNat 2 c≠padicValNat 2 d
    · have H := normalized_binary_unequal_even ha hc hd hangle haodd hce hde hunequal hv
      exact ratio_from_oddpart_case ha hc hd hod (by rw [H]; omega)
    · have heq : padicValNat 2 c=padicValNat 2 d := not_ne_iff.mp hunequal
      let g := Nat.gcd c d
      let m := padicValNat 2 g
      let C := c/g
      let D := d/g
      obtain ⟨hg,hC,hCD,hcg,hdg,hcop⟩ := prime_gcd_division hc hcd
      have hgp : g=2^m := gcd_power_two_of_no_odd hg.ne' hcommon
      have hm : m=padicValNat 2 c := by dsimp [m,g]; rw [val_two_gcd hc.ne' hd0.ne',heq,min_self]
      haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      have hm0 : 0<m := by rw [hm]; exact Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero hc.ne').mp hce)
      have hD : 0<D := lt_trans hC hCD
      have hCv : padicValNat 2 C=0 := by
        have H := congrArg (padicValNat 2) hcg
        change padicValNat 2 c=padicValNat 2 (g*C) at H
        rw [padicValNat.mul hg.ne' hC.ne'] at H
        change padicValNat 2 c=m+padicValNat 2 C at H
        omega
      have hDv : padicValNat 2 D=0 := by
        have H := congrArg (padicValNat 2) hdg
        change padicValNat 2 d=padicValNat 2 (g*D) at H
        rw [padicValNat.mul hg.ne' hD.ne'] at H
        change padicValNat 2 d=m+padicValNat 2 D at H
        omega
      have hCodd : C%2=1 := by
        by_contra H
        have H' : 2∣C := by omega
        exact ((dvd_iff_padicValNat_ne_zero hC.ne').mp H') hCv
      have hDodd : D%2=1 := by
        by_contra H
        have H' : 2∣D := by omega
        exact ((dvd_iff_padicValNat_ne_zero hD.ne').mp H') hDv
      obtain ⟨hk,hrel⟩ := normalized_binary_equal_even ha hc hd hangle haodd hC hCD hcg hdg hCodd hDodd hm0 hgp hv
      rcases binary_equal_arithmetic hC hCD hk hcop rfl hrel with ⟨h1,h2,h3⟩|hsize
      · change C=1 at h1
        change D=5 at h2
        change c=g*C at hcg; change d=g*D at hdg
        rw [hgp,h3,h1] at hcg
        rw [hgp,h3,h2] at hdg
        norm_num at hcg hdg
        subst c; subst d
        exact False.elim (binary_equal_exception_impossible ha haodd hd hangle hplaces hprim)
      · obtain ⟨hg1,p,hp,hp3,hpg,hh,hsize1⟩ := g1_size_when_a_odd ha hc hd haodd hde hangle hplaces hprim
        obtain ⟨hg1',hA1,hAD1,ha1,hd1,hcop1⟩ := prime_gcd_division ha had
        have hcop' := shared_gcd_coprime hprim
        have hdiv1 : Nat.gcd a d∣D := by
          apply hcop'.dvd_of_dvd_mul_left
          change d=g*D at hdg
          rw [← hdg]; exact Nat.gcd_dvd_right a d
        have hdiv2 : g∣d/Nat.gcd a d := by
          apply hcop'.symm.dvd_of_dvd_mul_left
          rw [← hd1]; exact Nat.gcd_dvd_right c d
        rw [← hgp] at hsize
        exact False.elim (two_shared_divisors_impossible hsize1 hsize hdiv1 hdiv2 (lt_trans hA1 hAD1) hD)
  · have hcodd : c%2=1 := by omega
    have hdodd : d%2=1 := by omega
    have hae : 2∣a := by
      by_contra H
      have haodd : a%2=1 := by omega
      exact normalized_binary_all_odd ha hc hd hangle haodd hcodd hdodd hv
    exact ratio_from_oddpart_case ha hc hd hod (normalized_binary_odd_diagonal ha hc hd hangle hae hcodd hdodd hv)
end Orthoscheme
#print axioms Orthoscheme.gcd_power_two_of_no_odd
#print axioms Orthoscheme.val_two_gcd
#print axioms Orthoscheme.oddpart_contradiction_of_odd
#print axioms Orthoscheme.ratio_from_oddpart_case
#print axioms Orthoscheme.g1_size_when_a_odd
#print axioms Orthoscheme.binary_equal_exception_impossible
#print axioms Orthoscheme.primitive_integer_zero_forces_rational_angle_or_impossible
