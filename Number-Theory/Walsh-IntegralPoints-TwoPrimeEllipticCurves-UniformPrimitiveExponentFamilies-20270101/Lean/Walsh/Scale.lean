import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic
open scoped BigOperators
namespace Walsh
noncomputable section
open Classical
variable {I : Type*} [Fintype I]
def scale (p k : I → ℕ) : ℕ := ∏ i, p i ^ k i
theorem scale_pos {p : I → ℕ} (hp : ∀ i, (p i).Prime) (k : I → ℕ) :
    0 < scale p k := Finset.prod_pos fun i _ => pow_pos (hp i).pos _
theorem scale_factorization {p : I → ℕ} (hp : ∀ i, (p i).Prime)
    (hinj : Function.Injective p) (k : I → ℕ) (i : I) :
    (scale p k).factorization (p i) = k i := by
  classical
  unfold scale
  rw [Nat.factorization_prod_apply (fun j _ => pow_ne_zero _ (hp j).ne_zero),
    Finset.sum_eq_single i]
  · exact Nat.factorization_pow_self (hp i)
  · intro j _ hji
    rw [Nat.Prime.factorization_pow (hp j)]
    exact Finsupp.single_eq_of_ne' (fun h => hji (hinj h))
  · simp
theorem scale_add (p k l : I → ℕ) : scale p (fun i => k i+l i) = scale p k * scale p l := by
  simp [scale,pow_add,Finset.prod_mul_distrib]
theorem scale_mono_dvd (p k l : I → ℕ) (h : ∀ i,k i≤l i) : scale p k ∣ scale p l := by
  refine ⟨scale p (fun i => l i-k i),?_⟩
  rw [← scale_add]
  congr 1
  funext i
  have := h i
  omega
def normalizeX (p k : I → ℕ) (x : ℤ) : ℚ := (x:ℚ)/(scale p k : ℚ)^2
def normalizeY (p k : I → ℕ) (y : ℤ) : ℚ := (y:ℚ)/(scale p k : ℚ)^3
def primitive (p : I → ℕ) (r : I → Fin 4) (k : I → ℕ) (x : ℤ) : Prop :=
  ∀ i, (r i).val+1+4*k i≥4 → ¬ ((p i:ℤ)^2 ∣ x)
theorem normalized_equal_dvd {p : I → ℕ} (hp : ∀ i, (p i).Prime)
    (hinj : Function.Injective p) {k l : I → ℕ} {x z : ℤ} {i : I}
    (heq : normalizeX p k x = normalizeX p l z) (hkl : k i<l i) :
    (p i:ℤ)^2 ∣ z := by
  have hk : (scale p k:ℚ) ≠ 0 := by exact_mod_cast (scale_pos hp k).ne'
  have hl : (scale p l:ℚ) ≠ 0 := by exact_mod_cast (scale_pos hp l).ne'
  have hcross : (x:ℚ)*(scale p l:ℚ)^2=(z:ℚ)*(scale p k:ℚ)^2 := by
    exact (div_eq_div_iff (pow_ne_zero _ hk) (pow_ne_zero _ hl)).1 heq
  have hcrossZ : x*(scale p l:ℤ)^2=z*(scale p k:ℤ)^2 := by exact_mod_cast hcross
  by_cases hz : z=0
  · simp [hz]
  have hx : x≠0 := by
    intro hx
    rw [hx,zero_mul] at hcrossZ
    exact (mul_ne_zero hz (pow_ne_zero _ (by exact_mod_cast (scale_pos hp k).ne' : (scale p k:ℤ)≠0))) hcrossZ.symm
  have hN := congrArg Int.natAbs hcrossZ
  simp only [Int.natAbs_mul, Int.natAbs_pow,Int.natAbs_natCast] at hN
  have hF := congrArg (fun n : ℕ => n.factorization (p i)) hN
  change (x.natAbs * scale p l ^ 2).factorization (p i) = (z.natAbs * scale p k ^ 2).factorization (p i) at hF
  rw [Nat.factorization_mul (by simpa using hx) (pow_ne_zero _ (scale_pos hp l).ne'),
    Nat.factorization_mul (by simpa using hz) (pow_ne_zero _ (scale_pos hp k).ne'),
    Finsupp.add_apply,Finsupp.add_apply,Nat.factorization_pow,Nat.factorization_pow,
    Finsupp.smul_apply,Finsupp.smul_apply,nsmul_eq_mul,nsmul_eq_mul,
    scale_factorization hp hinj l i,scale_factorization hp hinj k i] at hF
  have hval : 2 ≤ z.natAbs.factorization (p i) := by omega
  have hdiv := ((hp i).pow_dvd_iff_le_factorization (by simpa using hz)).2 hval
  apply Int.dvd_natAbs.mp
  exact_mod_cast hdiv
theorem primitive_normalization_inj {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) {r : I → Fin 4} {k l : I → ℕ} {x y z w : ℤ}
    (hx : primitive p r k x) (hz : primitive p r l z)
    (hX : normalizeX p k x = normalizeX p l z)
    (hY : normalizeY p k y = normalizeY p l w) :
    k=l ∧ x=z ∧ y=w := by
  have hkl : k=l := by
    funext i
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt|hlt
    · exact hz i (by omega) (normalized_equal_dvd hp hinj hX hlt)
    · exact hx i (by omega) (normalized_equal_dvd hp hinj hX.symm hlt)
  subst l
  have hscale : (scale p k:ℚ) ≠ 0 := by exact_mod_cast (scale_pos hp k).ne'
  have hx' : (x:ℚ)=(z:ℚ) := (div_left_inj' (pow_ne_zero _ hscale)).mp hX
  have hy' : (y:ℚ)=(w:ℚ) := (div_left_inj' (pow_ne_zero _ hscale)).mp hY
  exact ⟨rfl,by exact_mod_cast hx',by exact_mod_cast hy'⟩
end
end Walsh

#print axioms Walsh.scale
#print axioms Walsh.scale_pos
#print axioms Walsh.scale_factorization
#print axioms Walsh.scale_add
#print axioms Walsh.scale_mono_dvd
#print axioms Walsh.normalizeX
#print axioms Walsh.normalizeY
#print axioms Walsh.primitive
#print axioms Walsh.normalized_equal_dvd
#print axioms Walsh.primitive_normalization_inj
