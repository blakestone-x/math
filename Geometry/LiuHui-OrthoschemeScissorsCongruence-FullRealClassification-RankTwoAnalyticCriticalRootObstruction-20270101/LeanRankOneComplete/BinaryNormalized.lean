import BinarySign
import Parity
import BinaryArithmetic
noncomputable section
namespace Orthoscheme
theorem normalized_binary_two {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace 2 v) :
    val v (2:ℂ)=1 := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  rw [show (2:ℂ)=((2:ℕ):ℂ) by norm_num,hv 2 (by norm_num),padicValNat_self]
  norm_num
theorem normalized_binary_odd {n : ℕ} {v : AddValuation ℂ (WithTop ℝ)}
    (hv : NormalizedPlace 2 v) (h : n%2=1) :
    val v (n:ℂ)=0 := by
  rw [hv n (by omega),padicValNat.eq_zero_of_not_dvd (show ¬2∣n by omega),Nat.cast_zero]
theorem normalized_binary_all_odd {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d)
    (hA : a%2=1) (hC : c%2=1) (hD : d%2=1)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace 2 v) : False := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  obtain ⟨data⟩ := integer_slice_data ha hc hd hangle
  have hN1 : 8∣d^2-a^2 := odd_difference_sq_eight hA hD had
  have hN2 : 8∣d^2-c^2 := odd_difference_sq_eight hC hD hcd
  have hN1' : d^2-a^2≠0 := by have := Nat.pow_lt_pow_left had (by norm_num : 2≠0); omega
  have hN2' : d^2-c^2≠0 := by have := Nat.pow_lt_pow_left hcd (by norm_num : 2≠0); omega
  have hp1 : 3≤padicValNat 2 (d^2-a^2) := (padicValNat_dvd_iff_le hN1').mp (show 2^3∣d^2-a^2 from hN1)
  have hp2 : 3≤padicValNat 2 (d^2-c^2) := (padicValNat_dvd_iff_le hN2').mp (show 2^3∣d^2-c^2 from hN2)
  have hp1' : 2<val v ((d:ℂ)^2-(a:ℂ)^2) := by rw [normalized_difference_squares hv had]; exact_mod_cast (show 2<padicValNat 2 (d^2-a^2) by omega)
  have hp2' : 2<val v ((d:ℂ)^2-(c:ℂ)^2) := by rw [normalized_difference_squares hv hcd]; exact_mod_cast (show 2<padicValNat 2 (d^2-c^2) by omega)
  exact binary_all_odd_impossible v had hcd (by exact_mod_cast ha.ne') (by exact_mod_cast hc.ne') data.hu data.hu2 data.hNc data.hNa
    (normalized_binary_two hv) (normalized_binary_odd hv hA) (normalized_binary_odd hv hC) hp1' hp2' data.hr data.hrel
theorem normalized_binary_odd_diagonal {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d) (hA : 2∣a) (hC : c%2=1) (hD : d%2=1)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace 2 v) :
    padicValNat 2 (d^2-c^2) ≤ 2*padicValNat 2 a+2 := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  obtain ⟨data⟩ := integer_slice_data ha hc hd hangle
  have hav : 0<val v (a:ℂ) := by
    rw [hv a ha.ne']
    exact_mod_cast (Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero ha.ne').mp hA))
  have H := binary_odd_diagonal_bound v hcd (by exact_mod_cast ha.ne') (by exact_mod_cast hc.ne')
    (by exact_mod_cast (lt_trans ha had).ne') data.hu data.hu2 data.hNc data.hNa (normalized_binary_two hv)
    hav (normalized_binary_odd hv hC) (normalized_binary_odd hv hD) data.hr
  rw [normalized_difference_squares hv hcd,hv a ha.ne'] at H
  exact_mod_cast H
theorem normalized_binary_unequal_even {a c d : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d) (hA : a%2=1) (hC : 2∣c) (hD : 2∣d)
    (hne : padicValNat 2 c≠padicValNat 2 d)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace 2 v) :
    padicValNat 2 (d^2-c^2)=2 := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  have hd0 : 0<d := lt_trans ha had
  obtain ⟨data⟩ := integer_slice_data ha hc hd hangle
  have hcv := one_le_padicValNat_of_dvd hc.ne' hC
  have hdv := one_le_padicValNat_of_dvd hd0.ne' hD
  have hmin : min (padicValNat 2 c) (padicValNat 2 d)=1 := by
    by_contra H
    have h1 : 1<padicValNat 2 c := by
      by_contra! HH
      have he : padicValNat 2 c=1 := by omega
      apply H
      rw [he,min_eq_left hdv]
    have h2 : 1<padicValNat 2 d := by
      by_contra! HH
      have he : padicValNat 2 d=1 := by omega
      apply H
      rw [he,min_eq_right hcv]
    apply binary_unequal_even_bound v hc (by exact_mod_cast ha.ne') (by exact_mod_cast hc.ne') (by exact_mod_cast hd0.ne')
      data.hu data.hu2 data.hNc data.hNa (normalized_binary_two hv) (normalized_binary_odd hv hA)
    · rw [hv c hc.ne']; exact_mod_cast h1
    · rw [hv d hd0.ne']; exact_mod_cast h2
    · rw [hv c hc.ne',hv d hd0.ne']; exact_mod_cast hne
    · exact data.hr
  have hvC : val v (c:ℂ)=padicValNat 2 c := hv c hc.ne'
  have hvD : val v (d:ℂ)=padicValNat 2 d := hv d hd0.ne'
  have hc0 : (c:ℂ)≠0 := by exact_mod_cast hc.ne'
  have hd0' : (d:ℂ)≠0 := by exact_mod_cast hd0.ne'
  rcases lt_or_gt_of_ne hne with h|h
  · have h1 : val v ((c:ℂ)^2)<val v ((d:ℂ)^2) := by rw [val_pow v hc0,val_pow v hd0',hvC,hvD]; norm_num; exact_mod_cast h
    have H := val_sub_unique_right v (pow_ne_zero _ hd0') (pow_ne_zero _ hc0) h1
    rw [normalized_difference_squares hv hcd,val_pow v hc0,hvC] at H
    rw [min_eq_left h.le] at hmin
    rw [hmin] at H; norm_num at H
    exact_mod_cast H
  · have h1 : val v ((d:ℂ)^2)<val v ((c:ℂ)^2) := by rw [val_pow v hc0,val_pow v hd0',hvC,hvD]; norm_num; exact_mod_cast h
    have H := val_sub_unique v (pow_ne_zero _ hd0') (pow_ne_zero _ hc0) h1
    rw [normalized_difference_squares hv hcd,val_pow v hd0',hvD] at H
    rw [min_eq_right h.le] at hmin
    rw [hmin] at H; norm_num at H
    exact_mod_cast H
theorem normalized_binary_equal_even {a c d g C D m : ℕ}
    (ha : 0<a) (hc : 0<c) (hd : a^2+c^2<d^2)
    (hangle : integerSliceAngleCondition a c d) (hA : a%2=1)
    (hC : 0<C) (hCD : C<D) (hcg : c=g*C) (hdg : d=g*D)
    (hCodd : C%2=1) (hDodd : D%2=1)
    (hm : 0<m) (hg : g=2^m)
    {v : AddValuation ℂ (WithTop ℝ)} (hv : NormalizedPlace 2 v) :
    2≤padicValNat 2 (D-C) ∧ 2*C*m=(D-C)*(padicValNat 2 (D-C)-1) := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hg0 : 0<g := by rw [hg]; positivity
  have ⟨had,hcd⟩ := lengths_lt_diagonal ha hc hd
  obtain ⟨data⟩ := integer_slice_data ha hc hd hangle
  obtain ⟨hminus,hplus,hmin,hmax⟩ := odd_sum_difference_two_vals hCodd hDodd hCD
  have hgv : val v (g:ℂ)=m := by rw [hv g hg0.ne',hg,padicValNat.prime_pow]
  have hmv : val v ((D:ℂ)-(C:ℂ))=padicValNat 2 (D-C) := by rw [← Nat.cast_sub hCD.le,hv _ (by omega)]
  have hpv : val v ((D:ℂ)+(C:ℂ))=padicValNat 2 (D+C) := by rw [← Nat.cast_add,hv _ (by omega)]
  have h1 : 1≤val v ((D:ℂ)-(C:ℂ)) := by rw [hmv]; exact_mod_cast hminus
  have h2 : 1≤val v ((D:ℂ)+(C:ℂ)) := by rw [hpv]; exact_mod_cast hplus
  have h3 : min (val v ((D:ℂ)-(C:ℂ))) (val v ((D:ℂ)+(C:ℂ)))=1 := by
    rw [hmv,hpv,← Nat.cast_min,hmin]; norm_num
  have h4 : 2≤max (val v ((D:ℂ)-(C:ℂ))) (val v ((D:ℂ)+(C:ℂ))) := by
    rw [hmv,hpv,← Nat.cast_max]; exact_mod_cast hmax
  obtain ⟨h5,h6,h7⟩ := binary_equal_sign_free v ha hc (lt_trans ha had) hg0 hC hCD hcg hdg
    data.hu data.hu2 data.hNc data.hNa (normalized_binary_two hv) (normalized_binary_odd hv hA)
    (by rw [hgv]; exact_mod_cast hm) (normalized_binary_odd hv hCodd) (normalized_binary_odd hv hDodd) h1 h2 h3 h4 data.hr
  rw [hmv] at h5 h7
  have hcast : ((padicValNat 2 (D-C)-1:ℕ):ℝ)=(padicValNat 2 (D-C):ℝ)-1 := by rw [Nat.cast_sub hminus]; norm_num
  rw [hgv,← Nat.cast_sub hCD.le,← hcast] at h7
  exact ⟨by exact_mod_cast h5,by exact_mod_cast h7⟩
end Orthoscheme
#print axioms Orthoscheme.normalized_binary_two
#print axioms Orthoscheme.normalized_binary_odd
#print axioms Orthoscheme.normalized_binary_all_odd
#print axioms Orthoscheme.normalized_binary_odd_diagonal
#print axioms Orthoscheme.normalized_binary_unequal_even
#print axioms Orthoscheme.normalized_binary_equal_even
