import Mathlib.Tactic

open Finset
namespace FiniteHierarchy

def profile (p : ℕ) (j L x : ℝ) : ℝ := 2*j*x+L*x^p

theorem strict_power_tangent (p : ℕ) (hp : 2 ≤ p) (x m : ℝ)
    (hx : 0 ≤ x) (hm : 0 < m) (hne : x≠m) :
    (m^p+(p:ℝ)*m^(p-1)*(x-m)) < x^p := by
  have he := geom_sum₂_mul x m p
  have hsum : (∑ i ∈ range p, m^(p-1))=(p:ℝ)*m^(p-1) := by simp
  by_cases h : m < x
  · have hs : (p:ℝ)*m^(p-1) < ∑ i ∈ range p, x^i*m^(p-1-i) := by
      rw [← hsum]
      apply sum_lt_sum
      · intro i hi
        have hi' := mem_range.mp hi
        rw [show m^(p-1)=m^i*m^(p-1-i) by rw [← pow_add]; congr 1; omega]
        exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hm.le h.le _) (pow_nonneg hm.le _)
      · refine ⟨1,mem_range.mpr (by omega),?_⟩
        rw [show m^(p-1)=m^1*m^(p-1-1) by rw [← pow_add]; congr 1; omega]
        exact mul_lt_mul_of_pos_right (by simpa using h) (pow_pos hm _)
    have ht := mul_lt_mul_of_pos_right hs (sub_pos.mpr h)
    linarith
  · have h' : x < m := lt_of_le_of_ne (le_of_not_gt h) hne
    have hs : (∑ i ∈ range p, x^i*m^(p-1-i)) < (p:ℝ)*m^(p-1) := by
      rw [← hsum]
      apply sum_lt_sum
      · intro i hi
        have hi' := mem_range.mp hi
        rw [show m^(p-1)=m^i*m^(p-1-i) by rw [← pow_add]; congr 1; omega]
        exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hx h'.le _) (pow_nonneg hm.le _)
      · refine ⟨1,mem_range.mpr (by omega),?_⟩
        rw [show m^(p-1)=m^1*m^(p-1-1) by rw [← pow_add]; congr 1; omega]
        exact mul_lt_mul_of_pos_right (by simpa using h') (pow_pos hm _)
    have ht := mul_lt_mul_of_neg_right hs (sub_neg.mpr h')
    linarith

theorem exact_stationary_max (p : ℕ) (hp : 2 ≤ p) (j L m : ℝ)
    (hj : 0 < j) (hL : L < 0) (hm : 0 < m)
    (eq : (p:ℝ)*(-L)*m^(p-1)=2*j) :
    profile p j L m = 2*j*((p:ℝ)-1)/p*m ∧
    ∀ x ≥ 0, profile p j L x ≤ profile p j L m ∧
      (profile p j L x=profile p j L m ↔ x=m) := by
  have hpn : (p:ℝ)≠0 := by positivity
  have hpw : m^p=m^(p-1)*m := by rw [← pow_succ]; congr 1; omega
  have hpm : (p:ℝ)*(-L)*m^p=2*j*m := by rw [hpw,← mul_assoc,eq]
  refine ⟨?_,?_⟩
  · unfold profile
    have he : L*m^p = -(2*j*m)/p := by apply (eq_div_iff hpn).mpr; nlinarith
    rw [he]
    field_simp
    ring
  · intro x hx
    by_cases h : x=m
    · subst x; simp
    · have ht := strict_power_tangent p hp x m hx hm h
      have hlt := mul_lt_mul_of_neg_left ht hL
      have he : L*((p:ℝ)*m^(p-1)*(x-m))= -2*j*(x-m) := by
        calc
          _ = -((p:ℝ)*(-L)*m^(p-1))*(x-m) := by ring
          _ = _ := by rw [eq]; ring
      rw [mul_add,he] at hlt
      have hp' : profile p j L x < profile p j L m := by unfold profile; nlinarith
      exact ⟨hp'.le,⟨fun h' => False.elim (ne_of_lt hp' h'),fun h' => False.elim (h h')⟩⟩

theorem positive_root (p : ℕ) (hp : 2 ≤ p) (a : ℝ) (ha : 0 < a) :
    let m := a^(1/((p:ℝ)-1))
    0 < m ∧ m^(p-1)=a := by
  dsimp
  have hpc : (1:ℝ) < p := by exact_mod_cast (show 1 < p by omega)
  have hpp : 0 < (p:ℝ)-1 := by linarith
  refine ⟨Real.rpow_pos_of_pos ha _,?_⟩
  rw [← Real.rpow_natCast,← Real.rpow_mul ha.le]
  rw [Nat.cast_sub (by omega : 1≤p),Nat.cast_one]
  rw [div_mul_cancel₀ _ hpp.ne',Real.rpow_one]

theorem finite_profile_optimizer (p : ℕ) (hp : 2 ≤ p) (j L : ℝ)
    (hj : 0 < j) (hL : L < 0) :
    let m := (2*j/(-(p:ℝ)*L))^(1/((p:ℝ)-1))
    0 < m ∧ profile p j L m = 2*j*((p:ℝ)-1)/p*m ∧
    ∀ x ≥ 0, profile p j L x ≤ profile p j L m ∧
      (profile p j L x=profile p j L m ↔ x=m) := by
  let m := (2*j/(-(p:ℝ)*L))^(1/((p:ℝ)-1))
  have hp' : 0 < (p:ℝ) := by positivity
  have hden : 0 < -(p:ℝ)*L := mul_pos_of_neg_of_neg (neg_neg_of_pos hp') hL
  have ha : 0 < 2*j/(-(p:ℝ)*L) := div_pos (by positivity) hden
  have hm := positive_root p hp _ ha
  change 0 < m ∧ m^(p-1)=2*j/(-(p:ℝ)*L) at hm
  have he : (p:ℝ)*(-L)*m^(p-1)=2*j := by
    rw [hm.2]
    rw [show (p:ℝ)*(-L)=-(p:ℝ)*L by ring]
    exact mul_div_cancel₀ _ hden.ne'
  exact ⟨hm.1,exact_stationary_max p hp j L m hj hL hm.1 he⟩

theorem critical_sign (p : ℕ) (hp : 2 ≤ p) (j L x : ℝ)
    (hj : 0 < j) (hL : L < 0) (hx : 0 < x) :
    let c := (2*j/(-L))^(1/((p:ℝ)-1))
    (0 < profile p j L x ↔ x < c) ∧ (profile p j L x < 0 ↔ c < x) := by
  let c := (2*j/(-L))^(1/((p:ℝ)-1))
  have hneg : 0 < -L := neg_pos.mpr hL
  have hc := positive_root p hp (2*j/(-L)) (div_pos (by positivity) hneg)
  change 0 < c ∧ c^(p-1)=2*j/(-L) at hc
  have he : (-L)*c^(p-1)=2*j := by rw [hc.2,mul_div_cancel₀ _ hneg.ne']
  have hpw : x^p=x*x^(p-1) := by rw [← pow_succ',show p-1+1=p by omega]
  have hf : profile p j L x=(-L)*x*(c^(p-1)-x^(p-1)) := by
    unfold profile
    rw [hpw]
    nlinarith [congrArg (fun y:ℝ => y*x) he]
  have hpos : 0 < (-L)*x := mul_pos hneg hx
  have hpn : p-1≠0 := by omega
  constructor
  · rw [hf,mul_pos_iff_of_pos_left hpos,sub_pos]
    constructor
    · intro hh
      by_contra h
      have hle := pow_le_pow_left₀ hc.1.le (le_of_not_gt h) (p-1)
      linarith
    · intro h
      exact pow_lt_pow_left₀ h hx.le hpn
  · rw [hf]
    constructor
    · intro hh
      by_contra h
      have hle := pow_le_pow_left₀ hx.le (le_of_not_gt h) (p-1)
      exact not_lt_of_ge (mul_nonneg hpos.le (sub_nonneg.mpr hle)) hh
    · intro h
      exact mul_neg_of_pos_of_neg hpos (sub_neg.mpr (pow_lt_pow_left₀ h hc.1.le hpn))

def evenMoment (p : ℕ) : ℕ :=
  match p with
  | 0 => 1
  | p+1 => (2*p+1)*evenMoment p

theorem evenMoment_pos (p : ℕ) : 0 < evenMoment p := by
  induction p with
  | zero => simp [evenMoment]
  | succ p ih => rw [evenMoment]; positivity

theorem tuning_increment (p : ℕ) (hp : 0 < p) (j : ℝ) :
    j*(2*(p:ℝ)-1)*evenMoment (p-1)+j*evenMoment p=2*j*evenMoment p := by
  have he : (evenMoment p:ℝ)=(2*(p:ℝ)-1)*evenMoment (p-1) := by
    obtain ⟨q,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : p≠0)
    rw [evenMoment]
    push_cast
    ring
  nlinarith [congrArg (fun x : ℝ => j*x) he]

theorem exact_jet_choice (p : ℕ) (j old target : ℝ) (hj : 0 < j) :
    ∃ θ : ℝ, old+2*j*evenMoment p*θ=target := by
  have hp : 0 < (evenMoment p:ℝ) := by exact_mod_cast evenMoment_pos p
  refine ⟨(target-old)/(2*j*evenMoment p),?_⟩
  have he : 2*j*evenMoment p≠0 := by positivity
  field_simp
  ring

end FiniteHierarchy
#print axioms FiniteHierarchy.strict_power_tangent
#print axioms FiniteHierarchy.exact_stationary_max
#print axioms FiniteHierarchy.positive_root
#print axioms FiniteHierarchy.finite_profile_optimizer
#print axioms FiniteHierarchy.critical_sign
#print axioms FiniteHierarchy.evenMoment_pos
#print axioms FiniteHierarchy.tuning_increment
#print axioms FiniteHierarchy.exact_jet_choice
