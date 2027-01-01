import Nested.Local
open scoped BigOperators
namespace Nested
noncomputable section
open Classical Anchoring
variable {D : Type*} [Fintype D]
def PosMaps (B : ℕ) (h : (D→ℝ)→D→ℝ) : Prop := ∀ x,PosBox B x→PosBox B (h x)
def PosMono (B : ℕ) (h : (D→ℝ)→D→ℝ) : Prop :=
  ∀ x y,PosBox B x→PosBox B y→(∀ i,x i≤y i)→∀ i,h x i≤h y i
def PosGridMaps (B : ℕ) (h : (D→ℝ)→D→ℝ) : Prop := ∀ x,PosBox B x→Grid 1 x→Grid 1 (h x)
omit [Fintype D] in
theorem sideAnchor_box (B : ℕ) (s : Bool) : PosBox B (sideAnchor (D:=D) s B) := by
  cases s <;> intro i <;> simp [sideAnchor]
omit [Fintype D] in
theorem sideAnchor_grid (B : ℕ) (s : Bool) : Grid 1 (sideAnchor (D:=D) s B) := by
  intro i
  cases s
  · exact ⟨B,by simp [sideAnchor]⟩
  · exact ⟨0,by simp [sideAnchor]⟩
omit [Fintype D] in
theorem pos_iterate_box {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h)
    {x : D→ℝ} (hx : PosBox B x) (n : ℕ) : PosBox B (h^[n] x) := by
  induction n with
  | zero => exact hx
  | succ n ih => rw [Function.iterate_succ_apply']; exact hm _ ih
omit [Fintype D] in
theorem pos_iterate_grid {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h) (hg : PosGridMaps B h)
    {x : D→ℝ} (hx : PosBox B x) (hxg : Grid 1 x) (n : ℕ) : Grid 1 (h^[n] x) := by
  induction n with
  | zero => exact hxg
  | succ n ih => rw [Function.iterate_succ_apply']; exact hg _ (pos_iterate_box hm hx n) ih
theorem pos_height_bound {B : ℕ} {x : D→ℝ} (hx : PosBox B x) :
    0≤height 1 x ∧ height 1 x≤(Fintype.card D:ℤ)*B := by
  constructor
  · unfold height
    exact Finset.sum_nonneg fun i _=>Int.le_floor.mpr (by simp; exact (hx i).1)
  · have hh : InBox B x := fun i=>⟨by linarith [(hx i).1,Nat.cast_nonneg (α:=ℝ) B],(hx i).2⟩
    simpa using (height_bounds (Q:=1) hh).2
omit [Fintype D] in
theorem pos_upper_step {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h) (hmono : PosMono B h)
    (n : ℕ) : ∀ i,(h^[n+1] (sideAnchor false B)) i≤(h^[n] (sideAnchor false B)) i := by
  induction n with
  | zero => exact fun i => (hm _ (sideAnchor_box B false) i).2
  | succ n ih =>
    intro i
    have hh := hmono (h^[n+1] (sideAnchor false B)) (h^[n] (sideAnchor false B))
      (pos_iterate_box hm (sideAnchor_box B false) _) (pos_iterate_box hm (sideAnchor_box B false) _) ih i
    rw [← Function.iterate_succ_apply' h (n+1),← Function.iterate_succ_apply' h n] at hh
    exact hh
omit [Fintype D] in
theorem pos_lower_step {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h) (hmono : PosMono B h)
    (n : ℕ) : ∀ i,(h^[n] (sideAnchor true B)) i≤(h^[n+1] (sideAnchor true B)) i := by
  induction n with
  | zero => exact fun i => (hm _ (sideAnchor_box B true) i).1
  | succ n ih =>
    intro i
    have hh := hmono (h^[n] (sideAnchor true B)) (h^[n+1] (sideAnchor true B))
      (pos_iterate_box hm (sideAnchor_box B true) _) (pos_iterate_box hm (sideAnchor_box B true) _) ih i
    rw [← Function.iterate_succ_apply' h n,← Function.iterate_succ_apply' h (n+1)] at hh
    exact hh
def posK (D : Type*) [Fintype D] (B : ℕ) := Fintype.card D*B+1
theorem pos_stabilizes {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h) (hmono : PosMono B h)
    (hg : PosGridMaps B h) (s : Bool) :
    h (h^[posK D B] (sideAnchor s B))=h^[posK D B] (sideAnchor s B) := by
  rw [← Function.iterate_succ_apply' h (posK D B)]
  by_contra hnot
  let a := sideAnchor (D:=D) s B
  have hb : ∀ n,PosBox B (h^[n] a) := pos_iterate_box hm (sideAnchor_box B s)
  have hg' : ∀ n,Grid 1 (h^[n] a) := pos_iterate_grid hm hg (sideAnchor_box B s) (sideAnchor_grid B s)
  have hne : ∀ j≤posK D B,h^[j+1] a≠h^[j] a :=
    fun j hj he => hnot (iterate_eq_propagates h a hj he)
  cases s
  · have hstrict : ∀ j≤posK D B, height 1 (h^[j+1] a)<height 1 (h^[j] a) :=
      fun j hj => height_strict (by decide : 0<1) (hg' _) (hg' _) (pos_upper_step hm hmono j) (hne j hj)
    have hsum : ∀ j≤posK D B,height 1 (h^[j] a)+(j:ℤ)≤height 1 a := by
      intro j hj
      induction j with
      | zero => simp
      | succ j ih => have := hstrict j (by omega); have := ih (by omega); omega
    have h0 := (pos_height_bound (hb 0)).2
    have hk := (pos_height_bound (hb (posK D B))).1
    have hs := hsum _ le_rfl
    change height 1 a≤_ at h0
    unfold posK at hs hk; push_cast at hs
    nlinarith
  · have hstrict : ∀ j≤posK D B, height 1 (h^[j] a)<height 1 (h^[j+1] a) :=
      fun j hj => height_strict (by decide : 0<1) (hg' _) (hg' _) (pos_lower_step hm hmono j) (Ne.symm (hne j hj))
    have hsum : ∀ j≤posK D B,height 1 a+(j:ℤ)≤height 1 (h^[j] a) := by
      intro j hj
      induction j with
      | zero => simp
      | succ j ih => have := hstrict j (by omega); have := ih (by omega); omega
    have h0 := (pos_height_bound (hb 0)).1
    have hk := (pos_height_bound (hb (posK D B))).2
    have hs := hsum _ le_rfl
    change 0≤height 1 a at h0
    unfold posK at hs hk; push_cast at hs
    nlinarith
omit [Fintype D] in
/-- Every real fixed point compares to every selected anchored iterate. -/
theorem pos_anchored_extremal {B : ℕ} {h : (D→ℝ)→D→ℝ} (hm : PosMaps B h) (hmono : PosMono B h)
    (s : Bool) (n : ℕ) {z : D→ℝ} (hz : PosBox B z) (hfix : h z=z) :
    if s then ∀ i,(h^[n] (sideAnchor s B)) i≤z i
    else ∀ i,z i≤(h^[n] (sideAnchor s B)) i := by
  cases s
  · simp only [Bool.false_eq_true,if_false]
    induction n with
    | zero => exact fun i=>(hz i).2
    | succ n ih =>
      rw [Function.iterate_succ_apply',← hfix]
      exact hmono _ _ hz (pos_iterate_box hm (sideAnchor_box B false) n) ih
  · simp only [if_true]
    induction n with
    | zero => exact fun i=>(hz i).1
    | succ n ih =>
      rw [Function.iterate_succ_apply',← hfix]
      exact hmono _ _ (pos_iterate_box hm (sideAnchor_box B true) n) hz ih
end
end Nested

#print axioms Nested.PosMaps
#print axioms Nested.PosMono
#print axioms Nested.PosGridMaps
#print axioms Nested.sideAnchor_box
#print axioms Nested.sideAnchor_grid
#print axioms Nested.pos_iterate_box
#print axioms Nested.pos_iterate_grid
#print axioms Nested.pos_height_bound
#print axioms Nested.pos_upper_step
#print axioms Nested.pos_lower_step
#print axioms Nested.posK
#print axioms Nested.pos_stabilizes
#print axioms Nested.pos_anchored_extremal
