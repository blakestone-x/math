import PriorityQueue
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace PriorityPSD
open PriorityQueue
open scoped BigOperators
noncomputable section

def inner {m : ℕ} (R u v : Row m) : ℝ := ∑ i, R i*u i*v i

def colStep {m : ℕ} (M : Kernel m) (v : Row m) : Row m :=
  fun i => ∑ j, M i j*v j

def colIter {m : ℕ} (M : Kernel m) (v : Row m) : ℕ → Row m
  | 0 => v
  | t+1 => colStep M (colIter M v t)

theorem prev_succ {m : ℕ} (i : Fin m) :
    prev i.succ = i.castSucc := by apply Fin.ext; simp [prev]

theorem next_castSucc {m : ℕ} (i : Fin m) :
    next i.castSucc = i.succ := by
  apply Fin.ext
  simp [next]

theorem b_last (m : ℕ) (p : ℝ) : b m p (Fin.last m)=0 := by simp [b]

theorem colStep_K (m : ℕ) (p x : ℝ) (u : Row m) (i : State m) :
    colStep (K m p x) u i =
      down m p x i*u (prev i)+up m p x i*u (next i)+hold m p x i*u i := by
  unfold colStep K
  simp only [add_mul,ite_mul,zero_mul,Finset.sum_add_distrib,Finset.sum_ite_eq',
    Finset.mem_univ,if_true]

theorem hold_split (m : ℕ) (p x : ℝ) (i : State m) :
    hold m p x i = b m p i*x+(if i=0 then 0 else a m p i*(1-x)) := by
  unfold hold
  split_ifs <;> ring

theorem inner_K_expansion (m : ℕ) (p x : ℝ) (R u : Row m) :
    inner R u (colStep (K m p x) u) =
      ∑ i : Fin m,
        (R i.castSucc*b m p i.castSucc*x*(u i.castSucc)^2+
         R i.succ*a m p i.succ*(1-x)*(u i.succ)^2+
         R i.castSucc*b m p i.castSucc*(1-x)*u i.castSucc*u i.succ+
         R i.succ*a m p i.succ*x*u i.succ*u i.castSucc) := by
  unfold inner
  simp only [colStep_K,hold_split, add_mul,mul_add, Finset.sum_add_distrib]
  rw [Fin.sum_univ_succ (f := fun i => R i*u i*(down m p x i*u (prev i)))]
  rw [Fin.sum_univ_castSucc (f := fun i => R i*u i*(up m p x i*u (next i)))]
  rw [Fin.sum_univ_castSucc (f := fun i => R i*u i*(b m p i*x*u i))]
  rw [Fin.sum_univ_succ (f := fun i => R i*u i*((if i=0 then 0 else a m p i*(1-x))*u i))]
  simp only [down,up,b_last,zero_mul,mul_zero,add_zero,zero_add,if_true,
    Fin.succ_ne_zero,if_false,prev_succ,next_castSucc]
  simp only [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem adjacent_R_balance (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤1) (hx : 0<x) (i : Fin m) :
    Rstat m p x i.castSucc*b m p i.castSucc*(1-x) =
      Rstat m p x i.succ*a m p i.succ*x := by
  have hb := stationary_detailed_balance m p x hp hp' hx i.castSucc i.succ
  rw [P_upper _ _ _ _ _ (by simp),P_lower _ _ _ _ _ (by simp)] at hb
  simpa [mul_assoc] using hb

theorem finite_PSD_factorization (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤1) (hx : 0<x) (hx' : x≤1) (u : Row m) :
    inner (Rstat m p x) u (colStep (K m p x) u) =
      ∑ i : Fin m,
        (Real.sqrt (Rstat m p x i.castSucc*b m p i.castSucc*x)*u i.castSucc+
         Real.sqrt (Rstat m p x i.succ*a m p i.succ*(1-x))*u i.succ)^2 := by
  rw [inner_K_expansion]
  apply Finset.sum_congr rfl
  intro i _
  let R := Rstat m p x
  let A := R i.castSucc*b m p i.castSucc*x
  let B := R i.succ*a m p i.succ*(1-x)
  let C := R i.castSucc*b m p i.castSucc*(1-x)
  let D := R i.succ*a m p i.succ*x
  have hR := stationary_nonneg m p x hp.le hp' hx.le hx'
  have hb := b_nonneg m p i.castSucc hp'
  have ha := a_nonneg m p i.succ hp.le hp'
  have h1x := sub_nonneg.mpr hx'
  have hA : 0≤A := by
    dsimp [A,R]
    exact mul_nonneg (mul_nonneg (hR _) hb) hx.le
  have hB : 0≤B := by
    dsimp [B,R]
    exact mul_nonneg (mul_nonneg (hR _) ha) h1x
  have hC : 0≤C := by
    dsimp [C,R]
    exact mul_nonneg (mul_nonneg (hR _) hb) h1x
  have he : C=D := adjacent_R_balance m p x hp hp' hx i
  have hAB : A*B=C*D := by dsimp [A,B,C,D]; ring
  have hroot : Real.sqrt A*Real.sqrt B=C := by
    rw [← Real.sqrt_mul hA,hAB,←he,← sq,Real.sqrt_sq hC]
  have ha2 := Real.sq_sqrt hA
  have hb2 := Real.sq_sqrt hB
  change A*(u i.castSucc)^2+B*(u i.succ)^2+C*u i.castSucc*u i.succ+D*u i.succ*u i.castSucc =
    (Real.sqrt A*u i.castSucc+Real.sqrt B*u i.succ)^2
  rw [←he]
  linear_combination -(u i.castSucc)^2*ha2-(u i.succ)^2*hb2-
    2*u i.castSucc*u i.succ*hroot

theorem finite_PSD (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤1) (hx : 0<x) (hx' : x≤1) (u : Row m) :
    0 ≤ inner (Rstat m p x) u (colStep (K m p x) u) := by
  rw [finite_PSD_factorization m p x hp hp' hx hx']
  exact Finset.sum_nonneg (fun _ _ => sq_nonneg _)


theorem K_detailed_balance (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤1) (hx : 0<x) :
    ∀ i j : State m, Rstat m p x i*K m p x i j=Rstat m p x j*K m p x j i := by
  intro i j
  by_cases he : i=j
  · subst j
    rfl
  · have hb := stationary_detailed_balance m p x hp hp' hx i j
    have h00 : ¬ (i=0 ∧ j=0) := by
      rintro ⟨hi,hj⟩
      exact he (hi.trans hj.symm)
    have h00' : ¬ (j=0 ∧ i=0) := by
      rintro ⟨hj,hi⟩
      exact he (hi.trans hj.symm)
    simpa [P,he,Ne.symm he,h00,h00'] using hb

theorem self_adjoint {m : ℕ} (M : Kernel m) (R : Row m)
    (h : ∀ i j, R i*M i j=R j*M j i) (u v : Row m) :
    inner R (colStep M u) v=inner R u (colStep M v) := by
  unfold inner colStep
  simp only [Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  linear_combination u i*v j*(h j i)

theorem colIter_step {m : ℕ} (M : Kernel m) (u : Row m) (t : ℕ) :
    colIter M (colStep M u) t=colStep M (colIter M u t) := by
  induction t with
  | zero => rfl
  | succ t ih => simpa only [colIter] using congrArg (colStep M) ih

theorem colStep_sub {m : ℕ} (M : Kernel m) (u v : Row m) :
    colStep M (fun i=>u i-v i)=fun i=>colStep M u i-colStep M v i := by
  funext i
  simp [colStep,mul_sub,Finset.sum_sub_distrib]

theorem colIter_sub {m : ℕ} (M : Kernel m) (u v : Row m) (t : ℕ) :
    colIter M (fun i=>u i-v i) t=fun i=>colIter M u t i-colIter M v t i := by
  induction t with
  | zero => rfl
  | succ t ih => simp only [colIter,ih,colStep_sub]

theorem inner_sub_left {m : ℕ} (R u v w : Row m) :
    inner R (fun i=>u i-v i) w=inner R u w-inner R v w := by
  simp [inner,mul_sub,sub_mul,Finset.sum_sub_distrib]

theorem inner_sub_right {m : ℕ} (R u v w : Row m) :
    inner R u (fun i=>v i-w i)=inner R u v-inner R u w := by
  simp [inner,mul_sub,Finset.sum_sub_distrib]

theorem inner_shift {m : ℕ} (M : Kernel m) (R u v : Row m)
    (h : ∀ i j, R i*M i j=R j*M j i) (a b : ℕ) :
    inner R (colIter M u a) (colIter M v b)=inner R u (colIter M v (a+b)) := by
  induction a generalizing b with
  | zero => simp [colIter]
  | succ a ih =>
    simp only [colIter]
    rw [self_adjoint M R h]
    change inner R (colIter M u a) (colIter M v (b+1))=inner R u (colIter M v (a+1+b))
    rw [ih (b+1),show a+1+b=a+(b+1) by omega]

theorem PSD_iter {m : ℕ} (M : Kernel m) (R : Row m)
    (hR : ∀ i, 0≤R i) (h : ∀ i j,R i*M i j=R j*M j i)
    (hPSD : ∀ u, 0 ≤ inner R u (colStep M u)) (u : Row m) (t : ℕ) :
    0 ≤ inner R u (colIter M u t) := by
  let q:=t/2
  by_cases ht : t%2=0
  · have he : t=q+q := by dsimp [q]; omega
    rw [he,← inner_shift M R u u h]
    unfold inner
    exact Finset.sum_nonneg (fun i _ => by
      rw [mul_assoc,←sq]
      exact mul_nonneg (hR i) (sq_nonneg _))
  · have he : t=q+(q+1) := by dsimp [q]; omega
    rw [he,← inner_shift M R u u h]
    exact hPSD (colIter M u q)

def pairing {m : ℕ} (u v : Row m) : ℝ := ∑ i, u i*v i

theorem pairing_step {m : ℕ} (M : Kernel m) (u v : Row m) :
    pairing (step M u) v=pairing u (colStep M v) := by
  unfold pairing step colStep
  simp only [Finset.mul_sum,Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem pairing_iter {m : ℕ} (M : Kernel m) (u v : Row m) (t : ℕ) :
    pairing (iter M u t) v=pairing u (colIter M v t) := by
  induction t generalizing v with
  | zero => rfl
  | succ t ih =>
    simp only [iter,colIter]
    rw [pairing_step,ih,colIter_step]

def survival (m : ℕ) (p x : ℝ) (t : ℕ) : ℝ :=
  mass (iter (K m p x) (Rstat m p x) t)

def ones {m : ℕ} : Row m := fun _=>1

theorem survival_inner (m : ℕ) (p x : ℝ) (t : ℕ) :
    survival m p x t=inner (Rstat m p x) ones (colIter (K m p x) ones t) := by
  unfold survival
  have h := pairing_iter (K m p x) (Rstat m p x) ones t
  simpa [pairing,mass,inner,ones] using h

theorem second_diff_inner {m : ℕ} (M : Kernel m) (R : Row m)
    (h : ∀ i j,R i*M i j=R j*M j i) (u : Row m) (t : ℕ) :
    inner R u (colIter M u t)-2*inner R u (colIter M u (t+1))+
      inner R u (colIter M u (t+2)) =
    inner R (fun i=>u i-colStep M u i)
      (colIter M (fun i=>u i-colStep M u i) t) := by
  rw [colIter_sub,inner_sub_left,inner_sub_right,inner_sub_right,colIter_step,
    self_adjoint M R h,self_adjoint M R h]
  simp only [colIter]
  ring

theorem survival_second_difference_nonnegative (m : ℕ) (p x : ℝ)
    (hp : 0<p) (hp' : p≤1) (hx : 0<x) (hx' : x≤1) (t : ℕ) :
    0 ≤ survival m p x t-2*survival m p x (t+1)+survival m p x (t+2) := by
  simp only [survival_inner]
  rw [second_diff_inner (K m p x) (Rstat m p x) (K_detailed_balance m p x hp hp' hx)]
  exact PSD_iter _ _ (stationary_nonneg m p x hp.le hp' hx.le hx')
    (K_detailed_balance m p x hp hp' hx) (finite_PSD m p x hp hp' hx hx') _ _

/-- The actual finite tagged probability mass is decreasing, not merely
its asymptotic expression. This is the regularity used in the joint limit. -/
theorem actual_allL_waiting_PMF_decreasing (m : ℕ) (p x : ℝ)
    (hp : 0<p) (hp' : p≤1) (hx : 0<x) (hx' : x≤1) (t : ℕ) :
    survival m p x (t+1)-survival m p x (t+2) ≤
      survival m p x t-survival m p x (t+1) := by
  linarith [survival_second_difference_nonnegative m p x hp hp' hx hx' t]

end
end PriorityPSD

#print axioms PriorityPSD.colStep_K
#print axioms PriorityPSD.inner_K_expansion
#print axioms PriorityPSD.adjacent_R_balance
#print axioms PriorityPSD.finite_PSD_factorization
#print axioms PriorityPSD.finite_PSD

#print axioms PriorityPSD.K_detailed_balance
#print axioms PriorityPSD.self_adjoint
#print axioms PriorityPSD.inner_shift
#print axioms PriorityPSD.PSD_iter
#print axioms PriorityPSD.pairing_iter
#print axioms PriorityPSD.survival_inner
#print axioms PriorityPSD.second_diff_inner
#print axioms PriorityPSD.survival_second_difference_nonnegative
#print axioms PriorityPSD.actual_allL_waiting_PMF_decreasing
