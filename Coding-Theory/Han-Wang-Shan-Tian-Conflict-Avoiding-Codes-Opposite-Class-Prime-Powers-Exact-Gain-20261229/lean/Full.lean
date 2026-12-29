import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
open scoped BigOperators
namespace GridParityFormal
variable {r s : ℕ}
abbrev Cell (r s : ℕ) := Fin (r+1) × Fin (s+1)
abbrev Feat (r s : ℕ) := Cell r s ⊕ (Fin (r+1) ⊕ Fin (s+1))
def lowR (x : Fin (r+1)) : Prop := x.val < r
def lowC (y : Fin (s+1)) : Prop := y.val < s
def valid (e : Cell r s) : Prop := e.1.val < r ∨ e.2.val < s
def axis (e : Cell r s) : Prop := ¬(e.1.val < r ∧ e.2.val < s)
def unit {α : Type*} [DecidableEq α] (a : α) : α → ZMod 2 := fun x => if x=a then 1 else 0
noncomputable def sig (e : Cell r s) : Feat r s → ZMod 2 := by
  classical
  exact (if axis e then unit (.inl e) else 0) +
    (if lowR e.1 then unit (.inr (.inl e.1)) else 0) +
    (if lowC e.2 then unit (.inr (.inr e.2)) else 0)
noncomputable def wt {α : Type*} [Fintype α] (f : α → ZMod 2) : ℕ := by classical exact (Finset.univ.filter fun x => f x ≠ 0).card
theorem wt_add {α : Type*} [Fintype α] (f g : α → ZMod 2) : wt (f+g) ≤ wt f + wt g := by
  classical
  unfold wt
  calc
    _ ≤ ((Finset.univ.filter fun x => f x ≠ 0) ∪ (Finset.univ.filter fun x => g x ≠ 0)).card := by
      apply Finset.card_le_card
      intro x hx
      simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union] at *
      by_contra h
      push Not at h
      exact hx (by simp [h.1,h.2])
    _ ≤ _ := Finset.card_union_le _ _
theorem wt_unit {α : Type*} [Fintype α] [DecidableEq α] (a : α) : wt (unit a) = 1 := by
  classical
  unfold wt
  have h : (Finset.univ.filter fun x => unit a x ≠ 0) = {a} := by ext x; simp [unit]
  rw [h, Finset.card_singleton]
theorem wt_zero {α : Type*} [Fintype α] : wt (0 : α → ZMod 2) = 0 := by classical simp [wt]
theorem unit_cancel {α : Type*} [DecidableEq α] (a : α) : unit a + unit a = 0 := by
  funext x
  by_cases h:x=a <;> simp [unit,h]; rfl
theorem wt_sig (e : Cell r s) (he : valid e) : wt (sig e) ≤ 2 := by
  classical
  rcases he with hr|hc
  · by_cases h:e.2.val<s
    · simp [sig, axis, lowR, lowC, hr,h]
      exact (wt_add _ _).trans (by rw [wt_unit,wt_unit])
    · simp [sig,axis,lowR,lowC,hr,h]
      exact (wt_add _ _).trans (by rw [wt_unit,wt_unit])
  · by_cases h:e.1.val<r
    · simp [sig,axis,lowR,lowC,h,hc]
      exact (wt_add _ _).trans (by rw [wt_unit,wt_unit])
    · simp [sig,axis,lowR,lowC,h,hc]
      exact (wt_add _ _).trans (by rw [wt_unit,wt_unit])
theorem sig_L (x X : Fin (r+1)) (y Y : Fin (s+1))
    (hx : x.val < X.val) (hy : y.val < Y.val) :
    sig (x,y) + sig (X,y) + sig (x,Y) =
    (if X.val<r then unit (.inr (.inl X)) else unit (.inl (X,y))) +
    (if Y.val<s then unit (.inr (.inr Y)) else unit (.inl (x,Y))) := by
  classical
  have hr : x.val<r := by omega
  have hc : y.val<s := by omega
  by_cases hX:X.val<r <;> by_cases hY:Y.val<s <;>
    simp [sig,axis,lowR,lowC,hr,hc,hX,hY] <;>
    funext z <;> simp only [Pi.add_apply] <;> ring_nf <;> simp [show (2 : ZMod 2) = 0 by decide]
theorem wt_L (x X : Fin (r+1)) (y Y : Fin (s+1))
    (hx : x.val < X.val) (hy : y.val < Y.val) :
    wt (sig (x,y) + sig (X,y) + sig (x,Y)) ≤ 2 := by
  classical
  rw [sig_L x X y Y hx hy]
  apply (wt_add _ _).trans
  split <;> split <;> rw [wt_unit,wt_unit]
noncomputable def lowFeat (e : Cell r s) : Feat r s := by
  classical
  exact if e.1.val < r then .inr (.inl e.1) else .inr (.inr e.2)
theorem sig_axis (e : Cell r s) (hv : valid e) (ha : axis e) :
    sig e = unit (.inl e) + unit (lowFeat e) := by
  classical
  rcases hv with hr|hc
  · have hn : ¬ e.2.val<s := fun h => ha ⟨hr,h⟩
    simp [sig,ha,lowR,lowC,hr,hn,lowFeat]
  · have hn : ¬ e.1.val<r := fun h => ha ⟨h,hc⟩
    simp [sig,ha,lowR,lowC,hc,hn,lowFeat]
theorem lowFeat_inj (e f : Cell r s) (_he : valid e) (ha : axis e)
    (_hf : valid f) (hb : axis f) (h : lowFeat e = lowFeat f) : e=f := by
  classical
  by_cases h1:e.1.val<r <;> by_cases h2:f.1.val<r
  · have hy : ¬ e.2.val<s := fun h => ha ⟨h1,h⟩
    have hz : ¬ f.2.val<s := fun h => hb ⟨h2,h⟩
    simp [lowFeat,h1,h2] at h
    apply Prod.ext h
    apply Fin.ext
    omega
  · simp [lowFeat,h1,h2] at h
  · simp [lowFeat,h1,h2] at h
  · simp [lowFeat,h1,h2] at h
    apply Prod.ext _ h
    apply Fin.ext
    omega
theorem lowFeat_ne_axis (e f : Cell r s) : lowFeat e ≠ .inl f := by
  classical
  unfold lowFeat
  split <;> simp
theorem wt_add_eq {α : Type*} [Fintype α] (f g : α → ZMod 2)
    (h : ∀ x, f x = 0 ∨ g x = 0) : wt (f+g) = wt f + wt g := by
  classical
  unfold wt
  have he : (Finset.univ.filter fun x => (f+g) x ≠ 0) =
    ((Finset.univ.filter fun x => f x ≠ 0) ∪ (Finset.univ.filter fun x => g x ≠ 0)) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_union, Pi.add_apply]
    rcases h x with h|h <;> simp [h]
  rw [he,Finset.card_union_of_disjoint]
  exact Finset.disjoint_left.mpr (by
    intro x hx hg
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx hg
    exact (h x).elim hx hg)
theorem axis_wt (A : Finset (Cell r s)) (hv : ∀ e ∈ A, valid e)
    (ha : ∀ e ∈ A, axis e) : wt (∑ e ∈ A, sig e) = 2*A.card := by
  classical
  induction A using Finset.induction_on with
  | empty => simp [wt_zero]
  | @insert e A he ih =>
    have ve := hv e (Finset.mem_insert_self _ _)
    have ae := ha e (Finset.mem_insert_self _ _)
    have vA : ∀ f ∈ A, valid f := fun f h => hv f (Finset.mem_insert_of_mem h)
    have aA : ∀ f ∈ A, axis f := fun f h => ha f (Finset.mem_insert_of_mem h)
    rw [Finset.sum_insert he,Finset.card_insert_of_notMem he,wt_add_eq,ih vA aA]
    · rw [sig_axis e ve ae,wt_add_eq,wt_unit,wt_unit]
      · omega
      · intro z
        by_cases h:z=.inl e
        · right
          simp [unit,h,Ne.symm (lowFeat_ne_axis e e)]
        · left
          simp [unit,h]
    · intro z
      by_cases hz:sig e z=0
      · exact Or.inl hz
      · right
        rw [Finset.sum_apply]
        apply Finset.sum_eq_zero
        intro f hf
        have hne : e≠f := fun h => he (h ▸ hf)
        rw [sig_axis e ve ae] at hz
        simp only [Pi.add_apply] at hz
        rw [sig_axis f (vA f hf) (aA f hf)]
        simp only [Pi.add_apply]
        by_cases h0:z=.inl e
        · simp [unit,h0,hne,Ne.symm (lowFeat_ne_axis f e)]
        · have h1 : z=lowFeat e := by
            by_contra hh
            simp [unit,h0,hh] at hz
          have h2 : lowFeat e ≠ lowFeat f := fun hh =>
            hne (lowFeat_inj e f ve ae (vA f hf) (aA f hf) hh)
          simp [unit,h1,h2,lowFeat_ne_axis]
noncomputable def transfer (f : Cell r s → ZMod 2) : Feat r s → ZMod 2 :=
  ∑ e : Cell r s, f e • sig e
theorem transfer_add (f g : Cell r s → ZMod 2) :
    transfer (f+g) = transfer f + transfer g := by
  classical
  simp only [transfer,Pi.add_apply,add_smul,Finset.sum_add_distrib]
theorem transfer_zero : transfer (0 : Cell r s → ZMod 2) = 0 := by
  classical simp [transfer]
theorem transfer_unit (e : Cell r s) : transfer (unit e) = sig e := by
  classical
  unfold transfer
  simp [unit,Finset.sum_ite_eq',Finset.mem_univ]
theorem transfer_sum (A : Finset (Cell r s)) :
    transfer (∑ e ∈ A, unit e) = ∑ e ∈ A, sig e := by
  classical
  induction A using Finset.induction_on with
  | empty => simp [transfer_zero]
  | @insert e A h ih => simp [Finset.sum_insert h,transfer_add,transfer_unit,ih]
inductive Generator (r s : ℕ) where
  | single (e : Cell r s) (valid : valid e)
  | corner (x X : Fin (r+1)) (y Y : Fin (s+1)) (hx : x.val<X.val) (hy : y.val<Y.val)
noncomputable def mask : Generator r s → Cell r s → ZMod 2
  | .single e _ => unit e
  | .corner x X y Y _ _ => unit (x,y) + unit (X,y) + unit (x,Y)
theorem generator_bound (g : Generator r s) : wt (transfer (mask g)) ≤ 2 := by
  cases g with
  | single e he => simpa [mask,transfer_unit] using wt_sig e he
  | corner x X y Y hx hy => simpa [mask,transfer_add,transfer_unit] using wt_L x X y Y hx hy
theorem list_bound (gs : List (Generator r s)) :
    wt (transfer (gs.map mask).sum) ≤ 2*gs.length := by
  induction gs with
  | nil => simp [transfer_zero,wt_zero]
  | cons g gs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,transfer_add]
    have h := wt_add (transfer (mask g)) (transfer (gs.map mask).sum)
    have hg := generator_bound g
    omega
theorem grid_parity_bound (A : Finset (Cell r s)) (hv : ∀ e ∈ A, valid e)
    (ha : ∀ e ∈ A, axis e) (gs : List (Generator r s))
    (h : (gs.map mask).sum = ∑ e ∈ A, unit e) : A.card ≤ gs.length := by
  have h1 := list_bound gs
  rw [h,transfer_sum,axis_wt A hv ha] at h1
  omega
theorem exact_gain_upper (R O xi s0 h u g : ℤ)
    (hxi : s0 ≤ xi) (hpar : R-s0 ≤ h+u)
    (hcount : h+u=O-2*xi-2*g+s0) : 2*g ≤ O-R := by omega
theorem xor_same (a b : Cell r s) (hb : valid b) :
    unit a + unit a + unit b = mask (Generator.single b hb) := by
  rw [mask,unit_cancel,zero_add]
theorem xor_corner (x X : Fin (r+1)) (y Y : Fin (s+1))
    (hx : x.val ≤ X.val) (hy : y.val ≤ Y.val)
    (_h0 : valid (x,y)) (h1 : valid (X,y)) (h2 : valid (x,Y)) :
    ∃ g : Generator r s, unit (x,y)+unit (X,y)+unit (x,Y)=mask g := by
  by_cases hX:x=X
  · subst X
    exact ⟨.single (x,Y) h2,xor_same (x,y) (x,Y) h2⟩
  by_cases hY:y=Y
  · subst Y
    refine ⟨.single (X,y) h1,?_⟩
    rw [← xor_same (x,y) (X,y) h1]
    abel
  have hx' : x.val < X.val := by
    have : x.val≠X.val := fun h => hX (Fin.ext h)
    omega
  have hy' : y.val < Y.val := by
    have : y.val≠Y.val := fun h => hY (Fin.ext h)
    omega
  exact ⟨.corner x X y Y hx' hy',rfl⟩
def repeatedMin {n : ℕ} (a b c : Fin n) : Prop :=
  (a=b ∧ a.val≤c.val) ∨ (a=c ∧ a.val≤b.val) ∨ (b=c ∧ b.val≤a.val)
theorem actual_triple_mask (a b c : Cell r s) (ha : valid a) (hb : valid b) (hc : valid c)
    (hx : repeatedMin a.1 b.1 c.1) (hy : repeatedMin a.2 b.2 c.2) :
    ∃ g : Generator r s, unit a + unit b + unit c = mask g := by
  rcases a with ⟨ax,ay⟩
  rcases b with ⟨bx,bY⟩
  rcases c with ⟨cx,cy⟩
  rcases hx with ⟨h1,h2⟩|⟨h1,h2⟩|⟨h1,h2⟩ <;>
    rcases hy with ⟨h3,h4⟩|⟨h3,h4⟩|⟨h3,h4⟩ <;>
    dsimp at h1 h2 h3 h4 <;> subst_vars
  · exact ⟨.single (cx,cy) hc,xor_same (bx,bY) (cx,cy) hc⟩
  · obtain ⟨g,hg⟩ := xor_corner bx cx cy bY h2 h4 ha hc hb
    exact ⟨g,by rw [← hg]; abel⟩
  · obtain ⟨g,hg⟩ := xor_corner bx cx cy ay h2 h4 hb hc ha
    exact ⟨g,by rw [← hg]; abel⟩
  · exact xor_corner cx bx bY cy h2 h4 ha hb hc
  · refine ⟨.single (bx,bY) hb,?_⟩
    rw [← xor_same (cx,cy) (bx,bY) hb]
    abel
  · obtain ⟨g,hg⟩ := xor_corner cx bx cy ay h2 h4 hc hb ha
    exact ⟨g,by rw [← hg]; abel⟩
  · obtain ⟨g,hg⟩ := xor_corner cx ax bY cy h2 h4 hb ha hc
    exact ⟨g,by rw [← hg]; abel⟩
  · obtain ⟨g,hg⟩ := xor_corner cx ax cy bY h2 h4 hc ha hb
    exact ⟨g,by rw [← hg]; abel⟩
  · refine ⟨.single (ax,ay) ha,?_⟩
    rw [← xor_same (cx,cy) (ax,ay) ha]
    abel
#print axioms wt_add
#print axioms wt_unit
#print axioms unit_cancel
#print axioms wt_sig
#print axioms sig_L
#print axioms wt_L
#print axioms sig_axis
#print axioms lowFeat_inj
#print axioms lowFeat_ne_axis
#print axioms wt_add_eq
#print axioms axis_wt
#print axioms transfer_add
#print axioms transfer_zero
#print axioms transfer_unit
#print axioms transfer_sum
#print axioms generator_bound
#print axioms list_bound
#print axioms grid_parity_bound
#print axioms exact_gain_upper
#print axioms xor_same
#print axioms xor_corner
#print axioms actual_triple_mask
end GridParityFormal
