import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Complex.Polynomial.Basic
import HornCore
open scoped BigOperators Matrix ComplexOrder
namespace HornPatterns
noncomputable section
variable {n : ℕ} [NeZero n]
def cycleVec (i : ZMod n) : Two → C :=
  if i.val=1 then ![1,1] else if i.val=2 then ![-1,2] else ![1,0]
def cycleD (i : ZMod n) : C := if i.val=2 then -1 else 1
omit [NeZero n] in
theorem cycleD_ne_zero (i : ZMod n) : cycleD i ≠ 0 := by
  simp [cycleD]; split <;> simp
omit [NeZero n] in
theorem cycleVec_zero (i : ZMod n) : cycleVec i 0 ≠ 0 := by
  unfold cycleVec
  split <;> simp
  split <;> simp
theorem successor_val (hn : 3 ≤ n) (i : ZMod n) :
  (i+1).val = if i.val+1<n then i.val+1 else 0 := by
  rw [ZMod.val_add,ZMod.val_one'' (by omega : n ≠ 1)]
  split
  · exact Nat.mod_eq_of_lt ‹_›
  · have H := ZMod.val_lt i
    have he : i.val+1=n := by omega
    rw [he,Nat.mod_self]
theorem consecutive_inner (hn : 3 ≤ n) (i : ZMod n) :
  dotProduct (star (cycleVec i)) (cycleVec (i+1)) = cycleD i := by
  have H := successor_val hn i
  unfold cycleVec cycleD
  by_cases h1 : i.val=1
  · have h2 : (i+1).val=2 := by rw [H,h1,if_pos (by omega)]
    norm_num [h1,h2,dotProduct,Fin.sum_univ_two]
  · by_cases h2 : i.val=2
    · have hnext1 : (i+1).val ≠ 1 := by rw [H,h2]; split <;> omega
      have hnext2 : (i+1).val ≠ 2 := by rw [H,h2]; split <;> omega
      simp [h2,hnext1,hnext2,dotProduct,Fin.sum_univ_two]
    · by_cases h0 : i.val=0
      · have hnext : (i+1).val=1 := by rw [H,h0,if_pos (by omega)]
        simp [h1,h2,hnext,dotProduct,Fin.sum_univ_two]
      · have hnext1 : (i+1).val ≠ 1 := by rw [H]; split <;> omega
        have hnext2 : (i+1).val ≠ 2 := by rw [H]; split <;> omega
        simp [h1,h2,hnext1,hnext2,dotProduct,Fin.sum_univ_two]
def cycleMat : Matrix (ZMod n × Two) (ZMod n × Two) C :=
  fun u v => if v.1=u.1+1 then rankOne (cycleVec u.1) u.2 v.2 else 0
omit [NeZero n] in
theorem cycle_blocks_psd (i j : ZMod n) :
  Matrix.PosSemidef ((fun x y => cycleMat (i,x) (j,y)) : Matrix Two Two C) := by
  by_cases h : j=i+1
  · simpa [cycleMat,h] using rankOne_psd (cycleVec i)
  · simpa [cycleMat,h] using (Matrix.PosSemidef.zero : (0 : Matrix Two Two C).PosSemidef)
theorem cycle_action (x : ZMod n × Two → C) (i : ZMod n) (j : Two) :
  cycleMat.mulVec x (i,j) =
    cycleVec i j * dotProduct (star (cycleVec i)) (fun k => x (i+1,k)) := by
  simp [cycleMat,Matrix.mulVec,dotProduct,Fintype.sum_prod_type,rankOne,Matrix.vecMulVec,mul_assoc]
  ring
theorem cycle_eigen_to_scalar (hn : 3 ≤ n) (l : C) (hl : l ≠ 0)
  (x : ZMod n × Two → C) (hx : x ≠ 0) (H : cycleMat.mulVec x = l • x) :
  ∃ s : ZMod n → C, s ≠ 0 ∧ ∀ i, l*s i = cycleD i*s (i+1) := by
  let s : ZMod n → C := fun i => (dotProduct (star (cycleVec i)) (fun k => x (i+1,k)))/l
  have Hx : ∀ i j, x (i,j) = cycleVec i j*s i := by
    intro i j
    have h := congrFun H (i,j)
    rw [cycle_action] at h
    change _ = l*x (i,j) at h
    dsimp [s]
    field_simp [hl]
    linear_combination -h
  refine ⟨s,?_,?_⟩
  · intro h0
    apply hx
    funext p
    obtain ⟨i,j⟩ := p
    rw [Hx,h0]
    simp
  · intro i
    have h := congrFun H (i,0)
    rw [cycle_action] at h
    change cycleVec i 0 * dotProduct (star (cycleVec i)) (fun k => x (i+1,k)) =
      l * x (i,0) at h
    rw [Hx i 0] at h
    have hdot : dotProduct (star (cycleVec i)) (fun k => x (i+1,k)) =
        cycleD i * s (i+1) := by
      rw [← consecutive_inner hn i]
      unfold dotProduct
      simp_rw [Hx (i+1)]
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j hj
      ring
    rw [hdot] at h
    apply mul_left_cancel₀ (cycleVec_zero i)
    linear_combination -h
theorem scalar_nonzero_all (l : C) (s : ZMod n → C) (hs : s ≠ 0)
  (H : ∀ i, l*s i = cycleD i*s (i+1)) : ∀ i, s i ≠ 0 := by
  intro i hi
  have step : ∀ k : ℕ, s (i+(k:ZMod n))=0 := by
    intro k
    induction k with
    | zero => simpa using hi
    | succ k ih =>
      have h := H (i+(k:ZMod n))
      rw [ih,mul_zero] at h
      have hh := (mul_eq_zero.mp h.symm).resolve_left (cycleD_ne_zero _)
      simpa [Nat.cast_succ,add_assoc] using hh
  apply hs
  funext j
  have hj := step (j-i).val
  rw [ZMod.natCast_zmod_val] at hj
  simpa using hj
theorem cycleD_prod (hn : 3 ≤ n) : ∏ i : ZMod n, cycleD i = -1 := by
  have H : ∀ i : ZMod n, i.val=2 ↔ i=2 := by
    intro i
    constructor
    · intro h
      have hi := ZMod.natCast_zmod_val i
      rw [h] at hi
      exact hi.symm
    · intro h
      rw [h]
      exact ZMod.val_natCast_of_lt (show (2:ℕ)<n by omega)
  simp [cycleD,H]
theorem scalar_cycle_power (hn : 3 ≤ n) (l : C) (s : ZMod n → C) (hs : s ≠ 0)
  (H : ∀ i, l*s i = cycleD i*s (i+1)) : l^n = -1 := by
  have Hp : (∏ i : ZMod n, s i) ≠ 0 := Finset.prod_ne_zero_iff.mpr (fun i hi => scalar_nonzero_all l s hs H i)
  have hprod := Finset.prod_congr (rfl : (Finset.univ : Finset (ZMod n)) = Finset.univ) (fun i hi => H i)
  rw [Finset.prod_mul_distrib,Finset.prod_mul_distrib,cycleD_prod hn] at hprod
  have Hr : (∏ i : ZMod n, s (i+1)) = ∏ i : ZMod n, s i :=
    Fintype.prod_equiv (Equiv.addRight (1:ZMod n)) _ _ (fun i => rfl)
  rw [Hr,Finset.prod_const,Finset.card_univ,ZMod.card] at hprod
  exact mul_right_cancel₀ Hp hprod
theorem cycle_no_positive (hn : 3 ≤ n) (r : ℝ) (hr : 0 < r) : ¬ Eigen _ (cycleMat (n:=n)) (r:C) := by
  rintro ⟨x,hx,H⟩
  obtain ⟨s,hs,Hs⟩ := cycle_eigen_to_scalar hn (r:C) (by exact_mod_cast hr.ne') x hx H
  have he := scalar_cycle_power hn (r:C) s hs Hs
  have he' : r^n = -1 := by exact_mod_cast he
  have hn' : 0 ≤ r^n := by positivity
  linarith
def cycleScalar (l : C) (i : ZMod n) : C :=
  (if i.val≤2 then 1 else -1)*l^i.val
theorem cycleScalar_step (hn : 3 ≤ n) (l : C) (hp : l^n = -1) (i : ZMod n) :
  l*cycleScalar l i = cycleD i*cycleScalar l (i+1) := by
  unfold cycleScalar cycleD
  rw [successor_val hn i]
  by_cases hh : i.val+1<n
  · rw [if_pos hh,pow_succ]
    by_cases he : i.val=2
    · simp [he]
      ring
    · by_cases hlt : i.val≤2
      · have hs : i.val+1≤2 := by omega
        simp [he,hlt,hs]
        ring
      · have hs : ¬i.val+1≤2 := by omega
        simp [he,hlt,hs]
        ring
  · rw [if_neg hh]
    have he : i.val+1=n := by have := ZMod.val_lt i; omega
    have hhpow : l*l^i.val = -1 := by rw [← pow_succ',he,hp]
    by_cases h2 : i.val=2
    · simp [h2]
      simpa [h2] using hhpow
    · have hgt : ¬i.val≤2 := by omega
      simp [h2,hgt]
      rw [hhpow]
      ring
theorem cycle_has_eigen (hn : 3 ≤ n) : ∃ l : C, l ≠ 0 ∧ Eigen _ (cycleMat (n:=n)) l := by
  obtain ⟨l,hl⟩ := IsAlgClosed.exists_pow_nat_eq (-1:C) (show 0<n by omega)
  have hl0 : l ≠ 0 := by
    intro h
    rw [h,zero_pow (by omega : n≠0)] at hl
    norm_num at hl
  let s := cycleScalar (n:=n) l
  let x : ZMod n × Two → C := fun p => cycleVec p.1 p.2*s p.1
  refine ⟨l,hl0,x,?_,?_⟩
  · intro h
    have H := congrFun h ((0:ZMod n), (0:Two))
    simp [x,s,cycleScalar,cycleVec] at H
  · funext p
    obtain ⟨i,j⟩ := p
    rw [cycle_action]
    change cycleVec i j * dotProduct (star (cycleVec i)) (fun k => cycleVec (i+1) k * s (i+1)) =
      l*(cycleVec i j*s i)
    have Hdot : dotProduct (star (cycleVec i)) (fun k => cycleVec (i+1) k * s (i+1)) =
      dotProduct (star (cycleVec i)) (cycleVec (i+1)) * s (i+1) := by
      unfold dotProduct
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    rw [Hdot,consecutive_inner hn i,← cycleScalar_step hn l hl i]
    ring
theorem directed_cycle_fails (hn : 3 ≤ n) : ¬ Perron _ (cycleMat (n:=n)) :=
  bad_from_no_positive _ (cycle_has_eigen hn) (cycle_no_positive hn)
end
end HornPatterns


#print axioms HornPatterns.cycleVec
#print axioms HornPatterns.cycleD
#print axioms HornPatterns.cycleD_ne_zero
#print axioms HornPatterns.cycleVec_zero
#print axioms HornPatterns.successor_val
#print axioms HornPatterns.consecutive_inner
#print axioms HornPatterns.cycleMat
#print axioms HornPatterns.cycle_blocks_psd
#print axioms HornPatterns.cycle_action
#print axioms HornPatterns.cycle_eigen_to_scalar
#print axioms HornPatterns.scalar_nonzero_all
#print axioms HornPatterns.cycleD_prod
#print axioms HornPatterns.scalar_cycle_power
#print axioms HornPatterns.cycle_no_positive
#print axioms HornPatterns.cycleScalar
#print axioms HornPatterns.cycleScalar_step
#print axioms HornPatterns.cycle_has_eigen
#print axioms HornPatterns.directed_cycle_fails
