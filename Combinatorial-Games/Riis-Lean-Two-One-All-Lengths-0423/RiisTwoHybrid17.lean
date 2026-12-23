import RiisFiniteHybridFormal
open RiisFiniteProfile RiisFiniteVerifier RiisFiniteHybrid RiisUnequal RiisProfile RiisP16Normalization
namespace RiisTwoFiniteHybrid
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def rows17 : List Shape := [⟨5,some 10,none⟩,⟨4,some 9,none⟩,⟨3,some 9,none⟩,⟨4,some 8,none⟩,⟨3,some 8,none⟩,⟨2,some 8,none⟩,⟨3,some 7,none⟩,⟨1,some 8,none⟩,⟨2,some 7,none⟩,⟨3,some 6,none⟩,⟨1,some 7,none⟩,⟨2,some 6,none⟩,⟨0,some 7,none⟩,⟨1,some 6,none⟩,⟨2,some 5,none⟩,⟨0,some 6,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨0,some 5,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨7,none,none⟩,⟨6,none,none⟩,⟨5,none,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def cert17 : List Cert := []
def swaps17 : List (Shape×Shape) := [(⟨0,some 6,none⟩,⟨2,some 5,none⟩),(⟨0,some 7,none⟩,⟨2,some 6,none⟩),(⟨1,some 7,none⟩,⟨3,some 6,none⟩),(⟨1,some 8,none⟩,⟨3,some 7,none⟩)]
theorem check17 : verifyFiniteExcept 48 17 2 rows17 cert17 swaps17=true := by decide
theorem noTriangle17 (a b c : Bits) (HA : ones a 17=2) (HB : ones b 17=2) (HC : ones c 17=2) : ¬(1/2 < W p 17 17 a b ∧ 1/2 < W p 17 17 b c ∧ 1/2 < W p 17 17 c a) := finite_no_triangle_except 48 17 2 rows17 cert17 swaps17 (by omega) (Or.inl rfl) check17 a b c HA HB HC
#print axioms noTriangle17
end RiisTwoFiniteHybrid
