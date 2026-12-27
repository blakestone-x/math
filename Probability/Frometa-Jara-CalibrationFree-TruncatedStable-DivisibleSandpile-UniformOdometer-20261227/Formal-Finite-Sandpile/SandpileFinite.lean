import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Topology.Order.MonotoneConvergence
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

open scoped BigOperators Topology
open Filter Set

namespace SandpileFinite
set_option linter.unusedSectionVars false

variable {V : Type} [Fintype V] [DecidableEq V]

def transfer (P : V→V→ℝ) (u : V→ℝ) (x : V) : ℝ := ∑ y, P x y*u y
def mass (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) : ℝ :=
  rho x+s*(transfer P u x-u x)
def Kernel (P : V→V→ℝ) : Prop := (∀ x y,0≤P x y) ∧ (∀ x,P x x=0)
def Feasible (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) : Prop :=
  (∀ x,0≤u x) ∧ (∀ x,mass s P rho u x≤1)

noncomputable def emitted (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) : ℝ :=
  max (mass s P rho u x-1) 0 / s

noncomputable def topple (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) : V→ℝ :=
  fun y => u y+if y=x then emitted s P rho u x else 0

theorem normalization (s : ℝ) (hs : s≠0) (P : V→V→ℝ) (rho E : V→ℝ) (x : V) :
    mass s P rho (fun y=>E y/s) x = rho x+transfer P E x-E x := by
  unfold mass transfer
  have h : (∑ y, P x y*(E y/s)) = (∑ y,P x y*E y)/s := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro y hy
    ring
  rw [h]
  field_simp
  ring

theorem transfer_mono (P : V→V→ℝ) (hP : Kernel P) (u v : V→ℝ)
    (huv : ∀ x,u x≤v x) (x : V) :
    transfer P u x≤transfer P v x := by
  unfold transfer
  exact Finset.sum_le_sum fun y _=>mul_le_mul_of_nonneg_left (huv y) (hP.1 x y)

theorem emitted_nonneg (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) :
    0≤emitted s P rho u x := div_nonneg (le_max_right _ _) hs.le

theorem topple_mono (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (rho u : V→ℝ) (x y : V) :
    u y≤topple s P rho u x y := by
  unfold topple
  split
  · linarith [emitted_nonneg s hs P rho u x]
  · linarith

theorem least_action_step (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho u v : V→ℝ) (hv : Feasible s P rho v) (huv : ∀ x,u x≤v x) (x : V) :
    ∀ y,topple s P rho u x y≤v y := by
  intro y
  by_cases he : y=x
  · subst y
    unfold topple emitted
    simp only [ite_true]
    by_cases hm : mass s P rho u x-1 ≤ 0
    · simpa [max_eq_right hm] using huv x
    · have hmp : 0≤mass s P rho u x-1 := by linarith
      rw [max_eq_left hmp]
      have ht := transfer_mono P hP u v huv x
      have hfe := hv.2 x
      unfold mass at hfe
      have hmul := mul_le_mul_of_nonneg_left ht hs.le
      have hdiv : (mass s P rho u x-1)/s ≤ v x-u x := by
        apply (div_le_iff₀ hs).mpr
        unfold mass
        nlinarith
      simpa using (show u x + (mass s P rho u x-1)/s ≤ v x by linarith)
  · simp [topple,he,huv y]


theorem transfer_topple (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) (x y : V) :
    transfer P (topple s P rho u x) y =
      transfer P u y+P y x*emitted s P rho u x := by
  classical
  unfold transfer topple
  simp_rw [mul_add, Finset.sum_add_distrib, mul_ite, mul_zero]
  simp

theorem mass_topple (s : ℝ) (P : V→V→ℝ) (rho u : V→ℝ) (x y : V) :
    mass s P rho (topple s P rho u x) y =
      mass s P rho u y+s*(P y x*emitted s P rho u x -
        if y=x then emitted s P rho u x else 0) := by
  unfold mass
  rw [transfer_topple]
  unfold topple
  ring

theorem mass_other_mono (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho u : V→ℝ) (x y : V) (hy : y≠x) :
    mass s P rho u y≤mass s P rho (topple s P rho u x) y := by
  rw [mass_topple, if_neg hy, sub_zero]
  have hh := mul_nonneg hs.le (mul_nonneg (hP.1 y x) (emitted_nonneg s hs P rho u x))
  linarith

theorem mass_self (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho u : V→ℝ) (x : V) :
    mass s P rho (topple s P rho u x) x = min (mass s P rho u x) 1 := by
  rw [mass_topple,if_pos rfl,hP.2 x,zero_mul,zero_sub]
  unfold emitted
  rw [mul_neg, mul_div_cancel₀ _ hs.ne']
  by_cases hm : mass s P rho u x≤1
  · rw [max_eq_right (by linarith),min_eq_left hm]
    ring
  · push Not at hm
    rw [max_eq_left (by linarith),min_eq_right hm.le]
    ring

theorem mass_nonneg_step (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho u : V→ℝ) (hu : ∀ y,0≤mass s P rho u y) (x y : V) :
    0≤mass s P rho (topple s P rho u x) y := by
  by_cases he : y=x
  · subst y
    rw [mass_self s hs P hP rho u x]
    exact le_min (hu x) (by norm_num)
  · exact (hu y).trans (mass_other_mono s hs P hP rho u x y he)

noncomputable def odometer (s : ℝ) (P : V→V→ℝ) (rho : V→ℝ) (schedule : Nat→V) : Nat→V→ℝ
  | 0 => fun _=>0
  | k+1 => topple s P rho (odometer s P rho schedule k) (schedule k)

theorem odometer_mono (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (rho : V→ℝ) (schedule : Nat→V) (x : V) :
    Monotone (fun k=>odometer s P rho schedule k x) := by
  apply monotone_nat_of_le_succ
  intro k
  exact topple_mono s hs P rho _ (schedule k) x

theorem odometer_nonneg (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (rho : V→ℝ) (schedule : Nat→V) (k : Nat) (x : V) :
    0≤odometer s P rho schedule k x :=
  odometer_mono s hs P rho schedule x (Nat.zero_le k)

theorem odometer_le_feasible (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (k : Nat) :
    ∀ x,odometer s P rho schedule k x≤v x := by
  induction k with
  | zero => exact hv.1
  | succ k ih => exact least_action_step s hs P hP rho _ v hv ih (schedule k)

theorem odometer_mass_nonneg (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho : V→ℝ) (hr : ∀ x,0≤rho x) (schedule : Nat→V) (k : Nat) :
    ∀ x,0≤mass s P rho (odometer s P rho schedule k) x := by
  induction k with
  | zero =>
    intro x
    simpa [mass,transfer,odometer] using hr x
  | succ k ih => exact mass_nonneg_step s hs P hP rho _ ih (schedule k)

theorem odometer_mass_after_emit (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho : V→ℝ) (schedule : Nat→V) (k : Nat) :
    ∀ x,0<odometer s P rho schedule k x → 1≤mass s P rho (odometer s P rho schedule k) x := by
  induction k with
  | zero => simp [odometer]
  | succ k ih =>
    intro x hx
    change 0<topple s P rho (odometer s P rho schedule k) (schedule k) x at hx
    change 1≤mass s P rho (topple s P rho (odometer s P rho schedule k) (schedule k)) x
    by_cases he : x=schedule k
    · subst x
      rw [mass_self s hs P hP]
      by_cases hm : 1≤mass s P rho (odometer s P rho schedule k) (schedule k)
      · simp [min_eq_right hm]
      · have hz : emitted s P rho (odometer s P rho schedule k) (schedule k)=0 := by
          unfold emitted
          rw [max_eq_right (by linarith),zero_div]
        simp [topple,hz] at hx
        exact le_min (ih _ hx) le_rfl
    · have hprev : 0<odometer s P rho schedule k x := by simpa [topple,he] using hx
      exact (ih x hprev).trans (mass_other_mono s hs P hP rho _ _ x he)


def Exhaustive (schedule : Nat→V) : Prop :=
  ∀ x N, ∃ k≥N, schedule k=x

noncomputable def finalU (s : ℝ) (P : V→V→ℝ) (rho : V→ℝ) (schedule : Nat→V) : V→ℝ :=
  fun x=>⨆ k, odometer s P rho schedule k x

theorem finalU_tendsto (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (x : V) :
    Tendsto (fun k=>odometer s P rho schedule k x) atTop (𝓝 (finalU s P rho schedule x)) := by
  apply tendsto_atTop_ciSup (odometer_mono s hs P rho schedule x)
  exact ⟨v x,by rintro _ ⟨k,rfl⟩; exact odometer_le_feasible s hs P hP rho v hv schedule k x⟩

theorem final_mass_tendsto (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (x : V) :
    Tendsto (fun k=>mass s P rho (odometer s P rho schedule k) x) atTop
      (𝓝 (mass s P rho (finalU s P rho schedule) x)) := by
  unfold mass transfer
  have hU := finalU_tendsto s hs P hP rho v hv schedule
  have hsum : Tendsto (fun k=>∑ y,P x y*odometer s P rho schedule k y)
      atTop (𝓝 (∑ y,P x y*finalU s P rho schedule y)) := by
    apply tendsto_finset_sum
    intro y hy
    exact tendsto_const_nhds.mul (hU y)
  exact tendsto_const_nhds.add (tendsto_const_nhds.mul (hsum.sub (hU x)))

theorem finalU_least (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) :
    ∀ x,finalU s P rho schedule x≤v x := by
  intro x
  exact le_of_tendsto (finalU_tendsto s hs P hP rho v hv schedule x)
    (Filter.Eventually.of_forall fun k=>odometer_le_feasible s hs P hP rho v hv schedule k x)

theorem finalU_nonneg (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) :
    ∀ x,0≤finalU s P rho schedule x := by
  intro x
  exact ge_of_tendsto (finalU_tendsto s hs P hP rho v hv schedule x)
    (Filter.Eventually.of_forall fun k=>odometer_nonneg s hs P rho schedule k x)

theorem final_mass_nonneg (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hr : ∀ x,0≤rho x) (hv : Feasible s P rho v) (schedule : Nat→V) :
    ∀ x,0≤mass s P rho (finalU s P rho schedule) x := by
  intro x
  exact ge_of_tendsto (final_mass_tendsto s hs P hP rho v hv schedule x)
    (Filter.Eventually.of_forall fun k=>odometer_mass_nonneg s hs P hP rho hr schedule k x)

theorem finalU_feasible (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (hE : Exhaustive schedule) :
    Feasible s P rho (finalU s P rho schedule) := by
  refine ⟨finalU_nonneg s hs P hP rho v hv schedule,?_⟩
  intro x
  by_contra hn
  push Not at hn
  let a := (mass s P rho (finalU s P rho schedule) x - 1)/2
  have ha : 0<a := by dsimp [a]; linarith
  have hm : 1+a < mass s P rho (finalU s P rho schedule) x := by dsimp [a]; linarith
  let U := fun k=>odometer s P rho schedule k x
  have hU : Tendsto U atTop (𝓝 (finalU s P rho schedule x)) :=
    finalU_tendsto s hs P hP rho v hv schedule x
  have hsucc : Tendsto (fun k=>U (k+1)) atTop (𝓝 (finalU s P rho schedule x)) :=
    hU.comp (tendsto_add_atTop_nat 1)
  have hinc : Tendsto (fun k=>U (k+1)-U k) atTop (𝓝 0) := by simpa using hsucc.sub hU
  have hevent : ∀ᶠ k in atTop, U (k+1)-U k < a/s :=
    hinc.eventually (gt_mem_nhds (div_pos ha hs))
  have hmass : ∀ᶠ k in atTop, 1+a < mass s P rho (odometer s P rho schedule k) x :=
    (final_mass_tendsto s hs P hP rho v hv schedule x).eventually (lt_mem_nhds hm)
  obtain ⟨N,hN⟩ := eventually_atTop.1 (hevent.and hmass)
  obtain ⟨k,hk,hvisit⟩ := hE x N
  have hi := (hN k hk).1
  have hj := (hN k hk).2
  have hex : 0≤mass s P rho (odometer s P rho schedule k) x-1 := by linarith
  have hInc : U (k+1)-U k = (mass s P rho (odometer s P rho schedule k) x-1)/s := by
    change topple s P rho (odometer s P rho schedule k) (schedule k) x -
      odometer s P rho schedule k x = _
    rw [hvisit]
    simp [topple,emitted,max_eq_left hex]
  rw [hInc] at hi
  have hh := (div_lt_div_iff_of_pos_right hs).mp hi
  linarith

theorem final_complementarity (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (hE : Exhaustive schedule) :
    ∀ x,finalU s P rho schedule x*(1-mass s P rho (finalU s P rho schedule) x)=0 := by
  intro x
  by_cases hz : finalU s P rho schedule x=0
  · simp [hz]
  · have hp : 0<finalU s P rho schedule x :=
      lt_of_le_of_ne (finalU_nonneg s hs P hP rho v hv schedule x) (Ne.symm hz)
    have he : ∀ᶠ k in atTop, 0<odometer s P rho schedule k x :=
      (finalU_tendsto s hs P hP rho v hv schedule x).eventually (lt_mem_nhds hp)
    have hm : ∀ᶠ k in atTop,1≤mass s P rho (odometer s P rho schedule k) x :=
      he.mono fun k hk=>odometer_mass_after_emit s hs P hP rho schedule k x hk
    have hge := ge_of_tendsto (final_mass_tendsto s hs P hP rho v hv schedule x) hm
    have hle := (finalU_feasible s hs P hP rho v hv schedule hE).2 x
    rw [le_antisymm hle hge]
    ring

theorem exhaustive_unique (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (a b : Nat→V)
    (ha : Exhaustive a) (hb : Exhaustive b) :
    finalU s P rho a=finalU s P rho b := by
  funext x
  exact le_antisymm
    (finalU_least s hs P hP rho _ (finalU_feasible s hs P hP rho v hv b hb) a x)
    (finalU_least s hs P hP rho _ (finalU_feasible s hs P hP rho v hv a ha) b x)


theorem mass_affine (s : ℝ) (P : V→V→ℝ) (rho u w : V→ℝ) (theta : ℝ) (x : V) :
    mass s P rho (fun y=>(1-theta)*u y+theta*w y) x =
      (1-theta)*mass s P rho u x+theta*mass s P rho w x := by
  unfold mass transfer
  simp_rw [mul_add, ← mul_assoc (P x _), mul_comm (P x _) (1-theta),
    mul_comm (P x _) theta, mul_assoc, Finset.sum_add_distrib, ← Finset.mul_sum]
  ring

theorem transfer_translate (P : V→V→ℝ) (sigma : Equiv.Perm V)
    (hP : ∀ x y,P (sigma x) (sigma y)=P x y) (u : V→ℝ) (x : V) :
    transfer P (fun y=>u (sigma y)) x=transfer P u (sigma x) := by
  unfold transfer
  exact Fintype.sum_equiv sigma _ _ (fun y=>by rw [hP])

theorem mass_translate (s : ℝ) (P : V→V→ℝ) (sigma : Equiv.Perm V)
    (hP : ∀ x y,P (sigma x) (sigma y)=P x y) (rho u : V→ℝ) (x : V) :
    mass s P rho (fun y=>u (sigma y)) x =
      mass s P rho u (sigma x)+rho x-rho (sigma x) := by
  unfold mass
  rw [transfer_translate P sigma hP u x]
  ring

def StrictBarrier (s : ℝ) (P : V→V→ℝ) (rho w : V→ℝ) (delta : ℝ) : Prop :=
  (∀ x,0≤w x) ∧ (∀ x,mass s P rho w x≤1-delta)

theorem barrier_feasible (s : ℝ) (P : V→V→ℝ) (rho w : V→ℝ) (delta : ℝ)
    (hd : 0<delta) (hw : StrictBarrier s P rho w delta) : Feasible s P rho w :=
  ⟨hw.1,fun x=>(hw.2 x).trans (by linarith)⟩

theorem strict_mix_feasible (s : ℝ) (P : V→V→ℝ) (rho z w : V→ℝ) (delta omega : ℝ)
    (hd : 0<delta) (ho : 0≤omega) (hw : StrictBarrier s P rho w delta)
    (hz : ∀ x,0≤z x) (hm : ∀ x,mass s P rho z x≤1+omega) :
    Feasible s P rho (fun x=>(1-omega/(omega+delta))*z x+(omega/(omega+delta))*w x) := by
  let theta := omega/(omega+delta)
  have hden : 0<omega+delta := by linarith
  have ht0 : 0≤theta := div_nonneg ho hden.le
  have ht1 : theta≤1 := (div_le_iff₀ hden).mpr (by linarith)
  have heq : theta*(omega+delta)=omega := by dsimp [theta]; field_simp
  refine ⟨fun x=>add_nonneg (mul_nonneg (by linarith) (hz x)) (mul_nonneg ht0 (hw.1 x)),?_⟩
  intro x
  change mass s P rho (fun x=>(1-theta)*z x+theta*w x) x≤1
  rw [mass_affine]
  have h₁ := mul_le_mul_of_nonneg_left (hm x) (show 0≤1-theta by linarith)
  have h₂ := mul_le_mul_of_nonneg_left (hw.2 x) ht0
  nlinarith

theorem translated_upper (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho w : V→ℝ) (delta omega W : ℝ) (hd : 0<delta) (ho : 0≤omega) (hW : 0≤W)
    (hw : StrictBarrier s P rho w delta) (hwb : ∀ x,w x≤W)
    (schedule : Nat→V) (hE : Exhaustive schedule)
    (sigma : Equiv.Perm V) (hσ : ∀ x y,P (sigma x) (sigma y)=P x y)
    (hr : ∀ x,rho x-rho (sigma x)≤omega) (x : V) :
    finalU s P rho schedule x-finalU s P rho schedule (sigma x) ≤ omega/delta*W := by
  let u := finalU s P rho schedule
  have hv := barrier_feasible s P rho w delta hd hw
  have hu := finalU_feasible s hs P hP rho w hv schedule hE
  have hm : ∀ y,mass s P rho (fun x=>u (sigma x)) y≤1+omega := by
    intro y
    rw [mass_translate s P sigma hσ rho u y]
    have hh := hu.2 (sigma y)
    change mass s P rho u (sigma y)≤1 at hh
    linarith [hr y]
  have hmix := strict_mix_feasible s P rho (fun y=>u (sigma y)) w delta omega hd ho hw
    (fun y=>hu.1 (sigma y)) hm
  have hl := finalU_least s hs P hP rho _ hmix schedule x
  change u x≤(1-omega/(omega+delta))*u (sigma x)+omega/(omega+delta)*w x at hl
  have hut : 0≤u (sigma x) := hu.1 _
  have htheta : 0≤omega/(omega+delta) := div_nonneg ho (by linarith)
  have htheta' : omega/(omega+delta)≤omega/delta :=
    div_le_div_of_nonneg_left ho hd (by linarith)
  have hmul := mul_le_mul_of_nonneg_left (hwb x) htheta
  have hmul' := mul_le_mul_of_nonneg_right htheta' hW
  nlinarith

theorem translated_abs (s : ℝ) (hs : 0<s) (P : V→V→ℝ) (hP : Kernel P)
    (rho w : V→ℝ) (delta omega W : ℝ) (hd : 0<delta) (ho : 0≤omega) (hW : 0≤W)
    (hw : StrictBarrier s P rho w delta) (hwb : ∀ x,w x≤W)
    (schedule : Nat→V) (hE : Exhaustive schedule)
    (sigma : Equiv.Perm V) (hσ : ∀ x y,P (sigma x) (sigma y)=P x y)
    (hr : ∀ x,|rho x-rho (sigma x)|≤omega) (x : V) :
    |finalU s P rho schedule x-finalU s P rho schedule (sigma x)|≤omega/delta*W := by
  have hforward := translated_upper s hs P hP rho w delta omega W hd ho hW hw hwb schedule hE sigma hσ
    (fun y=>(le_abs_self _).trans (hr y)) x
  have hσ' : ∀ y z,P (sigma.symm y) (sigma.symm z)=P y z := by
    intro y z
    simpa using (hσ (sigma.symm y) (sigma.symm z)).symm
  have hr' : ∀ y,rho y-rho (sigma.symm y)≤omega := by
    intro y
    have hh := hr (sigma.symm y)
    rw [Equiv.apply_symm_apply, abs_sub_comm] at hh
    exact (le_abs_self _).trans hh
  have hback := translated_upper s hs P hP rho w delta omega W hd ho hW hw hwb schedule hE
    sigma.symm hσ' hr' (sigma x)
  rw [Equiv.symm_apply_apply] at hback
  exact abs_le.mpr ⟨by linarith,hforward⟩


theorem transfer_scale (P : V→V→ℝ) (u : V→ℝ) (a : ℝ) (x : V) :
    transfer P (fun y=>a*u y) x=a*transfer P u x := by
  unfold transfer
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro y hy
  ring

theorem mass_scale (s t : ℝ) (ht : t≠0) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) :
    mass t P rho (fun y=>s/t*u y) x=mass s P rho u x := by
  unfold mass
  rw [transfer_scale]
  field_simp

theorem feasible_scale (s t : ℝ) (hs : 0<s) (ht : 0<t) (P : V→V→ℝ) (rho u : V→ℝ)
    (hu : Feasible s P rho u) : Feasible t P rho (fun y=>s/t*u y) :=
  ⟨fun y=>mul_nonneg (div_nonneg hs.le ht.le) (hu.1 y),
    fun y=>by rw [mass_scale s t ht.ne']; exact hu.2 y⟩

theorem topple_scale (s t : ℝ) (hs : s≠0) (ht : t≠0) (P : V→V→ℝ) (rho u : V→ℝ) (x : V) :
    topple t P rho (fun y=>s/t*u y) x = fun y=>s/t*topple s P rho u x y := by
  funext y
  unfold topple emitted
  rw [mass_scale s t ht P rho u x]
  split
  · field_simp
  · ring

theorem odometer_scale (s t : ℝ) (hs : s≠0) (ht : t≠0) (P : V→V→ℝ)
    (rho : V→ℝ) (schedule : Nat→V) (k : Nat) :
    odometer t P rho schedule k=fun y=>s/t*odometer s P rho schedule k y := by
  induction k with
  | zero => funext y; simp [odometer]
  | succ k ih => simp only [odometer,ih,topple_scale s t hs ht]

theorem final_scale (s t : ℝ) (hs : 0<s) (ht : 0<t) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) :
    finalU t P rho schedule=fun y=>s/t*finalU s P rho schedule y := by
  funext x
  have ha := finalU_tendsto t ht P hP rho _ (feasible_scale s t hs ht P rho v hv) schedule x
  have hb : Tendsto (fun k=>s/t*odometer s P rho schedule k x) atTop
      (𝓝 (s/t*finalU s P rho schedule x)) :=
    tendsto_const_nhds.mul (finalU_tendsto s hs P hP rho v hv schedule x)
  have hc : Tendsto (fun k=>odometer t P rho schedule k x) atTop
      (𝓝 (s/t*finalU s P rho schedule x)) := by
    simpa only [odometer_scale s t hs.ne' ht.ne'] using hb
  exact tendsto_nhds_unique ha hc

theorem final_mass_scale (s t : ℝ) (hs : 0<s) (ht : 0<t) (P : V→V→ℝ) (hP : Kernel P)
    (rho v : V→ℝ) (hv : Feasible s P rho v) (schedule : Nat→V) (x : V) :
    mass t P rho (finalU t P rho schedule) x=mass s P rho (finalU s P rho schedule) x := by
  rw [final_scale s t hs ht P hP rho v hv schedule,mass_scale s t ht.ne']

end SandpileFinite

#print axioms SandpileFinite.normalization
#print axioms SandpileFinite.transfer_mono
#print axioms SandpileFinite.emitted_nonneg
#print axioms SandpileFinite.topple_mono
#print axioms SandpileFinite.least_action_step
#print axioms SandpileFinite.transfer_topple
#print axioms SandpileFinite.mass_topple
#print axioms SandpileFinite.mass_other_mono
#print axioms SandpileFinite.mass_self
#print axioms SandpileFinite.mass_nonneg_step
#print axioms SandpileFinite.odometer_mono
#print axioms SandpileFinite.odometer_nonneg
#print axioms SandpileFinite.odometer_le_feasible
#print axioms SandpileFinite.odometer_mass_nonneg
#print axioms SandpileFinite.odometer_mass_after_emit
#print axioms SandpileFinite.finalU_tendsto
#print axioms SandpileFinite.final_mass_tendsto
#print axioms SandpileFinite.finalU_least
#print axioms SandpileFinite.finalU_nonneg
#print axioms SandpileFinite.final_mass_nonneg
#print axioms SandpileFinite.finalU_feasible
#print axioms SandpileFinite.final_complementarity
#print axioms SandpileFinite.exhaustive_unique
#print axioms SandpileFinite.mass_affine
#print axioms SandpileFinite.transfer_translate
#print axioms SandpileFinite.mass_translate
#print axioms SandpileFinite.barrier_feasible
#print axioms SandpileFinite.strict_mix_feasible
#print axioms SandpileFinite.translated_upper
#print axioms SandpileFinite.translated_abs
#print axioms SandpileFinite.transfer_scale
#print axioms SandpileFinite.mass_scale
#print axioms SandpileFinite.feasible_scale
#print axioms SandpileFinite.topple_scale
#print axioms SandpileFinite.odometer_scale
#print axioms SandpileFinite.final_scale
#print axioms SandpileFinite.final_mass_scale
