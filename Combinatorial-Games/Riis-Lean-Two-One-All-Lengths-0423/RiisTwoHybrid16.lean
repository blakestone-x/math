import RiisFiniteHybridFormal
open RiisFiniteProfile RiisFiniteVerifier RiisFiniteHybrid RiisUnequal RiisProfile RiisP16Normalization
namespace RiisTwoFiniteHybrid
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def rows16 : List Shape := [⟨4,some 9,none⟩,⟨4,some 8,none⟩,⟨3,some 8,none⟩,⟨2,some 8,none⟩,⟨3,some 7,none⟩,⟨2,some 7,none⟩,⟨3,some 6,none⟩,⟨1,some 7,none⟩,⟨2,some 6,none⟩,⟨0,some 7,none⟩,⟨1,some 6,none⟩,⟨2,some 5,none⟩,⟨0,some 6,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨0,some 5,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨7,none,none⟩,⟨6,none,none⟩,⟨5,none,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def cert16 : List Cert := []
def swaps16 : List (Shape×Shape) := [(⟨0,some 6,none⟩,⟨2,some 5,none⟩),(⟨0,some 7,none⟩,⟨2,some 6,none⟩),(⟨1,some 7,none⟩,⟨3,some 6,none⟩)]
theorem check16 : verifyFiniteExcept 48 16 2 rows16 cert16 swaps16=true := by decide
theorem noTriangle16 (a b c : Bits) (HA : ones a 16=2) (HB : ones b 16=2) (HC : ones c 16=2) : ¬(1/2 < W p 16 16 a b ∧ 1/2 < W p 16 16 b c ∧ 1/2 < W p 16 16 c a) := finite_no_triangle_except 48 16 2 rows16 cert16 swaps16 (by omega) (Or.inl rfl) check16 a b c HA HB HC
#print axioms noTriangle16
end RiisTwoFiniteHybrid
