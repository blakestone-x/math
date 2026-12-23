import RiisP16CompositionFormal
import RiisOneZeroActualFormal
import RiisTwoFullActualFormal
import RiisThreeFullActualFormal
open RiisUnequal RiisProfile RiisP16Normalization
namespace RiisLowCountFullActual
/-- Every putative strict common-length triangle in the actual p=1/16
    source game must consist of words with the same number of ones,
    at least four, and must contain a zero. All lengths are quantified. -/
theorem strict_triangle_high_count (a b c : Bits) (n : Nat)
    (H : 1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) :
    ones a n=ones b n ∧ ones b n=ones c n ∧ 4≤ones a n ∧ ones a n<n := by
  have hn : 0<n := by
    by_contra K
    have hn0 : n=0:=by omega
    subst n
    have E:=RiisOneZeroActual.zero_or_full_tie a b 0 (by simp [ones]) (by left;simp [ones])
    linarith [H.1]
  obtain ⟨e1,e2,h2⟩:=RiisP16Composition.strict_triangle_common_composition a b c n hn H.1 H.2.1 H.2.2
  refine ⟨e1,e2,?_,?_⟩
  · by_contra K
    have cases : ones a n=2∨ones a n=3:=by omega
    rcases cases with HA|HA
    · exact RiisTwoFullActual.two_no_triangle_all a b c n HA (by omega) (by omega) H
    · exact RiisThreeFullActual.three_no_triangle_all a b c n HA (by omega) (by omega) H
  · by_contra K
    have HA:ones a n=n:=by have:=ones_le a n;omega
    have E:=RiisOneZeroActual.zero_or_full_tie a b n e1 (Or.inr HA)
    linarith [H.1]
end RiisLowCountFullActual
#print axioms RiisLowCountFullActual.strict_triangle_high_count
