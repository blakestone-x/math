import Mathlib.Tactic
open Matrix
namespace Han27Schur

def block (b c : ZMod 3) : Matrix (Fin 9) (Fin 9) (ZMod 3) :=
  fun i j => if i = 0 ∧ j = 1 ∨ i = 1 ∧ j = 0 then b
    else if i = 1 ∧ j = 1 then c
    else if i = j ∧ 2 ≤ i.val then
      if i = 3 ∨ i = 7 then 2 else 1
    else 0

def invBlock (b c : ZMod 3) : Matrix (Fin 9) (Fin 9) (ZMod 3) :=
  fun i j => if i = 0 ∧ j = 0 then -c / b^2
    else if i = 0 ∧ j = 1 ∨ i = 1 ∧ j = 0 then b⁻¹
    else if i = j ∧ 2 ≤ i.val then
      if i = 3 ∨ i = 7 then 2 else 1
    else 0

theorem inverse_block (b c : ZMod 3) (hb : b ≠ 0) :
    block b c * invBlock b c = 1 ∧ invBlock b c * block b c = 1 := by
  revert b c
  decide

def isotropic (w : Fin 9 → ZMod 3) : Prop :=
  w 0 = 0 ∧ w 2 = w 3 ∧ w 4 = w 5 ∧ w 6 = -w 4 ∧ w 8 = -w 7

theorem quadratic_zero (b c : ZMod 3) (w : Fin 9 → ZMod 3)
    (hw : isotropic w) : ∑ i, ∑ j, w i * invBlock b c i j * w j = 0 := by
  rcases hw with ⟨h0,h23,h45,h64,h87⟩
  simp only [Fin.sum_univ_succ, invBlock] 
  simp [h0,h23,h45,h64,h87]
  ring_nf
  rw [show (3 : ZMod 3) = 0 by decide]
  simp

theorem grouped_zero {k : ℕ} (b c : Fin k → ZMod 3) (w : Fin k → Fin 9 → ZMod 3)
    (hw : ∀ l, isotropic (w l)) :
    ∑ l, ∑ i, ∑ j, w l i * invBlock (b l) (c l) i j * w l j = 0 := by
  exact Finset.sum_eq_zero (fun l _ => quadratic_zero _ _ _ (hw l))

-- Integer divisibility, independently of the growing matrix.
def exactVal (a : ℤ) (e : ℕ) : Prop := (3:ℤ)^e ∣ a ∧ ¬ (3:ℤ)^(e+1) ∣ a

theorem prime3_mul (u a : ℤ) (hu : ¬ (3:ℤ) ∣ u) (ha : ¬ (3:ℤ) ∣ a) : ¬ (3:ℤ) ∣ u*a := by
  intro h
  have h' := Int.emod_eq_zero_of_dvd h
  rw [Int.mul_emod] at h'
  have hu' : u % 3 ≠ 0 := fun hz => hu (Int.dvd_of_emod_eq_zero hz)
  have ha' : a % 3 ≠ 0 := fun hz => ha (Int.dvd_of_emod_eq_zero hz)
  have ucase : u % 3 = 1 ∨ u % 3 = 2 := by omega
  have acase : a % 3 = 1 ∨ a % 3 = 2 := by omega
  rcases ucase with h1|h1 <;> rcases acase with h2|h2 <;> rw [h1,h2] at h' <;> norm_num at h'

theorem valuation_one (h a q u : ℤ) (hu : ¬ (3:ℤ) ∣ u)
    (ha : ¬ (3:ℤ) ∣ a) (hh : h % 27 = (u * (3*a - 9*q)) % 27) :
    exactVal h 1 := by
  rw [mul_sub, show u * (3*a) = 3*(u*a) by ring,
        show u * (9*q) = 9*(u*q) by ring] at hh
  have h1 : h % 3 = 0 := by omega
  have h2 : ¬ (9:ℤ) ∣ h := by
    intro h9
    have hmod : h % 9 = 0 := Int.emod_eq_zero_of_dvd h9
    have h3 : (u * a) % 3 = 0 := by
      have he := congrArg (fun z : ℤ => z % 9) hh
      simp only [Int.emod_emod_of_dvd _ (by decide : (9:ℤ) ∣ 27)] at he
      omega
    exact prime3_mul u a hu ha (Int.dvd_of_emod_eq_zero h3)
  simpa [exactVal] using And.intro (Int.dvd_of_emod_eq_zero h1) h2

theorem valuation_two (h a u : ℤ) (hu : ¬ (3:ℤ) ∣ u)
    (ha : a % 9 = 3 ∨ a % 9 = 6) (hh : h % 27 = (u * (3*a)) % 27) :
    exactVal h 2 := by
  have ha3 : (3:ℤ) ∣ a := Int.dvd_of_emod_eq_zero (by omega)
  obtain ⟨b,hb⟩ := ha3
  have hb3 : ¬ (3:ℤ) ∣ b := by
    intro hd
    obtain ⟨t,ht⟩ := hd
    rw [hb,ht] at ha
    omega
  rw [hb,show u * (3*(3*b)) = 9*(u*b) by ring] at hh
  have h9 : (9:ℤ) ∣ h := Int.dvd_of_emod_eq_zero (by omega)
  have hn : ¬ (27:ℤ) ∣ h := by
    intro h27
    have hmod := Int.emod_eq_zero_of_dvd h27
    have hd : (3:ℤ) ∣ u*b := Int.dvd_of_emod_eq_zero (by omega)
    exact prime3_mul u b hu hb3 hd
  simpa [exactVal] using And.intro h9 hn

theorem exact_classification (H : ℕ → ℤ)
    (normal : ∀ n ≥ 2, n % 9 ≠ 1 → ¬ (3:ℤ) ∣ H n)
    (gap : ∀ k ≥ 1, ∃ a q u : ℤ, (¬ (3:ℤ) ∣ u) ∧
      H (9*k+1) % 27 = (u*(3*a-9*q)) % 27 ∧
      (a % 3 = (-(k:ℤ)) % 3) ∧
      (k % 3 = 0 → (a % 9 = 3 ∨ a % 9 = 6) ∧ q % 3 = 0))
    (n : ℕ) (hn : 2 ≤ n) :
    exactVal (H n) (if n % 27 = 1 then 2
      else if n % 9 = 1 then 1 else 0) := by
  by_cases h : n % 9 = 1
  · let k := n / 9
    have hk : 1 ≤ k := by dsimp [k]; omega
    have hn' : n = 9*k+1 := by dsimp [k]; omega
    obtain ⟨a,q,u,hu,he,ha,hq⟩ := gap k hk
    by_cases hk0 : k % 3 = 0
    · have hm : n % 27 = 1 := by omega
      simp only [hm, if_true]
      rw [hn']
      obtain ⟨ha9,hq0⟩ := hq hk0
      obtain ⟨z,hz⟩ := Int.dvd_of_emod_eq_zero hq0
      rw [hz, show u * (3*a - 9*(3*z)) = u*(3*a) - 27*(u*z) by ring] at he
      exact valuation_two _ a u hu ha9 (by omega)
    · have hm : n % 27 ≠ 1 := by omega
      simp only [hm,h,if_false,if_true]
      rw [hn']
      apply valuation_one _ a q u hu _ he
      intro hd
      have ha0 := Int.emod_eq_zero_of_dvd hd
      omega
  · have hm : n % 27 ≠ 1 := by omega
    simp only [hm,h,if_false]
    simpa [exactVal] using normal n hn h

end Han27Schur
#print axioms Han27Schur.inverse_block
#print axioms Han27Schur.quadratic_zero
#print axioms Han27Schur.grouped_zero
#print axioms Han27Schur.prime3_mul
#print axioms Han27Schur.valuation_one
#print axioms Han27Schur.valuation_two
#print axioms Han27Schur.exact_classification
