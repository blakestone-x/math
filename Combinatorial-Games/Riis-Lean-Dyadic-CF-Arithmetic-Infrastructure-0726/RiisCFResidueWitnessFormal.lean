import RiisDyadicFastMaskFormal
namespace RiisDyadicNumeric

/-- Equivalent useful interface: actual coverage of every exact catalog type.
    This permits either a full catalog bitmask or the compact monotone endpoint
    bitmask, with no change to the real-lattice mathematical interpretation. -/
structure CFResidueWitness (T M E P Q g:Nat) (pairMode:Bool) (R:List ResRow):Prop where
  approx:cfApprox P Q=true
  gapBound:2*M*D<g*Q ∧ 2*D*Q≤2^E*g
  valid:∀ r∈R,resValid T Q r=true
  ranges:∀ r∈R,resRange g r=true
  ordered:pairMode=true → adjacentResGap g R=true
  coverage:∀ z o:Nat,(z,o)∈periodTypes T → ∃ r∈R,r.z=z ∧ r.o=o

theorem CFResidueCertificate.toWitness {T M E P Q g:Nat} {pairMode:Bool} {R:List ResRow}
    (H:CFResidueCertificate T M E P Q g pairMode R):CFResidueWitness T M E P Q g pairMode R:=
  ⟨H.approx,H.gapBound,H.valid,H.ranges,H.ordered,row_coverage T Q R H.coverage H.valid⟩
end RiisDyadicNumeric
#print axioms RiisDyadicNumeric.CFResidueCertificate.toWitness
