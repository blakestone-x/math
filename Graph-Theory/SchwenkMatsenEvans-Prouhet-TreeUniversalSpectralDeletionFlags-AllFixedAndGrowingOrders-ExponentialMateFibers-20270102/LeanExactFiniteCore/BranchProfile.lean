import TreeBase
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace TreeProfile
open Matrix Finset
open scoped BigOperators
noncomputable section

structure Child (K : Type*) where
  n : ℕ
  mat : Matrix (Fin n) (Fin n) K
  row : Matrix Unit (Fin n) K

def ForestIndex {K : Type*} : List (Child K)→Type
| []=>PEmpty
| c::cs=>Fin c.n⊕ForestIndex cs

instance forestFintype {K : Type*} : (cs : List (Child K))→Fintype (ForestIndex cs)
| []=>inferInstanceAs (Fintype PEmpty)
| c::cs=>by
  letI:=forestFintype cs
  exact inferInstanceAs (Fintype (Fin c.n⊕ForestIndex cs))

instance forestDecEq {K : Type*} : (cs : List (Child K))→DecidableEq (ForestIndex cs)
| []=>inferInstanceAs (DecidableEq PEmpty)
| c::cs=>by
  letI:=forestDecEq cs
  exact inferInstanceAs (DecidableEq (Fin c.n⊕ForestIndex cs))

def forestMatrix {K : Type*} [Zero K] : (cs : List (Child K))→Matrix (ForestIndex cs) (ForestIndex cs) K
| []=>0
| c::cs=>Matrix.fromBlocks c.mat 0 0 (forestMatrix cs)

def concatRow {U V K : Type*} (u : Matrix Unit U K) (v : Matrix Unit V K) : Matrix Unit (U⊕V) K :=
  fun i t=>Sum.elim (u i) (v i) t

def forestRow {K : Type*} [Zero K] : (cs : List (Child K))→Matrix Unit (ForestIndex cs) K
| []=>0
| c::cs=>concatRow c.row (forestRow cs)

def childQuad {K : Type*} [Field K] (c : Child K) : K :=
  (c.row*c.mat⁻¹*c.rowᵀ) () ()

def forestQuad {K : Type*} [Field K] (cs : List (Child K)) : K :=
  (forestRow cs*(forestMatrix cs)⁻¹*(forestRow cs)ᵀ) () ()

theorem concat_quad {U V K : Type*} [CommRing K] [Fintype U] [Fintype V]
    (A : Matrix U U K) (B : Matrix V V K) (u : Matrix Unit U K) (v : Matrix Unit V K) :
    (concatRow u v * Matrix.fromBlocks A 0 0 B * (concatRow u v)ᵀ) () () =
      (u*A*uᵀ) () ()+(v*B*vᵀ) () () := by
  simp [Matrix.mul_apply,Fintype.sum_sum_type,concatRow,Matrix.transpose_apply]

theorem forest_det {K : Type*} [CommRing K] (cs : List (Child K)) :
    (forestMatrix cs).det=(cs.map (fun c=>c.mat.det)).prod := by
  induction cs with
  | nil =>
    haveI : IsEmpty (ForestIndex ([]:List (Child K))) := inferInstanceAs (IsEmpty PEmpty)
    exact Matrix.det_isEmpty
  | cons c cs ih =>
    calc
      _ = c.mat.det*(forestMatrix cs).det := Matrix.det_fromBlocks_zero₂₁ _ _ _
      _ = _ := by rw [ih]; rfl

theorem forest_det_nonzero {K : Type*} [Field K] (cs : List (Child K)) (h:∀c∈cs,c.mat.det≠0) :
    (forestMatrix cs).det≠0 := by
  rw [forest_det]
  induction cs with
  | nil=>simp
  | cons c cs ih=>
    change c.mat.det*(cs.map (fun c=>c.mat.det)).prod≠0
    exact mul_ne_zero (h c (by simp)) (ih (fun d hd=>h d (by simp [hd])))

theorem forest_inv_cons {K : Type*} [Field K] (c : Child K) (cs : List (Child K))
    (hc:c.mat.det≠0) (ht:(forestMatrix cs).det≠0) :
    (forestMatrix (c::cs))⁻¹=Matrix.fromBlocks c.mat⁻¹ 0 0 (forestMatrix cs)⁻¹ := by
  have hA : IsUnit c.mat := (Matrix.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.mpr hc)
  have hD : IsUnit (forestMatrix cs) := (Matrix.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.mpr ht)
  change (Matrix.fromBlocks c.mat 0 0 (forestMatrix cs))⁻¹=_
  rw [Matrix.inv_fromBlocks_zero₂₁_of_isUnit_iff c.mat 0 (forestMatrix cs) ⟨fun _=>hD,fun _=>hA⟩]
  simp

theorem forest_quad {K : Type*} [Field K] (cs : List (Child K)) (h:∀c∈cs,c.mat.det≠0) :
    forestQuad cs=(cs.map childQuad).sum := by
  induction cs with
  | nil=>simp [forestQuad,forestRow]
  | cons c cs ih=>
    have hc:=h c (by simp)
    have ht:∀d∈cs,d.mat.det≠0:=fun d hd=>h d (by simp [hd])
    have hD:=forest_det_nonzero cs ht
    unfold forestQuad
    rw [forest_inv_cons c cs hc hD]
    change (concatRow c.row (forestRow cs)*Matrix.fromBlocks c.mat⁻¹ 0 0 (forestMatrix cs)⁻¹*
      (concatRow c.row (forestRow cs))ᵀ) () ()=_
    rw [concat_quad]
    change childQuad c+forestQuad cs=_
    rw [ih ht]
    rfl

def outerRoot {K : Type*} [Zero K] (x : K) (cs : List (Child K)) :
    Matrix (Unit⊕ForestIndex cs) (Unit⊕ForestIndex cs) K :=
  Matrix.fromBlocks (fun _ _=>x) (forestRow cs) (forestRow cs)ᵀ (forestMatrix cs)

theorem outerRoot_det {K : Type*} [Field K] (x : K) (cs : List (Child K))
    (h:∀c∈cs,c.mat.det≠0) :
    (outerRoot x cs).det=(cs.map (fun c=>c.mat.det)).prod*(x-(cs.map childQuad).sum) := by
  haveI : Invertible (forestMatrix cs) :=
    Matrix.invertibleOfIsUnitDet _ (isUnit_iff_ne_zero.mpr (forest_det_nonzero cs h))
  rw [outerRoot,Matrix.det_fromBlocks₂₂,Matrix.invOf_eq_nonsing_inv,forest_det,
    Matrix.det_eq_elem_of_subsingleton _ (),Matrix.sub_apply]
  change _ * (x-forestQuad cs)=_
  rw [forest_quad cs h]

def attachedChild {K : Type*} [Zero K] {n : ℕ} (A : Matrix (Fin n) (Fin n) K)
    (r : Fin n) (z : K) : Child K :=
    ⟨n,A,fun _ i=>if i=r then z else 0⟩

def detachedChild {K : Type*} [Zero K] {n : ℕ} (A : Matrix (Fin n) (Fin n) K) : Child K :=
    ⟨n,A,0⟩

theorem attached_quad {K : Type*} [Field K] {n : ℕ} (A : Matrix (Fin n) (Fin n) K)
    (r : Fin n) (z : K) (h:A.det≠0) :
    childQuad (attachedChild A r z)=z^2*(A.adjugate r r/A.det) := by
  unfold childQuad attachedChild
  simp [Matrix.mul_apply,Matrix.transpose_apply]
  rw [inverse_entry A h]
  ring

theorem detached_quad {K : Type*} [Field K] {n : ℕ} (A : Matrix (Fin n) (Fin n) K) :
    childQuad (detachedChild A)=0 := by
  change ((0:Matrix Unit (Fin n) K)*A⁻¹*(0:Matrix (Fin n) Unit K)) () ()=0
  rw [Matrix.zero_mul,Matrix.zero_mul]
  rfl

end
end TreeProfile

#print axioms TreeProfile.concat_quad
#print axioms TreeProfile.forest_det
#print axioms TreeProfile.forest_det_nonzero
#print axioms TreeProfile.forest_inv_cons
#print axioms TreeProfile.forest_quad
#print axioms TreeProfile.outerRoot_det
#print axioms TreeProfile.attached_quad
#print axioms TreeProfile.detached_quad

namespace TreeProfile
open Matrix
open scoped BigOperators
noncomputable section

structure Branch (K : Type*) where
  n : ℕ
  absent : Matrix (Fin n) (Fin n) K
  present : Matrix (Fin n) (Fin n) K
  survivingRoot : Option (Fin n)

def branchF0 {K : Type*} [CommRing K] (b : Branch K) : K := b.absent.det
def branchF1 {K : Type*} [CommRing K] (b : Branch K) : K := b.present.det
def branchB {K : Type*} [CommRing K] (b : Branch K) : K :=
  b.survivingRoot.elim 0 (fun r=>b.present.adjugate r r)

def branchAttached {K : Type*} [Zero K] (z : K) (b : Branch K) : Child K :=
  b.survivingRoot.elim (detachedChild b.present) (fun r=>attachedChild b.present r z)

def branchDetached {K : Type*} [Zero K] (b : Branch K) : Child K := detachedChild b.absent

def survivingCount {K : Type*} (bs : List (Branch K)) : ℕ :=
  (bs.filter (fun b=>b.survivingRoot.isSome)).length

def assembledMatrix {K : Type*} [Zero K] (x : ℕ→K) (z : K) (p : ℕ)
    (bs : List (Branch K)) :=
  outerRoot (x (survivingCount bs+p)) (bs.map (branchAttached z))

def rootRemovedMatrix {K : Type*} [Zero K] (bs : List (Branch K)) :=
  forestMatrix (bs.map branchDetached)

theorem branchAttached_det {K : Type*} [CommRing K] (z : K) (b : Branch K) :
    ((branchAttached z b).mat).det=branchF1 b := by
  unfold branchAttached branchF1
  cases b.survivingRoot <;> rfl

theorem branchAttached_quad {K : Type*} [Field K] (z : K) (b : Branch K) (hn:branchF1 b≠0) :
    childQuad (branchAttached z b)=z^2*(branchB b/branchF1 b) := by
  unfold branchAttached branchB
  cases b.survivingRoot with
  | none=>
    change childQuad (detachedChild b.present)=z^2*(0/branchF1 b)
    rw [detached_quad]
    simp
  | some r=>exact attached_quad b.present r z hn

theorem branchRemoved_det {K : Type*} [CommRing K] (bs : List (Branch K)) :
    (rootRemovedMatrix bs).det=(bs.map branchF0).prod := by
  rw [rootRemovedMatrix,forest_det,List.map_map]
  rfl

theorem branchBoundary_det {K : Type*} [CommRing K] (z : K) (bs : List (Branch K)) :
    (forestMatrix (bs.map (branchAttached z))).det=(bs.map branchF1).prod := by
  rw [forest_det,List.map_map]
  congr 1
  apply List.map_congr_left
  intro b hb
  exact branchAttached_det z b

theorem assembled_det {K : Type*} [Field K] (x : ℕ→K) (z : K) (p : ℕ)
    (bs : List (Branch K)) (hn:∀b∈bs,branchF1 b≠0) :
    (assembledMatrix x z p bs).det=
      (bs.map branchF1).prod * (x (survivingCount bs+p)-z^2*(bs.map (fun b=>branchB b/branchF1 b)).sum) := by
  have hmat : ∀c∈bs.map (branchAttached z), c.mat.det≠0 := by
    intro c hc
    obtain ⟨b,hb,rfl⟩:=List.mem_map.mp hc
    rw [branchAttached_det]
    exact hn b hb
  unfold assembledMatrix
  rw [outerRoot_det _ _ hmat]
  have hprod : ((bs.map (branchAttached z)).map (fun c=>c.mat.det)).prod=(bs.map branchF1).prod := by
    rw [List.map_map]
    congr 1
    apply List.map_congr_left
    intro b hb
    exact branchAttached_det z b
  have hsum : ((bs.map (branchAttached z)).map childQuad).sum=z^2*(bs.map (fun b=>branchB b/branchF1 b)).sum := by
    clear hprod hmat
    induction bs with
    | nil=>simp
    | cons b bs ih=>
      simp only [List.map_cons,List.sum_cons]
      rw [branchAttached_quad z b (hn b (by simp)),ih (fun c hc=>hn c (by simp [hc]))]
      ring
  rw [hprod,hsum]

end
end TreeProfile

#print axioms TreeProfile.branchAttached_det
#print axioms TreeProfile.branchAttached_quad
#print axioms TreeProfile.branchRemoved_det
#print axioms TreeProfile.branchBoundary_det
#print axioms TreeProfile.assembled_det

namespace TreeProfile
open Matrix
noncomputable section

def branchInterface {K : Type*} [CommRing K] (b : Branch K) : Bool×K×K×K :=
  (b.survivingRoot.isSome,branchF0 b,branchF1 b,branchB b)

theorem branchInterface_context {K : Type*} [Field K] (x : ℕ→K) (z : K) (p : ℕ)
    (bs cs : List (Branch K)) (h:bs.map branchInterface=cs.map branchInterface)
    (hb:∀b∈bs,branchF1 b≠0) (hc:∀c∈cs,branchF1 c≠0) :
    (assembledMatrix x z p bs).det=(assembledMatrix x z p cs).det ∧
      (rootRemovedMatrix bs).det=(rootRemovedMatrix cs).det ∧
      (forestMatrix (bs.map (branchAttached z))).det=(forestMatrix (cs.map (branchAttached z))).det := by
  have h0 : bs.map branchF0=cs.map branchF0 := by
    have hh := congrArg (List.map (fun t:Bool×K×K×K=>t.2.1)) h
    simpa [List.map_map,branchInterface,Function.comp_def] using hh
  have h1 : bs.map branchF1=cs.map branchF1 := by
    have hh := congrArg (List.map (fun t:Bool×K×K×K=>t.2.2.1)) h
    simpa [List.map_map,branchInterface,Function.comp_def] using hh
  have hratio : bs.map (fun b=>branchB b/branchF1 b)=cs.map (fun b=>branchB b/branchF1 b) := by
    have hh := congrArg (List.map (fun t:Bool×K×K×K=>t.2.2.2/t.2.2.1)) h
    simpa [List.map_map,branchInterface,Function.comp_def] using hh
  have hflags : bs.map (fun b=>b.survivingRoot.isSome)=cs.map (fun b=>b.survivingRoot.isSome) := by
    have hh := congrArg (List.map (fun t:Bool×K×K×K=>t.1)) h
    simpa [List.map_map,branchInterface,Function.comp_def] using hh
  have hcount : survivingCount bs=survivingCount cs := by
    have hh := congrArg (fun l:List Bool=>(l.filter id).length) hflags
    simpa [survivingCount,List.filter_map,Function.comp_def] using hh
  exact ⟨by rw [assembled_det _ _ _ _ hb,assembled_det _ _ _ _ hc,h1,hratio,hcount],
    by rw [branchRemoved_det,branchRemoved_det,h0],
    by rw [branchBoundary_det,branchBoundary_det,h1]⟩

end
end TreeProfile

#print axioms TreeProfile.branchInterface_context
