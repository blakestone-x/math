import BranchProfile
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Tactic.Group

namespace TreeNormalized
open TreeProfile Matrix Finset
open scoped BigOperators
noncomputable section
attribute [local instance] Classical.propDecidable

def Group (K:Type*) [Field K] :=
  Multiplicative ℤ × Kˣ × Kˣ × Multiplicative K

instance (K:Type*) [Field K] : CommGroup (Group K) := by unfold Group; infer_instance

def Valid (K:Type*) [Field K] :=
  {b:TreeProfile.Branch K // branchF0 b≠0 ∧ branchF1 b≠0}

def raw {K:Type*} [Field K] (b:Valid K) : Group K :=
  (Multiplicative.ofAdd (if b.1.survivingRoot.isSome then 1 else 0),
    Units.mk0 (branchF0 b.1) b.2.1,
    Units.mk0 (branchF1 b.1) b.2.2,
    Multiplicative.ofAdd (branchB b.1 / branchF1 b.1))

def normalized {K:Type*} [Field K] (base:Group K) (b:Valid K) : Group K :=
  raw b/base

def rawProduct {K:Type*} [Field K] (bs:List (Valid K)) : Group K :=
  (bs.map raw).prod

def normProduct {K:Type*} [Field K] (base:Group K) (bs:List (Valid K)) : Group K :=
  (bs.map (normalized base)).prod

theorem normalized_base {K:Type*} [Field K] (base:Group K) (b:Valid K) (h:raw b=base) :
    normalized base b=1 := by simp [normalized,h]

theorem raw_restored {K:Type*} [Field K] (base:Group K) (bs:List (Valid K)) :
    normProduct base bs*base^bs.length=rawProduct bs := by
  induction bs with
  | nil=>simp [normProduct,rawProduct]
  | cons b bs ih=>
    change (normalized base b*normProduct base bs)*base^(bs.length+1)=raw b*rawProduct bs
    rw [pow_succ]
    unfold normalized
    calc
      _ = (raw b/base*base)*(normProduct base bs*base^bs.length) := by ac_rfl
      _ = raw b*(normProduct base bs*base^bs.length) := by simp
      _ = _ := by rw [ih]

def eta {K:Type*} [Field K] (g:Group K) : ℤ := Multiplicative.toAdd g.1

def det0 {K:Type*} [Field K] (g:Group K) : K := g.2.1.val

def det1 {K:Type*} [Field K] (g:Group K) : K := g.2.2.1.val

def ratioB {K:Type*} [Field K] (g:Group K) : K := Multiplicative.toAdd g.2.2.2

theorem eta_mul {K:Type*} [Field K] (g h:Group K) : eta (g*h)=eta g+eta h := rfl
theorem det0_mul {K:Type*} [Field K] (g h:Group K) : det0 (g*h)=det0 g*det0 h := rfl
theorem det1_mul {K:Type*} [Field K] (g h:Group K) : det1 (g*h)=det1 g*det1 h := rfl
theorem ratioB_mul {K:Type*} [Field K] (g h:Group K) : ratioB (g*h)=ratioB g+ratioB h := rfl

theorem rawProduct_eta {K:Type*} [Field K] (bs:List (Valid K)) :
    eta (rawProduct bs)=(survivingCount (bs.map Subtype.val):ℤ) := by
  induction bs with
  | nil=>rfl
  | cons b bs ih=>
    change eta (raw b*rawProduct bs)=_
    rw [eta_mul,ih]
    change (if b.1.survivingRoot.isSome then (1:ℤ) else 0)+(survivingCount (bs.map Subtype.val):ℤ)=
      (survivingCount (b.1::bs.map Subtype.val):ℤ)
    unfold survivingCount
    rw [List.filter_cons]
    by_cases h:b.1.survivingRoot.isSome <;> simp [h,add_comm]

theorem rawProduct_det0 {K:Type*} [Field K] (bs:List (Valid K)) :
    det0 (rawProduct bs)=((bs.map Subtype.val).map branchF0).prod := by
  induction bs with
  | nil=>rfl
  | cons b bs ih=>
    change det0 (raw b*rawProduct bs)=_
    rw [det0_mul,ih]
    rfl

theorem rawProduct_det1 {K:Type*} [Field K] (bs:List (Valid K)) :
    det1 (rawProduct bs)=((bs.map Subtype.val).map branchF1).prod := by
  induction bs with
  | nil=>rfl
  | cons b bs ih=>
    change det1 (raw b*rawProduct bs)=_
    rw [det1_mul,ih]
    rfl

theorem rawProduct_ratioB {K:Type*} [Field K] (bs:List (Valid K)) :
    ratioB (rawProduct bs)=((bs.map Subtype.val).map (fun b=>branchB b/branchF1 b)).sum := by
  induction bs with
  | nil=>rfl
  | cons b bs ih=>
    change ratioB (raw b*rawProduct bs)=_
    rw [ratioB_mul,ih]
    rfl

def RawOutput (K:Type*) := ℤ × K × K × K

def rootAlive {K:Type*} [Field K] (x:ℕ→K) (z:K) (g:Group K) : RawOutput K :=
  (1,det1 g*(x (Int.toNat (eta g))-z^2*ratioB g),
    det1 g*(x (Int.toNat (eta g)+1)-z^2*ratioB g),det1 g)

def rootDeleted {K:Type*} [Field K] (g:Group K) : RawOutput K :=
  (0,det0 g,det0 g,0)

def rootReadAlive {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (n:ℕ) (g:Group K) :=
  rootAlive x z (g*base^n)

def rootReadDeleted {K:Type*} [Field K] (base:Group K) (n:ℕ) (g:Group K) :=
  rootDeleted (g*base^n)

theorem rootReadAlive_actual {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (bs:List (Valid K)) :
    rootReadAlive x z base bs.length (normProduct base bs) =
      (1,(assembledMatrix x z 0 (bs.map Subtype.val)).det,
        (assembledMatrix x z 1 (bs.map Subtype.val)).det,
        (forestMatrix ((bs.map Subtype.val).map (branchAttached z))).det) := by
  have hn:∀b∈bs.map Subtype.val,branchF1 b≠0 := by
    intro b hb
    obtain ⟨c,hc,rfl⟩:=List.mem_map.mp hb
    exact c.2.2
  unfold rootReadAlive rootAlive
  rw [raw_restored,rawProduct_eta,Int.toNat_natCast,rawProduct_det1,rawProduct_ratioB]
  rw [assembled_det _ _ _ _ hn,assembled_det _ _ _ _ hn,branchBoundary_det]
  simp

theorem rootReadDeleted_actual {K:Type*} [Field K] (base:Group K) (bs:List (Valid K)) :
    rootReadDeleted base bs.length (normProduct base bs) =
      (0,(rootRemovedMatrix (bs.map Subtype.val)).det,
        (rootRemovedMatrix (bs.map Subtype.val)).det,0) := by
  unfold rootReadDeleted rootDeleted
  rw [raw_restored,rawProduct_det0,branchRemoved_det]

theorem group_readout_preserves_det {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K)
    (bs cs:List (Valid K)) (hN:bs.length=cs.length)
    (h: normProduct base bs=normProduct base cs) :
    (assembledMatrix x z 0 (bs.map Subtype.val)).det=(assembledMatrix x z 0 (cs.map Subtype.val)).det ∧
    (assembledMatrix x z 1 (bs.map Subtype.val)).det=(assembledMatrix x z 1 (cs.map Subtype.val)).det ∧
    (forestMatrix ((bs.map Subtype.val).map (branchAttached z))).det=
      (forestMatrix ((cs.map Subtype.val).map (branchAttached z))).det ∧
    (rootRemovedMatrix (bs.map Subtype.val)).det=(rootRemovedMatrix (cs.map Subtype.val)).det := by
  have ha : rootReadAlive x z base bs.length (normProduct base bs) =
      rootReadAlive x z base cs.length (normProduct base cs) := by rw [hN,h]
  have hd : rootReadDeleted base bs.length (normProduct base bs) =
      rootReadDeleted base cs.length (normProduct base cs) := by rw [hN,h]
  rw [rootReadAlive_actual,rootReadAlive_actual] at ha
  rw [rootReadDeleted_actual,rootReadDeleted_actual] at hd
  exact ⟨congrArg (fun g:RawOutput K=>g.2.1) ha,
    congrArg (fun g:RawOutput K=>g.2.2.1) ha,
    congrArg (fun g:RawOutput K=>g.2.2.2) ha,
    congrArg (fun g:RawOutput K=>g.2.1) hd⟩

#print axioms normalized_base
#print axioms raw_restored
#print axioms eta_mul
#print axioms det0_mul
#print axioms det1_mul
#print axioms ratioB_mul
#print axioms rawProduct_eta
#print axioms rawProduct_det0
#print axioms rawProduct_det1
#print axioms rawProduct_ratioB
#print axioms rootReadAlive_actual
#print axioms rootReadDeleted_actual
#print axioms group_readout_preserves_det

theorem normalized_coordinates {K:Type*} [Field K] (base:Group K) (b:Valid K) :
    eta (normalized base b) = (if b.1.survivingRoot.isSome then 1 else 0)-eta base ∧
    det0 (normalized base b)=branchF0 b.1/det0 base ∧
    det1 (normalized base b)=branchF1 b.1/det1 base ∧
    ratioB (normalized base b)=branchB b.1/branchF1 b.1-ratioB base := by
  refine ⟨rfl,?_,?_,rfl⟩
  · change ((Units.mk0 (branchF0 b.1) b.2.1 / base.2.1:Kˣ):K)=_
    simp [det0]
  · change ((Units.mk0 (branchF1 b.1) b.2.2 / base.2.2.1:Kˣ):K)=_
    simp [det1]

instance (K:Type*) [Field K] : CommMonoid (RawOutput K) := by unfold RawOutput; infer_instance

def actualOutput {K:Type*} [Field K] (b:Valid K) : RawOutput K :=
  (if b.1.survivingRoot.isSome then 1 else 0,branchF0 b.1,branchF1 b.1,branchB b.1)

def rawOfOutput {K:Type*} [Field K] (r:RawOutput K) : Group K :=
  if h0:r.2.1≠0 then
    if h1:r.2.2.1≠0 then (Multiplicative.ofAdd r.1,Units.mk0 r.2.1 h0,Units.mk0 r.2.2.1 h1,
      Multiplicative.ofAdd (r.2.2.2/r.2.2.1))
    else 1
  else 1

theorem rawOfOutput_valid {K:Type*} [Field K] (b:Valid K) :
    rawOfOutput (actualOutput b)=raw b := by
  unfold rawOfOutput actualOutput raw
  rw [dif_pos b.2.1,dif_pos b.2.2]

def normOfOutput {K:Type*} [Field K] (base:Group K) (r:RawOutput K) : Group K :=
  rawOfOutput r/base

theorem normOfOutput_valid {K:Type*} [Field K] (base:Group K) (b:Valid K) :
    normOfOutput base (actualOutput b)=normalized base b := by
  unfold normOfOutput normalized
  rw [rawOfOutput_valid]

def firstBase {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (M:ℕ) : Group K :=
  rawOfOutput (rootReadAlive x z base M 1)

def firstReadAlive {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (M:ℕ) (g:Group K) : Group K :=
  normOfOutput (firstBase x z base M) (rootReadAlive x z base M g)

def firstReadDeleted {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (M:ℕ) (g:Group K) : Group K :=
  normOfOutput (firstBase x z base M) (rootReadDeleted base M g)

theorem firstReadAlive_one {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K) (M:ℕ) :
    firstReadAlive x z base M 1=1 := by
  unfold firstReadAlive normOfOutput firstBase
  simp

theorem firstReadAlive_actual {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K)
    (bs:List (Valid K)) (b:Valid K)
    (h:actualOutput b=(1,(assembledMatrix x z 0 (bs.map Subtype.val)).det,
        (assembledMatrix x z 1 (bs.map Subtype.val)).det,
        (forestMatrix ((bs.map Subtype.val).map (branchAttached z))).det)) :
    firstReadAlive x z base bs.length (normProduct base bs)=normalized (firstBase x z base bs.length) b := by
  unfold firstReadAlive
  rw [rootReadAlive_actual,←h,normOfOutput_valid]

theorem firstReadDeleted_actual {K:Type*} [Field K] (x:ℕ→K) (z:K) (base:Group K)
    (bs:List (Valid K)) (b:Valid K)
    (h:actualOutput b=(0,(rootRemovedMatrix (bs.map Subtype.val)).det,
        (rootRemovedMatrix (bs.map Subtype.val)).det,0)) :
    firstReadDeleted x z base bs.length (normProduct base bs)=normalized (firstBase x z base bs.length) b := by
  unfold firstReadDeleted
  rw [rootReadDeleted_actual,←h,normOfOutput_valid]

#print axioms normalized_coordinates
#print axioms rawOfOutput_valid
#print axioms normOfOutput_valid
#print axioms firstReadAlive_one
#print axioms firstReadAlive_actual
#print axioms firstReadDeleted_actual

end
end TreeNormalized
