import Zeiner.Lattice
namespace Zeiner

def residue : L →+ (ZMod 3×ZMod 5) where
  toFun x := ((x.1 0:ZMod 3),(x.1 0:ZMod 5))
  map_zero' := by simp
  map_add' x y := by ext <;> simp

theorem residue_surjective : Function.Surjective residue := by
  rintro ⟨u,v⟩
  let n : ℤ := 10*(u.val:ℤ)+6*(v.val:ℤ)
  let x : Z4 := fun _=>n
  refine ⟨⟨x,(mem_L x).mpr ⟨rfl,rfl,rfl,rfl⟩⟩,?_⟩
  change ((n:ZMod 3),(n:ZMod 5))=(u,v)
  fin_cases u <;> fin_cases v <;> decide

def localSub (p : ℕ) (b : Bool) : AddSubgroup (ZMod p) :=
  if b then ⊥ else ⊤

def localProduct (e : Sign) : AddSubgroup (ZMod 3×ZMod 5) :=
  (localSub 3 (active3 e)).prod (localSub 5 (active5 e))

theorem localSub_mem (p : ℕ) (b : Bool) (x : ZMod p) :
    x∈localSub p b ↔ b=false ∨ x=0 := by
  cases b <;> simp [localSub]

theorem CSL_preimage (e : Sign) :
    (CSL e).addSubgroupOf L=(localProduct e).comap residue := by
  ext x
  change ((x:Z4)∈CSL e) ↔ residue x∈localProduct e
  rw [CSL_membership]
  change (x.1∈L ∧ (active3 e=false ∨ (x.1 0:ZMod 3)=0) ∧
    (active5 e=false ∨ (x.1 0:ZMod 5)=0)) ↔
    (x.1 0:ZMod 3)∈localSub 3 (active3 e) ∧ (x.1 0:ZMod 5)∈localSub 5 (active5 e)
  simp [x.property,localSub_mem]

noncomputable def cIndex (e : Sign) : ℕ := (CSL e).relIndex L

theorem local_index (p : ℕ) (h : 0<p) (b : Bool) :
    (localSub p b).index=if b then p else 1 := by
  letI : NeZero p := ⟨Nat.ne_of_gt h⟩
  cases b <;> simp [localSub,AddSubgroup.index_bot,Nat.card_eq_fintype_card,ZMod.card]

theorem actual_index (e : Sign) :
    cIndex e=(if active3 e then 3 else 1)*(if active5 e then 5 else 1) := by
  unfold cIndex AddSubgroup.relIndex
  rw [CSL_preimage,AddSubgroup.index_comap_of_surjective _ residue_surjective]
  rw [localProduct,AddSubgroup.index_prod,local_index _ (by decide),local_index _ (by decide)]

theorem CSL_eq_of_activity (e f : Sign) (h3 : active3 e=active3 f) (h5 : active5 e=active5 f) :
    CSL e=CSL f := by
  ext x
  simp [CSL_membership,h3,h5]

theorem index_eq_iff_activity (e f : Sign) :
    cIndex e=cIndex f ↔ active3 e=active3 f ∧ active5 e=active5 f := by
  rw [actual_index,actual_index]
  cases active3 e <;> cases active5 e <;> cases active3 f <;> cases active5 f <;> decide

theorem CSL_eq_iff_activity (e f : Sign) :
    CSL e=CSL f ↔ active3 e=active3 f ∧ active5 e=active5 f := by
  constructor
  · intro h
    exact (index_eq_iff_activity e f).mp (congrArg (fun H : AddSubgroup Z4=>H.relIndex L) h)
  · rintro ⟨h3,h5⟩
    exact CSL_eq_of_activity e f h3 h5

theorem actual_point_group (e : Sign) : CSL e=L ↔ ∀ i,e i=e 0 := by
  have h0 : CSL (fun _=>false)=L := by ext x; simp [CSL_membership,active3,active5]
  rw [← h0,CSL_eq_iff_activity]
  change (active3 e=false ∧ active5 e=false) ↔ _
  simp only [active3,active5,Bool.or_eq_false_iff,bne_eq_false_iff_eq]
  constructor
  · rintro ⟨⟨h1,h2⟩,_,h3⟩ i
    fin_cases i <;> simp_all
  · intro h
    exact ⟨⟨(h 1).symm,(h 2).symm⟩,(h 1).symm,(h 3).symm⟩

end Zeiner

#print axioms Zeiner.residue_surjective
#print axioms Zeiner.localSub_mem
#print axioms Zeiner.CSL_preimage
#print axioms Zeiner.local_index
#print axioms Zeiner.actual_index
#print axioms Zeiner.CSL_eq_of_activity
#print axioms Zeiner.index_eq_iff_activity
#print axioms Zeiner.CSL_eq_iff_activity
#print axioms Zeiner.actual_point_group
