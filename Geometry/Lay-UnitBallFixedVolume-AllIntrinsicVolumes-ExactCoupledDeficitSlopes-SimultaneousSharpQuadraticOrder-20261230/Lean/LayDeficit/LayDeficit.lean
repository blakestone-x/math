import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

open scoped BigOperators
namespace LayDeficit
noncomputable section

def A (n k : ℕ) : ℝ := ((n:ℝ)-k+2)/((n:ℝ)-k)
def P (n k : ℕ) : ℝ := (n:ℝ)*((n:ℝ)+1)/(((n:ℝ)-k+1)*((n:ℝ)-k))
def rho (n j : ℕ) : ℝ := (j:ℝ)/((n:ℝ)*((n:ℝ)+1-j))

theorem P_pos {n k : ℕ} (hk : k<n) : 0<P n k := by
  have hn : (0:ℝ)<n := by exact_mod_cast (show 0<n by omega)
  have h : (k:ℝ)<n := by exact_mod_cast hk
  unfold P
  exact div_pos (mul_pos hn (by linarith)) (mul_pos (by linarith) (by linarith))

theorem A_pos {n k : ℕ} (hk : k<n) : 0<A n k := by
  have h : (k:ℝ)<n := by exact_mod_cast hk
  unfold A
  exact div_pos (by linarith) (by linarith)

theorem P_zero {n : ℕ} (hn : 0<n) : P n 0=1 := by
  have h : (n:ℝ)≠0 := by exact_mod_cast (Nat.ne_of_gt hn)
  unfold P
  push_cast
  have h1 : (n:ℝ)+1≠0 := by linarith
  field_simp [h,h1]
  simp

theorem P_step {n k : ℕ} (hk : k+1<n) :
    P n (k+1)=A n (k+1)*P n k := by
  have h : (k:ℝ)+1<n := by exact_mod_cast hk
  unfold P A
  push_cast
  have h0 : (n:ℝ)-(↑k+1)≠0 := by linarith
  have h1 : (n:ℝ)-(↑k+1)+1≠0 := by linarith
  have h2 : (n:ℝ)-k≠0 := by linarith
  have h3 : (n:ℝ)-k+1≠0 := by linarith
  field_simp [h0,h1,h2,h3]
  ring

theorem prefix_P (n j : ℕ) (hj : j≤n) :
    (∑ k∈Finset.range j,P n k)=(n:ℝ)*j/((n:ℝ)+1-j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hh : j<n := by omega
    have hh' : (j:ℝ)<n := by exact_mod_cast hh
    rw [Finset.sum_range_succ,ih (by omega)]
    unfold P
    push_cast
    have h0 : (n:ℝ)+1-j≠0 := by linarith
    have h1 : (n:ℝ)-j+1≠0 := by linarith
    have h2 : (n:ℝ)-j≠0 := by linarith
    have h3 : (n:ℝ)+1-(↑j+1)≠0 := by linarith
    field_simp [h0,h1,h2,h3]
    ring

theorem total_P {n : ℕ} : (∑ k∈Finset.range n,P n k)=(n:ℝ)^2 := by
  rw [prefix_P n n le_rfl]
  ring_nf

theorem rho_nonneg {n j : ℕ} (hj : j≤n) : 0≤rho n j := by
  have h : (j:ℝ)≤n := by exact_mod_cast hj
  unfold rho
  exact div_nonneg (by positivity) (mul_nonneg (by positivity) (by linarith))

theorem rho_le_one {n j : ℕ} (hn : 0<n) (hj : j≤n) : rho n j≤1 := by
  have h : (j:ℝ)≤n := by exact_mod_cast hj
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hden : 0<(n:ℝ)*((n:ℝ)+1-j) := mul_pos hn' (by linarith)
  apply (div_le_iff₀ hden).2
  have hh := mul_le_mul_of_nonneg_left (show (1:ℝ)≤(n:ℝ)+1-j by linarith) hn'.le
  linarith

theorem prefix_weight_ratio {n j : ℕ} (hn : 0<n) (hj : j≤n) :
    (∑ k∈Finset.range j,P n k)=rho n j*(∑ k∈Finset.range n,P n k) := by
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hj' : (j:ℝ)≤n := by exact_mod_cast hj
  rw [prefix_P n j hj,total_P]
  unfold rho
  field_simp

-- General weighted pref comparison: cross-multiply the two means
-- and compare all pref/suffix pairs.
theorem weighted_prefix (n j : ℕ) (hj : j≤n) (w x : ℕ→ℝ)
    (hw : ∀ k<n,0≤w k)
    (hx : ∀ i k,i≤k→k<n→x k≤x i) :
    (∑ i∈Finset.range j,w i*x i)*(∑ i∈Finset.range n,w i) ≥
    (∑ i∈Finset.range j,w i)*(∑ i∈Finset.range n,w i*x i) := by
  let U := Finset.range j
  let V := Finset.range n \ U
  have hsub : U⊆Finset.range n := Finset.range_mono hj
  have hw' : (∑ i∈U,w i)+(∑ i∈V,w i)=∑ i∈Finset.range n,w i := by
    rw [add_comm]
    exact Finset.sum_sdiff hsub
  have hx' : (∑ i∈U,w i*x i)+(∑ i∈V,w i*x i)=∑ i∈Finset.range n,w i*x i := by
    rw [add_comm]
    exact Finset.sum_sdiff hsub
  have hcross : (∑ i∈U,w i)*(∑ k∈V,w k*x k)≤
      (∑ i∈U,w i*x i)*(∑ k∈V,w k) := by
    simp only [Finset.sum_mul,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro k hk
    apply Finset.sum_le_sum
    intro i hi
    have hi' : i<j := Finset.mem_range.mp hi
    have hk' := Finset.mem_sdiff.mp hk
    have hn' := Finset.mem_range.mp hk'.1
    have hkj : j≤k := by
      by_contra! hh
      exact hk'.2 (Finset.mem_range.mpr hh)
    have hh := hx i k (by omega) hn'
    have hw1 := hw i (by omega)
    have hw2 := hw k hn'
    calc
      w i*(w k*x k) = (w i*w k)*x k := by ring
      _ ≤ (w i*w k)*x i := mul_le_mul_of_nonneg_left hh (mul_nonneg hw1 hw2)
      _ = (w i*x i)*w k := by ring
  change (∑ i∈U,w i*x i)*(∑ i∈Finset.range n,w i) ≥
    (∑ i∈U,w i)*(∑ i∈Finset.range n,w i*x i)
  rw [←hw',←hx',mul_add,mul_add]
  linarith

theorem antitone_from_steps (n : ℕ) (x : ℕ→ℝ)
    (hs : ∀ k,k+1<n→x (k+1)≤x k) :
    ∀ i k,i≤k→k<n→x k≤x i := by
  intro i k
  induction k with
  | zero =>
    intro hik _
    have he : i=0 := by omega
    subst i
    exact le_rfl
  | succ k ih =>
    intro hik hk
    by_cases he : i=k+1
    · rw [he]
    · exact (hs k hk).trans (ih (by omega) (by omega))

theorem normalized_antitone {n : ℕ} (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    ∀ i k,i≤k→k<n→b k/P n k≤b i/P n i := by
  apply antitone_from_steps n (fun i=>b i/P n i)
  intro k hk
  have hp := P_pos (show k<n by omega)
  have hq := P_pos hk
  apply (div_le_div_iff₀ hq hp).2
  rw [P_step hk]
  calc
    b (k+1)*P n k ≤ (A n (k+1)*b k)*P n k := mul_le_mul_of_nonneg_right (hrec k hk) hp.le
    _ = b k*(A n (k+1)*P n k) := by ring

def pref (j : ℕ) (b : ℕ→ℝ) : ℝ := ∑ k∈Finset.range j,b k

theorem recurrence_prefix {n j : ℕ} (hn : 0<n) (hj : j≤n) (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    rho n j*pref n b≤pref j b := by
  have hmean := weighted_prefix n j hj (P n) (fun i=>b i/P n i)
    (fun k hk=>(P_pos hk).le) (normalized_antitone b hrec)
  have hsum (l : ℕ) (hl : l≤n) : (∑ k∈Finset.range l,P n k*(b k/P n k))=pref l b := by
    unfold pref
    apply Finset.sum_congr rfl
    intro k hk
    have hP := P_pos (show k<n by have := Finset.mem_range.mp hk; omega)
    field_simp [hP.ne']
  rw [hsum j hj,hsum n le_rfl,prefix_weight_ratio hn hj,total_P] at hmean
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  apply (mul_le_mul_iff_of_pos_right (show (0:ℝ)<(n:ℝ)^2 by positivity)).1
  simpa [mul_assoc,mul_left_comm,mul_comm] using hmean

theorem recurrence_pointwise {n : ℕ} (hn : 0<n) (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) {k : ℕ} (hk : k<n) :
    b k≤P n k*b 0 := by
  have hh := normalized_antitone b hrec 0 k (Nat.zero_le _) hk
  rw [P_zero hn,div_one] at hh
  simpa [mul_comm] using (div_le_iff₀ (P_pos hk)).1 hh

theorem recurrence_total {n : ℕ} (hn : 0<n) (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    pref n b≤(n:ℝ)^2*b 0 := by
  unfold pref
  calc
    _ ≤ ∑ k∈Finset.range n,P n k*b 0 := Finset.sum_le_sum fun k hk=>
      recurrence_pointwise hn b hrec (Finset.mem_range.mp hk)
    _ = _ := by rw [←Finset.sum_mul,total_P]

def corrected (n : ℕ) (e : ℝ) (b : ℕ→ℝ) (k : ℕ) :=
  if k=0 then b 0-e/A n 1 else b k

theorem corrected_nonnegative {n : ℕ} (hn : 2≤n) (e : ℝ) (b : ℕ→ℝ)
    (hb : ∀ k<n,0≤b k) (hstrong : b 1≤A n 1*b 0-e) {k : ℕ} (hk : k<n) :
    0≤corrected n e b k := by
  by_cases he : k=0
  · subst k
    simp [corrected]
    have hp := A_pos (show 1<n by omega)
    have hh := hb 1 (by omega)
    apply (div_le_iff₀ hp).2
    linarith
  · simpa [corrected,he] using hb k hk

theorem corrected_recurrence {n : ℕ} (_hn : 2≤n) (e : ℝ) (b : ℕ→ℝ)
    (hstrong : b 1≤A n 1*b 0-e)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    ∀ k,k+1<n→corrected n e b (k+1)≤A n (k+1)*corrected n e b k := by
  intro k hk
  by_cases he : k=0
  · subst k
    simp only [corrected,zero_add,Nat.one_ne_zero,if_false,if_true]
    have hp := A_pos (show 1<n by omega)
    calc
      b 1≤A n 1*b 0-e := hstrong
      _ = A n 1*(b 0-e/A n 1) := by field_simp [hp.ne']
  · simpa [corrected,he] using hrec k hk

theorem corrected_sum (n j : ℕ) (hj : 0<j) (e : ℝ) (b : ℕ→ℝ) :
    pref j (corrected n e b)=pref j b-e/A n 1 := by
  cases j with
  | zero => omega
  | succ j =>
    unfold pref
    rw [Finset.sum_range_succ',Finset.sum_range_succ']
    simp [corrected]
    ring

-- Actual weighted-pref correction from the strict first step.
theorem coupled_prefix_correction {n j : ℕ} (hn : 2≤n) (hj : 1≤j) (hjn : j≤n) (e : ℝ) (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hstrong : b 1≤A n 1*b 0-e) :
    (1-rho n j)*(e/A n 1)≤pref j b-rho n j*pref n b := by
  have hh := recurrence_prefix (show 0<n by omega) hjn (corrected n e b)
    (corrected_recurrence hn e b hstrong hrec)
  rw [corrected_sum n j (by omega),corrected_sum n n (by omega)] at hh
  nlinarith

-- The aggregate error controls all normalized intrinsic deficits.
theorem coupled_prefix_upper {n j : ℕ} (hn : 0<n) (hj : j≤n) (b : ℕ→ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    pref j b-rho n j*pref n b≤rho n j*((n:ℝ)^2*b 0-pref n b) := by
  have hh : pref j b≤(∑ k∈Finset.range j,P n k)*b 0 := by
    unfold pref
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun k hk=>recurrence_pointwise hn b hrec
      (show k<n by have := Finset.mem_range.mp hk; omega)
  rw [prefix_weight_ratio hn hj,total_P] at hh
  nlinarith

-- Exact deficit representation by total unused recurrence budget.
def unused (n : ℕ) (b : ℕ→ℝ) (k : ℕ) := P n k*b 0-b k

theorem unused_nonnegative {n k : ℕ} (hn : 0<n) (hk : k<n) (b : ℕ→ℝ)
    (hrec : ∀ i,i+1<n→b (i+1)≤A n (i+1)*b i) : 0≤unused n b k :=
  sub_nonneg.mpr (recurrence_pointwise hn b hrec hk)

theorem unused_total (n : ℕ) (b : ℕ→ℝ) :
    pref n (unused n b)=(n:ℝ)^2*b 0-pref n b := by
  unfold pref unused
  rw [Finset.sum_sub_distrib,←Finset.sum_mul,total_P]

theorem unused_prefix_identity {n j : ℕ} (hn : 0<n) (hj : j≤n) (b : ℕ→ℝ) :
    pref j b-rho n j*pref n b =
      rho n j*pref n (unused n b)-pref j (unused n b) := by
  have h : pref j (unused n b)=(∑ k∈Finset.range j,P n k)*b 0-pref j b := by
    unfold pref unused
    rw [Finset.sum_sub_distrib,←Finset.sum_mul]
  rw [unused_total,h,prefix_weight_ratio hn hj,total_P]
  ring

theorem simultaneous_quadratic_upper {n : ℕ} (hn : 0<n) (b : ℕ→ℝ) (C : ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hclose : (n:ℝ)^2*b 0-pref n b≤C*(pref n b)^2) :
    ∀ j≤n,pref j b-rho n j*pref n b≤C*(pref n b)^2 := by
  intro j hj
  have hT := recurrence_total hn b hrec
  have hρ := rho_le_one hn hj
  have h1 := coupled_prefix_upper hn hj b hrec
  have h2 := mul_le_mul_of_nonneg_right hρ (sub_nonneg.mpr hT)
  linarith

-- Cauchy--Schwarz and mixed-volume normalization are supplied as the
-- actual scalar inputs furnished by the geometric calculation.
theorem quadratic_mass_lower {n : ℕ} (hn : 0<n) (κ g1 g2 : ℝ) (hκ : 0<κ) (b : ℕ→ℝ)
    (hb : ∀ k<n,0≤b k) (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hg1 : g1=(n:ℝ)*b 0) (hCS : g1^2≤(n:ℝ)*κ*g2) :
    (pref n b)^2/((n:ℝ)^3*κ)≤g2 := by
  have hn' : (0:ℝ)<n := by exact_mod_cast hn
  have hmass := recurrence_total hn b hrec
  have h0 : 0≤b 0 := hb 0 hn
  have hg1' : 0≤g1 := by rw [hg1]; positivity
  have hmass' : pref n b≤(n:ℝ)*g1 := by rw [hg1]; nlinarith
  have hmass0 : 0≤pref n b := Finset.sum_nonneg fun k hk=>hb k (Finset.mem_range.mp hk)
  have hsq : (pref n b)^2≤((n:ℝ)*g1)^2 := by
    exact sq_le_sq.mpr (by rw [abs_of_nonneg hmass0,abs_of_nonneg (mul_nonneg hn'.le hg1')]; exact hmass')
  have hCS' := mul_le_mul_of_nonneg_left hCS (show 0≤(n:ℝ)^2 by positivity)
  apply (div_le_iff₀ (show (0:ℝ)<(n:ℝ)^3*κ by positivity)).2
  calc
    _ ≤ ((n:ℝ)*g1)^2 := hsq
    _ = (n:ℝ)^2*g1^2 := by ring
    _ ≤ (n:ℝ)^2*((n:ℝ)*κ*g2) := hCS'
    _ = _ := by ring

theorem correction_normalized {n j : ℕ} (hn : 2≤n) (hj : 1≤j) (hjn : j≤n)
    (b : ℕ→ℝ) (g2 : ℝ)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hstrong : b 1≤A n 1*b 0-g2/((n:ℝ)-1)) :
    (1-rho n j)*g2/((n:ℝ)+1)≤pref j b-rho n j*pref n b := by
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have h1 : (n:ℝ)-1≠0 := by linarith
  have h2 : (n:ℝ)+1≠0 := by linarith
  have hh := coupled_prefix_correction hn hj hjn (g2/((n:ℝ)-1)) b hrec hstrong
  have he : (1-rho n j)*(g2/((n:ℝ)-1)/A n 1)=(1-rho n j)*g2/((n:ℝ)+1) := by
    unfold A
    push_cast
    field_simp [h1,h2,show (n:ℝ)-1+2≠0 by linarith]
    ring
  rw [he] at hh
  exact hh

-- Final simultaneous lower bound, precisely the scalar consequence
-- of the geometric mixed-volume recurrence and Cauchy--Schwarz.
theorem all_intrinsic_deficit_lower {n j : ℕ} (hn : 2≤n) (hj : 1≤j) (hjn : j≤n)
    (κ g1 g2 : ℝ) (hκ : 0<κ) (b : ℕ→ℝ)
    (hb : ∀ k<n,0≤b k)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hstrong : b 1≤A n 1*b 0-g2/((n:ℝ)-1))
    (hg1 : g1=(n:ℝ)*b 0) (hCS : g1^2≤(n:ℝ)*κ*g2) :
    (1-rho n j)*(pref n b)^2/(((n:ℝ)+1)*(n:ℝ)^3*κ)
      ≤pref j b-rho n j*pref n b := by
  have hn0 : 0<n := by omega
  have hn' : (0:ℝ)<n := by exact_mod_cast hn0
  have hρ := rho_le_one hn0 hjn
  have hg := quadratic_mass_lower hn0 κ g1 g2 hκ b hb hrec hg1 hCS
  have hc := correction_normalized hn hj hjn b g2 hrec hstrong
  have hm := mul_le_mul_of_nonneg_left hg (show 0≤1-rho n j by linarith)
  have hm' := div_le_div_of_nonneg_right hm (show 0≤(n:ℝ)+1 by positivity)
  calc
    _ = ((1-rho n j)*((pref n b)^2/((n:ℝ)^3*κ)))/((n:ℝ)+1) := by
      field_simp
    _ ≤ (1-rho n j)*g2/((n:ℝ)+1) := hm'
    _ ≤ _ := hc

theorem surface_rho {n : ℕ} (hn : 2≤n) : rho n (n-1)=((n:ℝ)-1)/(2*n) := by
  have h : (1:ℕ)≤n := by omega
  unfold rho
  rw [Nat.cast_sub h]
  push_cast
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have he : (n:ℝ)+1-((n:ℝ)-1)=2 := by ring
  rw [he,mul_comm]

theorem surface_quadratic_lower {n : ℕ} (hn : 2≤n)
    (κ g1 g2 : ℝ) (hκ : 0<κ) (b : ℕ→ℝ)
    (hb : ∀ k<n,0≤b k)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k)
    (hstrong : b 1≤A n 1*b 0-g2/((n:ℝ)-1))
    (hg1 : g1=(n:ℝ)*b 0) (hCS : g1^2≤(n:ℝ)*κ*g2) :
    (pref n b)^2/(2*(n:ℝ)^3*κ)≤(n:ℝ)*pref (n-1) b-((n:ℝ)-1)*pref n b/2 := by
  have hn' : (2:ℝ)≤n := by exact_mod_cast hn
  have hn0 : (0:ℝ)<n := by linarith
  have hc := correction_normalized hn (show 1≤n-1 by omega) (show n-1≤n by omega) b g2 hrec hstrong
  rw [surface_rho hn] at hc
  have hm := mul_le_mul_of_nonneg_left hc hn0.le
  have he : (n:ℝ)*((1-((n:ℝ)-1)/(2*n))*g2/((n:ℝ)+1))=g2/2 := by
    field_simp
    ring
  have he' : (n:ℝ)*(pref (n-1) b-((n:ℝ)-1)/(2*n)*pref n b)=
      (n:ℝ)*pref (n-1) b-((n:ℝ)-1)*pref n b/2 := by field_simp
  rw [he,he'] at hm
  have hg := quadratic_mass_lower (show 0<n by omega) κ g1 g2 hκ b hb hrec hg1 hCS
  have hh := div_le_div_of_nonneg_right hg (show (0:ℝ)≤2 by norm_num)
  calc
    _ = ((pref n b)^2/((n:ℝ)^3*κ))/2 := by field_simp
    _ ≤ g2/2 := hh
    _ ≤ _ := hm

-- The recurrence-based corrected pref bound is itself sharp.  This is
-- a scalar equality example, not a claim that a convex body realizes it.
def sharpSeq (n : ℕ) (t δ : ℝ) (k : ℕ) : ℝ :=
  t*P n k+(if k=0 then δ else 0)

theorem sharp_sequence_recurrence {n : ℕ} (hn : 2≤n) (t δ : ℝ) (ht : 0≤t) (hδ : 0≤δ) :
    (∀ k<n,0≤sharpSeq n t δ k) ∧
    (∀ k,k+1<n→sharpSeq n t δ (k+1)≤A n (k+1)*sharpSeq n t δ k) ∧
    sharpSeq n t δ 1=A n 1*sharpSeq n t δ 0-A n 1*δ := by
  refine ⟨?_,?_,?_⟩
  · intro k hk
    unfold sharpSeq
    have h1 := P_pos hk
    have h2 : 0≤(if k=0 then δ else 0) := by split <;> simp [hδ]
    exact add_nonneg (mul_nonneg ht h1.le) h2
  · intro k hk
    unfold sharpSeq
    rw [P_step hk]
    simp only [Nat.succ_ne_zero,if_false,add_zero]
    by_cases he : k=0
    · subst k
      simp [P_zero (show 0<n by omega)]
      have hp := A_pos (show 1<n by omega)
      nlinarith [mul_nonneg hp.le hδ]
    · simp [he]
      ring_nf
      exact le_rfl
  · unfold sharpSeq
    rw [P_step (show 0+1<n by omega),P_zero (show 0<n by omega)]
    simp
    ring

theorem sharp_sequence_sum (n j : ℕ) (hj : 0<j) (t δ : ℝ) :
    pref j (sharpSeq n t δ)=t*(∑ k∈Finset.range j,P n k)+δ := by
  unfold pref sharpSeq
  rw [Finset.sum_add_distrib,←Finset.mul_sum,Finset.sum_ite_eq']
  simp [hj]

theorem sharp_prefix_equality {n j : ℕ} (hn : 2≤n) (hj : 0<j) (hjn : j≤n) (t δ : ℝ) :
    pref j (sharpSeq n t δ)-rho n j*pref n (sharpSeq n t δ)=(1-rho n j)*δ := by
  rw [sharp_sequence_sum n j hj,sharp_sequence_sum n n (by omega),
    prefix_weight_ratio (show 0<n by omega) hjn]
  ring

-- The equal-cap construction's scalar remainder bound follows by
-- multiplying the one-cap estimate and using h ≤ H Δ.
theorem equal_cap_mass_bound (n M : ℕ) (oneVol oneB0 height H C Δ : ℝ)
    (hM : (M:ℝ)*oneVol=Δ) (hΔ : 0≤Δ) (hC : 0≤C)
    (hcap : (n:ℝ)^2*oneB0-oneVol≤C*height*oneVol) (hh : height≤H*Δ) :
    (n:ℝ)^2*((M:ℝ)*oneB0)-Δ≤C*H*Δ^2 := by
  have h1 := mul_le_mul_of_nonneg_left hcap (show 0≤(M:ℝ) by positivity)
  have h2 := mul_le_mul_of_nonneg_left hh (mul_nonneg hC hΔ)
  calc
    _ = (M:ℝ)*((n:ℝ)^2*oneB0-oneVol) := by rw [←hM]; ring
    _ ≤ (M:ℝ)*(C*height*oneVol) := h1
    _ = (C*Δ)*height := by rw [←hM]; ring
    _ ≤ (C*Δ)*(H*Δ) := h2
    _ = _ := by ring

theorem equal_cap_simultaneous_upper {n : ℕ} (hn : 0<n) (M : ℕ)
    (oneVol oneB0 height H C : ℝ) (b : ℕ→ℝ)
    (hb : b 0=(M:ℝ)*oneB0) (hM : (M:ℝ)*oneVol=pref n b)
    (hΔ : 0≤pref n b) (hC : 0≤C)
    (hcap : (n:ℝ)^2*oneB0-oneVol≤C*height*oneVol) (hh : height≤H*pref n b)
    (hrec : ∀ k,k+1<n→b (k+1)≤A n (k+1)*b k) :
    ∀ j≤n,pref j b-rho n j*pref n b≤C*H*(pref n b)^2 := by
  apply simultaneous_quadratic_upper hn b (C*H) hrec
  rw [hb]
  exact equal_cap_mass_bound n M oneVol oneB0 height H C (pref n b) hM hΔ hC hcap hh

end
end LayDeficit

#print axioms LayDeficit.P_pos
#print axioms LayDeficit.A_pos
#print axioms LayDeficit.P_zero
#print axioms LayDeficit.P_step
#print axioms LayDeficit.prefix_P
#print axioms LayDeficit.total_P
#print axioms LayDeficit.rho_nonneg
#print axioms LayDeficit.rho_le_one
#print axioms LayDeficit.prefix_weight_ratio
#print axioms LayDeficit.weighted_prefix
#print axioms LayDeficit.antitone_from_steps
#print axioms LayDeficit.normalized_antitone
#print axioms LayDeficit.recurrence_prefix
#print axioms LayDeficit.recurrence_pointwise
#print axioms LayDeficit.recurrence_total
#print axioms LayDeficit.corrected_nonnegative
#print axioms LayDeficit.corrected_recurrence
#print axioms LayDeficit.corrected_sum
#print axioms LayDeficit.coupled_prefix_correction
#print axioms LayDeficit.coupled_prefix_upper
#print axioms LayDeficit.unused_nonnegative
#print axioms LayDeficit.unused_total
#print axioms LayDeficit.unused_prefix_identity
#print axioms LayDeficit.simultaneous_quadratic_upper
#print axioms LayDeficit.quadratic_mass_lower
#print axioms LayDeficit.correction_normalized
#print axioms LayDeficit.all_intrinsic_deficit_lower
#print axioms LayDeficit.surface_rho
#print axioms LayDeficit.surface_quadratic_lower
#print axioms LayDeficit.sharp_sequence_recurrence
#print axioms LayDeficit.sharp_sequence_sum
#print axioms LayDeficit.sharp_prefix_equality
#print axioms LayDeficit.equal_cap_mass_bound
#print axioms LayDeficit.equal_cap_simultaneous_upper
