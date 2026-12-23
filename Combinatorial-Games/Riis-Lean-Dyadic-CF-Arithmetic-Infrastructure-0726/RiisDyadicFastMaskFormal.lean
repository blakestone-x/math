import RiisCFResidueCoverageFormal
namespace RiisDyadicNumeric

def acceptedPeriod (T z o:Nat):Prop := (16:Nat)^(z+o)≤2^T*15^z
instance (T z o:Nat):Decidable (acceptedPeriod T z o):=by unfold acceptedPeriod;infer_instance

theorem accepted_down (T z z' o:Nat) (H:acceptedPeriod T z o) (hz:z'≤z):acceptedPeriod T z' o:=by
  let k:=z-z'
  have Eq:z=z'+k:=by unfold k;omega
  have P:15^k≤(16:Nat)^k:=Nat.pow_le_pow_left (by decide) _
  unfold acceptedPeriod at H ⊢
  rw [Eq,show z'+k+o=(z'+o)+k by omega,Nat.pow_add 16 (z'+o) k,Nat.pow_add 15 z' k] at H
  have A:(2^T*15^z')*15^k≤(2^T*15^z')*16^k:=Nat.mul_le_mul_left _ P
  have B:(16^(z'+o))*16^k≤(2^T*15^z')*16^k:=by
    exact Nat.le_trans (show (16^(z'+o))*16^k≤(2^T*15^z')*15^k by simpa [Nat.mul_assoc] using H) A
  exact Nat.le_of_mul_le_mul_right B (Nat.pow_pos (by decide))

def endOK (T o zmax:Nat):Bool:=decide (zmax≤11*T ∧ (zmax=11*T ∨ ¬acceptedPeriod T (zmax+1) o))
def endChecks (T o:Nat):List Nat→Bool
  | []=>true
  | e::E=>endOK T o e && endChecks T (o+1) E

theorem endChecks_get (T o:Nat) (E:List Nat) (H:endChecks T o E=true) (i:Nat) (hi:i<E.length):
    endOK T (o+i) E[i]=true := by
  induction E generalizing o i with
  | nil=>simp at hi
  | cons e E ih=>
    simp only [endChecks,Bool.and_eq_true] at H
    cases i with
    | zero=>simpa using H.1
    | succ i=>
      have hi':i<E.length:=by simpa using hi
      have F:=ih (o+1) H.2 i hi'
      simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using F

def rangeMask (T o e:Nat):Nat:=((2^e-1) <<< 1) <<< (o*(11*T+1))
def fastMask (T o:Nat):List Nat→Nat
  | []=>0
  | e::E=>rangeMask T o e ||| fastMask T (o+1) E

theorem rangeMask_bit (T o z e:Nat) (h0:0<z) (he:z≤e):
    (rangeMask T o e).testBit (tagId T z o)=true := by
  unfold rangeMask tagId
  simp only [Nat.testBit_shiftLeft,Nat.testBit_two_pow_sub_one,Bool.and_eq_true,decide_eq_true_eq]
  omega

theorem fastMask_bit (T o:Nat) (E:List Nat) (i z:Nat) (hi:i<E.length) (hz:0<z) (he:z≤E[i]):
    (fastMask T o E).testBit (tagId T z (o+i))=true := by
  induction E generalizing o i with
  | nil=>simp at hi
  | cons e E ih=>
    cases i with
    | zero=>
      simp only [fastMask,Nat.testBit_or,Bool.or_eq_true]
      exact Or.inl (by simpa using rangeMask_bit T o z e hz he)
    | succ i=>
      have hi':i<E.length:=by simpa using hi
      have he':z≤E[i]:=by simpa using he
      have F:=ih (o+1) i hi' he'
      simp only [fastMask,Nat.testBit_or,Bool.or_eq_true]
      exact Or.inr (by simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using F)

theorem fast_period_coverage (T Q:Nat) (E:List Nat) (R:List ResRow)
    (HL:E.length=T/4) (HE:endChecks T 1 E=true)
    (HM:rowMask T R=fastMask T 1 E)
    (HV:∀ r∈R,resValid T Q r=true) (z o:Nat) (HC:(z,o)∈periodTypes T) :
    ∃ r∈R,r.z=z ∧ r.o=o := by
  unfold periodTypes at HC
  obtain ⟨o',ho',HC⟩:=List.mem_flatMap.mp HC
  obtain ⟨z',hz',Heq⟩:=List.mem_map.mp HC
  have Ez:z'=z:=(Prod.mk.inj Heq).1
  have Eo:o'=o:=(Prod.mk.inj Heq).2
  subst z'
  subst o'
  have Hoc:=List.mem_range.mp ho'
  have HzIn:=List.mem_filter.mp hz'
  have Hzc:=List.mem_range.mp HzIn.1
  have Htest:=of_decide_eq_true HzIn.2
  let i:=o-1
  have hi:i<E.length:=by unfold i;omega
  have Ei:=endChecks_get T 1 E HE i hi
  unfold endOK at Ei
  have Hbound:=of_decide_eq_true Ei
  have Hoeq:1+i=o:=by unfold i;omega
  have Hzo:z≤E[i]:=by
    by_cases Hbad:z≤E[i]
    · exact Hbad
    · exfalso
      rcases Hbound.2 with Q|Q
      · omega
      · have Hacc:acceptedPeriod T z (1+i):=by rw [Hoeq];exact Htest.2.2
        exact Q (accepted_down T z (E[i]+1) (1+i) Hacc (by omega))
  have HB:=fastMask_bit T 1 E i z hi Htest.1 Hzo
  rw [Hoeq,←HM] at HB
  have W:tagId T z o∈R.map (fun r=>tagId T r.z r.o):=(mask_bit _ _).mp HB
  obtain ⟨r,hr,Hid⟩:=List.mem_map.mp W
  have F:=of_decide_eq_true (HV r hr)
  exact ⟨r,hr,tagId_injective T r.z r.o z o F.2.2.1 (by omega) Hid⟩

end RiisDyadicNumeric
#print axioms RiisDyadicNumeric.fast_period_coverage
