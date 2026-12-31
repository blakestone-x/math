import Toric.SideTwoLift
import Toric.Fourier
import Mathlib.Algebra.Order.Floor.Ring

namespace Toric
open scoped BigOperators

theorem source_finite_cutoff {C : Type*} [Fintype C] (lam : ℕ → C → ℝ)
    (g U : ℝ) (hg : 0<g) (c0 : C) (hgap : ∀ L≥2,∀ c,g*L≤lam L c)
    (hU : lam 2 c0=U) :
    ∃ L c, 2≤L ∧ L≤⌊U/g⌋₊ ∧
      (∀ L'≥2,∀ c',lam L c≤lam L' c') ∧ 0<lam L c := by
  classical
  have hu : 0<U := by
    have hh := hgap 2 le_rfl c0
    rw [hU] at hh
    norm_num at hh
    linarith
  let M := ⌊U/g⌋₊
  have h2 : 2≤M := by
    apply Nat.le_floor
    apply (le_div_iff₀ hg).mpr
    have hh := hgap 2 le_rfl c0
    rw [hU] at hh
    simpa [mul_comm] using hh
  let T := (Finset.Icc 2 M).product (Finset.univ : Finset C)
  have hm : (2,c0)∈T := by simp [T,h2]
  let A := T.image (fun p => lam p.1 p.2)
  have hmem : U∈A := by
    exact Finset.mem_image.mpr ⟨(2,c0),hm,hU⟩
  let mn := A.min' ⟨U,hmem⟩
  have hmn : mn∈A := Finset.min'_mem _ _
  obtain ⟨⟨L,c⟩,hLc,he⟩ := Finset.mem_image.mp hmn
  have hL : 2≤L ∧ L≤M := by simpa [T] using hLc
  refine ⟨L,c,hL.1,hL.2,?_,?_⟩
  · intro L' h2' c'
    rw [he]
    by_cases hh : L'≤M
    · exact Finset.min'_le A _ (Finset.mem_image.mpr ⟨(L',c'),by simp [T,h2',hh],rfl⟩)
    · have hlt : U/g < (L':ℝ) := by
        have h1 : (U/g) < (M:ℝ)+1 := Nat.lt_floor_add_one _
        have h2 : (M:ℝ)+1≤L' := by exact_mod_cast (show M+1≤L' by omega)
        exact h1.trans_le h2
      have hbig : U<g*L' := by
        have hh := (div_lt_iff₀ hg).mp hlt
        simpa [mul_comm] using hh
      exact (Finset.min'_le A U hmem).trans (hbig.le.trans (hgap L' h2' c'))
  · have hh := hgap L hL.1 c
    have hpos : 0<(L:ℝ) := by exact_mod_cast (show 0<L by omega)
    exact (mul_pos hg hpos).trans_le hh

theorem source_uniform_two_sector (X Z : ℝ) (hX : 0<X) (hZ : 0<Z) :
    (∀ n h v, h=true ∨ v=true → ∀ lam,
      Visible (n := n) X h v lam ∨ Visible (n := n) Z h v lam →
      4*min X Z≤lam) ∧
    (Visible (n := 0) X true false (4*min X Z) ∨
      Visible (n := 0) Z true false (4*min X Z)) := by
  obtain ⟨h1,hx⟩ := source_uniform_equal_rate X hX
  obtain ⟨h2,hz⟩ := source_uniform_equal_rate Z hZ
  constructor
  · intro n h v ht lam hl
    rcases hl with hh | hh
    · exact (mul_le_mul_of_nonneg_left (min_le_left X Z) (by norm_num)).trans (h1 n h v ht lam hh)
    · exact (mul_le_mul_of_nonneg_left (min_le_right X Z) (by norm_num)).trans (h2 n h v ht lam hh)
  · by_cases h : X≤Z
    · rw [min_eq_left h]
      exact Or.inl hx
    · rw [min_eq_right (le_of_not_ge h)]
      exact Or.inr hz


#print axioms Toric.source_finite_cutoff
#print axioms Toric.source_uniform_two_sector

end Toric
