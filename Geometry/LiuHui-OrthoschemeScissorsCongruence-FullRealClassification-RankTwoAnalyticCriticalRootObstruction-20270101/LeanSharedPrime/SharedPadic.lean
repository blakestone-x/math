import SharedVal
import SharedSize
import Mathlib.NumberTheory.Padics.PadicVal.Basic
noncomputable section
namespace Orthoscheme
theorem signed_shared_prime_relation {a c d g A D p : ℕ} [Fact p.Prime]
    (ha : 0<a) (hc : 0<c) (hd : 0<d) (hg : 0<g) (hA : 0<A) (hAD : A<D)
    (hag : a=g*A) (hdg : d=g*D)
    (hcop : Nat.Coprime A D) (hp : 3≤p) (hpg : p∣g) (hpc : ¬p∣c)
    {u : ℂ}
    (hu : u≠0) (hu2 : u^2= -((d:ℂ)^2-(a:ℂ)^2-(c:ℂ)^2))
    (hNc : (d:ℂ)^2-(a:ℂ)^2≠0) (hNa : (d:ℂ)^2-(c:ℂ)^2≠0)
    (v : AddValuation ℂ (WithTop ℝ))
    (hv : ∀ n : ℕ, n≠0 → val v (n:ℂ)=padicValNat p n)
    (hsign : val v (u+(c:ℂ))=0)
    (hr : ∃ n : ℕ, 0<n ∧
      ((((u-(c:ℂ))/(u+(c:ℂ)))^a) * (((u-(a:ℂ))/(u+(a:ℂ)))^c) *
        ((((a:ℂ)*(c:ℂ)+(d:ℂ)*u)/((a:ℂ)*(c:ℂ)-(d:ℂ)*u))^d))^n=1) :
    p∣D-A ∧ 2*A*padicValNat p g=(D-A)*padicValNat p (D-A) ∧ g>D := by
  have hD : 0<D := lt_trans hA hAD
  have h2 : val v (2:ℂ)=0 := by
    rw [show (2:ℂ)=((2:ℕ):ℂ) by norm_num,hv 2 (by norm_num),padicValNat.eq_zero_of_not_dvd (show ¬p∣2 by intro h; have H:=Nat.le_of_dvd (by norm_num : 0<2) h; omega),Nat.cast_zero]
  have hcv : val v (c:ℂ)=0 := by rw [hv c hc.ne',padicValNat.eq_zero_of_not_dvd hpc,Nat.cast_zero]
  have hgv : 0<val v (g:ℂ) := by
    rw [hv g hg.ne']
    exact_mod_cast (Nat.pos_of_ne_zero ((dvd_iff_padicValNat_ne_zero hg.ne').mp hpg))
  have hAv : 0≤val v (A:ℂ) := by rw [hv A hA.ne']; positivity
  have hDv : 0≤val v (D:ℂ) := by rw [hv D hD.ne']; positivity
  have hmin : min (val v (A:ℂ)) (val v (D:ℂ))=0 := by
    by_cases h : p∣A
    · have hn : ¬p∣D := by
        intro hD'
        have H := Nat.dvd_gcd h hD'
        rw [hcop.gcd_eq_one] at H
        have := Nat.le_of_dvd (by norm_num : 0<1) H
        omega
      rw [hv D hD.ne',padicValNat.eq_zero_of_not_dvd hn,Nat.cast_zero,min_eq_right hAv]
    · rw [hv A hA.ne',padicValNat.eq_zero_of_not_dvd h,Nat.cast_zero,min_eq_left hDv]
  obtain ⟨hpos,he⟩ := shared_place_valuation_relation v ha hc hd hg hA hAD hag hdg hu hu2 hNc hNa h2 hcv hgv hAv hDv hmin hsign hr
  have hDA : val v ((D:ℂ)-(A:ℂ))=padicValNat p (D-A) := by
    rw [← Nat.cast_sub hAD.le,hv _ (by omega)]
  rw [hDA] at hpos he
  rw [hv g hg.ne',← Nat.cast_sub hAD.le] at he
  have hpd : p∣D-A := (dvd_iff_padicValNat_ne_zero (by omega : D-A≠0)).mpr (by exact_mod_cast hpos.ne')
  have he' : 2*A*padicValNat p g=(D-A)*padicValNat p (D-A) := by exact_mod_cast he
  have hv' : 0<padicValNat p (D-A) := by exact_mod_cast hpos
  have hh : 0<D-A := by omega
  have hcop' : Nat.Coprime A (D-A) := by
    have he : D=A+(D-A) := by omega
    rw [he,Nat.coprime_self_add_right] at hcop
    exact hcop
  have hpow : p^(padicValNat p (D-A)) ∣ D-A := (padicValNat_dvd_iff_le hh.ne').mpr le_rfl
  have hpgpow : p^(padicValNat p g) ∣ g := (padicValNat_dvd_iff_le hg.ne').mpr le_rfl
  have H := shared_prime_size_bound hA hv' hp hcop' he' hpow hpgpow hh hg
  exact ⟨hpd,he',by omega⟩
end Orthoscheme

#print axioms Orthoscheme.signed_shared_prime_relation
