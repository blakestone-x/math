import Dickson.ExactLarge
namespace Dickson
variable {F : Type*} [Field F] [Fintype F]
set_option linter.unusedSectionVars false

theorem card_char_dvd (p : ℕ) [Fact p.Prime] [CharP F p] : p∣Fintype.card F := by
  obtain ⟨n,hp,he⟩ := FiniteField.card F p
  rw [he]
  simpa only [pow_one] using Nat.pow_dvd_pow p (show 1≤(n:ℕ) from n.pos)

theorem pi_dvd (a : F) : pi a∣Fintype.card F^2-1 := by
  classical
  unfold pi
  split
  · rename_i h
    apply Nat.div_dvd_of_dvd
    have hq : 1<Fintype.card F := Fintype.one_lt_card
    have he : Fintype.card F^2-1=(Fintype.card F-1)*(Fintype.card F+1) := by
      let q := Fintype.card F
      have hq' : 1<q := hq
      change q^2-1=(q-1)*(q+1)
      have h1 : q=(q-1)+1 := by omega
      conv_lhs => rw [h1]
      have h2 : ((q-1)+1)^2=(q-1)*(q+1)+1 := by
        have hh : q+1=q-1+2 := by omega
        rw [hh]; ring
      rw [h2,Nat.add_sub_cancel]
    rw [he]
    exact dvd_trans h.1 (Nat.dvd_mul_right _ _)
  · exact dvd_rfl

theorem pi_coprime_char (p : ℕ) [Fact p.Prime] [CharP F p] (a : F) : p.Coprime (pi a) := by
  apply (Fact.out : Nat.Prime p).coprime_iff_not_dvd.mpr
  intro h
  have hd := dvd_trans h (pi_dvd a)
  have hq := card_char_dvd (F := F) p
  have hsq : p∣Fintype.card F^2 := by
    rw [pow_two]; exact dvd_trans hq (Nat.dvd_mul_right _ _)
  have h1 := Nat.dvd_sub hsq hd
  have hpos : 0<Fintype.card F^2 := Nat.pow_pos Fintype.card_pos
  have he : Fintype.card F^2-(Fintype.card F^2-1)=1 := by omega
  rw [he] at h1
  exact (Fact.out : Nat.Prime p).not_dvd_one h1

noncomputable def regularPeriod (p : ℕ) (a k : F) : ℕ := by
  classical
  exact if k≠0 ∧ (∃ x : F,x*x=a) then p*pi a else pi a

theorem source_global_large_exact (p : ℕ) [Fact p.Prime] [CharP F p] (a k : F) (ha : a≠0) (t : ℕ)
    (hsize : 6≤Fintype.card F ∨ (4≤Fintype.card F ∧ p=2)) :
    GlobalPeriod a k t ↔ regularPeriod p a k∣t := by
  classical
  let E := FiniteField.Extension F p 2
  letI : Fintype E := Fintype.ofFinite E
  obtain ⟨z,hz⟩ := IsCyclic.exists_generator (α := Eˣ)
  have hz' : ∀ u : Eˣ,∃ n : ℕ,u=z^n := by
    intro u
    obtain ⟨n,hn⟩ := Submonoid.mem_powers_iff _ _ |>.mp (mem_powers_iff_mem_zpowers.mpr (hz u))
    exact ⟨n,hn.symm⟩
  have hord := orderOf_eq_card_of_forall_mem_zpowers hz
  rw [Nat.card_units,FiniteField.natCard_extension,Nat.card_eq_fintype_card] at hord
  let q := Fintype.card F
  have hq : 1<q := Fintype.one_lt_card
  have hprod : q^2-1=(q-1)*(q+1) := by
    have h1 : q=(q-1)+1 := by omega
    conv_lhs => rw [h1]
    have h2 : ((q-1)+1)^2=(q-1)*(q+1)+1 := by rw [show q+1=q-1+2 by omega]; ring
    rw [h2,Nat.add_sub_cancel]
  rw [hprod] at hord
  have hsize' : 2*(if (2:E)=0 then 1 else 2)<Fintype.card F-1 := by
    rcases hsize with h|⟨h,hp⟩
    · split <;> omega
    · have h2 : (2:F)=0 := by
        rw [←Nat.cast_ofNat]
        exact (CharP.cast_eq_zero_iff F p 2).mpr (hp ▸ dvd_rfl)
      have h2' : (2:E)=0 := by
        have he := congrArg (algebraMap F E) h2
        simpa only [map_ofNat,map_zero] using he
      simp [h2']; omega
  rw [source_global_root_iff_extension p a k ha t,source_large_pi a k ha t z hz' hord hsize']
  unfold regularPeriod
  by_cases h : k≠0 ∧ (∃ x : F,x*x=a)
  · rw [if_pos h]
    constructor
    · rintro ⟨h1,h2⟩
      exact (pi_coprime_char p a).mul_dvd_of_dvd_of_dvd (h2 h.1 h.2) h1
    · intro hd
      exact ⟨dvd_trans (Nat.dvd_mul_left _ _) hd,fun _ _ => dvd_trans (Nat.dvd_mul_right _ _) hd⟩
  · rw [if_neg h]
    exact ⟨fun h=>h.1,fun hd=>⟨hd,fun hk hs=>False.elim (h ⟨hk,hs⟩)⟩⟩

theorem source_zero_global (k : F) (t : ℕ) :
    (∀ x : F,∀ n≥1,D 0 k x (n+t)=D 0 k x n) ↔ (Fintype.card F-1)∣t := by
  constructor
  · intro hp
    apply (FiniteField.forall_pow_eq_one_iff F t).mp
    intro x
    have he := hp (x:F) 1 le_rfl
    rw [source_zero_parameter _ _ _ (by omega),source_zero_parameter _ _ _ (by omega),pow_add,pow_one] at he
    apply Units.ext
    change (x:F)^t=1
    exact mul_left_cancel₀ x.ne_zero (he.trans (mul_one _).symm)
  · intro h x n hn
    rw [source_zero_parameter _ _ _ (by omega),source_zero_parameter _ _ _ (by omega),pow_add]
    by_cases hx : x=0
    · simp [hx,show n≠0 by omega]
    · have hp := (FiniteField.forall_pow_eq_one_iff F t).mpr h (Units.mk0 x hx)
      have he : x^t=1 := congrArg Units.val hp
      rw [he,mul_one]


#print axioms Dickson.card_char_dvd
#print axioms Dickson.pi_dvd
#print axioms Dickson.pi_coprime_char
#print axioms Dickson.source_global_large_exact
#print axioms Dickson.source_zero_global

end Dickson
