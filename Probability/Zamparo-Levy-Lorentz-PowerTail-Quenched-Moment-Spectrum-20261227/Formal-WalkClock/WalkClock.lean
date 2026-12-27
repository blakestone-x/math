import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Tactic

noncomputable section
set_option linter.unusedVariables false
open scoped BigOperators
open Finset Filter Topology
namespace WalkClock

/-- Green kernel of discrete simple symmetric walk killed at 0,N.
Piecewise linear with one kink at j. -/
def green (N i j : ℕ) : ℝ :=
  if i   ≤   j then 2*(i:ℝ)*((N:ℝ)-j)/N else 2*(j:ℝ)*((N:ℝ)-i)/N

theorem green_zero (N j : ℕ) : green N 0 j=0 := by simp [green]

theorem green_right (N j : ℕ) (hj : j   ≤   N) : green N N j=0 := by
  unfold green
  split_ifs with h
  · have he : j=N := le_antisymm hj h
    simp [he]
  · simp

theorem green_discrete_laplacian (N i j : ℕ) (hN : 0 < N) :
    2*green N (i+1) j-green N i j-green N (i+2) j=
      if i+1=j then 2 else 0 := by
  have hNc : (N:ℝ)≠0 := by positivity
  unfold green
  by_cases hlt : i+1 < j
  · have h1 : i+1   ≤   j := by omega
    have h2 : i   ≤   j := by omega
    have h3 : i+2   ≤   j := by omega
    simp [h1,h2,h3,ne_of_lt hlt]
    ring
  · by_cases he:i+1=j
    · subst j
      have h1 : i    ≤    i+1 := by omega
      have h2 : ¬   i+2    ≤    i+1 := by omega
      simp [h1,h2]
      field_simp
      ring
    · have h1 : ¬  i+1   ≤   j := by omega
      have h2 : j   ≤   i := by omega
      have h3 : ¬  i+2   ≤   j := by omega
      by_cases hh : i   ≤   j
      · have he' : j=i := le_antisymm h2 hh
        subst j
        simp [h1,h3]
        ring
      · simp [h1,hh,h3,he]
        ring

theorem green_nonnegative (N i j : ℕ) (hi : i   ≤   N) (hj : j   ≤   N) :
    0   ≤   green N i j := by
  have hi' : (i:ℝ)   ≤   N := by exact_mod_cast hi
  have hj' : (j:ℝ)   ≤   N := by exact_mod_cast hj
  have hi0 : 0   ≤   (N:ℝ)-i := sub_nonneg.mpr hi'
  have hj0 : 0   ≤   (N:ℝ)-j := sub_nonneg.mpr hj'
  unfold green
  split <;> positivity

theorem green_upper (N i j : ℕ) (hN : 0 < N) (hi : i   ≤   N) (hj : j   ≤   N) :
    green N i j   ≤   (N:ℝ)/2 := by
  have hn : 0<(N:ℝ) := by positivity
  have hi' : (i:ℝ)   ≤   N := by exact_mod_cast hi
  have hj' : (j:ℝ)   ≤   N := by exact_mod_cast hj
  have hi0 : 0   ≤   (i:ℝ) := by positivity
  have hj0 : 0   ≤   (j:ℝ) := by positivity
  unfold green
  split_ifs with hij
  · have hij' : (i:ℝ)   ≤   j := by exact_mod_cast hij
    apply (div_le_iff₀ hn).2
    have he := mul_nonneg hi0 (sub_nonneg.mpr hij')
    nlinarith [sq_nonneg ((N:ℝ)-2*i)]
  · have hij' : (j:ℝ)   ≤   i := by exact_mod_cast (le_of_not_ge hij)
    apply (div_le_iff₀ hn).2
    have he := mul_nonneg hj0 (sub_nonneg.mpr hij')
    nlinarith [sq_nonneg ((N:ℝ)-2*j)]

/-- c j is one-step mean cost at position j; endpoint values can be
arbitrary as the Green kernel vanishes there for internal i. -/
def clockValue (N : ℕ) (c : ℕ → ℝ) (i : ℕ) : ℝ :=
  ∑ j ∈ range (N+1),green N i j*c j

theorem clock_left (N : ℕ) (c : ℕ → ℝ) : clockValue N c 0=0 := by simp [clockValue,green_zero]

theorem clock_right (N : ℕ) (c : ℕ → ℝ) : clockValue N c N=0 := by
  unfold clockValue
  apply sum_eq_zero
  intro j hj
  rw [green_right _ _ (by simpa using hj),zero_mul]

theorem clock_equation (N : ℕ) (c : ℕ → ℝ) (i : ℕ) (hi : i+1 < N) :
    clockValue N c (i+1)=(clockValue N c i+clockValue N c (i+2))/2+c (i+1) := by
  have hN : 0 < N := by omega
  have hmem : i+1∈range (N+1) := by simp; omega
  have he : 2*clockValue N c (i+1)-clockValue N c i-clockValue N c (i+2)=2*c (i+1) := by
    unfold clockValue
    simp only [mul_sum,←sum_sub_distrib]
    calc
      ∑ j ∈ range (N+1),(2*(green N (i+1) j*c j)-green N i j*c j-green N (i+2) j*c j)
        = ∑ j ∈ range (N+1),(2*green N (i+1) j-green N i j-green N (i+2) j)*c j := by
          apply sum_congr rfl
          intro j hj
          ring
      _=2*c (i+1) := by simp [green_discrete_laplacian _ _ _ hN,ite_mul,hmem]
  linarith

/-- Finite interval harmonic uniqueness, with exactly the source supermartingale
recurrence on interior sites and both prescribed endpoints. -/
theorem harmonic_affine (N : ℕ) (f : ℕ → ℝ) (hN : 0 < N)
    (h : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2))/2) :
    ∀ i,i   ≤   N → f i=f 0+(i:ℝ)*(f 1-f 0) := by
  have aux : ∀ i,i+1   ≤   N →
      f i=f 0+(i:ℝ)*(f 1-f 0) ∧
      f (i+1)=f 0+((i+1:ℕ):ℝ)*(f 1-f 0) := by
    intro i
    induction i with
    | zero =>
      intro hi
      constructor <;> simp
    | succ i ih =>
      intro hi
      obtain ⟨h0,h1⟩ := ih (by omega)
      refine ⟨h1,?_⟩
      have h2 := h i (by omega)
      rw [h0,h1] at h2
      push_cast at *
      linarith
  intro i hi
  by_cases he : i=0
  · simp [he]
  · obtain ⟨j,hj⟩ : ∃ j,i=j+1 := ⟨i-1,by omega⟩
    subst i
    exact (aux j hi).2

theorem harmonic_unique (N : ℕ) (f g : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=g 0) (hN' : f N=g N)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2))/2)
    (hg : ∀ i,i+1 < N → g (i+1)=(g i+g (i+2))/2) :
    ∀ i,i   ≤   N → f i=g i := by
  have he := harmonic_affine N f hN hf N le_rfl
  have hg' := harmonic_affine N g hN hg N le_rfl
  have hh : f 1=g 1 := by
    have hNc : 0<(N:ℝ) := by positivity
    nlinarith
  intro i hi
  rw [harmonic_affine N f hN hf i hi,harmonic_affine N g hN hg i hi,h0,hh]

/-- The actual discrete Dirichlet hitting probability is the unique harmonic
solution with endpoint values 0 and 1. -/
theorem gambler_ruin_formula (N : ℕ) (p : ℕ → ℝ) (hN : 0 < N)
    (h0 : p 0=0) (h1 : p N=1)
    (hp : ∀ i,i+1 < N → p (i+1)=(p i+p (i+2))/2) :
    ∀ i,i   ≤   N → p i=(i:ℝ)/N := by
  have hn : (N:ℝ)≠0 := by positivity
  apply harmonic_unique N p (fun i=>(i:ℝ)/N) hN
  · simp [h0]
  · simp [h1,hn]
  · exact hp
  · intro i hi
    push_cast
    ring

theorem clock_unique (N : ℕ) (c f : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=0) (hN' : f N=0)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2))/2+c (i+1)) :
    ∀ i,i   ≤   N → f i=clockValue N c i := by
  let d : ℕ→ℝ := fun i=>f i-clockValue N c i
  have hh : ∀ i,i+1 < N → d (i+1)=(d i+d (i+2))/2 := by
    intro i hi
    dsimp [d]
    rw [hf i hi,clock_equation N c i hi]
    ring
  have hleft : d 0=0 := by simp [d,h0,clock_left]
  have hright : d N=0 := by simp [d,hN',clock_right]
  intro i hi
  have he := harmonic_unique N d (fun _=>0) hN hleft hright hh (by intros;norm_num) i hi
  exact sub_eq_zero.mp he

theorem clock_value_bound (N : ℕ) (c : ℕ → ℝ) (hN : 0 < N)
    (hc : ∀ j   ≤   N,0   ≤   c j) (i : ℕ) (hi : i   ≤   N) :
    0   ≤   clockValue N c i ∧ clockValue N c i   ≤   ((N:ℝ)/2)*(∑ j ∈ range (N+1),c j) := by
  unfold clockValue
  constructor
  · apply sum_nonneg
    intro j hj
    have hj' : j   ≤   N := by simpa using hj
    exact mul_nonneg (green_nonnegative N i j hi hj') (hc j hj')
  · rw [mul_sum]
    apply sum_le_sum
    intro j hj
    have hj' : j   ≤   N := by simpa using hj
    exact mul_le_mul_of_nonneg_right (green_upper N i j hN hi hj') (hc j hj')

/-- One-step clock cost with arbitrary gap weights between consecutive
positions, and zero after either absorbing boundary. -/
def gapCost (N : ℕ) (w : ℕ → ℝ) (j : ℕ) : ℝ :=
  if 0 < j ∧ j < N then (w j+w (j+1))/2 else 0

theorem gapCost_internal (N i : ℕ) (w : ℕ → ℝ) (hi : i+1 < N) :
    gapCost N w (i+1)=(w (i+1)+w (i+2))/2 := by simp [gapCost,hi]

/-- Actual edge-weighted clock Dirichlet recurrence uniquely solved by Green
kernel sum; no probabilistic existence premise is folded into definition. -/
theorem weighted_clock_formula (N : ℕ) (w f : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=0) (h1 : f N=0)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2)+w (i+1)+w (i+2))/2) :
    ∀ i,i  ≤  N → f i=clockValue N (gapCost N w) i := by
  apply clock_unique N _ _ hN h0 h1
  intro i hi
  rw [gapCost_internal N i w hi,hf i hi]
  ring

theorem gap_cost_sum_bound (N : ℕ) (w : ℕ → ℝ)
    (hw : ∀ j,0  ≤  w j) :
    (∑ j ∈ range (N+1),gapCost N w j)  ≤  
    ∑ j ∈ range (N+2),w j := by
  have he : ∀ j,gapCost N w j  ≤  (w j+w (j+1))/2 := by
    intro j
    unfold gapCost
    split <;> linarith [hw j,hw (j+1)]
  have ha : (∑ j ∈ range (N+1),w j)  ≤  ∑ j ∈ range (N+2),w j := by
    calc
      _  ≤  (∑ j ∈ range (N+1),w j)+w (N+1) := le_add_of_nonneg_right (hw _)
      _ = _ := (sum_range_succ w (N+1)).symm
  have hb : (∑ j ∈ range (N+1),w (j+1))  ≤  ∑ j ∈ range (N+2),w j := by
    calc
      _  ≤  (∑ j ∈ range (N+1),w (j+1))+w 0 := le_add_of_nonneg_right (hw _)
      _ = _ := (sum_range_succ' w (N+1)).symm
  calc
    (∑ j ∈ range (N+1),gapCost N w j)  ≤  ∑ j ∈ range (N+1),(w j+w (j+1))/2 :=
      sum_le_sum (fun j _=>he j)
    _  ≤  _ := by
      simp only [div_eq_mul_inv,←sum_mul,sum_add_distrib]
      linarith

theorem weighted_clock_bound (N : ℕ) (w f : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=0) (h1 : f N=0) (hw : ∀ j,0  ≤  w j)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2)+w (i+1)+w (i+2))/2) :
    ∀ i,i  ≤  N → 0  ≤  f i ∧ f i  ≤  (N:ℝ)/2*(∑ j ∈ range (N+2),w j) := by
  intro i hi
  rw [weighted_clock_formula N w f hN h0 h1 hf i hi]
  have hc : ∀ j  ≤  N,0  ≤  gapCost N w j := by
    intro j hj
    unfold gapCost
    split <;> linarith [hw j,hw (j+1)]
  have H := clock_value_bound N (gapCost N w) hN hc i hi
  exact ⟨H.1,H.2.trans (mul_le_mul_of_nonneg_left (gap_cost_sum_bound N w hw) (by positivity))⟩

/-- Finite unweighted exit-time expectation recurrence has exact solution. -/
theorem unit_clock_formula (N : ℕ) (f : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=0) (h1 : f N=0)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2))/2+1) :
    ∀ i,i  ≤  N → f i=(i:ℝ)*((N:ℝ)-i) := by
  intro i hi
  have hpoly : ∀ i : ℕ,i+1 < N →
      ((i+1:ℕ):ℝ)*((N:ℝ)-(i+1:ℕ))=
      ((i:ℝ)*((N:ℝ)-i)+((i+2:ℕ):ℝ)*((N:ℝ)-(i+2:ℕ)))/2+1 := by
    intros
    push_cast
    ring
  have Hf := clock_unique N (fun _=>1) f hN h0 h1 hf i hi
  have Hg := clock_unique N (fun _=>1) (fun j=>(j:ℝ)*((N:ℝ)-j)) hN (by simp) (by simp) hpoly i hi
  exact Hf.trans Hg.symm

theorem unit_clock_bound (N : ℕ) (f : ℕ → ℝ) (hN : 0 < N)
    (h0 : f 0=0) (h1 : f N=0)
    (hf : ∀ i,i+1 < N → f (i+1)=(f i+f (i+2))/2+1) :
    ∀ i,i  ≤  N → f i  ≤  (N:ℝ)^2/4 := by
  intro i hi
  rw [unit_clock_formula N f hN h0 h1 hf i hi]
  nlinarith [sq_nonneg ((N:ℝ)-2*i)]

/-- Actual total gap length accumulated in the first n fair binary moves,
stopping on first hit of 0 or N. -/
def pathClock (N : ℕ) (w : ℕ→ℝ) : (n : ℕ) → ℕ → (Fin n→Bool) → ℝ
  | 0,_,_=>0
  | n+1,i,draw=>
    if 0 < i ∧ i < N then
      if draw 0 then w (i+1)+pathClock N w n (i+1) (Fin.tail draw)
      else w i+pathClock N w n (i-1) (Fin.tail draw)
    else 0

def horizonClock (N : ℕ) (w : ℕ→ℝ) (n i : ℕ) : ℝ :=
  (∑ draw : Fin n→Bool,pathClock N w n i draw)/(2:ℝ)^n

theorem horizon_zero (N : ℕ) (w : ℕ→ℝ) (i : ℕ) : horizonClock N w 0 i=0 := by
  simp [horizonClock,pathClock]

theorem horizon_boundary (N : ℕ) (w : ℕ→ℝ) (n i : ℕ) (h : i=0 ∨ N ≤ i) :
    horizonClock N w n i=0 := by
  cases n with
  | zero => exact horizon_zero N w i
  | succ n =>
    have h' : ¬ (0 < i ∧ i < N) := by omega
    simp [horizonClock,pathClock,h']

theorem horizon_recurrence (N : ℕ) (w : ℕ→ℝ) (n i : ℕ) (hi : 0 < i) (hN : i < N) :
    horizonClock N w (n+1) i=
      (horizonClock N w n (i-1)+horizonClock N w n (i+1)+w i+w (i+1))/2 := by
  unfold horizonClock
  have hsum : (∑ draw : Fin (n+1)→Bool,pathClock N w (n+1) i draw)
      = ∑ p : Bool×(Fin n→Bool),pathClock N w (n+1) i ((Fin.consEquiv fun _=>Bool) p) :=
    Fintype.sum_equiv (Fin.consEquiv fun _=>Bool).symm _ _ (by
      intro p
      rw [Equiv.apply_symm_apply])
  rw [hsum,Fintype.sum_prod_type,Fintype.sum_bool]
  have he1 : ∀ p : Fin n→Bool,
    pathClock N w (n+1) i ((Fin.consEquiv fun _=>Bool) (true,p))
      = w (i+1)+pathClock N w n (i+1) p := by
    intro p
    change pathClock N w (n+1) i (Fin.cons _ p)=_
    simp [pathClock,hi,hN,Fin.tail_cons]
  have he0 : ∀ p : Fin n→Bool,
    pathClock N w (n+1) i ((Fin.consEquiv fun _=>Bool) (false,p))
      = w i+pathClock N w n (i-1) p := by
    intro p
    change pathClock N w (n+1) i (Fin.cons _ p)=_
    simp [pathClock,hi,hN,Fin.tail_cons]
  simp only [he1,he0,sum_add_distrib,sum_const,card_univ,Fintype.card_fun,Fintype.card_bool,
    Fintype.card_fin,nsmul_eq_mul,Nat.cast_pow,Nat.cast_ofNat,pow_succ]
  field_simp
  ring

theorem horizon_monotone (N : ℕ) (w : ℕ→ℝ) (hw : ∀ j,0 ≤ w j) (i : ℕ) :
    Monotone (fun n=>horizonClock N w n i) := by
  apply monotone_nat_of_le_succ
  intro n
  induction n generalizing i with
  | zero =>
    rw [horizon_zero]
    by_cases hi : 0 < i ∧ i < N
    · rw [horizon_recurrence N w 0 i hi.1 hi.2,horizon_zero,horizon_zero]
      linarith [hw i,hw (i+1)]
    · rw [horizon_boundary N w 1 i (by omega)]
  | succ n ih =>
    by_cases hi : 0 < i ∧ i < N
    · rw [horizon_recurrence N w n i hi.1 hi.2,horizon_recurrence N w (n+1) i hi.1 hi.2]
      linarith [ih (i-1),ih (i+1)]
    · rw [horizon_boundary N w _ i (by omega),horizon_boundary N w _ i (by omega)]

theorem horizon_bound (N : ℕ) (w : ℕ→ℝ) (hN : 0 < N) (hw : ∀ j,0 ≤ w j) (n i : ℕ) (hi : i ≤ N) :
    horizonClock N w n i ≤ clockValue N (gapCost N w) i := by
  induction n generalizing i with
  | zero =>
    rw [horizon_zero]
    apply (clock_value_bound N (gapCost N w) hN _ i hi).1
    intro j hj
    unfold gapCost
    split <;> linarith [hw j,hw (j+1)]
  | succ n ih =>
    by_cases hh : 0 < i ∧ i < N
    · rw [horizon_recurrence N w n i hh.1 hh.2]
      obtain ⟨j,hj⟩ : ∃ j,i=j+1 := ⟨i-1,by omega⟩
      subst i
      rw [Nat.add_sub_cancel,clock_equation N (gapCost N w) j hh.2,
        gapCost_internal N j w hh.2]
      linarith [ih j (by omega),ih (j+2) (by omega)]
    · rw [horizon_boundary N w _ i (by omega)]
      have he:i=0 ∨ i=N := by omega
      rcases he with he|he
      · simp [he,clock_left]
      · simp [he,clock_right]

/-- Pointwise limit of actual uniform finite-horizon path clock means is
the explicit weighted Dirichlet Green solution. -/
theorem horizon_limit (N : ℕ) (w : ℕ→ℝ) (hN : 0 < N) (hw : ∀ j,0 ≤ w j)
    (i : ℕ) (hi : i ≤ N) :
    Tendsto (fun n=>horizonClock N w n i) atTop (𝓝 (clockValue N (gapCost N w) i)) := by
  let f : ℕ→ℝ := fun i=>⨆ n,horizonClock N w n i
  have hlim : ∀ i ≤ N,Tendsto (fun n=>horizonClock N w n i) atTop (𝓝 (f i)) := by
    intro j hj
    exact tendsto_atTop_ciSup (horizon_monotone N w hw j)
      ⟨clockValue N (gapCost N w) j,fun a ⟨n,hn⟩=>by rw [←hn]; exact horizon_bound N w hN hw n j hj⟩
  have h0 : f 0=0 := by
    apply tendsto_nhds_unique (hlim 0 (by omega))
    simp only [horizon_boundary N w _ 0 (Or.inl rfl)]
    exact tendsto_const_nhds
  have h1 : f N=0 := by
    apply tendsto_nhds_unique (hlim N le_rfl)
    simp only [horizon_boundary N w _ N (Or.inr le_rfl)]
    exact tendsto_const_nhds
  have he : ∀ j,j+1 < N → f (j+1)=(f j+f (j+2)+w (j+1)+w (j+2))/2 := by
    intro j hj
    have hleft := (hlim (j+1) (by omega)).comp (tendsto_add_atTop_nat 1)
    have hright := (((hlim j (by omega)).add (hlim (j+2) (by omega))).add_const (w (j+1))).add_const (w (j+2))
    have hright' := hright.div_const 2
    apply tendsto_nhds_unique hleft
    convert hright' using 1
    funext n
    change horizonClock N w (n+1) (j+1)=_
    rw [horizon_recurrence N w n (j+1) (by omega) hj,Nat.add_sub_cancel]
  rw [←weighted_clock_formula N w f hN h0 h1 he i hi]
  exact hlim i hi

#print axioms horizon_zero
#print axioms horizon_boundary
#print axioms horizon_recurrence
#print axioms horizon_monotone
#print axioms horizon_bound
#print axioms horizon_limit
#print axioms green_zero
#print axioms green_right
#print axioms green_discrete_laplacian
#print axioms green_nonnegative
#print axioms green_upper
#print axioms clock_left
#print axioms clock_right
#print axioms clock_equation
#print axioms harmonic_affine
#print axioms harmonic_unique
#print axioms gambler_ruin_formula
#print axioms clock_unique
#print axioms clock_value_bound
#print axioms gapCost_internal
#print axioms weighted_clock_formula
#print axioms gap_cost_sum_bound
#print axioms weighted_clock_bound
#print axioms unit_clock_formula
#print axioms unit_clock_bound

end WalkClock
