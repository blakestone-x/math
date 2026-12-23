import RiisFiniteHybridFormal
open RiisFiniteProfile RiisFiniteVerifier RiisFiniteHybrid RiisUnequal RiisProfile RiisP16Normalization
namespace RiisTwoFiniteHybrid
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

def rows14 : List Shape := [⟨4,some 8,none⟩,⟨3,some 7,none⟩,⟨2,some 7,none⟩,⟨3,some 6,none⟩,⟨2,some 6,none⟩,⟨1,some 6,none⟩,⟨2,some 5,none⟩,⟨0,some 6,none⟩,⟨1,some 5,none⟩,⟨2,some 4,none⟩,⟨0,some 5,none⟩,⟨1,some 4,none⟩,⟨0,some 4,none⟩,⟨1,some 3,none⟩,⟨0,some 3,none⟩,⟨1,some 2,none⟩,⟨0,some 2,none⟩,⟨0,some 1,none⟩,⟨0,some 0,none⟩,⟨6,none,none⟩,⟨5,none,none⟩,⟨4,none,none⟩,⟨3,none,none⟩,⟨2,none,none⟩,⟨1,none,none⟩,⟨0,none,none⟩]
def cert14 : List Cert := []
def swaps14 : List (Shape×Shape) := [(⟨0,some 6,none⟩,⟨2,some 5,none⟩)]
theorem check14 : verifyFiniteExcept 48 14 2 rows14 cert14 swaps14=true := by decide
theorem noTriangle14 (a b c : Bits) (HA : ones a 14=2) (HB : ones b 14=2) (HC : ones c 14=2) : ¬(1/2 < W p 14 14 a b ∧ 1/2 < W p 14 14 b c ∧ 1/2 < W p 14 14 c a) := finite_no_triangle_except 48 14 2 rows14 cert14 swaps14 (by omega) (Or.inl rfl) check14 a b c HA HB HC
#print axioms noTriangle14
end RiisTwoFiniteHybrid
