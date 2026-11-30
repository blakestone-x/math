import Affine16Compute
import Mathlib.Data.BitVec
import Mathlib.Data.Fintype.Basic
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.NormNum

/-!
# Four-dimensional binary matrices and certificate soundness

Vectors are four bits, with vector addition given by exclusive-or. A matrix
is its four columns. Thus this is the usual explicit coordinate model of
the vector space `F₂⁴`; the addition used in labels is always `^^^`.

The operation `i + 1` below is used only for the cyclic position index,
where it is addition modulo sixteen.
-/

namespace Affine16

abbrev V := BitVec 4

instance vectorFintype : Fintype V :=
  Fintype.ofEquiv (Fin 16) (BitVec.equivFin (m := 4)).toEquiv.symm

structure Mat where
  c0 : V
  c1 : V
  c2 : V
  c3 : V
  deriving DecidableEq

def select (b : Bool) (x : V) : V := if b then x else 0#4

def act (m : Mat) (x : V) : V :=
  select (x.getLsbD 0) m.c0 ^^^ select (x.getLsbD 1) m.c1 ^^^
    select (x.getLsbD 2) m.c2 ^^^ select (x.getLsbD 3) m.c3

def identity : Mat := ⟨1#4, 2#4, 4#4, 8#4⟩

/-- The code uses the four columns as little-endian hexadecimal digits. -/
def decode (m : ℕ) : Mat :=
  ⟨BitVec.ofNat 4 m, BitVec.ofNat 4 (m / 16),
    BitVec.ofNat 4 (m / 256), BitVec.ofNat 4 (m / 4096)⟩

def encode (m : Mat) : ℕ :=
  m.c0.toNat + 16 * m.c1.toNat + 256 * m.c2.toNat + 4096 * m.c3.toNat

theorem encode_lt (m : Mat) : encode m < 65536 := by
  have h0 := m.c0.isLt
  have h1 := m.c1.isLt
  have h2 := m.c2.isLt
  have h3 := m.c3.isLt
  dsimp [encode]
  omega

theorem decode_encode (m : Mat) : decode (encode m) = m := by
  have h0 := m.c0.isLt
  have h1 := m.c1.isLt
  have h2 := m.c2.isLt
  have h3 := m.c3.isLt
  cases m
  dsimp [decode, encode]
  congr 1 <;> apply BitVec.eq_of_toNat_eq <;>
    simp only [decode, encode, BitVec.toNat_ofNat] <;> omega

theorem decode_identity : decode 33825 = identity := by decide

theorem select_xor (a b : Bool) (x : V) :
    select (a ^^ b) x = select a x ^^^ select b x := by
  cases a <;> cases b <;> simp [select]

@[simp] theorem act_zero (m : Mat) : act m 0#4 = 0#4 := by simp [act, select]

theorem act_xor (m : Mat) (x y : V) :
    act m (x ^^^ y) = act m x ^^^ act m y := by
  simp only [act, BitVec.getLsbD_xor, select_xor]
  ac_rfl

theorem act_select (m : Mat) (b : Bool) (x : V) :
    act m (select b x) = select b (act m x) := by
  cases b <;> simp [select]

@[simp] theorem act_identity : ∀ x : V, act identity x = x := by decide

def comp (a b : Mat) : Mat :=
  ⟨act a b.c0, act a b.c1, act a b.c2, act a b.c3⟩

theorem act_comp (a b : Mat) (x : V) :
    act (comp a b) x = act a (act b x) := by
  change select (x.getLsbD 0) (act a b.c0) ^^^
      select (x.getLsbD 1) (act a b.c1) ^^^
      select (x.getLsbD 2) (act a b.c2) ^^^
      select (x.getLsbD 3) (act a b.c3) =
    act a (select (x.getLsbD 0) b.c0 ^^^ select (x.getLsbD 1) b.c1 ^^^
      select (x.getLsbD 2) b.c2 ^^^ select (x.getLsbD 3) b.c3)
  simp only [act_xor, act_select]

theorem act_bijective_of_inverse (b q : Mat)
    (hbq : comp b q = identity) (hqb : comp q b = identity) :
    Function.Bijective (act b) := by
  have hl : Function.LeftInverse (act q) (act b) := by
    intro x
    rw [← act_comp, hqb, act_identity]
  have hr : Function.RightInverse (act q) (act b) := by
    intro x
    rw [← act_comp, hbq, act_identity]
  exact ⟨hl.injective, hr.surjective⟩

/-- A literal circular listing of all sixteen vectors, with all labels
distinct. Bijectivity of the listing makes the position successor a full
sixteen-cycle on the vectors. -/
def GoodCircle (m : Mat) : Prop :=
  ∃ c : V → V, Function.Bijective c ∧
    Function.Bijective (fun i => act m (c i) ^^^ c (i + 1#4))

def GoodAffineCircle (m : Mat) (t : V) : Prop :=
  ∃ c : V → V, Function.Bijective c ∧
    Function.Bijective (fun i => act m (c i) ^^^ t ^^^ c (i + 1#4))

theorem xor_translation_bijective (t : V) :
    Function.Bijective (fun x : V => x ^^^ t) := by
  have h : Function.Involutive (fun x : V => x ^^^ t) := by
    intro x
    simp [BitVec.xor_assoc]
  exact h.bijective

theorem affine_iff (m : Mat) (t : V) : GoodAffineCircle m t ↔ GoodCircle m := by
  constructor
  · rintro ⟨c, hc, hl⟩
    refine ⟨c, hc, ?_⟩
    have he : (fun i => act m (c i) ^^^ c (i + 1#4)) =
        (fun x : V => x ^^^ t) ∘ (fun i => act m (c i) ^^^ t ^^^ c (i + 1#4)) := by
      funext i
      simp only [Function.comp_apply]
      have h : act m (c i) ^^^ t ^^^ c (i + 1#4) ^^^ t =
          (act m (c i) ^^^ c (i + 1#4)) ^^^ (t ^^^ t) := by ac_rfl
      rw [h, BitVec.xor_self, BitVec.xor_zero]
    rw [he]
    exact (xor_translation_bijective t).comp hl
  · rintro ⟨c, hc, hl⟩
    refine ⟨c, hc, ?_⟩
    have he : (fun i => act m (c i) ^^^ t ^^^ c (i + 1#4)) =
        (fun x : V => x ^^^ t) ∘ (fun i => act m (c i) ^^^ c (i + 1#4)) := by
      funext i
      simp only [Function.comp_apply]
      ac_rfl
    rw [he]
    exact (xor_translation_bijective t).comp hl

theorem identity_obstruction : ¬ GoodCircle identity := by
  rintro ⟨c, hc, hl⟩
  obtain ⟨i, hi⟩ := hl.surjective 0#4
  simp only [act_identity] at hi
  have hi' := BitVec.xor_eq_zero_iff.mp hi
  have he := hc.injective hi'
  exact (by decide : ∀ i : V, i ≠ i + 1#4) i he

theorem transfer (m r b q : Mat)
    (hmb : comp m b = comp b r)
    (hbq : comp b q = identity) (hqb : comp q b = identity)
    (hr : GoodCircle r) : GoodCircle m := by
  obtain ⟨c, hc, hl⟩ := hr
  have hb := act_bijective_of_inverse b q hbq hqb
  refine ⟨act b ∘ c, hb.comp hc, ?_⟩
  have he : (fun i => act m ((act b ∘ c) i) ^^^ (act b ∘ c) (i + 1#4)) =
      act b ∘ (fun i => act r (c i) ^^^ c (i + 1#4)) := by
    funext i
    simp only [Function.comp_apply, act_xor]
    rw [← act_comp, hmb, act_comp]
  rw [he]
  exact hb.comp hl

/-- A cycle is encoded by sixteen hexadecimal digits, one per position. -/
def cycleOfCode (c : ℕ) (i : V) : V := BitVec.ofNat 4 (c / 16 ^ i.toNat)

def cycleCheck (m c : ℕ) : Bool :=
  decide (Function.Bijective (cycleOfCode c) ∧
    Function.Bijective (fun i => act (decode m) (cycleOfCode c i) ^^^ cycleOfCode c (i + 1#4)))

theorem cycleCheck_sound {m c : ℕ} (h : cycleCheck m c = true) : GoodCircle (decode m) := by
  exact ⟨cycleOfCode c, of_decide_eq_true h⟩

def conjugacyCheck (m r b q : ℕ) : Bool :=
  decide (comp (decode m) (decode b) = comp (decode b) (decode r) ∧
    comp (decode b) (decode q) = identity ∧
    comp (decode q) (decode b) = identity)

theorem conjugacyCheck_sound {m r b q : ℕ}
    (h : conjugacyCheck m r b q = true) (hr : GoodCircle (decode r)) :
    GoodCircle (decode m) := by
  obtain ⟨hmb, hbq, hqb⟩ := of_decide_eq_true h
  exact transfer _ _ _ _ hmb hbq hqb hr

def certificateCheck (representatives : ℕ → ℕ) (m : ℕ) (c : Certificate) : Bool :=
  if m = 33825 then true else
    decide (c.representative < 33) &&
      conjugacyCheck m (representatives c.representative) c.conjugator c.inverse

theorem certificateCheck_sound (representatives : ℕ → ℕ)
    (hrep : ∀ i, i < 33 → GoodCircle (decode (representatives i)))
    {m : ℕ} {c : Certificate} (h : certificateCheck representatives m c = true)
    (hm : m ≠ 33825) : GoodCircle (decode m) := by
  simp only [certificateCheck, hm, ↓reduceIte, Bool.and_eq_true] at h
  exact conjugacyCheck_sound h.2 (hrep _ (of_decide_eq_true h.1))

/-- Successive entries certify every matrix code in a contiguous interval. -/
def chunkCheck (representatives : ℕ → ℕ) : ℕ → List Certificate → Bool
  | _, [] => true
  | m, c :: cs => certificateCheck representatives m c &&
      chunkCheck representatives (m + 1) cs

theorem chunkCheck_sound (representatives : ℕ → ℕ)
    (hrep : ∀ i, i < 33 → GoodCircle (decode (representatives i)))
    (start : ℕ) (cs : List Certificate)
    (h : chunkCheck representatives start cs = true)
    (i : ℕ) (hi : i < cs.length) (hne : start + i ≠ 33825) :
    GoodCircle (decode (start + i)) := by
  induction cs generalizing start i with
  | nil => simp at hi
  | cons c cs ih =>
      simp only [chunkCheck, Bool.and_eq_true] at h
      cases i with
      | zero =>
          exact certificateCheck_sound representatives hrep h.1 (by simpa using hne)
      | succ i =>
          have hi' : i < cs.length := by simpa using hi
          have hne' : start + 1 + i ≠ 33825 := by omega
          simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using
            ih (start + 1) h.2 i hi' hne'

end Affine16

#print axioms Affine16.decode_encode
#print axioms Affine16.act_xor
#print axioms Affine16.affine_iff
#print axioms Affine16.identity_obstruction
#print axioms Affine16.cycleCheck_sound
#print axioms Affine16.conjugacyCheck_sound
#print axioms Affine16.chunkCheck_sound
