import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace PriorityQueue
open scoped BigOperators
noncomputable section

abbrev State (m : ℕ) := Fin (m+1)
abbrev Row (m : ℕ) := State m → ℝ
abbrev Kernel (m : ℕ) := State m → State m → ℝ

def a (m : ℕ) (p : ℝ) (i : State m) : ℝ := p+(1-p)/(m+1)*i.val

def b (m : ℕ) (p : ℝ) (i : State m) : ℝ := (1-p)/(m+1)*(m-i.val : ℝ)

def c (m : ℕ) (p : ℝ) : ℝ := (1-p)/(m+1)

def r (m : ℕ) (p : ℝ) : ℝ := 1-c m p

def prev {m : ℕ} (i : State m) : State m := ⟨i.val-1, by omega⟩

def next {m : ℕ} (i : State m) : State m := ⟨min (i.val+1) m, by omega⟩

def down (m : ℕ) (p x : ℝ) (i : State m) : ℝ :=
  if i=0 then 0 else a m p i * x

def up (m : ℕ) (p x : ℝ) (i : State m) : ℝ := b m p i*(1-x)

def hold (m : ℕ) (p x : ℝ) (i : State m) : ℝ :=
  if i=0 then b m p i*x else a m p i*(1-x)+b m p i*x

/-- Actual tagged killed kernel, including both endpoint states. -/
def K (m : ℕ) (p x : ℝ) : Kernel m := fun i j =>
  (if j=prev i then down m p x i else 0)+
  (if j=next i then up m p x i else 0)+
  (if j=i then hold m p x i else 0)

/-- Actual unmarked old-rank kernel. -/
def P (m : ℕ) (p x : ℝ) : Kernel m := fun i j =>
  K m p x i j + (if j=i then c m p else 0) +
  (if i=0 ∧ j=0 then p else 0)

def mass {m : ℕ} (v : Row m) : ℝ := ∑ i, v i

def step {m : ℕ} (M : Kernel m) (v : Row m) : Row m := fun j => ∑ i, v i*M i j

def iter {m : ℕ} (M : Kernel m) (v : Row m) : ℕ → Row m
  | 0 => v
  | t+1 => step M (iter M v t)

theorem a_add_b (m : ℕ) (p : ℝ) (i : State m) : a m p i+b m p i=r m p := by
  unfold a b r c
  have hm : (m:ℝ)+1 ≠ 0 := by positivity
  field_simp [hm]
  <;> ring

theorem b_zero (m : ℕ) (p : ℝ) : b m p 0=r m p-p := by
  have h := a_add_b m p 0
  simp [a] at h
  linarith

theorem c_nonneg (m : ℕ) (p : ℝ) (hp : p ≤ 1) : 0 ≤ c m p := by
  unfold c
  exact div_nonneg (sub_nonneg.mpr hp) (by positivity)

theorem r_nonneg (m : ℕ) (p : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) : 0 ≤ r m p := by
  unfold r c
  have hm : (0:ℝ)<m+1 := by positivity
  apply sub_nonneg.mpr
  rw [div_le_iff₀ hm]
  linarith [Nat.cast_nonneg (α:=ℝ) m]

theorem a_nonneg (m : ℕ) (p : ℝ) (i : State m) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    0 ≤ a m p i := by
  unfold a
  exact add_nonneg hp (mul_nonneg (div_nonneg (sub_nonneg.mpr hp') (by positivity)) (by positivity))

theorem b_nonneg (m : ℕ) (p : ℝ) (i : State m) (hp : p ≤ 1) : 0 ≤ b m p i := by
  have hi : (i.val:ℝ) ≤ m := by exact_mod_cast (show i.val≤m by omega)
  unfold b
  exact mul_nonneg (div_nonneg (sub_nonneg.mpr hp) (by positivity)) (sub_nonneg.mpr hi)

theorem K_nonneg (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    ∀ i j, 0 ≤ K m p x i j := by
  intro i j
  have ha := a_nonneg m p i hp hp'
  have hb := b_nonneg m p i hp'
  have hx1 := sub_nonneg.mpr hx'
  unfold K down up hold
  split_ifs <;> positivity

theorem K_le_P (m : ℕ) (p x : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    ∀ i j, K m p x i j ≤ P m p x i j := by
  intro i j
  have hc := c_nonneg m p hp'
  unfold P
  split_ifs <;> linarith

theorem K_row_sum (m : ℕ) (p x : ℝ) (i : State m) :
    ∑ j, K m p x i j = r m p - (if i=0 then p else 0) := by
  unfold K
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  unfold down up hold
  by_cases hi : i = 0
  · subst i
    simp [b_zero]
    ring
  · simp [hi]
    have h := a_add_b m p i
    linear_combination h

theorem P_row_sum (m : ℕ) (p x : ℝ) (i : State m) :
    ∑ j, P m p x i j = 1 := by
  unfold P
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [K_row_sum]
  by_cases hi : i=0
  · subst i
    simp [r]
    ring
  · simp [hi,r]

theorem mass_step {m : ℕ} (M : Kernel m) (v : Row m) :
    mass (step M v) = ∑ i, v i*(∑ j, M i j) := by
  unfold mass step
  rw [Finset.sum_comm]
  simp [Finset.mul_sum]

theorem killed_mass_step (m : ℕ) (p x : ℝ) (v : Row m) :
    mass (step (K m p x) v) = r m p * mass v-p*v 0 := by
  rw [mass_step]
  simp only [K_row_sum, mul_sub, Finset.sum_sub_distrib, mul_ite, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, if_true, mass, ← Finset.sum_mul]
  ring

theorem iter_nonneg {m : ℕ} (M : Kernel m) (v : Row m)
    (hM : ∀ i j, 0 ≤ M i j) (hv : ∀ i, 0 ≤ v i) :
    ∀ t i, 0 ≤ iter M v t i := by
  intro t
  induction t with
  | zero => exact hv
  | succ t ih =>
    intro i
    change 0 ≤ ∑ j, iter M v t j * M j i
    exact Finset.sum_nonneg (fun j _ => mul_nonneg (ih j) (hM j i))

theorem iter_stationary_dom {m : ℕ} (K P : Kernel m) (R : Row m)
    (hK : ∀ i j, 0 ≤ K i j) (hKP : ∀ i j, K i j ≤ P i j)
    (hR : ∀ i, 0 ≤ R i) (hstat : step P R=R) :
    ∀ t i, iter K R t i ≤ R i := by
  intro t
  induction t with
  | zero => intro i; rfl
  | succ t ih =>
    intro i
    change (∑ j, iter K R t j*K j i) ≤ R i
    rw [← congrFun hstat i]
    apply Finset.sum_le_sum
    intro j _
    exact mul_le_mul (ih j) (hKP j i) (hK j i) (hR j)

/-- The actual finite tagged survival chain. Stationarity of the unmarked
rank law is a separately checkable premise. -/
theorem finite_stationary_survival_hazard_bound (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1)
    (R : Row m) (hR : ∀ i, 0 ≤ R i) (hRmass : mass R = 1)
    (hstat : step (P m p x) R=R) :
    ∀ t : ℕ, 0 ≤ r m p ^ t-mass (iter (K m p x) R t) ∧
      r m p ^ t-mass (iter (K m p x) R t) ≤ p*t*R 0 := by
  have h0 := iter_nonneg (K m p x) R (K_nonneg m p x hp hp' hx hx') hR
  have hdom := iter_stationary_dom (K m p x) (P m p x) R
    (K_nonneg m p x hp hp' hx hx') (K_le_P m p x hp hp') hR hstat
  have hr := r_nonneg m p hp hp'
  have hr1 : r m p ≤ 1 := by unfold r; linarith [c_nonneg m p hp']
  intro t
  induction t with
  | zero => simp [iter,hRmass]
  | succ t ih =>
    have he : r m p ^ (t+1)-mass (iter (K m p x) R (t+1)) =
      r m p*(r m p^t-mass (iter (K m p x) R t))+p*(iter (K m p x) R t 0) := by
      simp only [iter,killed_mass_step,pow_succ]
      ring
    rw [he]
    constructor
    · exact add_nonneg (mul_nonneg hr ih.1) (mul_nonneg hp (h0 t 0))
    · have hA := mul_le_mul_of_nonneg_right hr1 ih.1
      have hB := mul_le_mul_of_nonneg_left (hdom t 0) hp
      push_cast
      nlinarith [ih.2]


theorem P_upper (m : ℕ) (p x : ℝ) (i j : State m)
    (h : i.val < j.val) :
    P m p x i j = if j.val=i.val+1 then b m p i*(1-x) else 0 := by
  have hne : j ≠ i := by intro he; subst j; omega
  have hn : j ≠ prev i := by
    intro he
    subst j
    simp [prev] at h
    omega
  have hnext : j=next i ↔ j.val=i.val+1 := by
    have hm : j.val≤m := by omega
    constructor
    · intro he
      have hi := congrArg Fin.val he
      simp [next] at hi
      omega
    · intro hj
      apply Fin.ext
      simp [next]
      omega
  have h00 : ¬ (i=0 ∧ j=0) := by
    rintro ⟨hi,hj⟩
    subst i; subst j; omega
  simp [P,K,hne,hn,hnext,h00,up]

theorem P_lower (m : ℕ) (p x : ℝ) (i j : State m)
    (h : j.val < i.val) :
    P m p x i j = if i.val=j.val+1 then a m p i*x else 0 := by
  have hne : j ≠ i := by intro he; subst j; omega
  have hi0 : i ≠ 0 := by intro hi; subst i; simp at h
  have hnext : j ≠ next i := by
    intro he
    subst j
    have hm : i.val≤m := by omega
    simp [next] at h
    omega
  have hprev : j=prev i ↔ i.val=j.val+1 := by
    constructor
    · intro he
      have hh := congrArg Fin.val he
      simp [prev] at hh
      omega
    · intro he
      apply Fin.ext
      simp [prev]
      omega
  simp [P,K,hne,hnext,hprev,hi0,down]

def rawWeight (m : ℕ) (p x : ℝ) : ℕ → ℝ
  | 0 => 1
  | n+1 => rawWeight m p x n *
      (c m p * ((m:ℝ)-n) * (1-x) / ((p+c m p*(n+1))*x))

def W (m : ℕ) (p x : ℝ) : Row m := fun i => rawWeight m p x i.val

def Rstat (m : ℕ) (p x : ℝ) : Row m := fun i => W m p x i / mass (W m p x)

theorem rawWeight_nonneg (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    ∀ n ≤ m, 0 ≤ rawWeight m p x n := by
  have hc := c_nonneg m p hp'
  have hx1 := sub_nonneg.mpr hx'
  intro n
  induction n with
  | zero => intro _; simp [rawWeight]
  | succ n ih =>
    intro hn
    have hnm : (n:ℝ) ≤ m := by exact_mod_cast (show n≤m by omega)
    have hmn := sub_nonneg.mpr hnm
    rw [rawWeight]
    exact mul_nonneg (ih (by omega)) (by positivity)

theorem weight_norm_pos (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    0 < mass (W m p x) := by
  have hn : ∀ i : State m, 0 ≤ W m p x i := fun i =>
    rawWeight_nonneg m p x hp hp' hx hx' i.val (by omega)
  have h0 : W m p x 0=1 := by simp [W,rawWeight]
  unfold mass
  have h := Finset.single_le_sum (fun i _ => hn i) (Finset.mem_univ (0 : State m))
  rw [h0] at h
  linarith

theorem stationary_mass (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    mass (Rstat m p x)=1 := by
  have h := weight_norm_pos m p x hp hp' hx hx'
  change (∑ i, W m p x i / mass (W m p x))=1
  rw [← Finset.sum_div]
  change mass (W m p x) / mass (W m p x)=1
  exact div_self (ne_of_gt h)

theorem stationary_nonneg (m : ℕ) (p x : ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hx : 0 ≤ x) (hx' : x ≤ 1) :
    ∀ i, 0 ≤ Rstat m p x i := by
  intro i
  exact div_nonneg (rawWeight_nonneg m p x hp hp' hx hx' i.val (by omega))
    (le_of_lt (weight_norm_pos m p x hp hp' hx hx'))

theorem weight_adjacent_balance (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hx : 0 < x)
    (i j : State m) (hij : j.val=i.val+1) :
    W m p x i*b m p i*(1-x) = W m p x j*a m p j*x := by
  have hc := c_nonneg m p hp'
  have hd : (p+c m p*((i.val:ℝ)+1))*x ≠ 0 := by positivity
  have hj : (j.val:ℝ)=i.val+1 := by exact_mod_cast hij
  unfold W a b
  rw [hij,rawWeight]
  push_cast
  change rawWeight m p x i.val * (c m p * ((m:ℝ)-i.val))*(1-x) =
    rawWeight m p x i.val * (c m p*((m:ℝ)-i.val)*(1-x)/((p+c m p*((i.val:ℝ)+1))*x)) *
      (p+c m p*((i.val:ℝ)+1)) * x
  generalize he : p+c m p*((i.val:ℝ)+1)=A at hd ⊢
  generalize hW : rawWeight m p x i.val=w
  generalize hN : c m p*((m:ℝ)-i.val)=B
  calc
    w*B*(1-x) = w*(B*(1-x)) := by ring
    _ = w*((B*(1-x)/(A*x))*(A*x)) := by rw [div_mul_cancel₀ _ hd]
    _ = _ := by ring

theorem weight_detailed_balance (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hx : 0 < x) :
    ∀ i j, W m p x i*P m p x i j=W m p x j*P m p x j i := by
  intro i j
  by_cases he : i=j
  · subst j
    rfl
  · have hv : i.val ≠ j.val := fun h => he (Fin.ext h)
    rcases lt_or_gt_of_ne hv with h | h
    · rw [P_upper m p x i j h,P_lower m p x j i h]
      split_ifs with hh
      · simpa only [mul_assoc] using weight_adjacent_balance m p x hp hp' hx i j hh
      · ring
    · rw [P_lower m p x i j h,P_upper m p x j i h]
      split_ifs with hh
      · simpa only [mul_assoc] using (weight_adjacent_balance m p x hp hp' hx j i hh).symm
      · ring

theorem stationary_detailed_balance (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hx : 0 < x) :
    ∀ i j, Rstat m p x i*P m p x i j=Rstat m p x j*P m p x j i := by
  intro i j
  unfold Rstat
  rw [div_mul_eq_mul_div,div_mul_eq_mul_div,weight_detailed_balance m p x hp hp' hx i j]

theorem stationary_rank_distribution (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hx : 0 < x) :
    step (P m p x) (Rstat m p x)=Rstat m p x := by
  funext j
  unfold step
  simp only [stationary_detailed_balance m p x hp hp' hx]
  rw [← Finset.mul_sum,P_row_sum,mul_one]

theorem actual_rank_waiting_bound (m : ℕ) (p x : ℝ)
    (hp : 0 < p) (hp' : p≤1) (hx : 0<x) (hx' : x≤1) (t : ℕ) :
    0 ≤ r m p ^ t-mass (iter (K m p x) (Rstat m p x) t) ∧
      r m p ^ t-mass (iter (K m p x) (Rstat m p x) t) ≤ p*t*Rstat m p x 0 :=
  finite_stationary_survival_hazard_bound m p x hp.le hp' hx.le hx' _
    (stationary_nonneg m p x hp.le hp' hx.le hx')
    (stationary_mass m p x hp.le hp' hx.le hx')
    (stationary_rank_distribution m p x hp hp' hx) t

end
end PriorityQueue

#print axioms PriorityQueue.a_add_b
#print axioms PriorityQueue.b_zero
#print axioms PriorityQueue.K_nonneg
#print axioms PriorityQueue.K_le_P
#print axioms PriorityQueue.K_row_sum
#print axioms PriorityQueue.P_row_sum
#print axioms PriorityQueue.killed_mass_step
#print axioms PriorityQueue.iter_nonneg
#print axioms PriorityQueue.iter_stationary_dom
#print axioms PriorityQueue.finite_stationary_survival_hazard_bound

#print axioms PriorityQueue.P_upper
#print axioms PriorityQueue.P_lower
#print axioms PriorityQueue.stationary_mass
#print axioms PriorityQueue.stationary_nonneg
#print axioms PriorityQueue.weight_adjacent_balance
#print axioms PriorityQueue.stationary_detailed_balance
#print axioms PriorityQueue.stationary_rank_distribution
#print axioms PriorityQueue.actual_rank_waiting_bound
