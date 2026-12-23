import Mathlib
import RiisDescriptorCoverageFormal
open Finset Classical
namespace RiisLowCountShape
open RiisUnequal RiisProfile RiisBorderGeometry RiisBorderCounts RiisBorderPeriods RiisDescriptorCoverage

noncomputable def pureZeroBorderLengths (w : Bits) (n : Nat) : Finset Nat :=
  (profile w n).filter (fun j=>ones w j=0)

theorem subborder_zero (w : Bits) (n j k : Nat) (hjk : j ≤ k) (hk : border w n k)
    (hz : ones w k=0) : border w n j := by
  apply borderTrans w n j k hk
  refine ⟨hjk,?_⟩
  intro i hi
  rw [pure_zero_word w k hz _ (by omega),pure_zero_word w k hz _ (by omega)]

theorem pure_chain (w : Bits) (n : Nat) :
    ∃ t ≤ n, ∀ j, j∈pureZeroBorderLengths w n↔0 < j ∧ j ≤ t := by
  let Q:=pureZeroBorderLengths w n
  by_cases H : Q.Nonempty
  · let t:=Q.max' H
    have ht : t∈Q := max'_mem _ _
    have Ht := mem_filter.mp ht
    have Htb := (mem_profile w n t).mp Ht.1
    refine ⟨t,Htb.2.1,?_⟩
    intro j
    constructor
    · intro hj
      have Hjb := (mem_profile w n j).mp (mem_filter.mp hj).1
      exact ⟨Hjb.1,le_max' _ _ hj⟩
    · rintro ⟨hj0,hjt⟩
      have Hjb := subborder_zero w n j t hjt Htb.2 Ht.2
      have Hzero := (pure_prefix_counts w t j hjt).1 Ht.2
      exact mem_filter.mpr ⟨(mem_profile _ _ _).mpr ⟨hj0,Hjb⟩,Hzero⟩
  · have H0 := not_nonempty_iff_eq_empty.mp H
    refine ⟨0,Nat.zero_le _,?_⟩
    intro j
    change j∈Q↔_
    rw [H0]
    simp
    omega

/-- Two copies of a pure zero border inside a larger positive-one border
    cannot overlap or touch so as to cover that larger border. -/
theorem zero_border_disjoint_inside (w : Bits) (n t j : Nat)
    (ht : border w n t) (hj : border w n j)
    (hzero : ones w t=0) (hpos : 0 < ones w j) : 2*t < j := by
  have Htj : t < j := by
    by_contra! H
    have := ones_mono w H
    omega
  have Hnested:=borderNested w n t j Htj.le ht hj
  by_contra! Hover
  have Hpure : ∀ i,i < j→w i=false := by
    intro i hi
    by_cases Hi : i < t
    · exact pure_zero_word w t hzero i Hi
    · have E := Hnested.2 (i-(j-t)) (by omega)
      have E' : j-t+(i-(j-t))=i := by omega
      rw [E'] at E
      exact E.trans (pure_zero_word w t hzero _ (by omega))
  have Hcount : ones w j=0 := by
    unfold ones
    apply sum_eq_zero
    intro i hi
    simp [Hpure i (mem_range.mp hi)]
  omega

theorem positive_proper_counts (w : Bits) (n j o : Nat) (he : ones w n=o)
    (hj : j < n) (hb : border w n j) (hpos : 0 < ones w j) :
    1 ≤ ones w j ∧ ones w j ≤ o-1 := by
  have H := proper_border_positive_strict w hj hb hpos
  omega

theorem two_one_unique_mixed_border (w : Bits) (n : Nat) (ho : ones w n=2) :
    ∀ j k, j < n→k < n→border w n j→border w n k→0 < ones w j→0 < ones w k→j=k := by
  intro j k hj hk hbj hbk hpj hpk
  have H1 := positive_proper_counts w n j 2 ho hj hbj hpj
  have H2 := positive_proper_counts w n k 2 ho hk hbk hpk
  by_contra H
  exact distinct_positive_counts w hbj hbk H hpj hpk (by omega)

theorem three_one_two_mixed_counts (w : Bits) (n : Nat) (ho : ones w n=3) :
    ∀ j k l, j < n→k < n→l < n→border w n j→border w n k→border w n l→
      0 < ones w j→0 < ones w k→0 < ones w l→j=k ∨ j=l ∨ k=l := by
  intro j k l hj hk hl hbj hbk hbl hpj hpk hpl
  have H1 := positive_proper_counts w n j 3 ho hj hbj hpj
  have H2 := positive_proper_counts w n k 3 ho hk hbk hpk
  have H3 := positive_proper_counts w n l 3 ho hl hbl hpl
  by_contra! H
  have A:=distinct_positive_counts w hbj hbk H.1 hpj hpk
  have B:=distinct_positive_counts w hbj hbl H.2.1 hpj hpl
  have C:=distinct_positive_counts w hbk hbl H.2.2 hpk hpl
  omega

theorem pure_endpoint_bound_mixed (w : Bits) (n t j : Nat)
    (ht : border w n t) (hj : border w n j) (hzero : ones w t=0)
    (h1 : ones w j=1) : 2*t ≤ j-ones w j := by
  have H:=zero_border_disjoint_inside w n t j ht hj hzero (by omega)
  omega
end RiisLowCountShape
#print axioms RiisLowCountShape.pure_chain
#print axioms RiisLowCountShape.two_one_unique_mixed_border
#print axioms RiisLowCountShape.three_one_two_mixed_counts
#print axioms RiisLowCountShape.pure_endpoint_bound_mixed

