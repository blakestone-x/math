import Init

/-!
Pure arithmetic definitions for ordinary kernel-reduced certificate receipts.
The semantic soundness proof is supplied separately by `Affine16Fast`.
-/

namespace Affine16

structure Certificate where
  representative : Nat
  conjugator : Nat
  inverse : Nat
  deriving DecidableEq

/-- Codes of the 33 successful representative matrices; the default is identity. -/
def repMatrix : Nat → Nat
  | 0 => 0
  | 1 => 1
  | 2 => 2
  | 3 => 18
  | 4 => 19
  | 5 => 20
  | 6 => 21
  | 7 => 33
  | 8 => 72
  | 9 => 292
  | 10 => 293
  | 11 => 294
  | 12 => 296
  | 13 => 297
  | 14 => 299
  | 15 => 310
  | 16 => 311
  | 17 => 314
  | 18 => 315
  | 19 => 1057
  | 20 => 4680
  | 21 => 4681
  | 22 => 4682
  | 23 => 4686
  | 24 => 4698
  | 25 => 4699
  | 26 => 4700
  | 27 => 4701
  | 28 => 4702
  | 29 => 4703
  | 30 => 4713
  | 31 => 4798
  | 32 => 5160
  | _ => 33825

def natColumn (m i : Nat) : Nat := m / 16 ^ i % 16

def natAct (m x : Nat) : Nat :=
  (if x % 2 == 1 then natColumn m 0 else 0) ^^^
  (if x / 2 % 2 == 1 then natColumn m 1 else 0) ^^^
  (if x / 4 % 2 == 1 then natColumn m 2 else 0) ^^^
  (if x / 8 % 2 == 1 then natColumn m 3 else 0)

def fastProductCheck (m n r s : Nat) : Bool :=
  (natAct m (natColumn n 0) == natAct r (natColumn s 0)) &&
  (natAct m (natColumn n 1) == natAct r (natColumn s 1)) &&
  (natAct m (natColumn n 2) == natAct r (natColumn s 2)) &&
  (natAct m (natColumn n 3) == natAct r (natColumn s 3))

def fastIdentityCheck (m n : Nat) : Bool :=
  (natAct m (natColumn n 0) == 1) &&
  (natAct m (natColumn n 1) == 2) &&
  (natAct m (natColumn n 2) == 4) &&
  (natAct m (natColumn n 3) == 8)

def fastConjugacyCheck (m r b q : Nat) : Bool :=
  fastProductCheck m b b r && fastIdentityCheck b q

def fastCertificateCheck (representatives : Nat → Nat) (m : Nat) (c : Certificate) : Bool :=
  if m == 33825 then true else
    decide (c.representative < 33) &&
      fastConjugacyCheck m (representatives c.representative) c.conjugator c.inverse

def fastChunkCheck (representatives : Nat → Nat) : Nat → List Certificate → Bool
  | _, [] => true
  | m, c :: cs => fastCertificateCheck representatives m c &&
      fastChunkCheck representatives (m + 1) cs

end Affine16
