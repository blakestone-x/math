import Mathlib.Data.ZMod.QuotientRing
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic





namespace Translation675
open Finset
def allowed (B:Set ℕ) (a:ℕ) : Prop := ∀ b∈B, ¬b∣a
noncomputable def smallModuli (B:Set ℕ) (N:ℕ) : Finset ℕ := by
  classical
  exact (range (N+1)).filter (fun b=>b∈B)
noncomputable def smallProduct (B:Set ℕ) (N:ℕ) : ℕ := ∏ b∈smallModuli B N,b
theorem mem_smallModuli (B:Set ℕ) (N b:ℕ) : b∈smallModuli B N↔b∈B∧b≤N := by
  classical
  simp [smallModuli,and_comm]
theorem small_dvd_product (B:Set ℕ) (N b:ℕ) (hb:b∈B) (hbn:b≤N) : b∣smallProduct B N :=
  dvd_prod_of_mem id ((mem_smallModuli B N b).mpr ⟨hb,hbn⟩)
theorem smallProduct_coprime (B:Set ℕ) (N b:ℕ) (hb:b∈B) (hN:N<b)
    (hB:∀ x∈B,∀ y∈B,x≠y→Nat.Coprime x y) : Nat.Coprime (smallProduct B N) b := by
  apply Nat.coprime_prod_left_iff.mpr
  intro x hx
  obtain ⟨hxB,hxN⟩:=(mem_smallModuli B N x).mp hx
  exact hB x hxB b hb (by omega)
theorem small_divisibility_preserved (B:Set ℕ) (N b a k:ℕ) (hb:b∈B) (hbn:b≤N) :
    b∣a+smallProduct B N*k ↔ b∣a :=
  (Nat.dvd_add_iff_left (dvd_mul_of_dvd_left (small_dvd_product B N b hb hbn) k)).symm
theorem translation_exact (B:Set ℕ) (N k:ℕ)  :
    (∀ a,0<a→a≤N→(allowed B (a+smallProduct B N*k)↔allowed B a)) ↔
    ∀ a,0<a→a≤N→allowed B a→∀ b∈B,N<b→¬b∣a+smallProduct B N*k := by
  constructor
  · intro h a hap ha hA b hb _
    exact ((h a hap ha).mpr hA) b hb
  · intro h a hap ha
    constructor
    · intro hnew b hb hd
      have hbn : b≤N := (Nat.le_of_dvd hap hd).trans ha
      exact hnew b hb ((small_divisibility_preserved B N b a k hb hbn).mpr hd)
    · intro hA b hb
      by_cases hbn:b≤N
      · exact fun hd=>hA b hb ((small_divisibility_preserved B N b a k hb hbn).mp hd)
      · exact h a hap ha hA b hb (by omega)
def powerModuli (r:ℕ) : Set ℕ := {b | ∃ p, Nat.Prime p ∧ b=p^r}
def powerFree (r a:ℕ) : Prop := ∀ p,Nat.Prime p→¬p^r∣a
theorem allowed_powerModuli (r a:ℕ) : allowed (powerModuli r) a↔powerFree r a := by
  constructor
  · intro h p hp
    exact h (p^r) ⟨p,hp,rfl⟩
  · intro h b hb
    obtain ⟨p,hp,rfl⟩:=hb
    exact h p hp
theorem squarefree_powerFree (a:ℕ) : Squarefree a↔powerFree 2 a := by
  simp [powerFree,Nat.squarefree_iff_prime_squarefree,pow_two]
theorem powerModuli_ge_two (r:ℕ) (hr:0<r) : ∀ b∈powerModuli r,2≤b := by
  rintro b ⟨p,hp,rfl⟩
  have hp1:1≤p:=hp.two_le.trans' (by decide)
  exact hp.two_le.trans (by simpa using pow_le_pow_right₀ hp1 hr)
theorem powerModuli_pairwise (r:ℕ) : ∀ x∈powerModuli r,∀ y∈powerModuli r,x≠y→Nat.Coprime x y := by
  rintro x ⟨p,hp,rfl⟩ y ⟨q,hq,rfl⟩ h
  have hpq:p≠q:=fun e=>h (congrArg (fun a:ℕ=>a^r) e)
  exact (hp.coprime_iff_not_dvd.mpr (fun hd=>hpq ((Nat.prime_dvd_prime_iff_eq hp hq).mp hd))).pow r r
theorem squarefree_translation_exact (N k:ℕ) :
    (∀ a,0<a→a≤N→(Squarefree (a+smallProduct (powerModuli 2) N*k)↔Squarefree a)) ↔
    ∀ a,0<a→a≤N→Squarefree a→∀ p,Nat.Prime p→N<p^2→¬p^2∣a+smallProduct (powerModuli 2) N*k := by
  simp_rw [squarefree_powerFree,←allowed_powerModuli]
  rw [translation_exact _ _ _]
  constructor
  · intro h a hap ha hA p hp hN
    exact h a hap ha hA _ ⟨p,hp,rfl⟩ hN
  · intro h a hap ha hA b hb hN
    obtain ⟨p,hp,rfl⟩:=hb
    exact h a hap ha hA p hp hN
end Translation675

#print axioms Translation675.allowed
#print axioms Translation675.smallModuli
#print axioms Translation675.smallProduct
#print axioms Translation675.mem_smallModuli
#print axioms Translation675.small_dvd_product
#print axioms Translation675.smallProduct_coprime
#print axioms Translation675.small_divisibility_preserved
#print axioms Translation675.translation_exact
#print axioms Translation675.powerModuli
#print axioms Translation675.powerFree
#print axioms Translation675.allowed_powerModuli
#print axioms Translation675.squarefree_powerFree
#print axioms Translation675.powerModuli_ge_two
#print axioms Translation675.powerModuli_pairwise
#print axioms Translation675.squarefree_translation_exact
