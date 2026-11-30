import Affine16Inverse

/-!
# Proof-free arithmetic certificate checking

The checker computes exclusively with natural numbers and booleans. Its
soundness theorem converts the computed equalities into the four-bit matrix
semantics already established in `Affine16Core`.
-/

namespace Affine16

theorem ofNat_mod16 (n : ℕ) : BitVec.ofNat 4 (n % 16) = BitVec.ofNat 4 n := by
  apply BitVec.eq_of_toNat_eq
  simp

theorem ofNat_select (b : Bool) (n : ℕ) :
    BitVec.ofNat 4 (if b then n else 0) = select b (BitVec.ofNat 4 n) := by
  cases b <;> rfl

theorem natAct_sound (m x : ℕ) :
    BitVec.ofNat 4 (natAct m x) = act (decode m) (BitVec.ofNat 4 x) := by
  simp only [natAct, BitVec.ofNat_xor, ofNat_select, natColumn, ofNat_mod16,
    act, decode, BitVec.getLsbD_ofNat, Nat.testBit_to_div_mod, Bool.beq_eq_decide_eq]
  simp

theorem mat_eq_of_columns (m n : Mat) (h0 : m.c0 = n.c0) (h1 : m.c1 = n.c1)
    (h2 : m.c2 = n.c2) (h3 : m.c3 = n.c3) : m = n := by
  cases m
  cases n
  simp_all

theorem fastProductCheck_sound {m n r s : ℕ}
    (h : fastProductCheck m n r s = true) :
    comp (decode m) (decode n) = comp (decode r) (decode s) := by
  simp only [fastProductCheck, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := h
  have h0' := congrArg (BitVec.ofNat 4) h0
  have h1' := congrArg (BitVec.ofNat 4) h1
  have h2' := congrArg (BitVec.ofNat 4) h2
  have h3' := congrArg (BitVec.ofNat 4) h3
  simp only [natAct_sound] at h0' h1' h2' h3'
  simp [natColumn, ofNat_mod16] at h0' h1' h2' h3'
  exact mat_eq_of_columns _ _ h0' h1' h2' h3'

theorem fastIdentityCheck_sound {m n : ℕ}
    (h : fastIdentityCheck m n = true) :
    comp (decode m) (decode n) = identity := by
  simp only [fastIdentityCheck, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := h
  have h0' := congrArg (BitVec.ofNat 4) h0
  have h1' := congrArg (BitVec.ofNat 4) h1
  have h2' := congrArg (BitVec.ofNat 4) h2
  have h3' := congrArg (BitVec.ofNat 4) h3
  simp only [natAct_sound] at h0' h1' h2' h3'
  simp [natColumn, ofNat_mod16] at h0' h1' h2' h3'
  exact mat_eq_of_columns _ _ h0' h1' h2' h3'

theorem fastConjugacyCheck_sound {m r b q : ℕ}
    (h : fastConjugacyCheck m r b q = true) (hr : GoodCircle (decode r)) :
    GoodCircle (decode m) := by
  simp only [fastConjugacyCheck, Bool.and_eq_true] at h
  have hbq := fastIdentityCheck_sound h.2
  exact transfer _ _ _ _ (fastProductCheck_sound h.1) hbq
    (inverse_reverse _ _ hbq) hr


theorem fastCertificateCheck_sound (representatives : ℕ → ℕ)
    (hrep : ∀ i, i < 33 → GoodCircle (decode (representatives i)))
    {m : ℕ} {c : Certificate} (h : fastCertificateCheck representatives m c = true)
    (hm : m ≠ 33825) : GoodCircle (decode m) := by
  simp only [fastCertificateCheck, beq_iff_eq, hm, ↓reduceIte, Bool.and_eq_true] at h
  exact fastConjugacyCheck_sound h.2 (hrep _ (of_decide_eq_true h.1))


theorem fastChunkCheck_sound (representatives : ℕ → ℕ)
    (hrep : ∀ i, i < 33 → GoodCircle (decode (representatives i)))
    (start : ℕ) (cs : List Certificate)
    (h : fastChunkCheck representatives start cs = true)
    (i : ℕ) (hi : i < cs.length) (hne : start + i ≠ 33825) :
    GoodCircle (decode (start + i)) := by
  induction cs generalizing start i with
  | nil => simp at hi
  | cons c cs ih =>
      simp only [fastChunkCheck, Bool.and_eq_true] at h
      cases i with
      | zero =>
          exact fastCertificateCheck_sound representatives hrep h.1 (by simpa using hne)
      | succ i =>
          have hi' : i < cs.length := by simpa using hi
          have hne' : start + 1 + i ≠ 33825 := by omega
          simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using
            ih (start + 1) h.2 i hi' hne'

end Affine16

#print axioms Affine16.fastChunkCheck_sound
