import Std
namespace RiisDyadicNumeric
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

def ceilDiv (n d:Nat):Nat:=(n+d-1)/d
structure Acc where
  pLo:Nat
  pHi:Nat
  sLo:Nat
  sHi:Nat
  deriving DecidableEq

def stepAcc (D rlo rhi k:Nat) (A:Acc) : Acc :=
  ⟨(A.pLo*rlo)/D,ceilDiv (A.pHi*rhi) D,A.sLo+A.pLo/k,A.sHi+ceilDiv A.pHi k⟩

def seriesAcc (D plo phi rlo rhi a b:Nat) : Nat→Acc
  | 0=>⟨plo,phi,0,0⟩
  | n+1=>stepAcc D rlo rhi (a*n+b) (seriesAcc D plo phi rlo rhi a b n)

def negLogInterval (D lo hi r:Nat):Nat×Nat:=
  let A:=seriesAcc D lo hi lo hi 1 1 r
  (A.sLo,A.sHi+ceilDiv (16*A.pHi) 15)

def atanhInterval (D num den r:Nat):Nat×Nat:=
  let A:=seriesAcc D (D*num/den) (ceilDiv (D*num) den)
    (D*num*num/(den*den)) (ceilDiv (D*num*num) (den*den)) 2 1 r
  (2*A.sLo,2*A.sHi+4*A.pHi)

def prec:Nat:=768
def D:Nat:=2^prec
def logBetaCalc:Nat×Nat:=atanhInterval D 1 31 90
def logBeta:Nat×Nat:=(100197221716410974927221217024550456399569184495778089792165304424618355892334719954467479842265910060303682138763518125308622328648638733924966771381399266668465100907662258993119691902289899712413186404942503443462101029717430486,100197221716410974927221217024550456399569184495778089792165304424618355892334719954467479842265910060303682138763518125308622328648638733924966771381399266668465100907662258993119691902289899712413186404942503443462101029717430670)
theorem logBeta_exact : logBetaCalc=logBeta:=by decide +kernel
def logTwoCalc:Nat×Nat:=atanhInterval D 1 3 272
def logTwo:Nat×Nat:=(1076123538446541333968489415169508432842224177958106255750164252522041785147201710082978113221671954702078954257097489908144997250800824807918110090822149185963696392723534394238453863706452940795345033951805530581513038384565057120,1076123538446541333968489415169508432842224177958106255750164252522041785147201710082978113221671954702078954257097489908144997250800824807918110090822149185963696392723534394238453863706452940795345033951805530581513038384565057668)
theorem logTwo_exact : logTwoCalc=logTwo:=by decide +kernel

def periodInterval (z o:Nat):Nat×Nat:=
  let p:=15^z
  let q:=16^(z+o)
  let r:=prec/(4*o+z/11)+2
  let I:=negLogInterval D (D*p/q) (ceilDiv (D*p) q) r
  (I.1*D/logBeta.2,ceilDiv (I.2*D) logBeta.1)

def periodTypes (T:Nat):List (Nat×Nat):=
  (List.range (T/4+1)).flatMap fun o=>
    ((List.range (11*T+1)).filter (fun z=>decide (0<z ∧ 0<o ∧ (16:Nat)^(z+o)≤2^T*15^z))).map fun z=>(z,o)

def cfApprox (P Q:Nat):Bool:=
  decide (0<Q ∧ Nat.gcd P Q=1 ∧
    (Int.natAbs (((4*logTwo.1*Q:Nat):Int)-((P*logBeta.2:Nat):Int)))*Q≤logBeta.2 ∧
    (Int.natAbs (((4*logTwo.2*Q:Nat):Int)-((P*logBeta.1:Nat):Int)))*Q≤logBeta.1)

def cfHomCheck (M E P Q:Nat):Bool:=cfApprox P Q && decide (2*M≤Q ∧ 2*Q≤2^E)

structure ResRow where
  z:Nat
  o:Nat
  lo:Nat
  hi:Nat
  deriving DecidableEq

def resValid (T Q:Nat) (r:ResRow):Bool:=
  let I:=periodInterval r.z r.o
  let a:=Q*I.1
  let b:=Q*I.2
  decide (0<r.z ∧ 0<r.o ∧ r.z≤11*T ∧ r.o≤T/4 ∧ a/D=b/D ∧ r.lo=a%D ∧ r.hi=b%D)

def resRange (g:Nat) (r:ResRow):Bool:=decide (g≤r.lo ∧ r.lo≤r.hi ∧ r.hi+g≤D)

def adjacentResGap (g:Nat):List ResRow→Bool
  | []=>true
  | [_]=>true
  | a::b::R=>decide (a.hi+g≤b.lo) && adjacentResGap g (b::R)

def mask : List Nat→Nat
  | []=>0
  | i::I=>(2^i) ||| mask I

theorem mask_bit (I:List Nat) (j:Nat): (mask I).testBit j=true ↔ j∈I := by
  induction I with
  | nil=>simp [mask]
  | cons a I ih=>
    simp only [mask,Nat.testBit_or,Nat.testBit_two_pow,Bool.or_eq_true,decide_eq_true_eq,ih,List.mem_cons]
    exact ⟨fun H=>H.elim (fun E=>Or.inl E.symm) Or.inr,fun H=>H.elim (fun E=>Or.inl E.symm) Or.inr⟩

theorem mask_cover (A B:List Nat) (H:mask A=mask B):∀ i∈A,i∈B:=by
  intro i hi
  apply (mask_bit B i).mp
  rw [←H]
  exact (mask_bit A i).mpr hi

def tagId (T z o:Nat):Nat:=o*(11*T+1)+z

theorem tagId_injective (T z o x y:Nat) (hz:z≤11*T) (hx:x≤11*T)
    (H:tagId T z o=tagId T x y):z=x ∧ o=y:=by
  have Hp:0<11*T+1:=by omega
  have hz':z<11*T+1:=by omega
  have hx':x<11*T+1:=by omega
  have E:=congrArg (fun k=>k%(11*T+1)) H
  have F: z=x:=by
    unfold tagId at E
    simpa [Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hz',Nat.mod_eq_of_lt hx'] using E
  subst x
  unfold tagId at H
  have G:o*(11*T+1)=y*(11*T+1):=Nat.add_right_cancel H
  exact ⟨rfl,Nat.eq_of_mul_eq_mul_right Hp G⟩

def rowMask (T:Nat) (R:List ResRow):Nat:=mask (R.map fun r=>tagId T r.z r.o)
def expectedMask (T:Nat):Nat:=mask ((periodTypes T).map fun c=>tagId T c.1 c.2)

theorem row_coverage (T Q:Nat) (R:List ResRow) (H:rowMask T R=expectedMask T)
    (HV:∀ r∈R,resValid T Q r=true) (z o:Nat) (HC:(z,o)∈periodTypes T) :
    ∃ r∈R,r.z=z ∧ r.o=o := by
  have Htag:tagId T z o∈(periodTypes T).map fun c=>tagId T c.1 c.2:=List.mem_map.mpr ⟨(z,o),HC,rfl⟩
  have E:=mask_cover _ _ H.symm _ Htag
  obtain ⟨r,hr,Hid⟩:=List.mem_map.mp E
  have F:=of_decide_eq_true (HV r hr)
  have Hzr:r.z≤11*T:=F.2.2.1
  have HZ:z≤11*T:=by
    unfold periodTypes at HC
    obtain ⟨o',ho',HC⟩:=List.mem_flatMap.mp HC
    obtain ⟨z',hz',Heq⟩:=List.mem_map.mp HC
    have E:=Prod.mk.inj Heq
    have Hcap:=List.mem_range.mp (List.mem_filter.mp hz').1
    omega
  have P:=tagId_injective T r.z r.o z o Hzr HZ Hid
  exact ⟨r,hr,P⟩
end RiisDyadicNumeric
#print axioms RiisDyadicNumeric.mask_cover
#print axioms RiisDyadicNumeric.row_coverage

namespace RiisDyadicNumeric
theorem cfHom0_exact : cfHomCheck 50000000000000000000000000000000000000000000000002 168 4307582409533241789769671778773683906686339625873773 100269108129715689493809301693718892687406318494706=true := by decide +kernel
#print axioms cfHom0_exact
theorem cfHom1_exact : cfHomCheck 5221 16 832526 19379=true := by decide +kernel
#print axioms cfHom1_exact
theorem cfHom2_exact : cfHomCheck 1609 14 232157 5404=true := by decide +kernel
#print axioms cfHom2_exact
theorem cfHom3_exact : cfHomCheck 942 13 96102 2237=true := by decide +kernel
#print axioms cfHom3_exact
theorem cfHom4_exact : cfHomCheck 921 13 96102 2237=true := by decide +kernel
#print axioms cfHom4_exact
theorem logBeta_pos_exact : 0<logBeta.1 := by decide +kernel
end RiisDyadicNumeric
#print axioms RiisDyadicNumeric.logBeta_exact
#print axioms RiisDyadicNumeric.logTwo_exact
