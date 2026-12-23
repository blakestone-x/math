import Mathlib
/-! Soundness of exact pruning in the p=1/16 finite residual and common-parent
    checker. The checker completeness, concrete search verdicts and source
    kernel bounds are deliberately separate obligations. -/
noncomputable section
open Finset
open scoped BigOperators

namespace RiisP16Pruning

theorem sign_error {x y e : Real} (h : |x-y| ≤ e) (hy : e < |y|) :
    (0 < x ↔ 0 < y) ∧ (x < 0 ↔ y < 0) := by
  rw [abs_le] at h
  by_cases H : 0 ≤ y
  · rw [abs_of_nonneg H] at hy
    constructor <;> constructor <;> intro h' <;> linarith
  · rw [abs_of_nonpos (by linarith : y ≤ 0)] at hy
    constructor <;> constructor <;> intro h' <;> linarith

def rankGap (A B KA KB : Real) : Real := B-A+KB-KA

theorem affine_rank_identity (A B KA KB : Real) (hA : A≠0) :
    (B-A)+(B*KB-A*KA)/A = (1+KB/A)*rankGap A B KA KB-(KB/A)*(KB-KA) := by
  unfold rankGap
  field_simp
  ring

theorem constant_gate (A B KA KB F n u S : Real)
    (hK : |KB-KA| ≤ n*u*S) (hmean : |F-(B-A)| ≤ 2*n*u*S)
    (hbound : 2*n*u*S < |B-A|) (hnuS : 0 ≤ n*u*S) :
    (0 < F ↔ 0 < rankGap A B KA KB) ∧ (F < 0 ↔ rankGap A B KA KB < 0) := by
  have h1 := sign_error hmean hbound
  have h2 : |rankGap A B KA KB-(B-A)| ≤ 2*n*u*S := by
    have heq : rankGap A B KA KB-(B-A)=KB-KA := by unfold rankGap; ring
    rw [heq]; exact hK.trans (by linarith)
  have H := sign_error h2 hbound
  exact ⟨h1.1.trans H.1.symm,h1.2.trans H.2.symm⟩

theorem affine_gate (A B KA KB F n u S : Real)
    (hA : 0 < A) (hAinv : 1/A ≤ u) (hKB0 : 0 ≤ KB) (hKB : KB ≤ n)
    (hn : 0 ≤ n) (hu : 0 ≤ u) (hS : 0 ≤ S)
    (hK : |KB-KA| ≤ n*u*S)
    (haff : |F-((B-A)+(B*KB-A*KA)/A)| ≤ 24*n^2*u^2*S)
    (hgate : 25*n^2*u^2*S < |rankGap A B KA KB|) :
    (0 < F ↔ 0 < rankGap A B KA KB) ∧ (F < 0 ↔ rankGap A B KA KB < 0) := by
  have hm0 : 0 ≤ KB/A := div_nonneg hKB0 hA.le
  have hm : KB/A ≤ n*u := by
    have H := mul_le_mul hKB hAinv (by positivity : 0 ≤ 1/A) hn
    convert H using 1 <;> ring
  have hprod : |(KB/A)*(KB-KA)| ≤ n^2*u^2*S := by
    rw [abs_mul,abs_of_nonneg hm0]
    have H := mul_le_mul hm hK (abs_nonneg _) (mul_nonneg hn hu)
    convert H using 1 <;> ring
  have H1 : |F-(1+KB/A)*rankGap A B KA KB| ≤ 25*n^2*u^2*S := by
    have heq : F-(1+KB/A)*rankGap A B KA KB =
        (F-((B-A)+(B*KB-A*KA)/A))-(KB/A)*(KB-KA) := by
      rw [affine_rank_identity A B KA KB hA.ne']; ring
    rw [heq]
    exact (abs_sub _ _).trans (by linarith)
  have H2 : 25*n^2*u^2*S < |(1+KB/A)*rankGap A B KA KB| := by
    rw [abs_mul,abs_of_nonneg (by linarith : 0 ≤ 1+KB/A)]
    have H := mul_le_mul_of_nonneg_right (show (1:Real)≤ 1+KB/A by linarith)
        (abs_nonneg (rankGap A B KA KB))
    linarith
  have H := sign_error H1 H2
  have hmul : 0 < 1+KB/A := by linarith
  simpa [mul_pos_iff,mul_neg_iff,hmul,show ¬1+KB/A < 0 by linarith] using H

/-- Integer modular lower bound for a nonzero completion of a partially
    fixed mean difference. Exact zero is excluded separately by injectivity. -/
def modularDistance (known g : Int) : Int :=
  let r := known % g
  if r=0 then g else min r (g-r)

theorem modular_prune_sound (known g x : Int)
    (hg : 0 < g) (hx : x≠0) (hcong : x%g=known%g) :
    modularDistance known g ≤ |x| := by
  unfold modularDistance
  dsimp only
  have hr0 := Int.emod_nonneg known hg.ne'
  have hrlt := Int.emod_lt_of_pos known hg
  by_cases hlarge : g ≤ |x|
  · split_ifs
    · exact hlarge
    · exact (min_le_left _ _).trans (hrlt.le.trans hlarge)
  · by_cases hxpos : 0 < x
    · have hxlt : x < g := by rw [abs_of_pos hxpos] at hlarge; omega
      have he : x%g=x := Int.emod_eq_of_lt hxpos.le hxlt
      have hr : known%g=x := hcong.symm.trans he
      rw [hr,if_neg hx,abs_of_pos hxpos]
      exact min_le_left _ _
    · have hxneg : x < 0 := by omega
      have hxlow : -g < x := by rw [abs_of_neg hxneg] at hlarge; omega
      have he : (x+g)%g=x+g := Int.emod_eq_of_lt (by omega) (by omega)
      have hxmod : (x+g)%g=x%g := by simp [Int.add_emod]
      have hr : known%g=x+g := hcong.symm.trans (hxmod.symm.trans he)
      have hn : x+g≠0 := by omega
      rw [hr,if_neg hn,abs_of_neg hxneg]
      exact (min_le_right _ _).trans (by omega)

theorem modular_reject (known g x T : Int)
    (hg : 0 < g) (hx : x≠0) (hcong : x%g=known%g)
    (h : T < modularDistance known g) : T < |x| :=
  h.trans_le (modular_prune_sound known g x hg hx hcong)

/-- Every nonempty border term in a tail of zero cap c lies on the
    integer lattice used by the search; the common denominator is 15^cap. -/
theorem reciprocal_lattice (cap c z o : Nat) (hz : z ≤ c) (hc : c ≤ cap)
    (h : 0 < z+o) :
    (16*15^(cap-c):Int) ∣ (16^(z+o)*15^(cap-z):Int) := by
  refine ⟨16^(z+o-1)*15^(c-z),?_⟩
  have h1 : 1+(z+o-1)=z+o := by omega
  have h2 : cap-c+(c-z)=cap-z := by omega
  have ha : (16:Int)^(z+o)=16*16^(z+o-1) := by
    calc
      _ = (16:Int)^((z+o-1)+1) := by congr 1; omega
      _ = _ := by rw [pow_succ']
  have hb : (15:Int)^(cap-z)=15^(cap-c)*15^(c-z) := by rw [← pow_add,h2]
  rw [ha,hb]
  ring

theorem interval_prune_sound (p q loA hiA loB hiB a b T : Int)
    (ha : loA ≤ a ∧ a ≤ hiA) (hb : loB ≤ b ∧ b ≤ hiB)
    (h : p-q+hiA-loB < -T ∨ T < p-q+loA-hiB) :
    ¬ |p-q+a-b| ≤ T := by
  intro H
  rw [abs_le] at H
  omega

end RiisP16Pruning
#print axioms RiisP16Pruning.affine_gate
#print axioms RiisP16Pruning.modular_prune_sound
#print axioms RiisP16Pruning.reciprocal_lattice

