import Top
import Mathlib.Data.Fintype.WithTopBot
import Mathlib.Order.WithBot
namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingOld : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingOption : CommRing (E (V (WithBot I))) where
  __ := (inferInstance : Ring (E (V (WithBot I))))
  mul_comm := fun x y => (all_commute x y).eq

def pad : V I →ₗ[ZMod 2] V (WithBot I) where
  toFun v i := match i with
    | ⊥ => 0
    | (j:I) => v j
  map_add' x y := by ext i; cases i <;> simp
  map_smul' c x := by ext i; cases i <;> simp

omit [Fintype I] [LinearOrder I] in
theorem pad_unit (i : I) : pad (unitVec i)=unitVec (i : WithBot I) := by
  ext j
  cases j <;> simp [pad,unitVec,Pi.single_apply]

def extPad : E (V I) →ₐ[ZMod 2] E (V (WithBot I)) := ExteriorAlgebra.map pad

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem extPad_wedge (v : V I) : extPad (wedge v)=wedge (pad v) := by
  exact ExteriorAlgebra.map_apply_ι pad v

theorem extPad_basis (S : Finset I) : extPad (extBasis S)=extBasis (S.image (fun i : I => (i : WithBot I))) := by
  rw [basis_monomial,basis_monomial,map_prod,Finset.prod_image]
  · apply Finset.prod_congr rfl
    intro i hi
    rw [extPad_wedge,pad_unit]
  · exact WithBot.coe_injective.injOn

theorem wedge_none_basis : wedge (unitVec (⊥ : WithBot I))=extBasis {⊥} := by
  simp [basis_monomial]

def liftTop : E (V I) →ₗ[ZMod 2] ZMod 2 :=
  (topCoeff : E (V (WithBot I)) →ₗ[ZMod 2] ZMod 2).comp
    (((Algebra.lmul (ZMod 2) (E (V (WithBot I)))) (wedge (unitVec (⊥ : WithBot I)))).comp extPad.toLinearMap)

theorem liftTop_eq : (liftTop : E (V I) →ₗ[ZMod 2] ZMod 2)=topCoeff := by
  apply Module.Basis.ext (extBasis (I:=I))
  intro S
  change topCoeff (wedge (unitVec (⊥:WithBot I))*extPad (extBasis S))=_
  rw [wedge_none_basis,extPad_basis,basis_monomial_mul,if_pos,topCoeff_basis,topCoeff_basis]
  · have h : ({⊥}∪S.image (fun i : I => (i : WithBot I)) : Finset (WithBot I))=Finset.univ ↔ S=Finset.univ := by
      constructor
      · intro he
        ext i
        have hh : (i : WithBot I) ∈ ({⊥}∪S.image (fun i : I => (i : WithBot I)) : Finset (WithBot I)) := he ▸ Finset.mem_univ _
        simpa using hh
      · intro he
        subst S
        ext i
        cases i <;> simp
    by_cases hS : S=Finset.univ
    · rw [if_pos (h.mpr hS),if_pos hS]
    · rw [if_neg (h.not.mpr hS),if_neg hS]
  · simp

def zeroExtend (A : Matrix I I (ZMod 2)) : Matrix (WithBot I) (WithBot I) (ZMod 2)
  | (i:I),(j:I)=>A i j
  | _,_=>0

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem zeroExtend_symm (A : Matrix I I (ZMod 2)) (h : Aᵀ=A) : (zeroExtend A)ᵀ=zeroExtend A := by
  ext i j
  cases i <;> cases j <;> simp [zeroExtend]
  exact congrArg (fun M : Matrix I I (ZMod 2)=>M _ _) h

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem zeroExtend_diag (A : Matrix I I (ZMod 2)) (h : ∀i,A i i=0) : ∀i,(zeroExtend A) i i=0 := by
  intro i
  cases i <;> simp [zeroExtend,h]

theorem extPad_gaussian (A : Matrix I I (ZMod 2)) : extPad (Gaussian A)=Gaussian (zeroExtend A) := by
  unfold Gaussian
  rw [map_prod]
  let old := (pairSet : Finset (I×I)).image (fun p : I×I=>((p.1 : WithBot I),(p.2 : WithBot I)))
  have hsub : old ⊆ (pairSet : Finset (WithBot I×WithBot I)) := by
    intro p hp
    obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hp
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,WithBot.coe_lt_coe.mpr (Finset.mem_filter.mp hq).2⟩
  rw [←Finset.prod_subset hsub]
  · unfold old
    rw [Finset.prod_image]
    · apply Finset.prod_congr rfl
      intro p hp
      simp [pairWedge,extPad_wedge,pad_unit,zeroExtend,AlgHom.commutes]
    · intro p hp q hq he
      exact Prod.ext (WithBot.coe_injective (congrArg Prod.fst he)) (WithBot.coe_injective (congrArg Prod.snd he))
  · intro p hp hn
    obtain ⟨i,j⟩:=p
    cases i <;> cases j
    · simp [zeroExtend]
    · simp [zeroExtend]
    · simp [zeroExtend]
    · exfalso
      apply hn
      exact Finset.mem_image.mpr ⟨(_, _),Finset.mem_filter.mpr ⟨Finset.mem_univ _,WithBot.coe_lt_coe.mp (Finset.mem_filter.mp hp).2⟩,rfl⟩

def bordered (A : Matrix I I (ZMod 2)) (s : V I) : Matrix (WithBot I) (WithBot I) (ZMod 2) :=
  zeroExtend A + rankTwo (unitVec (⊥ : WithBot I)) (pad s)

omit [Fintype I] [LinearOrder I] in
theorem bordered_symm (A : Matrix I I (ZMod 2)) (hs : Aᵀ=A) (s : V I) : (bordered A s)ᵀ=bordered A s := by
  rw [bordered,Matrix.transpose_add,zeroExtend_symm A hs]
  congr 1
  ext i j
  simp [rankTwo]
  ring

omit [Fintype I] [LinearOrder I] in
theorem bordered_diag (A : Matrix I I (ZMod 2)) (hz : ∀i,A i i=0) (s : V I) : ∀i,bordered A s i i=0 := by
  intro i
  simp [bordered,zeroExtend_diag A hz,rankTwo]
  rw [mul_comm (pad s i),CharTwo.add_self_eq_zero]

def bareTopOption : E (V I) →ₗ[ZMod 2] ZMod 2 :=
  (topCoeff : E (V (WithBot I)) →ₗ[ZMod 2] ZMod 2).comp extPad.toLinearMap

theorem bareTopOption_zero : (bareTopOption : E (V I) →ₗ[ZMod 2] ZMod 2)=0 := by
  apply Module.Basis.ext (extBasis (I:=I))
  intro S
  change topCoeff (extPad (extBasis S))=0
  rw [extPad_basis,topCoeff_basis,if_neg]
  intro h
  have hh : (⊥:WithBot I)∈S.image (fun i : I => (i : WithBot I)) := h ▸ Finset.mem_univ _
  simp at hh

theorem Gaussian_bordered_top (A : Matrix I I (ZMod 2)) (ha : Aᵀ=A) (hz : ∀i,A i i=0) (s : V I) :
    (bordered A s).det = topCoeff (wedge s*Gaussian A) := by
  rw [←Gaussian_top_det _ (bordered_symm A ha s) (bordered_diag A hz s),bordered,Gaussian_add,Gaussian_rankTwo,←extPad_gaussian]
  rw [mul_add,mul_one,map_add]
  have hh : topCoeff (extPad (Gaussian A))=0 := by
    exact congrArg (fun f : E (V I) →ₗ[ZMod 2] ZMod 2 =>f (Gaussian A)) bareTopOption_zero
  rw [hh,zero_add]
  have he : extPad (Gaussian A)*(wedge (unitVec (⊥:WithBot I))*wedge (pad s)) =
      wedge (unitVec (⊥:WithBot I))*extPad (wedge s*Gaussian A) := by
    rw [map_mul,extPad_wedge]
    ring
  rw [he]
  change liftTop (wedge s*Gaussian A)=_
  rw [liftTop_eq]
end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingMandatoryOld : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
local instance extCommRingMandatoryNew : CommRing (E (V (WithBot I))) where
  __ := (inferInstance : Ring (E (V (WithBot I))))
  mul_comm := fun x y => (all_commute x y).eq

theorem border_eliminate_factor (A : Matrix I I (ZMod 2)) (s : V I) (x : E (V I)) :
    topCoeff (extPad x * Gaussian (bordered A s))=topCoeff (x*wedge s*Gaussian A) := by
  rw [bordered,Gaussian_add,Gaussian_rankTwo,←extPad_gaussian]
  have he : extPad x*(extPad (Gaussian A)*(1+wedge (unitVec (⊥:WithBot I))*wedge (pad s))) =
      extPad (x*Gaussian A) + wedge (unitVec (⊥:WithBot I))*extPad (x*wedge s*Gaussian A) := by
    rw [map_mul,map_mul,map_mul,extPad_wedge]
    ring
  rw [he,map_add]
  have h : topCoeff (extPad (x*Gaussian A))=0 :=
    congrArg (fun f : E (V I) →ₗ[ZMod 2] ZMod 2=>f (x*Gaussian A)) bareTopOption_zero
  rw [h,zero_add]
  change liftTop (x*wedge s*Gaussian A)=_
  rw [liftTop_eq]

theorem border_eliminate_list (A : Matrix I I (ZMod 2)) (s : V I) (L : List (V I)) :
    topCoeff (((L.map (fun v=>wedge (pad v))).prod) * Gaussian (bordered A s))=
      topCoeff (((L.map (fun v=>wedge v)).prod)*wedge s*Gaussian A) := by
  have h : extPad ((L.map fun v=>wedge v).prod)=
      (L.map fun v=>wedge (pad v)).prod := by
    induction L with
    | nil => simp
    | cons v L ih => simp [extPad_wedge,ih]
  rw [←h,border_eliminate_factor]

end
end DegreeParity

namespace DegreeParity
noncomputable section
open scoped BigOperators
open Matrix
open Classical
universe u
structure BorderState where
  I : Type u
  fin : Fintype I
  ord : LinearOrder I
  A : Matrix I I (ZMod 2)
  L : List (V I)

def BorderState.value (s : BorderState) : ZMod 2 := by
  letI := s.fin
  letI := s.ord
  exact topCoeff ((s.L.map fun v=>wedge v).prod*Gaussian s.A)

def BorderState.valid (s : BorderState) : Prop := by
  letI := s.fin
  exact s.Aᵀ=s.A ∧ ∀i,s.A i i=0

def BorderState.step (s : BorderState) : BorderState := by
  letI := s.fin
  letI := s.ord
  exact match s.L with
  | [] => s
  | v :: L =>
    { I := WithBot s.I
      fin := inferInstance
      ord := inferInstance
      A := bordered s.A v
      L := L.map pad }

theorem BorderState.step_value (s : BorderState) : s.step.value=s.value := by
  letI := s.fin
  letI := s.ord
  unfold BorderState.step
  split
  · rfl
  · rename_i v L hL
    unfold BorderState.value
    simp only [hL,List.map_cons,List.prod_cons,List.map_map]
    change topCoeff ((L.map fun w=>wedge (pad w)).prod*Gaussian (bordered s.A v))=_
    rw [border_eliminate_list, (all_commute (wedge v) ((L.map fun v=>wedge v).prod)).eq]

theorem BorderState.step_valid (s : BorderState) (h : s.valid) : s.step.valid := by
  letI := s.fin
  letI := s.ord
  unfold BorderState.step
  split
  · exact h
  · exact ⟨bordered_symm _ h.1 _,bordered_diag _ h.2 _⟩

theorem BorderState.step_length (s : BorderState) : s.step.L.length=s.L.length-1 := by
  unfold BorderState.step
  split <;> simp_all

theorem BorderState.step_card (s : BorderState) (h : s.L≠[]) :
    @Fintype.card s.step.I s.step.fin = @Fintype.card s.I s.fin +1 := by
  letI := s.fin
  letI := s.ord
  unfold BorderState.step
  split
  · contradiction
  · change Fintype.card (Option s.I)=Fintype.card s.I+1
    exact Fintype.card_option

def BorderState.run (s : BorderState) (n : ℕ) : BorderState :=
  Nat.rec s (fun _ t=>t.step) n

theorem BorderState.run_value (s : BorderState) (n : ℕ) : (s.run n).value=s.value := by
  induction n with
  | zero => rfl
  | succ n ih => exact ((s.run n).step_value).trans ih

theorem BorderState.run_valid (s : BorderState) (h : s.valid) (n : ℕ) : (s.run n).valid := by
  induction n with
  | zero => exact h
  | succ n ih => exact (s.run n).step_valid ih

theorem BorderState.run_length (s : BorderState) (n : ℕ) : (s.run n).L.length=s.L.length-n := by
  induction n with
  | zero => simp [BorderState.run]
  | succ n ih =>
    change (s.run n).step.L.length=_
    rw [BorderState.step_length,ih]
    omega

theorem BorderState.run_card (s : BorderState) (n : ℕ) (hn : n≤s.L.length) :
    @Fintype.card (s.run n).I (s.run n).fin = @Fintype.card s.I s.fin+n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have hh : (s.run n).L≠[] := by
      intro he
      have hn0 := BorderState.run_length s n
      rw [he,List.length_nil] at hn0
      omega
    change @Fintype.card (s.run n).step.I (s.run n).step.fin=_
    rw [BorderState.step_card _ hh,ih (by omega)]
    omega

theorem BorderState.final_det (s : BorderState) (h : s.valid) :
    (letI := (s.run s.L.length).fin; letI := (s.run s.L.length).ord; (s.run s.L.length).A.det)=s.value := by
  let t := s.run s.L.length
  letI := t.fin
  letI := t.ord
  have hL : t.L=[] := List.length_eq_zero_iff.mp (by simp [t,BorderState.run_length])
  have ht := s.run_valid h s.L.length
  have hv := s.run_value s.L.length
  change t.A.det=s.value
  rw [←hv]
  change t.A.det=t.value
  unfold BorderState.value
  rw [hL]
  simp only [List.map_nil,List.prod_nil,one_mul]
  exact (Gaussian_top_det _ ht.1 ht.2).symm

end
end DegreeParity

namespace DegreeParity
noncomputable section
open Matrix
open scoped BigOperators
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I] [LinearOrder I]
local instance extCommRingFactor : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq

def quadraticMatrix (L : List (V I×V I)) : Matrix I I (ZMod 2) :=
  (L.map fun p=>rankTwo p.1 p.2).sum

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem quadraticMatrix_symm (L : List (V I×V I)) : (quadraticMatrix L)ᵀ=quadraticMatrix L := by
  induction L with
  | nil => simp [quadraticMatrix]
  | cons p L ih =>
    simp only [quadraticMatrix,List.map_cons,List.sum_cons,Matrix.transpose_add] at *
    rw [ih]
    congr 1
    ext i j
    simp [rankTwo]
    ring

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem quadraticMatrix_diag (L : List (V I×V I)) (i : I) : quadraticMatrix L i i=0 := by
  induction L with
  | nil => rfl
  | cons p L ih =>
    simp only [quadraticMatrix,List.map_cons,List.sum_cons,Matrix.add_apply] at *
    rw [ih,add_zero]
    simp [rankTwo]
    rw [mul_comm (p.2 i),CharTwo.add_self_eq_zero]

theorem quadraticMatrix_gaussian (L : List (V I×V I)) :
    Gaussian (quadraticMatrix L)=(L.map fun p=>1+wedge p.1*wedge p.2).prod := by
  induction L with
  | nil => simp [quadraticMatrix,Gaussian_zero]
  | cons p L ih =>
    simp only [quadraticMatrix,List.map_cons,List.sum_cons,Gaussian_add,Gaussian_rankTwo,List.prod_cons] at *
    rw [ih]

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem edgeMatrix_symm (L : List (V I)) : (edgeMatrix L)ᵀ=edgeMatrix L := by
  induction L with
  | nil => simp [edgeMatrix]
  | cons v L ih =>
    simp only [edgeMatrix,Matrix.transpose_add,ih]
    congr 1
    ext i j
    simp [rankTwo]
    ring

omit [Fintype I] [DecidableEq I] [LinearOrder I] in
theorem edgeMatrix_diag (L : List (V I)) (i : I) : edgeMatrix L i i=0 := by
  induction L with
  | nil=>rfl
  | cons v L ih =>
    simp only [edgeMatrix,Matrix.add_apply,ih,add_zero,rankTwo]
    rw [mul_comm (vectorSum L i),CharTwo.add_self_eq_zero]

end
end DegreeParity

namespace DegreeParity
noncomputable section
open Matrix
open scoped BigOperators
open Classical
universe u
variable {I : Type u} [Fintype I] [LinearOrder I]
local instance extCommRingGlobal : CommRing (E (V I)) where
  __ := (inferInstance : Ring (E (V I)))
  mul_comm := fun x y => (all_commute x y).eq
def factorState (M O : List (V I)) (Q : List (V I×V I)) (flag : Bool) : BorderState :=
  { I := I
    fin := inferInstance
    ord := inferInstance
    A := quadraticMatrix Q + edgeMatrix O
    L := if flag then vectorSum O :: M else M }

theorem factorState_valid (M O : List (V I)) (Q : List (V I×V I)) (flag : Bool) :
    (factorState M O Q flag).valid := by
  constructor
  · change (quadraticMatrix Q + edgeMatrix O)ᵀ=_
    rw [Matrix.transpose_add,quadraticMatrix_symm,edgeMatrix_symm]
    rfl
  · intro i
    change (quadraticMatrix Q+edgeMatrix O) i i=0
    simp [quadraticMatrix_diag,edgeMatrix_diag]

theorem factorState_values (M O : List (V I)) (Q : List (V I×V I)) :
    topCoeff ((M.map (fun v=>wedge v)).prod*(O.map (fun v=>1+wedge v)).prod*
      (Q.map (fun p=>1+wedge p.1*wedge p.2)).prod) =
    (factorState M O Q false).value+(factorState M O Q true).value := by
  rw [Gaussian_optional_sequence,←quadraticMatrix_gaussian]
  unfold factorState BorderState.value
  simp only [Bool.false_eq_true,if_false,if_true,List.map_cons,List.prod_cons,Gaussian_add]
  have he : (M.map fun v=>wedge v).prod*((1+wedge (vectorSum O))*Gaussian (edgeMatrix O))*
    Gaussian (quadraticMatrix Q) =
    (M.map fun v=>wedge v).prod*(Gaussian (quadraticMatrix Q)*Gaussian (edgeMatrix O))+
    (wedge (vectorSum O)*(M.map fun v=>wedge v).prod)*(Gaussian (quadraticMatrix Q)*Gaussian (edgeMatrix O)) := by ring
  rw [he,map_add]

def BorderState.detValue (s : BorderState) : ZMod 2 :=
  letI := (s.run s.L.length).fin
  letI := (s.run s.L.length).ord
  (s.run s.L.length).A.det

theorem factorState_determinants (M O : List (V I)) (Q : List (V I×V I)) :
    topCoeff ((M.map (fun v=>wedge v)).prod*(O.map (fun v=>1+wedge v)).prod*
      (Q.map (fun p=>1+wedge p.1*wedge p.2)).prod) =
    (factorState M O Q false).detValue+(factorState M O Q true).detValue := by
  rw [factorState_values]
  unfold BorderState.detValue
  rw [BorderState.final_det _ (factorState_valid M O Q false),BorderState.final_det _ (factorState_valid M O Q true)]

end
end DegreeParity

#print axioms DegreeParity.pad_unit
#print axioms DegreeParity.extPad_wedge
#print axioms DegreeParity.extPad_basis
#print axioms DegreeParity.wedge_none_basis
#print axioms DegreeParity.liftTop_eq
#print axioms DegreeParity.zeroExtend_symm
#print axioms DegreeParity.zeroExtend_diag
#print axioms DegreeParity.extPad_gaussian
#print axioms DegreeParity.bordered_symm
#print axioms DegreeParity.bordered_diag
#print axioms DegreeParity.bareTopOption_zero
#print axioms DegreeParity.Gaussian_bordered_top
#print axioms DegreeParity.border_eliminate_factor
#print axioms DegreeParity.border_eliminate_list
#print axioms DegreeParity.BorderState.step_value
#print axioms DegreeParity.BorderState.step_valid
#print axioms DegreeParity.BorderState.step_length
#print axioms DegreeParity.BorderState.step_card
#print axioms DegreeParity.BorderState.run_value
#print axioms DegreeParity.BorderState.run_valid
#print axioms DegreeParity.BorderState.run_length
#print axioms DegreeParity.BorderState.run_card
#print axioms DegreeParity.BorderState.final_det
#print axioms DegreeParity.quadraticMatrix_symm
#print axioms DegreeParity.quadraticMatrix_diag
#print axioms DegreeParity.quadraticMatrix_gaussian
#print axioms DegreeParity.edgeMatrix_symm
#print axioms DegreeParity.edgeMatrix_diag
#print axioms DegreeParity.factorState_valid
#print axioms DegreeParity.factorState_values
#print axioms DegreeParity.factorState_determinants
