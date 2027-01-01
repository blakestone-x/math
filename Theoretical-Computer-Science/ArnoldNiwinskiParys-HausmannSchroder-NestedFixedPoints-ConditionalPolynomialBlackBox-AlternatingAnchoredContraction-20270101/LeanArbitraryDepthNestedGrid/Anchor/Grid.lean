import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Tactic
open scoped BigOperators
namespace Anchoring
noncomputable section
open Classical
variable {D : Type*} [Fintype D]
def InBox (B : ℕ) (x : D→ℝ) : Prop := ∀ i,-(B:ℝ)≤x i ∧ x i≤B
def Grid (Q : ℕ) (x : D→ℝ) : Prop := ∀ i,∃ z : ℤ, (Q:ℝ)*x i=z
def lower (B : ℕ) : D→ℝ := fun _=>-(B:ℝ)
def upper (B : ℕ) : D→ℝ := fun _=>(B:ℝ)
def MapsBox (B : ℕ) (F : (D→ℝ)→D→ℝ) : Prop := ∀ x,InBox B x→InBox B (F x)
def MonotoneBox (B : ℕ) (F : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x y,InBox B x→InBox B y→(∀ i,x i≤y i)→∀ i,F x i≤F y i
def MapsGrid (B Q : ℕ) (F : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x,InBox B x→Grid Q x→Grid Q (F x)
def height (Q : ℕ) (x : D→ℝ) : ℤ := ∑ i,⌊(Q:ℝ)*x i⌋
def K (D : Type*) [Fintype D] (B Q : ℕ) : ℕ := 2*Fintype.card D*B*Q+1
omit [Fintype D] in
theorem lower_inBox (B : ℕ) : InBox B (lower B : D→ℝ) := by
  intro i; simp [lower]
omit [Fintype D] in
theorem upper_inBox (B : ℕ) : InBox B (upper B : D→ℝ) := by
  intro i; simp [upper]
omit [Fintype D] in
theorem lower_grid (B Q : ℕ) : Grid Q (lower B : D→ℝ) := by
  intro i; exact ⟨-(Q:ℤ)*B,by simp [lower]⟩
omit [Fintype D] in
theorem upper_grid (B Q : ℕ) : Grid Q (upper B : D→ℝ) := by
  intro i; exact ⟨(Q:ℤ)*B,by simp [upper]⟩
omit [Fintype D] in
theorem iterate_box {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F)
    {x : D→ℝ} (hx : InBox B x) (n : ℕ) : InBox B (F^[n] x) := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [Function.iterate_succ_apply']; exact hF _ ih
omit [Fintype D] in
theorem iterate_grid {B Q : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hG : MapsGrid B Q F)
    {x : D→ℝ} (hx : InBox B x) (hg : Grid Q x) (n : ℕ) : Grid Q (F^[n] x) := by
  induction n with
  | zero => exact hg
  | succ n ih => rw [Function.iterate_succ_apply']; exact hG _ (iterate_box hF hx _) ih
theorem height_bounds {B Q : ℕ} {x : D→ℝ} (hx : InBox B x) :
    -(Fintype.card D:ℤ)*B*Q≤height Q x ∧ height Q x≤(Fintype.card D:ℤ)*B*Q := by
  unfold height
  constructor
  · have h : ∑ i : D,-(Q:ℤ)*B ≤ ∑ i : D,⌊(Q:ℝ)*x i⌋ := by
      apply Finset.sum_le_sum
      intro i _
      apply Int.le_floor.mpr
      push_cast
      nlinarith [mul_le_mul_of_nonneg_left (hx i).1 (Nat.cast_nonneg Q : (0:ℝ)≤Q)]
    simp at h
    nlinarith
  · have h : ∑ i : D,⌊(Q:ℝ)*x i⌋ ≤ ∑ i : D,(Q:ℤ)*B := by
      apply Finset.sum_le_sum
      intro i _
      have hh : (Q:ℝ)*x i≤((Q:ℤ)*B:ℤ) := by
        push_cast
        exact mul_le_mul_of_nonneg_left (hx i).2 (Nat.cast_nonneg Q)
      have hh' := Int.floor_mono hh
      rw [Int.floor_intCast] at hh'
      exact hh'
    simp at h
    nlinarith
theorem height_strict {Q : ℕ} (hQ : 0<Q) {x y : D→ℝ} (hx : Grid Q x) (hy : Grid Q y)
    (hle : ∀ i,x i≤y i) (hne : x≠y) : height Q x<height Q y := by
  have hEx : ∃ i,x i<y i := by
    by_contra! h
    exact hne (funext fun i => le_antisymm (hle i) (h i))
  obtain ⟨i,hi⟩ := hEx
  unfold height
  apply Finset.sum_lt_sum (fun j _ => Int.floor_mono (mul_le_mul_of_nonneg_left (hle j) (Nat.cast_nonneg _)))
  refine ⟨i,Finset.mem_univ i,?_⟩
  obtain ⟨a,ha⟩ := hx i
  obtain ⟨b,hb⟩ := hy i
  rw [ha,hb,Int.floor_intCast,Int.floor_intCast]
  have hQr : (0:ℝ)<Q := by exact_mod_cast hQ
  exact_mod_cast (show (a:ℝ)<b by rw [← ha,← hb]; exact mul_lt_mul_of_pos_left hi hQr)
omit [Fintype D] in
theorem upper_step {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hm : MonotoneBox B F)
    (n : ℕ) : ∀ i,(F^[n+1] (upper B)) i≤(F^[n] (upper B)) i := by
  induction n with
  | zero =>
    intro i
    exact (hF _ (upper_inBox B) i).2
  | succ n ih =>
    intro i
    have hh := hm (F^[n+1] (upper B)) (F^[n] (upper B)) (iterate_box hF (upper_inBox B) _) (iterate_box hF (upper_inBox B) _) ih i
    rw [← Function.iterate_succ_apply' F (n+1),← Function.iterate_succ_apply' F n] at hh
    exact hh
omit [Fintype D] in
theorem lower_step {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hm : MonotoneBox B F)
    (n : ℕ) : ∀ i,(F^[n] (lower B)) i≤(F^[n+1] (lower B)) i := by
  induction n with
  | zero =>
    intro i
    exact (hF _ (lower_inBox B) i).1
  | succ n ih =>
    intro i
    have hh := hm (F^[n] (lower B)) (F^[n+1] (lower B)) (iterate_box hF (lower_inBox B) _) (iterate_box hF (lower_inBox B) _) ih i
    rw [← Function.iterate_succ_apply' F n,← Function.iterate_succ_apply' F (n+1)] at hh
    exact hh
theorem iterate_eq_propagates {X : Type*} (F : X→X) (x : X) {j n : ℕ} (hjn : j≤n)
    (h : F^[j+1] x=F^[j] x) : F^[n+1] x=F^[n] x := by
  induction n, hjn using Nat.le_induction with
  | base => exact h
  | succ n hn ih =>
    have hh := congrArg F ih
    rw [← Function.iterate_succ_apply' F (n+1),← Function.iterate_succ_apply' F n] at hh
    exact hh
theorem upper_stabilizes {B Q : ℕ} {F : (D→ℝ)→D→ℝ} (hQ : 0<Q)
    (hF : MapsBox B F) (hm : MonotoneBox B F) (hg : MapsGrid B Q F) :
    F (F^[K D B Q] (upper B))=F^[K D B Q] (upper B) := by
  rw [← Function.iterate_succ_apply' F (K D B Q)]
  by_contra h
  have hstrict : ∀ j≤K D B Q, height Q (F^[j+1] (upper B))<height Q (F^[j] (upper B)) := by
    intro j hj
    apply height_strict hQ (iterate_grid hF hg (upper_inBox B) (upper_grid B Q) _)
      (iterate_grid hF hg (upper_inBox B) (upper_grid B Q) _) (upper_step hF hm j)
    intro he
    exact h (iterate_eq_propagates F (upper B) hj he)
  have hsum : ∀ j≤K D B Q, height Q (F^[j] (upper B))+(j:ℤ)≤height Q (upper B : D→ℝ) := by
    intro j hj
    induction j with
    | zero => simp
    | succ j ih => have := hstrict j (by omega); have := ih (by omega); omega
  have hb0 := (height_bounds (Q:=Q) (upper_inBox (D:=D) B)).2
  have hbK := (height_bounds (Q:=Q) (iterate_box hF (upper_inBox B) (K D B Q))).1
  have hs := hsum (K D B Q) le_rfl
  unfold K at hs hbK
  push_cast at hs
  nlinarith
theorem lower_stabilizes {B Q : ℕ} {F : (D→ℝ)→D→ℝ} (hQ : 0<Q)
    (hF : MapsBox B F) (hm : MonotoneBox B F) (hg : MapsGrid B Q F) :
    F (F^[K D B Q] (lower B))=F^[K D B Q] (lower B) := by
  rw [← Function.iterate_succ_apply' F (K D B Q)]
  by_contra h
  have hstrict : ∀ j≤K D B Q, height Q (F^[j] (lower B))<height Q (F^[j+1] (lower B)) := by
    intro j hj
    apply height_strict hQ (iterate_grid hF hg (lower_inBox B) (lower_grid B Q) _)
      (iterate_grid hF hg (lower_inBox B) (lower_grid B Q) _) (lower_step hF hm j)
    intro he
    exact h (iterate_eq_propagates F (lower B) hj he.symm)
  have hsum : ∀ j≤K D B Q, height Q (lower B : D→ℝ)+(j:ℤ)≤height Q (F^[j] (lower B)) := by
    intro j hj
    induction j with
    | zero => simp
    | succ j ih => have := hstrict j (by omega); have := ih (by omega); omega
  have hb0 := (height_bounds (Q:=Q) (lower_inBox (D:=D) B)).1
  have hbK := (height_bounds (Q:=Q) (iterate_box hF (lower_inBox B) (K D B Q))).2
  have hs := hsum (K D B Q) le_rfl
  unfold K at hs hbK
  push_cast at hs
  nlinarith
omit [Fintype D] in
theorem upper_dominates {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hm : MonotoneBox B F)
    {z : D→ℝ} (hz : InBox B z) (hfix : F z=z) (n : ℕ) :
    ∀ i,z i≤(F^[n] (upper B)) i := by
  induction n with
  | zero => exact fun i => (hz i).2
  | succ n ih =>
    rw [Function.iterate_succ_apply',← hfix] 
    exact hm _ _ hz (iterate_box hF (upper_inBox B) _) ih
omit [Fintype D] in
theorem lower_dominated {B : ℕ} {F : (D→ℝ)→D→ℝ} (hF : MapsBox B F) (hm : MonotoneBox B F)
    {z : D→ℝ} (hz : InBox B z) (hfix : F z=z) (n : ℕ) :
    ∀ i,(F^[n] (lower B)) i≤z i := by
  induction n with
  | zero => exact fun i => (hz i).1
  | succ n ih =>
    rw [Function.iterate_succ_apply',← hfix]
    exact hm _ _ (iterate_box hF (lower_inBox B) _) hz ih
end
end Anchoring

#print axioms Anchoring.InBox
#print axioms Anchoring.Grid
#print axioms Anchoring.lower
#print axioms Anchoring.upper
#print axioms Anchoring.MapsBox
#print axioms Anchoring.MonotoneBox
#print axioms Anchoring.MapsGrid
#print axioms Anchoring.height
#print axioms Anchoring.K
#print axioms Anchoring.lower_inBox
#print axioms Anchoring.upper_inBox
#print axioms Anchoring.lower_grid
#print axioms Anchoring.upper_grid
#print axioms Anchoring.iterate_box
#print axioms Anchoring.iterate_grid
#print axioms Anchoring.height_bounds
#print axioms Anchoring.height_strict
#print axioms Anchoring.upper_step
#print axioms Anchoring.lower_step
#print axioms Anchoring.iterate_eq_propagates
#print axioms Anchoring.upper_stabilizes
#print axioms Anchoring.lower_stabilizes
#print axioms Anchoring.upper_dominates
#print axioms Anchoring.lower_dominated
