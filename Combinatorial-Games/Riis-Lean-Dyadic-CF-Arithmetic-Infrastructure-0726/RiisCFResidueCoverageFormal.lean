import RiisDyadicNumericFormal
namespace RiisDyadicNumeric
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem mask_append (A B:List Nat):mask (A++B)=mask A ||| mask B:=by
  induction A with
  | nil=>simp [mask]
  | cons a A ih=>simp [mask,ih,Nat.or_assoc]

theorem rowMask_append (T:Nat) (A B:List ResRow):rowMask T (A++B)=rowMask T A ||| rowMask T B:=by
  simp [rowMask,List.map_append,mask_append]

theorem adjacentResGap_join (g:Nat) (A B:List ResRow)
    (HA:adjacentResGap g (A++B.take 1)=true) (HB:adjacentResGap g B=true):
    adjacentResGap g (A++B)=true := by
  induction A with
  | nil=>simpa using HB
  | cons a A ih=>
    cases A with
    | nil=>
      cases B with
      | nil=>rfl
      | cons b B=>
        have Hfirst:decide (a.hi+g≤b.lo)=true:=by simpa [adjacentResGap] using HA
        simp only [List.cons_append,List.nil_append,adjacentResGap,Bool.and_eq_true]
        exact ⟨Hfirst,HB⟩
    | cons b A=>
      simp only [List.cons_append,adjacentResGap,Bool.and_eq_true] at HA ⊢
      exact ⟨HA.1,ih HA.2⟩

/-- Exact integer certificate with ordinary proof fields. `ordered` is only
    necessary for the two-coefficient residue gate; all intervals remain
    separated from zero. No native evaluator axiom occurs in this interface. -/
structure CFResidueCertificate (T M E P Q g:Nat) (pairMode:Bool) (R:List ResRow):Prop where
  approx:cfApprox P Q=true
  gapBound:2*M*D<g*Q ∧ 2*D*Q≤2^E*g
  valid:∀ r∈R,resValid T Q r=true
  ranges:∀ r∈R,resRange g r=true
  ordered:pairMode=true → adjacentResGap g R=true
  coverage:rowMask T R=expectedMask T
end RiisDyadicNumeric
#print axioms RiisDyadicNumeric.adjacentResGap_join
