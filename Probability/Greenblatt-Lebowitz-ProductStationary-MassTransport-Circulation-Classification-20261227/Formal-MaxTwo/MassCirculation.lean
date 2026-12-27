import Mathlib.Data.Real.Basic
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

open scoped BigOperators

namespace MassCirculation
open Classical
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

def a1 (eta : ℝ) (m : Nat) : ℝ := if m=0 then 0 else if m<3 then 1 else 1-eta
def a2 (eta : ℝ) (m : Nat) : ℝ := if m<2 then 0 else if m=2 then 1 else 1+eta

def rate (eta : ℝ) (u m : Nat) : ℝ :=
  if u=1 then a1 eta m else if u=2 then a2 eta m else 0

def gain (eta : ℝ) (x y : Nat) : ℝ :=
  (if 1≤y then a1 eta (x+1) else 0)+(if 2≤y then a2 eta (x+2) else 0)

def loss (eta : ℝ) (x : Nat) : ℝ := a1 eta x+a2 eta x

theorem a1_positive (eta : ℝ) (h : 0<eta ∧ eta<1) (m : Nat) (hm : 1≤m) :
    0<a1 eta m := by
  unfold a1
  split
  · omega
  · split <;> linarith [h.1,h.2]

theorem a2_positive (eta : ℝ) (h : 0<eta ∧ eta<1) (m : Nat) (hm : 2≤m) :
    0<a2 eta m := by
  unfold a2
  split
  · omega
  · split <;> linarith [h.1,h.2]

theorem infeasible_zero (eta : ℝ) (u m : Nat) (h : m<u) : rate eta u m=0 := by
  unfold rate
  split
  · rename_i hu; subst u
    have hm : m=0 := by omega
    simp [a1,hm]
  · split
    · rename_i hu; subst u; simp [a2,show m<2 by omega]
    · rfl

theorem positive_rate (eta : ℝ) (h : 0<eta ∧ eta<1) (u m : Nat) (hu : 1≤u ∧ u≤2) (hm : u≤m) :
    0<rate eta u m := by
  have hcases : u=1 ∨ u=2 := by omega
  rcases hcases with rfl | rfl
  · simpa [rate] using a1_positive eta h m hm
  · simpa [rate] using a2_positive eta h m hm

theorem rate_nonneg (eta : ℝ) (h : 0<eta ∧ eta<1) (u m : Nat) : 0≤rate eta u m := by
  by_cases hu : u=1 ∨ u=2
  · by_cases hm : u≤m
    · exact (positive_rate eta h u m (by omega) hm).le
    · rw [infeasible_zero eta u m (by omega)]
  · unfold rate
    simp [show u≠1 by omega,show u≠2 by omega]

theorem loss_identity (eta : ℝ) (m : Nat) :
    loss eta m=(if 1≤m then 1 else 0)+(if 2≤m then 1 else 0) := by
  unfold loss a1 a2
  by_cases hm : m<3
  · interval_cases m <;> norm_num
  · simp [show m≠0 by omega,hm,show ¬m<2 by omega,show m≠2 by omega,show 1≤m by omega,show 2≤m by omega]

theorem gain_defect (eta : ℝ) (x y : Nat) :
    gain eta x y - ((if 1≤y then 1 else 0)+(if 2≤y then 1 else 0)) =
      -(if 2≤x ∧ 1≤y then eta else 0)+(if 1≤x ∧ 2≤y then eta else 0) := by
  have hA : a1 eta (x+1)=1-(if 2≤x then eta else 0) := by
    unfold a1
    by_cases hx : 2≤x
    · simp [hx,show ¬x+1<3 by omega]
    · simp [hx,show x+1<3 by omega]
  have hB : a2 eta (x+2)=1+(if 1≤x then eta else 0) := by
    unfold a2
    by_cases hx : x=0
    · subst x; norm_num
    · simp [hx,show ¬x+2<2 by omega,show 1≤x by omega]
  unfold gain
  rw [hA,hB]
  by_cases hx1 : 1≤x <;> by_cases hx2 : 2≤x <;> by_cases hy1 : 1≤y <;> by_cases hy2 : 2≤y <;>
    simp [hx1,hx2,hy1,hy2]

theorem pair_stationary (eta : ℝ) (x y : Nat) :
    gain eta x y+gain eta y x=loss eta x+loss eta y := by
  have h₁ := gain_defect eta x y
  have h₂ := gain_defect eta y x
  rw [loss_identity,loss_identity]
  have he : (if 2≤x ∧ 1≤y then eta else 0)=(if 1≤y ∧ 2≤x then eta else 0) := by simp [and_comm]
  have he' : (if 1≤x ∧ 2≤y then eta else 0)=(if 2≤y ∧ 1≤x then eta else 0) := by simp [and_comm]
  rw [← he,← he'] at h₂
  linarith

/-- This is the factorization in the source, cross-multiplied to avoid
division: a_u(m) f(m)=g(u)f(m-u). -/
def Factorized (eta : ℝ) (f : Nat→ℝ) (g : Nat→ℝ) : Prop :=
  ∀ u m, (u=1 ∨ u=2) → u≤m → rate eta u m*f m=g u*f (m-u)

theorem not_factorized (eta : ℝ) (he : 0<eta ∧ eta<1) :
    ¬∃ f g : Nat→ℝ, (∀ m,0<f m) ∧ Factorized eta f g := by
  rintro ⟨f,g,hf,h⟩
  have h1 := h 1 1 (Or.inl rfl) (by decide)
  have h2 := h 1 2 (Or.inl rfl) (by decide)
  have h3 := h 1 3 (Or.inl rfl) (by decide)
  have h4 := h 2 2 (Or.inr rfl) (by decide)
  have h5 := h 2 3 (Or.inr rfl) (by decide)
  norm_num [rate,a1,a2] at h1 h2 h3 h4 h5
  have hg : g 1*g 1=g 2 := by
    apply mul_right_cancel₀ (ne_of_gt (hf 0))
    calc
      _ = g 1*(g 1*f 0) := by ring
      _ = g 1*f 1 := by rw [← h1]
      _ = f 2 := h2.symm
      _ = _ := h4
  have hrel : (1-eta)*f 3 = (1+eta)*f 3 := by
    calc
      _ = g 1*f 2 := h3
      _ = g 1*g 1*f 1 := by rw [h2]; ring
      _ = g 2*f 1 := by rw [hg]
      _ = _ := h5.symm
  have hp := mul_pos he.1 (hf 3)
  nlinarith


variable {V : Type} [Fintype V] [DecidableEq V]

def State (V : Type) [Fintype V] (M : Nat) := {m : V→Nat // ∑ v,m v=M}

theorem coordinate_bound {M : Nat} (x : State V M) (a : V) : x.val a≤M := by
  have hh := Finset.single_le_sum (f := x.val) (fun i hi=>Nat.zero_le _) (Finset.mem_univ a)
  exact hh.trans_eq x.property

noncomputable instance State.fintype (M : Nat) : Fintype (State V M) :=
  Fintype.ofInjective (fun x : State V M => fun v : V => (⟨x.val v,by have hh:=coordinate_bound x v; omega⟩ : Fin (M+1)))
    (by intro x y h; apply Subtype.ext; funext v; exact congrArg Fin.val (congrFun h v))

noncomputable instance State.decEq (M : Nat) : DecidableEq (State V M) := Classical.decEq _

def move (x : V→Nat) (a b : V) (u : Nat) (v : V) : Nat :=
  x v-(if v=a then u else 0)+(if v=b then u else 0)

theorem move_sum (x : V→Nat) (a b : V) (u : Nat) (h : u≤x a) :
    (∑ v,move x a b u v) = ∑ v,x v := by
  have hp : ∀ v,move x a b u v+(if v=a then u else 0)=x v+(if v=b then u else 0) := by
    intro v
    by_cases he : v=a
    · subst v
      simp [move]
      omega
    · simp [move,he]
  have hh := Finset.sum_congr (s₁ := Finset.univ) rfl (fun v hv=>hp v)
  simp [Finset.sum_add_distrib] at hh
  omega

def moveState {M : Nat} (x : State V M) (a b : V) (u : Nat) (h : u≤x.val a) : State V M :=
  ⟨move x.val a b u,(move_sum x.val a b u h).trans x.property⟩

theorem move_dest (x : V→Nat) (a b : V) (u : Nat) (hne : a≠b) :
    move x a b u b=x b+u := by simp [move,Ne.symm hne]

theorem move_src (x : V→Nat) (a b : V) (u : Nat) (hne : a≠b) :
    move x a b u a=x a-u := by simp [move,hne]

theorem move_inv (x : V→Nat) (a b : V) (u : Nat) (hne : a≠b) (h : u≤x a) :
    move (move x a b u) b a u=x := by
  funext v
  by_cases h₁ : v=a
  · subst v
    simp [move,hne]
    omega
  by_cases h₂ : v=b
  · subst v
    simp [move,Ne.symm hne]
  · simp [move,h₁,h₂]

theorem moveState_inv {M : Nat} (x : State V M) (a b : V) (u : Nat) (hne : a≠b)
    (h : u≤x.val a) (h' : u≤(moveState x a b u h).val b) :
    moveState (moveState x a b u h) b a u h'=x := by
  apply Subtype.ext
  exact move_inv x.val a b u hne h

/-- Actual contribution of a single directed transfer size to finite-sector
jump intensity (including possible null self-transition, which cancels
from the generator). -/
noncomputable def stepRate (eta : ℝ) {M : Nat} (a b : V) (u : Nat)
    (x y : State V M) : ℝ :=
  if h : u≤x.val a then
    if y=moveState x a b u h then rate eta u (x.val a) else 0
  else 0

theorem outgoing_one (eta : ℝ) {M : Nat} (a b : V) (u : Nat) (x : State V M) :
    (∑ y,stepRate eta a b u x y)=rate eta u (x.val a) := by
  classical
  by_cases h : u≤x.val a
  · simp [stepRate,h]
  · have hz := infeasible_zero eta u (x.val a) (by omega)
    simp [stepRate,h,hz]

theorem incoming_one (eta : ℝ) {M : Nat} (a b : V) (u : Nat) (hne : a≠b)
    (y : State V M) :
    (∑ x,stepRate eta a b u x y) = if u≤y.val b then rate eta u (y.val a+u) else 0 := by
  classical
  by_cases hy : u≤y.val b
  · let z := moveState y b a u hy
    have hza : u≤z.val a := by
      change u≤move y.val b a u a
      rw [move_dest y.val b a u (Ne.symm hne)]
      omega
    have hzinv : moveState z a b u hza=y := moveState_inv y b a u (Ne.symm hne) hy hza
    have hpoint : ∀ x : State V M, stepRate eta a b u x y =
        if x=z then rate eta u (y.val a+u) else 0 := by
      intro x
      by_cases hx : x=z
      · subst x
        have ha : z.val a=y.val a+u := move_dest y.val b a u (Ne.symm hne)
        simp [stepRate,hza,hzinv,ha]
      · by_cases hxa : u≤x.val a
        · have hne' : y≠moveState x a b u hxa := by
            intro he
            have hxb : u≤(moveState x a b u hxa).val b := by
              change u≤move x.val a b u b
              rw [move_dest x.val a b u hne]; omega
            have hr := moveState_inv x a b u hne hxa hxb
            apply hx
            symm
            apply Subtype.ext
            change move y.val b a u=x.val
            rw [congrArg Subtype.val he]
            exact move_inv x.val a b u hne hxa
          simp [stepRate,hxa,hne',hx]
        · simp [stepRate,hxa,hx]
    simp [hy,hpoint]
  · have hpoint : ∀ x : State V M, stepRate eta a b u x y=0 := by
      intro x
      by_cases hx : u≤x.val a
      · have hne' : y≠moveState x a b u hx := by
          intro he
          apply hy
          rw [he]
          change u≤move x.val a b u b
          rw [move_dest x.val a b u hne]
          omega
        simp [stepRate,hx,hne']
      · simp [stepRate,hx]
    simp [hpoint,hy]

noncomputable def directedRate (eta : ℝ) {M : Nat} (a b : V) (x y : State V M) : ℝ :=
  stepRate eta a b 1 x y+stepRate eta a b 2 x y

theorem directed_outgoing (eta : ℝ) {M : Nat} (a b : V) (x : State V M) :
    (∑ y,directedRate eta a b x y)=loss eta (x.val a) := by
  unfold directedRate
  rw [Finset.sum_add_distrib,outgoing_one,outgoing_one]
  simp [rate,loss]

theorem directed_incoming (eta : ℝ) {M : Nat} (a b : V) (hne : a≠b) (y : State V M) :
    (∑ x,directedRate eta a b x y)=gain eta (y.val a) (y.val b) := by
  unfold directedRate
  rw [Finset.sum_add_distrib,incoming_one eta a b 1 hne,incoming_one eta a b 2 hne]
  simp [rate,gain]

noncomputable def graphRate (eta : ℝ) (G : SimpleGraph V) {M : Nat} (x y : State V M) : ℝ := by
  classical
  exact ∑ a,∑ b,if G.Adj a b then directedRate eta a b x y else 0

theorem graphRate_nonneg (eta : ℝ) (he : 0<eta ∧ eta<1) (G : SimpleGraph V)
    {M : Nat} (x y : State V M) : 0≤graphRate eta G x y := by
  classical
  unfold graphRate
  apply Finset.sum_nonneg
  intro a ha
  apply Finset.sum_nonneg
  intro b hb
  split
  · unfold directedRate
    apply add_nonneg <;> unfold stepRate <;> split <;> (try split) <;>
      first | exact rate_nonneg eta he _ _ | exact le_rfl
  · exact le_rfl

theorem graph_outgoing (eta : ℝ) (G : SimpleGraph V) {M : Nat} (x : State V M) :
    (∑ y,graphRate eta G x y)=∑ a,∑ b,if G.Adj a b then loss eta (x.val a) else 0 := by
  classical
  unfold graphRate
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro b hb
  by_cases h : G.Adj a b
  · simpa [h] using directed_outgoing eta a b x
  · simp [h]

theorem graph_incoming (eta : ℝ) (G : SimpleGraph V) {M : Nat} (y : State V M) :
    (∑ x,graphRate eta G x y)=∑ a,∑ b,if G.Adj a b then gain eta (y.val a) (y.val b) else 0 := by
  classical
  unfold graphRate
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro a ha
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro b hb
  by_cases h : G.Adj a b
  · simpa [h] using directed_incoming eta a b h.ne y
  · simp [h]

theorem graph_stationary_uniform (eta : ℝ) (G : SimpleGraph V) {M : Nat} (x : State V M) :
    (∑ y,graphRate eta G y x)=∑ y,graphRate eta G x y := by
  classical
  rw [graph_incoming,graph_outgoing]
  let F : V→V→ℝ := fun a b=>if G.Adj a b then gain eta (x.val a) (x.val b) else 0
  let L : V→V→ℝ := fun a b=>if G.Adj a b then loss eta (x.val a) else 0
  change (∑ a,∑ b,F a b)=∑ a,∑ b,L a b
  have hF : (∑ a,∑ b,F b a)=∑ a,∑ b,F a b := Finset.sum_comm
  have hL : (∑ a,∑ b,L b a)=∑ a,∑ b,L a b := Finset.sum_comm
  have hEq : (∑ a,∑ b,(F a b+F b a))=∑ a,∑ b,(L a b+L b a) := by
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    by_cases h : G.Adj a b
    · simp [F,L,h,h.symm,pair_stationary]
    · have hh : ¬G.Adj b a := fun e=>h e.symm
      simp [F,L,h,hh]
  simp only [Finset.sum_add_distrib,hF,hL] at hEq
  linarith


theorem graph_generator_mean_zero (eta : ℝ) (G : SimpleGraph V) {M : Nat}
    (f : State V M→ℝ) :
    (∑ x,∑ y,graphRate eta G x y*(f y-f x))=0 := by
  classical
  simp_rw [mul_sub,Finset.sum_sub_distrib]
  apply sub_eq_zero.mpr
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro x hx
  rw [← Finset.sum_mul,← Finset.sum_mul,graph_stationary_uniform]

noncomputable def uniformWeight (V : Type) [Fintype V] [DecidableEq V] (M : Nat) : ℝ :=
  1/(Fintype.card (State V M):ℝ)

theorem uniform_normalized (M : Nat) [Nonempty (State V M)] :
    (∑ _x : State V M,uniformWeight V M)=1 := by
  have hp : 0<Fintype.card (State V M) := Fintype.card_pos
  unfold uniformWeight
  simp

theorem uniform_master (eta : ℝ) (G : SimpleGraph V) {M : Nat} (x : State V M) :
    (∑ y,uniformWeight V M*graphRate eta G y x) =
       uniformWeight V M*(∑ y,graphRate eta G x y) := by
  rw [← Finset.mul_sum,graph_stationary_uniform]

def geomProduct (r : ℝ) {M : Nat} (x : State V M) : ℝ :=
  ∏ v,(1-r)*r^(x.val v)

theorem geom_constant (r : ℝ) {M : Nat} (x : State V M) :
    geomProduct r x=(1-r)^(Fintype.card V)*r^M := by
  unfold geomProduct
  rw [Finset.prod_mul_distrib,Finset.prod_pow_eq_pow_sum,x.property]
  simp

theorem geom_sector_master (eta r : ℝ) (G : SimpleGraph V) {M : Nat} (x : State V M) :
    (∑ y,geomProduct r y*graphRate eta G y x)=
       geomProduct r x*(∑ y,graphRate eta G x y) := by
  simp_rw [geom_constant]
  rw [← Finset.mul_sum,graph_stationary_uniform]

theorem exact_counterexample (eta : ℝ) (he : 0<eta ∧ eta<1) (G : SimpleGraph V) :
    (∀ M (x y : State V M),0≤graphRate eta G x y) ∧
    (∀ M (x : State V M), (∑ y,graphRate eta G y x)=∑ y,graphRate eta G x y) ∧
    (¬∃ f g : Nat→ℝ,(∀ m,0<f m) ∧ Factorized eta f g) :=
  ⟨fun _ x y=>graphRate_nonneg eta he G x y,
    fun _ x=>graph_stationary_uniform eta G x,not_factorized eta he⟩

end MassCirculation

#print axioms MassCirculation.a1_positive
#print axioms MassCirculation.a2_positive
#print axioms MassCirculation.infeasible_zero
#print axioms MassCirculation.positive_rate
#print axioms MassCirculation.rate_nonneg
#print axioms MassCirculation.loss_identity
#print axioms MassCirculation.gain_defect
#print axioms MassCirculation.pair_stationary
#print axioms MassCirculation.not_factorized
#print axioms MassCirculation.coordinate_bound
#print axioms MassCirculation.move_sum
#print axioms MassCirculation.move_dest
#print axioms MassCirculation.move_src
#print axioms MassCirculation.move_inv
#print axioms MassCirculation.moveState_inv
#print axioms MassCirculation.outgoing_one
#print axioms MassCirculation.incoming_one
#print axioms MassCirculation.directed_outgoing
#print axioms MassCirculation.directed_incoming
#print axioms MassCirculation.graphRate_nonneg
#print axioms MassCirculation.graph_outgoing
#print axioms MassCirculation.graph_incoming
#print axioms MassCirculation.graph_stationary_uniform
#print axioms MassCirculation.graph_generator_mean_zero
#print axioms MassCirculation.uniform_normalized
#print axioms MassCirculation.uniform_master
#print axioms MassCirculation.geom_constant
#print axioms MassCirculation.geom_sector_master
#print axioms MassCirculation.exact_counterexample
