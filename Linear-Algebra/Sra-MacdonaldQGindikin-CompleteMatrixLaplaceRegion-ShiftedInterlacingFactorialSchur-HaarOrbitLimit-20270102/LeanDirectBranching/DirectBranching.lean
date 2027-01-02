import ShiftedSchur
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
open scoped BigOperators
open Matrix
namespace GindikinBranch
noncomputable section
variable {K : Type*} [CommRing K]
def newton (a : ℕ→K) (e : ℕ) (x : K) : K := ∏ i ∈ Finset.range e,(x-a i)
def interval (a : ℕ→K) (r e : ℕ) (x : K) : K := ∏ i ∈ Finset.Ico r e,(x-a i)

theorem newton_succ (a : ℕ→K) (e : ℕ) (x : K) :
    newton a (e+1) x=newton a e x*(x-a e) := by
  unfold newton
  rw [Finset.prod_range_succ]
theorem interval_succ (a : ℕ→K) (r e : ℕ) (h : r≤e) (x : K) :
    interval a r (e+1) x=interval a r e x*(x-a e) := by
  unfold interval
  rw [Finset.prod_Ico_succ_top h]

theorem newton_factor (a : ℕ→K) (r e : ℕ) (h : r≤e) (x : K) :
    newton a e x=newton a r x*interval a r e x := by
  unfold newton interval
  rw [Finset.prod_range_mul_prod_Ico _ h]

theorem column_difference (a : ℕ→K) (r e : ℕ) (hre : r≤e) (x y : K) :
    newton a e x-newton a r x*interval a r e y =
      (x-y)*∑ k ∈ Finset.Ico r e, newton a k x*interval a (k+1) e y := by
  induction e, hre using Nat.le_induction with
  | base => simp [interval]
  | succ e hre ih =>
    rw [newton_succ,interval_succ a r e hre,Finset.sum_Ico_succ_top hre]
    have hs : ∑ k ∈ Finset.Ico r e, newton a k x*interval a (k+1) (e+1) y =
        (∑ k ∈ Finset.Ico r e, newton a k x*interval a (k+1) e y)*(y-a e) := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro k hk
      rw [interval_succ a (k+1) e (by have := Finset.mem_Ico.mp hk; omega)]
      ring
    rw [hs]
    rw [show interval a (e+1) (e+1) y=1 by simp [interval],mul_one]
    -- isolate the previous difference equation before distributing
    linear_combination (y-a e)*ih

theorem column_difference_fin (a : ℕ→K) (r e : ℕ) (hre : r≤e) (x y : K) :
    newton a e x-newton a r x*interval a r e y =
      (x-y)*∑ k : Fin (e-r), newton a (r+k.val) x*interval a (r+k.val+1) e y := by
  rw [column_difference a r e hre,Finset.sum_Ico_eq_sum_range,Fin.sum_univ_eq_sum_range (fun k : ℕ=>newton a (r+k) x*interval a (r+k+1) e y)]

section Multilinear
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
variable {κ : ι→Type*} [∀j,Fintype (κ j)]
theorem det_sum_columns (f : ∀j,κ j→ι→K) (w : ∀j,κ j→K) :
    (Matrix.of (fun i j=>∑ t, w j t*f j t i)).det =
      ∑ c : ∀ j,κ j, (∏ j,w j (c j))*(Matrix.of (fun i j=>f j (c j) i)).det := by
  simp only [Matrix.det_apply',Matrix.of_apply]
  simp_rw [Fintype.prod_sum,Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro c hc
  apply Finset.sum_congr rfl
  intro p hp
  rw [Finset.prod_mul_distrib]
  ring
end Multilinear
end
end GindikinBranch
namespace GindikinBranch
open scoped BigOperators
open Matrix
noncomputable section
variable {K : Type*} [CommRing K]
def alternant {n : ℕ} (a : ℕ→K) (b : Fin n→K) (e : Fin n→ℕ) : Matrix (Fin n) (Fin n) K :=
  fun i j=>newton a (e j) (b i)
def stepMatrix {n : ℕ} (a : ℕ→K) (e : Fin (n+1)→ℕ) (y : K) : Matrix (Fin (n+1)) (Fin (n+1)) K :=
  fun i j=>if i.val=j.val+1 then -interval a (e i) (e j) y else 0

theorem step_det {n : ℕ} (a : ℕ→K) (e : Fin (n+1)→ℕ) (y : K) :
    (1+stepMatrix a e y).det=1 := by
  rw [Matrix.det_of_lowerTriangular]
  · simp [stepMatrix,Matrix.add_apply]
  · intro i j hij
    change i<j at hij
    have hne : i≠j := ne_of_lt hij
    have hval : i.val≠j.val+1 := by change i.val<j.val at hij; omega
    simp [Matrix.add_apply,hne,stepMatrix,hval]

theorem step_mul_prev {n : ℕ} (a : ℕ→K) (b : Fin (n+1)→K) (e : Fin (n+1)→ℕ)
    (i : Fin (n+1)) (j : Fin n) :
    (alternant a b e*(1+stepMatrix a e (b (Fin.last n)))) i j.castSucc =
      newton a (e j.castSucc) (b i)-newton a (e j.succ) (b i)*interval a (e j.succ) (e j.castSucc) (b (Fin.last n)) := by
  rw [Matrix.mul_add,Matrix.mul_one,Matrix.add_apply,Matrix.mul_apply]
  rw [Finset.sum_eq_single j.succ]
  · simp [alternant,stepMatrix,sub_eq_add_neg]
  · intro k hk hne
    have hval : k.val ≠ j.val+1 := by
      intro hh
      apply hne
      apply Fin.ext
      simpa using hh
    simp [stepMatrix,hval]
  · simp

theorem step_mul_last {n : ℕ} (a : ℕ→K) (b : Fin (n+1)→K) (e : Fin (n+1)→ℕ)
    (i : Fin (n+1)) :
    (alternant a b e*(1+stepMatrix a e (b (Fin.last n)))) i (Fin.last n)=newton a (e (Fin.last n)) (b i) := by
  rw [Matrix.mul_add,Matrix.mul_one,Matrix.add_apply,Matrix.mul_apply]
  have hh : ∑ k : Fin (n+1), alternant a b e i k*stepMatrix a e (b (Fin.last n)) k (Fin.last n)=0 := by
    apply Finset.sum_eq_zero
    intro k hk
    have he : k.val ≠ n+1 := by have := k.isLt; omega
    simp [stepMatrix,he]
  rw [hh,add_zero]
  rfl

theorem det_last_row {n : ℕ} (A : Matrix (Fin (n+1)) (Fin (n+1)) K)
    (h : ∀ j : Fin n,A (Fin.last n) j.castSucc=0) :
    A.det=A (Fin.last n) (Fin.last n)*(A.submatrix Fin.castSucc Fin.castSucc).det := by
  rw [Matrix.det_succ_row _ (Fin.last n),Finset.sum_eq_single (Fin.last n)]
  · have he : (-1:K)^(n+n)=1 := by rw [←two_mul,pow_mul]; simp
    simp [he]
  · intro j hj hne
    obtain ⟨k,rfl⟩ := Fin.eq_castSucc_of_ne_last hne
    simp [h k]
  · simp

def BranchChoices {n : ℕ} (e : Fin (n+1)→ℕ) := ∀ j : Fin n, Fin (e j.castSucc-e j.succ)
instance {n : ℕ} (e : Fin (n+1)→ℕ) : Fintype (BranchChoices e) := inferInstanceAs (Fintype (∀ j : Fin n, Fin (e j.castSucc-e j.succ)))
def branchExponent {n : ℕ} {e : Fin (n+1)→ℕ} (c : BranchChoices e) (j : Fin n) : ℕ :=
  e j.succ+(c j).val
def branchWeight {n : ℕ} (a : ℕ→K) (e : Fin (n+1)→ℕ) (y : K) (c : BranchChoices e) : K :=
  ∏ j : Fin n,interval a (branchExponent c j+1) (e j.castSucc) y

set_option maxHeartbeats 2000000 in
theorem branching_det {n : ℕ} (a : ℕ→K) (b : Fin (n+1)→K) (e : Fin (n+1)→ℕ)
    (he : ∀j : Fin n,e j.succ≤e j.castSucc) :
    (alternant a b e).det =
      newton a (e (Fin.last n)) (b (Fin.last n)) *
      (∏ i : Fin n,(b i.castSucc-b (Fin.last n))) *
      ∑ c : BranchChoices e, branchWeight a e (b (Fin.last n)) c*
        (alternant a (fun i : Fin n=>b i.castSucc) (branchExponent c)).det := by
  let y := b (Fin.last n)
  let A := alternant a b e
  let U := 1+stepMatrix a e y
  have hdet : (A*U).det=A.det := by rw [det_mul,step_det,mul_one]
  have hzero : ∀j : Fin n,(A*U) (Fin.last n) j.castSucc=0 := by
    intro j
    change (alternant a b e*(1+stepMatrix a e (b (Fin.last n)))) _ _=0
    rw [step_mul_prev,newton_factor a (e j.succ) (e j.castSucc) (he j),sub_self]
  have hlast : (A*U) (Fin.last n) (Fin.last n)=newton a (e (Fin.last n)) y := step_mul_last a b e _
  rw [←hdet,det_last_row _ hzero,hlast]
  let C : Matrix (Fin n) (Fin n) K := Matrix.of (fun i j=>∑ k : Fin (e j.castSucc-e j.succ),
    interval a (e j.succ+k.val+1) (e j.castSucc) y*newton a (e j.succ+k.val) (b i.castSucc))
  have hC : (A*U).submatrix Fin.castSucc Fin.castSucc =
      Matrix.diagonal (fun i : Fin n=>b i.castSucc-y)*C := by
    ext i j
    rw [Matrix.diagonal_mul]
    change (alternant a b e*(1+stepMatrix a e (b (Fin.last n)))) _ _=_
    rw [step_mul_prev,column_difference_fin a _ _ (he j)]
    simp only [C,Matrix.of_apply]
    congr 1
    apply Finset.sum_congr rfl
    intro k hk
    ring
  rw [hC,det_mul,det_diagonal]
  have hCm : C.det=∑ c : BranchChoices e,branchWeight a e y c*
      (alternant a (fun i : Fin n=>b i.castSucc) (branchExponent c)).det := by
    exact det_sum_columns (κ:=fun j : Fin n=>Fin (e j.castSucc-e j.succ)) (fun j k i=>newton a (e j.succ+k.val) (b i.castSucc)) (fun j k=>interval a (e j.succ+k.val+1) (e j.castSucc) y)
  rw [hCm]
  ring
end
end GindikinBranch
namespace GindikinBranch
open scoped BigOperators
open Matrix
noncomputable section
def pad (a : ℕ→ℝ) (M : ℕ) (i : ℕ) : ℝ := if i<M then a i else 0

theorem shifted_factor (a b : ℕ→ℝ) (M N d : ℕ) (hd : 0<d) (hN : M+d-1≤N)
    (hb : ∀ i<N,0≤b i) (hord : Antitone (fun i : Fin N=>b i.val))
    (hshift : ∀ k<M,a k≤b (k+d-1)) (t i : ℕ) (hi : i<N) (hidx : i≤t+d-1) :
    0≤b i-pad a M t := by
  unfold pad
  by_cases ht : t<M
  · rw [if_pos ht]
    have hj : t+d-1<N := by omega
    have hle : (⟨i,hi⟩:Fin N)≤⟨t+d-1,hj⟩ := hidx
    exact sub_nonneg.mpr ((hshift t ht).trans (hord hle))
  · rw [if_neg ht,sub_zero]
    exact hb i hi

theorem branch_bounds {n : ℕ} {e : Fin (n+1)→ℕ} (h : StrictAnti e) (c : BranchChoices e) (j : Fin n) :
    e j.succ≤branchExponent c j ∧ branchExponent c j<e j.castSucc := by
  have hs := h (show j.castSucc < j.succ from Fin.castSucc_lt_succ)
  have hc := (c j).isLt
  unfold branchExponent
  omega

theorem branch_strict {n : ℕ} {e : Fin (n+1)→ℕ} (h : StrictAnti e) (c : BranchChoices e) :
    StrictAnti (branchExponent c) := by
  intro i j hij
  have hle : i.succ≤j.castSucc := by
    change i.val+1≤j.val
    exact Nat.succ_le_of_lt hij
  exact lt_of_lt_of_le (branch_bounds h c j).2 ((h.antitone hle).trans (branch_bounds h c i).1)

theorem branch_floor {n : ℕ} {e : Fin (n+1)→ℕ}
    (h : StrictAnti e) (hf : ∀j, n-j.val≤e j) (c : BranchChoices e) (j : Fin n) :
    n-1-j.val≤branchExponent c j := by
  have hh := hf j.succ
  have hb := (branch_bounds h c j).1
  change n-(j.val+1)≤e j.succ at hh
  omega

theorem branch_tail {n d : ℕ} {e : Fin (n+1)→ℕ}
    (h : StrictAnti e) (ht : ∀j, d≤j.val→e j=n-j.val) (c : BranchChoices e)
    (j : Fin n) (hj : d≤j.val) :
    branchExponent c j=n-1-j.val := by
  have hh := ht j.castSucc hj
  have hh' := ht j.succ (by change d≤j.val+1; omega)
  have hb := branch_bounds h c j
  change e j.castSucc=n-j.val at hh
  change e j.succ=n-(j.val+1) at hh'
  have hn := j.isLt
  omega

theorem direct_alternant_nonneg (a b : ℕ→ℝ) (M N d : ℕ) (hd : 0<d) (hN : M+d-1≤N)
    (hb : ∀i<N,0≤b i) (hord : Antitone (fun i : Fin N=>b i.val))
    (hshift : ∀ k<M,a k≤b (k+d-1)) (n : ℕ) (hn : n≤N)
    (e : Fin n→ℕ) (hstrict : StrictAnti e)
    (hfloor : ∀ j,n-1-j.val≤e j) (htail : ∀j,d≤j.val→e j=n-1-j.val) :
    0≤(alternant (pad a M) (fun i : Fin n=>b i.val) e).det := by
  induction n with
  | zero =>
    rw [Matrix.det_isEmpty]
    exact zero_le_one
  | succ n ih =>
    have hn' : n<N := by omega
    have hstep : ∀j : Fin n,e j.succ≤e j.castSucc := fun j=>(hstrict (show j.castSucc < j.succ from Fin.castSucc_lt_succ)).le
    rw [branching_det _ _ _ hstep]
    apply mul_nonneg (mul_nonneg ?_ ?_) ?_
    · by_cases hnd : d≤n
      · have he := htail (Fin.last n) hnd
        have he0 : e (Fin.last n)=0 := by simpa using he
        rw [he0]
        simp [newton]
      · unfold newton
        apply Finset.prod_nonneg
        intro t ht
        exact shifted_factor a b M N d hd hN hb hord hshift t n hn' (by omega)
    · apply Finset.prod_nonneg
      intro i hi
      have hle : (⟨i.val,by have := i.isLt; omega⟩ : Fin N)≤⟨n,hn'⟩ := (Nat.le_of_lt i.isLt)
      exact sub_nonneg.mpr (hord hle)
    · apply Finset.sum_nonneg
      intro c hc
      apply mul_nonneg
      · unfold branchWeight
        apply Finset.prod_nonneg
        intro j hj
        by_cases htailj : d≤j.val
        · have hh := branch_tail hstrict (by simpa using htail) c j htailj
          have he := htail j.castSucc htailj
          have hjn := j.isLt
          have hz : branchExponent c j+1=e j.castSucc := by simp only [Fin.val_castSucc] at he; omega
          rw [hz]
          simp [interval]
        · unfold interval
          apply Finset.prod_nonneg
          intro t ht
          have htb := Finset.mem_Ico.mp ht
          have hh := branch_floor hstrict (by simpa using hfloor) c j
          exact shifted_factor a b M N d hd hN hb hord hshift t n hn' (by have := j.isLt; omega)
      · exact ih (by omega) (branchExponent c) (branch_strict hstrict c)
          (branch_floor hstrict (by simpa using hfloor) c) (branch_tail hstrict (by simpa using htail) c)
end
end GindikinBranch
namespace GindikinBranch
open GindikinRemainder GindikinDeterminant GindikinContinuity GindikinPositivity
open Polynomial Matrix
open scoped Topology
open Filter Set
noncomputable section

def fullExponent (l m : ℕ) (lam : Fin l→ℕ) (j : Fin (l+m)) :=
  if hj : j.val<l then lam ⟨j.val,hj⟩+(l+m-1-j.val) else l+m-1-j.val

theorem fullExponent_floor (l m : ℕ) (lam : Fin l→ℕ) (j : Fin (l+m)) :
    l+m-1-j.val≤fullExponent l m lam j := by
  unfold fullExponent
  split <;> omega
theorem fullExponent_tail (l m d : ℕ) (lam : Fin l→ℕ) (hd : l≤d) (j : Fin (l+m)) (hj : d≤j.val) :
    fullExponent l m lam j=l+m-1-j.val := by
  unfold fullExponent
  rw [dif_neg (by omega)]
theorem fullExponent_strict (l m : ℕ) (lam : Fin l→ℕ) (hshape : Antitone lam) :
    StrictAnti (fullExponent l m lam) := by
  intro i j hij
  have hlt : i.val<j.val := hij
  have hi := i.isLt
  have hj := j.isLt
  unfold fullExponent
  split_ifs with hj' hi'
  · have h : lam ⟨j.val,hj'⟩≤lam ⟨i.val,hi'⟩ := hshape (Nat.le_of_lt hlt)
    omega
  · omega
  · omega
  · omega

theorem eval_alphabet_newton (a : ℕ→ℝ) (e : ℕ) (x : ℝ) :
    (alphabetPoly a e).eval x=newton a e x := by
  unfold alphabetPoly newton
  rw [eval_prod]
  simp

theorem actual_alternant_reindex (a b : ℕ→ℝ) (M l m : ℕ) (lam : Fin l→ℕ) :
    EvalCols l m b (altCols a M l m (partitionExponents l m lam)) =
      (alternant (pad a M) (fun i : Fin (l+m)=>b i.val) (fullExponent l m lam)).submatrix finSumFinEquiv finSumFinEquiv := by
  ext i j
  rcases j with j|j
  · have hj := j.isLt
    simp [EvalCols,altCols,partitionExponents,alternant,fullExponent,finSumFinEquiv_apply_left,
      eval_alphabet_newton,hj]
    rfl
  · have hj := j.isLt
    simp [EvalCols,altCols,alternant,fullExponent,finSumFinEquiv_apply_right,
      eval_alphabet_newton,show ¬l+j.val<l by omega]
    have he : l+m-1-(l+j.val)=m-1-j.val := by omega
    rw [he]
    rfl

theorem zero_alternant_reindex (b : ℕ→ℝ) (l m : ℕ) :
    VandDesc l m b =
      (alternant (pad (fun _=>0) 0) (fun i : Fin (l+m)=>b i.val) (fun j=>l+m-1-j.val)).submatrix finSumFinEquiv finSumFinEquiv := by
  ext i j
  change b (finSumFinEquiv i).val^(descIndex l m j).val =
    newton (pad (fun _=>0) 0) (l+m-1-(finSumFinEquiv j).val) (b (finSumFinEquiv i).val)
  simp [descIndex,Fin.val_rev,newton,pad]
  congr 1
  omega

theorem descending_vand_nonneg (b : ℕ→ℝ) (l m : ℕ)
    (hb : ∀ i<l+m,0≤b i) (hord : Antitone (fun i : Fin (l+m)=>b i.val)) :
    0≤(VandDesc l m b).det := by
  rw [zero_alternant_reindex,Matrix.det_submatrix_equiv_self]
  apply direct_alternant_nonneg (fun _=>0) b 0 (l+m) 1 (by omega) (by omega) hb hord (by intro k hk; omega) _ le_rfl
  · intro i j hij
    have hi := i.isLt
    have hj := j.isLt
    change i.val<j.val at hij
    change l+m-1-j.val<l+m-1-i.val
    omega
  · intro j
    rfl
  · intro j hj
    rfl

theorem direct_JT_distinct (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀ i<l+m,0≤b i)
    (hord : Antitone (fun i : Fin (l+m)=>b i.val))
    (hshift : ∀k<M,a k≤b (k+d-1))
    (hbinj : Function.Injective (fun i : Fin (l+m)=>b i.val)) :
    0≤(JacobiTrudi a b M l m lam).det := by
  have hM : M≤m+1 := by omega
  have hAlt : 0≤(EvalCols l m b (altCols a M l m (partitionExponents l m lam))).det := by
    rw [actual_alternant_reindex,Matrix.det_submatrix_equiv_self]
    exact direct_alternant_nonneg a b M (l+m) d (by omega) hN hb hord hshift _ le_rfl _
      (fullExponent_strict l m lam hshape) (fullExponent_floor l m lam)
      (fullExponent_tail l m d lam hd)
  have hV : 0<(VandDesc l m b).det :=
    lt_of_le_of_ne (descending_vand_nonneg b l m hb hord) (Ne.symm (desc_vand_nonzero l m b hbinj))
  rw [stable_partition_identity a b M l m hl hM lam hlam] at hAlt
  exact nonneg_of_mul_nonneg_right hAlt hV

theorem direct_JT_positive (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀ i<l+m,0≤b i)
    (hord : Antitone (fun i : Fin (l+m)=>b i.val))
    (hshift : ∀k<M,a k≤b (k+d-1)) :
    0≤(JacobiTrudi a b M l m lam).det := by
  let f : ℝ→ℝ := fun eps=>(JacobiTrudi a (perturb (l+m) b eps) M l m lam).det
  have hcont : Continuous f := by
    apply JT_det_cont (fun _=>a) (perturb (l+m) b) (fun _=>continuous_const)
    intro i
    unfold perturb
    exact continuous_const.add (continuous_id.mul continuous_const)
  have hf : ∀ eps : ℝ,0<eps→0≤f eps := by
    intro eps heps
    exact direct_JT_distinct a _ M l m d lam hl hshape hlam hd hN
      (fun i hi=>(hb i hi).trans (perturbed_ge b _ heps.le hi))
      (perturbed_antitone b _ heps.le hord)
      (fun k hk=>(hshift k hk).trans (perturbed_ge b _ heps.le (by omega)))
      (perturbed_injective b _ heps hord)
  haveI : NeBot (𝓝[Set.Ioi (0:ℝ)] 0) := nhdsWithin_Ioi_neBot le_rfl
  have hh : 0≤f 0 := by
    apply ge_of_tendsto (hcont.continuousAt.continuousWithinAt : Tendsto f (𝓝[Set.Ioi (0:ℝ)] 0) (𝓝 (f 0)))
    filter_upwards [self_mem_nhdsWithin] with eps heps
    exact hf eps heps
  have he : perturb (l+m) b 0=b := by funext i; simp [perturb]
  simpa [f,he] using hh

theorem direct_tilted_JT_positive (a b : ℕ→ℝ) (M l m d : ℕ) (lam : Fin l→ℕ)
    (hl : 0<l) (hshape : Antitone lam) (hlam : ∀i,0<lam i) (hd : l≤d)
    (hN : M+d-1≤l+m) (hb : ∀i<l+m,0≤b i) (ha : ∀i<M,0≤a i)
    (hord : Antitone (fun i : Fin (l+m)=> b i.val))
    (hshift : ∀k<M,a k≤b (k+d-1)) {L : ℝ} (hL : 0≤L) :
    0≤(JacobiTrudi (fun i=>GindikinTilt.tilt L (a i)) (fun i=>GindikinTilt.tilt L (b i)) M l m lam).det := by
  exact direct_JT_positive _ _ M l m d lam hl hshape hlam hd hN
    (fun i hi=>GindikinTilt.tilt_nonneg hL (hb i hi))
    (GindikinTilt.tilt_antitone hL _ (fun i=>hb i.val i.isLt) hord)
    (fun k hk=>GindikinTilt.tilt_order hL (ha k hk) (hshift k hk))
end
end GindikinBranch

#print axioms GindikinBranch.newton_succ
#print axioms GindikinBranch.interval_succ
#print axioms GindikinBranch.newton_factor
#print axioms GindikinBranch.column_difference
#print axioms GindikinBranch.column_difference_fin
#print axioms GindikinBranch.det_sum_columns
#print axioms GindikinBranch.step_det
#print axioms GindikinBranch.step_mul_prev
#print axioms GindikinBranch.step_mul_last
#print axioms GindikinBranch.det_last_row
#print axioms GindikinBranch.branching_det
#print axioms GindikinBranch.shifted_factor
#print axioms GindikinBranch.branch_bounds
#print axioms GindikinBranch.branch_strict
#print axioms GindikinBranch.branch_floor
#print axioms GindikinBranch.branch_tail
#print axioms GindikinBranch.direct_alternant_nonneg
#print axioms GindikinBranch.fullExponent_floor
#print axioms GindikinBranch.fullExponent_tail
#print axioms GindikinBranch.fullExponent_strict
#print axioms GindikinBranch.eval_alphabet_newton
#print axioms GindikinBranch.actual_alternant_reindex
#print axioms GindikinBranch.zero_alternant_reindex
#print axioms GindikinBranch.descending_vand_nonneg
#print axioms GindikinBranch.direct_JT_distinct
#print axioms GindikinBranch.direct_JT_positive
#print axioms GindikinBranch.direct_tilted_JT_positive
