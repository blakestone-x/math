import RiisUniformBlocks86_100
import RiisUniformBlocks100_236Chunked
import RiisTwoOneTail237Formal
open RiisUnequal RiisProfile RiisP16Normalization RiisFiniteProfile RiisUniformBlocks RiisUniformBlockExamples
namespace RiisTwoNewTail
set_option maxHeartbeats 2000000
theorem two_tail_86_actual (a b c : Bits) (n : Nat) (hn : 86≤n)
    (ha : ones a n=2) (hb : ones b n=2) (hc : ones c n=2) :
    ¬(1/2 < W p n n a b ∧ 1/2 < W p n n b c ∧ 1/2 < W p n n c a) := by
  by_cases h237:237≤n
  · exact RiisTwoOneTail237.two_one_large_no_triangle a b c n h237 ha hb hc
  · obtain ⟨A,HA⟩:=matchesTwo a n ha
    obtain ⟨B,HB⟩:=matchesTwo b n hb
    obtain ⟨C,HC⟩:=matchesTwo c n hc
    have ra: A.r=none:=(HA.2.2.1.2.2.1 rfl).1
    have rb: B.r=none:=(HB.2.2.1.2.2.1 rfl).1
    have rc: C.r=none:=(HC.2.2.1.2.2.1 rfl).1
    by_cases h100:100≤n
    · exact uniform_block_actual_no_triangle n 100 236 2 blocks100_236 (by omega) h100 (by omega) (Or.inl rfl) check100_236 a b c A B C HA HB HC ra rb rc
    · exact uniform_block_actual_no_triangle n 86 100 2 blocks86_100 (by omega) hn (by omega) (Or.inl rfl) check86_100 a b c A B C HA HB HC ra rb rc
end RiisTwoNewTail
#print axioms RiisTwoNewTail.two_tail_86_actual

