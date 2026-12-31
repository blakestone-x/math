import VanWerde.Orthogonal
import Mathlib.NumberTheory.LegendreSymbol.Basic
namespace VanWerde

theorem level_no_common (r s : ℚ) {R S : ℤ} (hr : r=(R:ℚ)/level r s)
    (hs : s=(S:ℚ)/level r s) (p : ℕ) (hp : 1<p) :
    ¬ ((p:ℤ)∣R ∧ (p:ℤ)∣S ∧ p∣level r s) := by
  rintro ⟨⟨u,hu⟩,⟨v,hv⟩,⟨l,hl⟩⟩
  have hpos := (level_denom r s).1
  have hlpos : 0<l := by
    by_contra h
    have : l=0 := by omega
    simp [this] at hl
    omega
  have hlq : (l:ℚ)≠0 := by exact_mod_cast (Nat.ne_of_gt hlpos)
  have hpq : (p:ℚ)≠0 := by exact_mod_cast (show p≠0 by omega)
  have Hq : (level r s:ℚ)=(p:ℚ)*l := by exact_mod_cast hl
  have hd : Denom r s l := by
    refine ⟨hlpos,u,v,?_,?_⟩
    · rw [hr,hu]
      push_cast
      rw [Hq]
      field_simp
    · rw [hs,hv]
      push_cast
      rw [Hq]
      field_simp
  have hm := level_min r s hd
  have hlt : l<p*l := by nlinarith
  omega

theorem level_split_prime (r s : ℚ) (h : r^2+s^2=1)
    (p : ℕ) (hp : Nat.Prime p) (hd : p∣level r s) : p%4=1 := by
  obtain ⟨R,S,hr,hs,hn,hodd⟩ := rational_unit_level r s h
  have hp2 : p≠2 := by
    intro hh
    rw [hh] at hd
    omega
  letI : Fact p.Prime := ⟨hp⟩
  have hL : (level r s:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).2 hd
  have hnorm : (R:ZMod p)^2+(S:ZMod p)^2=0 := by
    have H := congrArg (fun x : ℤ => (x:ZMod p)) hn
    push_cast at H
    simpa only [hL,zero_pow (by decide : (2:ℕ)≠0)] using H
  have hRorS : (R:ZMod p)≠0 ∨ (S:ZMod p)≠0 := by
    by_contra hh
    push Not at hh
    exact level_no_common r s hr hs p hp.one_lt ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hh.1,
      (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).1 hh.2,hd⟩
  have hS : (S:ZMod p)≠0 := by
    intro hz
    rw [hz,zero_pow (by decide : (2:ℕ)≠0),add_zero,pow_eq_zero_iff (by decide : (2:ℕ)≠0)] at hnorm
    exact hRorS.elim (fun f=>f hnorm) (fun f=>f hz)
  have hsq : IsSquare (-1 : ZMod p) := by
    refine ⟨(R:ZMod p)/(S:ZMod p),?_⟩
    have H : (R:ZMod p)^2 = -(S:ZMod p)^2 := eq_neg_of_add_eq_zero_left hnorm
    field_simp
    linear_combination -H
  have H := ZMod.exists_sq_eq_neg_one_iff.mp hsq
  have Ho := hp.eq_two_or_odd.resolve_left hp2
  omega

end VanWerde

#print axioms VanWerde.level_no_common
#print axioms VanWerde.level_split_prime
