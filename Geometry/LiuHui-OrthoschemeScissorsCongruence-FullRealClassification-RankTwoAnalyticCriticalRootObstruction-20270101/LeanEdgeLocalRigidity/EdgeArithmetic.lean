import EdgeCandidate
noncomputable section
namespace Orthoscheme
theorem pow_gt_linear {p e : ℕ} (hp : 2≤p) (he : 2≤e) : e*(p-1)+1<p^e := by
  let x:=p-1
  have hx : 0<x := by dsimp [x]; omega
  have hpx : p=x+1 := by dsimp [x]; omega
  rw [show p-1=x from rfl,hpx]
  induction e, he using Nat.le_induction with
  | base =>
    rw [pow_two]
    nlinarith [Nat.mul_pos hx hx]
  | succ e he ih =>
    rw [pow_succ]
    have H := Nat.mul_lt_mul_of_pos_right ih (by omega : 0<x+1)
    nlinarith [Nat.zero_le (e*(x*x))]
theorem edge_candidate_arithmetic {p k H e : ℕ} (hp:p.Prime)
    (hk:0<k) (he:0<e)
    (hH:2*H=p^(k-1)*(p-1))
    (hV:padicValNat p (2*e*H+1)=e) :
    k=1 ∧ e=1 ∧ 2*H=p-1 := by
  letI : Fact p.Prime := ⟨hp⟩
  have hpdiv : p∣2*e*H+1 := (dvd_iff_padicValNat_ne_zero (by omega : 2*e*H+1≠0)).mpr (by rw [hV]; exact he.ne')
  have hk1 : k=1 := by
    by_contra H'
    have hk2 : 2≤k := by omega
    have hd : p∣p^(k-1) := dvd_pow_self p (by omega)
    have hdH : p∣2*H := by rw [hH]; exact dvd_mul_of_dvd_left hd _
    have hd' : p∣2*e*H := by rw [show 2*e*H=e*(2*H) by ring]; exact dvd_mul_of_dvd_right hdH _
    have H := Nat.dvd_sub hpdiv hd'
    rw [Nat.add_sub_cancel_left] at H
    have := Nat.le_of_dvd (by norm_num : 0<1) H
    have := hp.two_le
    omega
  have hH' : 2*H=p-1 := by simpa [hk1] using hH
  have hpow : p^e∣2*e*H+1 := (padicValNat_dvd_iff_le (by omega : 2*e*H+1≠0)).mpr (by rw [hV])
  have hle := Nat.le_of_dvd (by omega : 0<2*e*H+1) hpow
  rw [show 2*e*H=e*(2*H) by ring,hH'] at hle
  by_contra! H
  have he2 : 2≤e := by omega
  exact (not_le_of_gt (pow_gt_linear hp.two_le he2)) hle
end Orthoscheme
#print axioms Orthoscheme.pow_gt_linear
#print axioms Orthoscheme.edge_candidate_arithmetic
