import OddFamily
open CD Subgroup
namespace Spectrum.Census

variable {G : Type} [Group G] {n : ℕ}

def bits (c : G → ℕ) (s : ℕ) (x : G) := s.testBit (c x)

def grid (c : G → ℕ) (s : ℕ) (xs : List G) : ℕ :=
  xs.foldl (fun a x => xs.foldl (fun r y => r ||| 2 ^ c (x*y)) a) s

def grow (c : G → ℕ) (all : List G) (s : ℕ) : ℕ :=
  grid c s (all.filter (bits c s))

def inside (c : G → ℕ) (H : Subgroup G) (s : ℕ) : Prop :=
  ∀ x, bits c s x = true → x ∈ H

theorem fold {α β : Type} {P : α → Prop} {s : α} (xs : List β) (f : α → β → α)
    (init : P s) (step : ∀ a x, x ∈ xs → P a → P (f a x)) :
    P (xs.foldl f s) := by
  induction xs generalizing s with
  | nil => exact init
  | cons x xs ih =>
    exact ih (step _ _ (by simp) init) (fun a y hy ha => step a y (by simp [hy]) ha)

variable {c : G → ℕ} {H : Subgroup G} {s : ℕ}

theorem push (hc : Function.Injective c) (h : inside c H s) {x : G} (hx : x ∈ H) :
    inside c H (s ||| 2^c x) := by
  intro y hy
  rw [bits,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq] at hy
  exact hy.elim (h y) (fun e => hc e ▸ hx)

theorem grow_ok (hc : Function.Injective c) (a : List G) (h : inside c H s) :
    inside c H (grow c a s) := by
  unfold grow grid
  apply fold _ _ h
  intro _ x hx hr
  apply fold _ _ hr
  intro _ y hy hv
  exact push hc hv (H.mul_mem (h _ (List.mem_filter.mp hx).2) (h _ (List.mem_filter.mp hy).2))

def sub (a b : ℕ) : Prop := a &&& b = a
instance (a b : ℕ) : Decidable (sub a b) := inferInstanceAs (Decidable (a &&& b = a))

omit [Group G] in
theorem sub_use {a b : ℕ} (h : sub a b) {x : G} (hx : bits c a x = true) :
    bits c b x = true := by
  have t : (a &&& b).testBit (c x) = true := by rw [show a &&& b = a from h]; exact hx
  rw [Nat.testBit_and,Bool.and_eq_true] at t
  exact t.2

/-- A candidate for a new element either forces a smaller candidate,
    or already generates enough of the next listed subgroup. -/
def hit [Fintype G] (c : G → ℕ) (r : Fin n → ℕ) (i : Fin n) (x : G) (s : ℕ) :=
  (∃ y : G, c y < c x ∧ bits c (r i) y = false ∧ bits c s y = true) ∨
  (∃ j, j ≠ i ∧ sub (r i) (r j) ∧ sub (r j) s)

instance [Fintype G] (c : G → ℕ) (r : Fin n → ℕ) (i : Fin n) (x : G) (s : ℕ) :
    Decidable (hit c r i x s) := by unfold hit; infer_instance

def reach [Fintype G] (c : G → ℕ) (a : List G) (r : Fin n → ℕ)
    (i : Fin n) (x : G) (s : ℕ) : ℕ → Bool
  | 0 => decide (hit c r i x s)
  | k+1 => if hit c r i x s then true else reach c a r i x (grow c a s) k

theorem reach_ok [Fintype G] {r : Fin n → ℕ} {i : Fin n} {x : G} {a : List G}
    (hc : Function.Injective c) (h : inside c H s) {k : ℕ} (w : reach c a r i x s k = true) :
    ∃ u, inside c H u ∧ hit c r i x u := by
  induction k generalizing s with
  | zero => exact ⟨s,h,of_decide_eq_true w⟩
  | succ k ih =>
    rw [reach] at w
    split at w
    · exact ⟨s,h,by assumption⟩
    exact ih (grow_ok hc a h) w

variable [Fintype G] [DecidableEq G]

structure Cert (c : G → ℕ) (a : List G) (r : Fin n → ℕ) (k : ℕ) : Prop where
  code : ∀ x y, c x = c y → x = y
  bot : ∃ i, ∀ x, bits c (r i) x = true ↔ x = 1
  closed : ∀ i, bits c (r i) 1 = true ∧
    ∀ x, bits c (r i) x = true → bits c (r i) x⁻¹ = true ∧
      ∀ y, bits c (r i) y = true → bits c (r i) (x*y) = true
  unique : ∀ i j, (∀ x, bits c (r i) x = bits c (r j) x) → i = j
  complete : ∀ i x, bits c (r i) x = false →
    reach c a r i x (r i ||| 2^c x) k = true

variable {a : List G} {r : Fin n → ℕ} {k : ℕ}
namespace Cert
variable (h : Cert c a r k)
include h

def row (h : Cert c a r k) (i : Fin n) : Subgroup G where
  carrier := {x | bits c (r i) x = true}
  one_mem' := (h.closed i).1
  mul_mem' hx hy := ((h.closed i).2 _ hx).2 _ hy
  inv_mem' hx := ((h.closed i).2 _ hx).1

omit [DecidableEq G] in
theorem inj : Function.Injective h.row := by
  intro i j eq
  apply h.unique
  intro x
  exact Bool.eq_iff_iff.mpr (show x ∈ h.row i ↔ x ∈ h.row j by rw [eq])

omit [DecidableEq G] in
theorem surj : Function.Surjective h.row := by
  classical
  intro L
  let f := fun i => Nat.card (h.row i)
  let t := Finset.univ.filter fun i => h.row i ≤ L
  have ne : t.Nonempty := by
    obtain ⟨i,hi⟩ := h.bot
    exact ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun x hx => (hi x).mp hx ▸ L.one_mem⟩⟩
  obtain ⟨i,hi,ma⟩ := t.exists_max_image f ne
  have subl := (Finset.mem_filter.mp hi).2
  refine ⟨i,le_antisymm subl ?_⟩
  by_contra bad
  have ne' : (Finset.univ.filter fun x : G => x ∈ L ∧ x ∉ h.row i).Nonempty := by
    change ¬∀ x ∈ L, x ∈ h.row i at bad
    push_neg at bad
    obtain ⟨x,hx⟩ := bad
    exact ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩⟩
  obtain ⟨x,hx,mi⟩ := Finset.exists_min_image _ c ne'
  obtain ⟨xl,xs⟩ := (Finset.mem_filter.mp hx).2
  have init : inside c L (r i) := fun _ he => subl he
  have hc : Function.Injective c := fun x y => h.code x y
  obtain ⟨u,hu,hy | hj⟩ := reach_ok hc (push hc init xl)
    (h.complete i x (Bool.eq_false_iff.mpr xs))
  · obtain ⟨y,lt,yn,yu⟩ := hy
    exact (not_lt.mpr (mi y (Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      hu y yu,Bool.eq_false_iff.mp yn⟩))) lt
  obtain ⟨j,neij,s₁,s₂⟩ := hj
  have jl : h.row j ≤ L := fun _ e => hu _ (sub_use s₂ e)
  have ij : h.row i ≤ h.row j := fun _ e => sub_use s₁ e
  exact neij (h.inj (eq_of_le_of_card_ge ij (ma j (Finset.mem_filter.mpr
    ⟨Finset.mem_univ _,jl⟩))).symm)

omit [DecidableEq G] in
theorem count : total G = n :=
  (Nat.card_congr (Equiv.ofBijective _ ⟨h.inj,h.surj⟩).symm).trans (by rw [Nat.card_eq_fintype_card,Fintype.card_fin])

omit h in
def score (c : G → ℕ) (r : Fin n → ℕ) (i : Fin n) : ℕ :=
  (Finset.univ.filter fun x => bits c (r i) x = true).card *
  (Finset.univ.filter fun y => ∀ x, bits c (r i) x = true → x*y = y*x).card

theorem measure (i : Fin n) : m (h.row i) = score c r i := by
  unfold m score
  have e : Nat.card (h.row i) = (Finset.univ.filter fun x => bits c (r i) x = true).card := by
    change Nat.card {x // bits c (r i) x = true} = _
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  rw [e]
  congr 1
  let T := {y : G // ∀ x, bits c (r i) x = true → x*y = y*x}
  let f : centralizer (h.row i : Set G) ≃ T :=
    Equiv.subtypeEquiv (Equiv.refl G) fun _ => mem_centralizer_iff
  rw [Nat.card_congr f]
  unfold T
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]

theorem exact_good (v l : ℕ)
    (bound : ∀ i, score c r i ≤ v)
    (pos : 0 < l)
    (num : (Finset.univ.filter fun i => score c r i = v).card = l) :
    good G = l := by
  obtain ⟨j,hj⟩ := Finset.card_pos.mp (pos.trans_eq num.symm)
  have mj := (Finset.mem_filter.mp hj).2
  let e := Equiv.ofBijective _ (show Function.Bijective h.row from ⟨h.inj,h.surj⟩)
  have iff (i : Fin n) : score c r i = v ↔ Maximal (e i) := by
    change _ ↔ Maximal (h.row i)
    constructor
    · intro eq U
      obtain ⟨k,rfl⟩ := h.surj U
      rw [h.measure,h.measure,eq]
      exact bound _
    intro mx
    have a := mx (h.row j)
    rw [h.measure,h.measure,mj] at a
    exact le_antisymm (bound _) a
  unfold good
  rw [← Nat.card_congr (Equiv.subtypeEquiv e iff),Nat.card_eq_fintype_card,
    Fintype.card_subtype,num]
end Cert
end Spectrum.Census

namespace Spectrum.Census

/-- Concrete tables, with the identity numbered zero. -/
structure Letter (n : ℕ) where
  key : Fin n
  deriving DecidableEq

instance (n : ℕ) : Fintype (Letter n) := Fintype.ofEquiv (Fin n)
  ⟨Letter.mk,Letter.key,fun _ => rfl,fun _ => rfl⟩

namespace Letter
variable {n : ℕ} [NeZero n]

def lookup (n : ℕ) [NeZero n] (s : Array ℕ) (i : ℕ) : Letter n :=
  ⟨⟨(s[i]?.getD 0) % n, Nat.mod_lt _ (NeZero.pos n)⟩⟩

def mul (t : Array ℕ) (x y : Letter n) : Letter n :=
  lookup n t (x.key.val*n + y.key.val)

def fromTable (t v : Array ℕ)
    (assoc : ∀ x y z : Letter n, mul t (mul t x y) z = mul t x (mul t y z))
    (left : ∀ x : Letter n, mul t ⟨0⟩ x = x)
    (right : ∀ x : Letter n, mul t x ⟨0⟩ = x)
    (cancel : ∀ x : Letter n, mul t (lookup n v x.key.val) x = ⟨0⟩) :
    Group (Letter n) where
  one := ⟨0⟩
  mul := mul t
  inv x := lookup n v x.key.val
  mul_assoc := assoc
  one_mul := left
  mul_one := right
  inv_mul_cancel := cancel

end Letter

theorem cardLetter (n : ℕ) : Nat.card (Letter n) = n := by
  let e : Letter n ≃ Fin n := ⟨Letter.key,Letter.mk,fun _ => rfl,fun _ => rfl⟩
  rw [Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_fin]

end Spectrum.Census
