import RadicalOdd
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
theorem radical_good_two {n:ℕ} (hn:3≤n) (hchar:(2:F)=0) (h1:(n:F)=1) (hc:(n.choose 2:F)≠0) :
    radical F n=⊥ := by
  apply (Submodule.eq_bot_iff _).mpr
  intro z hz
  obtain ⟨u,eta,rfl,hr,ht⟩:=(radical_affine hn z).mp hz
  have h2:(n:F)-2≠0 := by rw [h1,hchar,sub_zero]; exact one_ne_zero
  obtain ⟨c,rfl⟩:=const_from_rows (by omega) u eta h2 hr
  have H:(n.choose 2:F)*eta=0 := by simpa [h1] using ht
  have he := (mul_eq_zero.mp H).resolve_left hc
  exact affinePair_const c eta (by simp [hchar,he])
theorem radical_two_field_criterion {n:ℕ} (hn:3≤n) [CharP F 2] :
    radical F n=⊥ ↔ (n:F)=1∧(n.choose 2:F)≠0 := by
  have hchar:(2:F)=0 := by exact_mod_cast (CharP.cast_eq_zero F 2)
  have hpar : (n:F)=0 ∨ (n:F)=1 := by
    rw [CharP.cast_eq_mod F 2 n]
    have H:n%2=0∨n%2=1 := by omega
    rcases H with h|h <;> simp [h]
  constructor
  · intro h
    have h1:(n:F)=1 := by
      rcases hpar with h0|h1
      · exfalso
        exact radical_bad_two hn (h0.trans hchar.symm) h
      · exact h1
    exact ⟨h1,fun hc=>radical_bad_ones hn h1 hc h⟩
  · rintro ⟨h1,hc⟩
    exact radical_good_two hn hchar h1 hc

theorem choose_two_parity (n:ℕ) :
    n.choose 2%2=if n%4=2∨n%4=3 then 1 else 0 := by
  rw [Nat.choose_two_right]
  have H:(n*(n-1)/2)%2=n*(n-1)%4/2 := by omega
  rw [H,Nat.mul_mod n (n-1) 4]
  by_cases h:n=0
  · subst n; decide
  have Hn : (n-1)%4=(n%4+3)%4 := by omega
  rw [Hn]
  have H:n%4=0∨n%4=1∨n%4=2∨n%4=3 := by omega
  rcases H with h|h|h|h <;> simp [h]

theorem radical_char_two_criterion {n:ℕ} (hn:3≤n) [CharP F 2] :
    radical F n=⊥ ↔ n%4=3 := by
  rw [radical_two_field_criterion (F:=F) hn]
  have hncast : (n:F)=1 ↔ n%2=1 := by
    rw [CharP.cast_eq_mod F 2 n]
    have H:n%2=0∨n%2=1 := by omega
    rcases H with h|h <;> simp [h]
  have hchoose:(n.choose 2:F)≠0 ↔ n.choose 2%2=1 := by
    rw [CharP.cast_eq_mod F 2 (n.choose 2)]
    have H:n.choose 2%2=0∨n.choose 2%2=1 := by omega
    rcases H with h|h <;> simp [h]
  constructor
  · intro ⟨h1,hc⟩
    have H: n%2=1 := hncast.mp h1
    have Hc:n.choose 2%2=1 := hchoose.mp hc
    rw [choose_two_parity] at Hc
    split_ifs at Hc; omega
  · intro h
    refine ⟨hncast.mpr (by omega),hchoose.mpr ?_⟩
    rw [choose_two_parity]
    simp [h]

theorem cast_eq_small_residue {p n r:ℕ} [CharP F p] (_hp:0<p) (hr:r<p) :
    (n:F)=(r:F) ↔ n%p=r := by
  rw [CharP.cast_eq_iff_mod_eq F p,Nat.mod_eq_of_lt hr]
theorem radical_odd_prime_criterion {n p:ℕ} (hn:3≤n) (hp:2<p) [CharP F p] :
    radical F n=⊥ ↔ n%p≠1∧n%p≠2 := by
  have h2:(2:F)≠0 := by
    intro H
    have HH := (CharP.cast_eq_zero_iff F p 2).mp (by exact_mod_cast H)
    have := Nat.le_of_dvd (by decide :0<2) HH
    omega
  rw [radical_odd_criterion hn h2]
  have H1 := cast_eq_small_residue (F:=F) (n:=n) (r:=1) (p:=p) (by omega) (by omega)
  have H2 := cast_eq_small_residue (F:=F) (n:=n) (r:=2) (p:=p) (by omega) hp
  exact and_congr (not_congr (by simpa using H1)) (not_congr (by simpa using H2))
end
end H80

#print axioms H80.radical_good_two
#print axioms H80.radical_two_field_criterion
#print axioms H80.choose_two_parity
#print axioms H80.radical_char_two_criterion
#print axioms H80.cast_eq_small_residue
#print axioms H80.radical_odd_prime_criterion
