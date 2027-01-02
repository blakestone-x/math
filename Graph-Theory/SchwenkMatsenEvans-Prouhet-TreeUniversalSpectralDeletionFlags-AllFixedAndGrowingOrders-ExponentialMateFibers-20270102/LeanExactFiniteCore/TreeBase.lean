import Mathlib.Algebra.Ring.Basic
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.MvPolynomial.Basic
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace TreeProfile

inductive Shape : Type
| leaf : Shape
| node : Shape→Shape→Shape
deriving DecidableEq

def Shape.leaves : Shape→ℕ
| .leaf=>1
| .node l r=>l.leaves+r.leaves

def Shape.vertices : Shape→ℕ
| .leaf=>1
| .node l r=>1+l.vertices+r.vertices

def profile {K : Type*} [CommRing K] (a b w : K) : Shape→K×K
| .leaf => (a,1)
| .node l r =>
    let L:=profile a b w l
    let R:=profile a b w r
    (b*L.1*R.1-w*(L.2*R.1+L.1*R.2),L.1*R.1)

def L0 : Shape := (Shape.node (Shape.node Shape.leaf (Shape.node (Shape.node Shape.leaf Shape.leaf) (Shape.node Shape.leaf Shape.leaf))) (Shape.node (Shape.node Shape.leaf (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf))) (Shape.node Shape.leaf (Shape.node Shape.leaf (Shape.node (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf)) (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf)))))))
def L1 : Shape := (Shape.node (Shape.node (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf)) (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf))) (Shape.node Shape.leaf (Shape.node (Shape.node Shape.leaf (Shape.node Shape.leaf (Shape.node Shape.leaf Shape.leaf))) (Shape.node Shape.leaf (Shape.node Shape.leaf (Shape.node (Shape.node Shape.leaf Shape.leaf) (Shape.node Shape.leaf Shape.leaf)))))))

inductive RootIso : Shape→Shape→Prop
| leaf : RootIso .leaf .leaf
| keep {a b c d : Shape} : RootIso a c→RootIso b d→RootIso (.node a b) (.node c d)
| swap {a b c d : Shape} : RootIso a d→RootIso b c→RootIso (.node a b) (.node c d)

theorem isomorphism_leaves {a b : Shape} (h:RootIso a b) : a.leaves=b.leaves := by
  induction h with
  | leaf=>rfl
  | keep _ _ h1 h2=>simp [Shape.leaves,h1,h2]
  | swap _ _ h1 h2=>simp [Shape.leaves,h1,h2,add_comm]

theorem base_noniso : ¬RootIso L0 L1 := by
  intro h
  unfold L0 L1 at h
  cases h with
  | keep h1 h2 =>
    have he:=isomorphism_leaves h1
    norm_num [Shape.leaves] at he
  | swap h1 h2 =>
    have he:=isomorphism_leaves h1
    norm_num [Shape.leaves] at he

theorem base_order : L0.vertices=33 ∧ L1.vertices=33 := by decide

theorem exact_base_F {K : Type*} [CommRing K] (a b w : K) :
    (profile a b w L0).1=(profile a b w L1).1 := by
  simp only [L0,L1,profile]
  ring

theorem exact_base_B {K : Type*} [CommRing K] (a b w : K) :
    (profile a b w L0).2=(profile a b w L1).2 := by
  simp only [L0,L1,profile]
  ring

theorem exact_base_profile {K : Type*} [CommRing K] (a b w : K) :
    profile a b w L0=profile a b w L1 :=
  Prod.ext (exact_base_F _ _ _) (exact_base_B _ _ _)

#print axioms isomorphism_leaves
#print axioms base_noniso
#print axioms base_order
#print axioms exact_base_F
#print axioms exact_base_B
#print axioms exact_base_profile
end TreeProfile

namespace TreeProfile
open Matrix Finset
open scoped BigOperators
noncomputable section

def rootRow {U V K : Type*} [Zero K] [DecidableEq U] [DecidableEq V]
    (u : U) (v : V) (z : K) : Matrix Unit (U⊕V) K :=
  fun _ t=>Sum.elim (fun i=>if i=u then z else 0) (fun j=>if j=v then z else 0) t

def joinMatrix {U V K : Type*} [Zero K] [DecidableEq U] [DecidableEq V]
    (u : U) (v : V) (x z : K) (A : Matrix U U K) (B : Matrix V V K) :
    Matrix (Unit⊕(U⊕V)) (Unit⊕(U⊕V)) K :=
  Matrix.fromBlocks (fun _ _=>x) (rootRow u v z) (rootRow u v z)ᵀ (Matrix.fromBlocks A 0 0 B)

theorem rootRow_mul_block {U V K : Type*} [CommRing K] [Fintype U] [Fintype V]
    [DecidableEq U] [DecidableEq V] (u : U) (v : V) (z : K)
    (A : Matrix U U K) (B : Matrix V V K) :
    (rootRow u v z * Matrix.fromBlocks A 0 0 B * (rootRow u v z)ᵀ) () () =
      z^2*(A u u+B v v) := by
  simp [Matrix.mul_apply,Fintype.sum_sum_type,rootRow,Matrix.transpose_apply]
  ring

theorem inverse_entry {U K : Type*} [Field K] [Fintype U] [DecidableEq U]
    (A : Matrix U U K) (h:A.det≠0) (u : U) :
    A⁻¹ u u = A.adjugate u u/A.det := by
  let hu:=isUnit_iff_ne_zero.mpr h
  rw [Matrix.nonsing_inv_apply A hu]
  simp [div_eq_mul_inv,mul_comm]

theorem join_det {U V K : Type*} [Field K] [Fintype U] [Fintype V]
    [DecidableEq U] [DecidableEq V] (u : U) (v : V) (x z : K)
    (A : Matrix U U K) (B : Matrix V V K) (ha:A.det≠0) (hb:B.det≠0) :
    (joinMatrix u v x z A B).det =
      x*A.det*B.det-z^2*(A.adjugate u u*B.det+A.det*B.adjugate v v) := by
  let D : Matrix (U⊕V) (U⊕V) K := Matrix.fromBlocks A 0 0 B
  have hD : D.det=A.det*B.det := Matrix.det_fromBlocks_zero₂₁ _ _ _
  haveI : Invertible D := Matrix.invertibleOfIsUnitDet D (isUnit_iff_ne_zero.mpr (by rw [hD]; exact mul_ne_zero ha hb))
  have hua : IsUnit A := (Matrix.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.mpr ha)
  have hub : IsUnit B := (Matrix.isUnit_iff_isUnit_det _).2 (isUnit_iff_ne_zero.mpr hb)
  have hInv : D⁻¹=Matrix.fromBlocks A⁻¹ 0 0 B⁻¹ := by
    dsimp [D]
    rw [Matrix.inv_fromBlocks_zero₂₁_of_isUnit_iff A 0 B ⟨fun _=>hub,fun _=>hua⟩]
    simp
  change (Matrix.fromBlocks (fun _ _ : Unit=>x) (rootRow u v z) (rootRow u v z)ᵀ D).det=_
  rw [Matrix.det_fromBlocks₂₂,Matrix.invOf_eq_nonsing_inv,hInv,hD,
    Matrix.det_eq_elem_of_subsingleton _ (),Matrix.sub_apply,rootRow_mul_block,
    inverse_entry A ha u,inverse_entry B hb v]
  field_simp

end
end TreeProfile

#print axioms TreeProfile.rootRow_mul_block
#print axioms TreeProfile.inverse_entry
#print axioms TreeProfile.join_det

namespace TreeProfile
open Matrix Finset
open scoped BigOperators
noncomputable section

abbrev Vertex : Shape→Type
| .leaf=>Unit
| .node l r=>Unit⊕(Vertex l⊕Vertex r)

instance vertexFintype : (t : Shape)→Fintype (Vertex t)
| .leaf=>inferInstanceAs (Fintype Unit)
| .node l r=>by
  letI := vertexFintype l
  letI := vertexFintype r
  exact inferInstanceAs (Fintype (Unit⊕(Vertex l⊕Vertex r)))

instance vertexDecidableEq : (t : Shape)→DecidableEq (Vertex t)
| .leaf=>inferInstanceAs (DecidableEq Unit)
| .node l r=>by
  letI:=vertexDecidableEq l
  letI:=vertexDecidableEq r
  exact inferInstanceAs (DecidableEq (Unit⊕(Vertex l⊕Vertex r)))

def root : (t : Shape)→Vertex t
| .leaf=>()
| .node _ _=>Sum.inl ()

abbrev Tail : Shape→Type
| .leaf=>PEmpty
| .node l r=>Vertex l⊕Vertex r

instance tailFintype : (t : Shape)→Fintype (Tail t)
| .leaf=>inferInstanceAs (Fintype PEmpty)
| .node l r=>inferInstanceAs (Fintype (Vertex l⊕Vertex r))

instance tailDecidableEq : (t : Shape)→DecidableEq (Tail t)
| .leaf=>inferInstanceAs (DecidableEq PEmpty)
| .node l r=>inferInstanceAs (DecidableEq (Vertex l⊕Vertex r))

def tailEmbed : (t : Shape)→Tail t→Vertex t
| .leaf, x=>PEmpty.elim x
| .node _ _,x=>Sum.inr x

theorem tailEmbed_injective (t : Shape) : Function.Injective (tailEmbed t) := by
  cases t with
  | leaf=>intro x; exact PEmpty.elim x
  | node l r=>exact Sum.inr_injective

theorem tailEmbed_range (t : Shape) (v : Vertex t) :
    v∈Set.range (tailEmbed t) ↔ v≠root t := by
  cases t with
  | leaf=>
    cases v
    simp [tailEmbed,root,Set.range]
  | node l r=>
    cases v with
    | inl u=>simp [tailEmbed,root,Set.range]
    | inr x=>cases x <;> simp [tailEmbed,root,Set.range]

def treeMatrix {K : Type*} [Zero K] (a b z : K) : (t : Shape)→Matrix (Vertex t) (Vertex t) K
| .leaf=>fun _ _=>a
| .node l r=>joinMatrix (root l) (root r) b z (treeMatrix a b z l) (treeMatrix a b z r)

def boundary {K : Type*} [CommRing K] (a b z : K) (t : Shape) : K :=
    ((treeMatrix a b z t).submatrix (tailEmbed t) (tailEmbed t)).det

theorem boundary_leaf {K : Type*} [CommRing K] (a b z : K) : boundary a b z .leaf=1 := by
  unfold boundary
  haveI : IsEmpty (Tail .leaf) := inferInstanceAs (IsEmpty PEmpty)
  exact Matrix.det_isEmpty

set_option maxHeartbeats 2000000 in
theorem boundary_node {K : Type*} [CommRing K] (a b z : K) (l r : Shape) :
    boundary a b z (.node l r)=(treeMatrix a b z l).det*(treeMatrix a b z r).det := by
  change (Matrix.fromBlocks (treeMatrix a b z l) 0 0 (treeMatrix a b z r)).det=_
  exact Matrix.det_fromBlocks_zero₂₁ _ _ _

set_option maxHeartbeats 2000000 in
theorem adjugate_root {K : Type*} [CommRing K] (a b z : K) (t : Shape) :
    (treeMatrix a b z t).adjugate (root t) (root t)=boundary a b z t := by
  cases t with
  | leaf =>
    haveI : Subsingleton (Vertex .leaf) := inferInstanceAs (Subsingleton Unit)
    rw [Matrix.adjugate_subsingleton,boundary_leaf]
    exact Matrix.one_apply_eq _
  | node l r =>
    rw [Matrix.adjugate_apply,boundary_node]
    let A:=treeMatrix a b z l
    let B:=treeMatrix a b z r
    have he : (treeMatrix a b z (.node l r)).updateRow (root (.node l r))
        (Pi.single (root (.node l r)) 1) =
      Matrix.fromBlocks (1 : Matrix Unit Unit K) 0 (rootRow (root l) (root r) z)ᵀ
        (Matrix.fromBlocks A 0 0 B) := by
      ext i j
      cases i <;> cases j <;> simp [root,treeMatrix,joinMatrix,Matrix.updateRow_apply,Matrix.fromBlocks,A,B]
    rw [he]
    calc
      _ = (1 : Matrix Unit Unit K).det*(Matrix.fromBlocks A 0 0 B).det := Matrix.det_fromBlocks_zero₁₂ _ _ _
      _ = _ := by rw [Matrix.det_one,one_mul,Matrix.det_fromBlocks_zero₂₁]

theorem treeMatrix_map {K L : Type*} [CommRing K] [CommRing L] (f : K→+*L)
    (a b z : K) (t : Shape) :
    (treeMatrix a b z t).map f=treeMatrix (f a) (f b) (f z) t := by
  induction t with
  | leaf=>rfl
  | node l r hl hr=>
    unfold treeMatrix joinMatrix
    ext i j
    cases i <;> cases j
    · rfl
    · rename_i x y
      cases y with
      | inl i =>
        change f (if i=root l then z else 0)=if i=root l then f z else 0
        split <;> simp_all
      | inr i =>
        change f (if i=root r then z else 0)=if i=root r then f z else 0
        split <;> simp_all
    · rename_i x y
      cases x with
      | inl i =>
        change f (if i=root l then z else 0)=if i=root l then f z else 0
        split <;> simp_all
      | inr i =>
        change f (if i=root r then z else 0)=if i=root r then f z else 0
        split <;> simp_all
    · rename_i x y
      cases x <;> cases y <;> simp [Matrix.map_apply,Matrix.fromBlocks,←hl,←hr]

theorem treeMatrix_identity {K : Type*} [CommRing K] (t : Shape) :
    treeMatrix (1:K) 1 0 t=1 := by
  induction t with
  | leaf =>
    change (fun _ _ : Unit=> (1:K))=(1 : Matrix Unit Unit K)
    ext i j
    cases i; cases j
    exact (Matrix.one_apply_eq _).symm
  | node l r hl hr =>
    unfold treeMatrix joinMatrix
    rw [hl,hr]
    have hrow : rootRow (root l) (root r) (0:K)=0 := by
      ext i j
      cases j <;> simp [rootRow]
    have hone : (fun _ _ : Unit=>(1:K))=(1 : Matrix Unit Unit K) := by
      ext i j
      cases i; cases j
      exact (Matrix.one_apply_eq _).symm
    rw [hrow,Matrix.transpose_zero,hone,Matrix.fromBlocks_one]
    exact Matrix.fromBlocks_one

set_option maxHeartbeats 2000000 in
theorem matrix_profile {K : Type*} [Field K] (a b z : K)
    (hn : ∀t,(treeMatrix a b z t).det≠0) (t : Shape) :
    (treeMatrix a b z t).det=(profile a b (z^2) t).1 ∧
    boundary a b z t=(profile a b (z^2) t).2 := by
  induction t with
  | leaf =>
    constructor
    · haveI : Subsingleton (Vertex .leaf) := inferInstanceAs (Subsingleton Unit)
      rw [Matrix.det_eq_elem_of_subsingleton _ (root .leaf)]
      rfl
    · exact boundary_leaf _ _ _
  | node l r hl hr=>
    constructor
    · calc
        _ = b*(treeMatrix a b z l).det*(treeMatrix a b z r).det-z^2*((treeMatrix a b z l).adjugate (root l) (root l)*(treeMatrix a b z r).det+(treeMatrix a b z l).det*(treeMatrix a b z r).adjugate (root r) (root r)) :=
          join_det _ _ _ _ _ _ (hn l) (hn r)
        _ = _ := by rw [adjugate_root,adjugate_root,hl.1,hl.2,hr.1,hr.2]; rfl
    · rw [boundary_node,hl.1,hr.1]
      rfl

end
end TreeProfile

#print axioms TreeProfile.tailEmbed_injective
#print axioms TreeProfile.tailEmbed_range
#print axioms TreeProfile.boundary_leaf
#print axioms TreeProfile.boundary_node
#print axioms TreeProfile.adjugate_root
#print axioms TreeProfile.treeMatrix_map
#print axioms TreeProfile.treeMatrix_identity
#print axioms TreeProfile.matrix_profile

namespace TreeProfile
open Matrix Finset
open scoped BigOperators
noncomputable section

abbrev Poly := MvPolynomial (Fin 4) ℚ
abbrev RF := FractionRing Poly

def aP : Poly := MvPolynomial.X 0
def bP : Poly := MvPolynomial.X 1
def zP : Poly := MvPolynomial.X 2
def cP : Poly := MvPolynomial.X 3

def diagEval : Poly→+*ℚ :=
    MvPolynomial.eval₂Hom (RingHom.id ℚ) (fun i=>if i=2 then 0 else 1)

theorem poly_matrix_nonzero (t : Shape) : (treeMatrix aP bP zP t).det≠0 := by
  intro h
  have hmap : diagEval ((treeMatrix aP bP zP t).det)=1 := by
    rw [RingHom.map_det]
    change ((treeMatrix aP bP zP t).map diagEval).det=1
    rw [treeMatrix_map]
    have ha:diagEval aP=1 := by simp [diagEval,aP]
    have hb:diagEval bP=1 := by simp [diagEval,bP]
    have hz:diagEval zP=0 := by simp [diagEval,zP]
    rw [ha,hb,hz,treeMatrix_identity,Matrix.det_one]
  rw [h,map_zero] at hmap
  exact zero_ne_one hmap

theorem rational_matrix_nonzero (t : Shape) :
    (treeMatrix (algebraMap Poly RF aP) (algebraMap Poly RF bP) (algebraMap Poly RF zP) t).det≠0 := by
  intro h
  rw [←treeMatrix_map] at h
  change ((algebraMap Poly RF).mapMatrix (treeMatrix aP bP zP t)).det=0 at h
  rw [←RingHom.map_det,←map_zero (algebraMap Poly RF)] at h
  exact poly_matrix_nonzero t ((IsFractionRing.injective Poly RF) h)

theorem boundary_map {K L : Type*} [CommRing K] [CommRing L] (f : K→+*L)
    (a b z : K) (t : Shape) :
    f (boundary a b z t)=boundary (f a) (f b) (f z) t := by
  unfold boundary
  rw [RingHom.map_det]
  change (((treeMatrix a b z t).map f).submatrix (tailEmbed t) (tailEmbed t)).det=_
  rw [treeMatrix_map]

theorem base_actual_universal :
    (treeMatrix aP bP zP L0).det=(treeMatrix aP bP zP L1).det ∧
      boundary aP bP zP L0=boundary aP bP zP L1 := by
  let f:=algebraMap Poly RF
  have h0:=matrix_profile (f aP) (f bP) (f zP) rational_matrix_nonzero L0
  have h1:=matrix_profile (f aP) (f bP) (f zP) rational_matrix_nonzero L1
  constructor
  · apply IsFractionRing.injective Poly RF
    rw [RingHom.map_det,RingHom.map_det]
    change ((treeMatrix aP bP zP L0).map f).det=((treeMatrix aP bP zP L1).map f).det
    rw [treeMatrix_map,treeMatrix_map,h0.1,h1.1,exact_base_F]
  · apply IsFractionRing.injective Poly RF
    rw [boundary_map,boundary_map,h0.2,h1.2,exact_base_B]

def rootChanged {K : Type*} [Zero K] (a b z c : K) : (t : Shape)→Matrix (Vertex t) (Vertex t) K
| .leaf=>fun _ _=>c
| .node l r=>joinMatrix (root l) (root r) c z (treeMatrix a b z l) (treeMatrix a b z r)

theorem rootChanged_map {K L : Type*} [CommRing K] [CommRing L] (f : K→+*L)
    (a b z c : K) (t : Shape) :
    (rootChanged a b z c t).map f=rootChanged (f a) (f b) (f z) (f c) t := by
  cases t with
  | leaf=>rfl
  | node l r=>
    unfold rootChanged joinMatrix
    ext i j
    cases i <;> cases j
    · rfl
    · rename_i x y
      cases y with
      | inl i =>
        change f (if i=root l then z else 0)=if i=root l then f z else 0
        split <;> simp_all
      | inr i =>
        change f (if i=root r then z else 0)=if i=root r then f z else 0
        split <;> simp_all
    · rename_i x y
      cases x with
      | inl i =>
        change f (if i=root l then z else 0)=if i=root l then f z else 0
        split <;> simp_all
      | inr i =>
        change f (if i=root r then z else 0)=if i=root r then f z else 0
        split <;> simp_all
    · rename_i x y
      cases x <;> cases y <;> simp [Matrix.map_apply,Matrix.fromBlocks,←treeMatrix_map]

theorem root_change_node {K : Type*} [Field K] (a b z c : K) (l r : Shape)
    (hl:(treeMatrix a b z l).det≠0) (hr:(treeMatrix a b z r).det≠0) :
    (rootChanged a b z c (.node l r)).det=(treeMatrix a b z (.node l r)).det+(c-b)*boundary a b z (.node l r) := by
  have h1 : (rootChanged a b z c (.node l r)).det=_ := join_det (root l) (root r) c z _ _ hl hr
  have h2 : (treeMatrix a b z (.node l r)).det=_ := join_det (root l) (root r) b z _ _ hl hr
  rw [h1,h2,boundary_node]
  ring

theorem base_actual_root_absent :
    (rootChanged aP bP zP cP L0).det=(rootChanged aP bP zP cP L1).det := by
  let f:=algebraMap Poly RF
  apply IsFractionRing.injective Poly RF
  rw [RingHom.map_det,RingHom.map_det]
  change ((rootChanged aP bP zP cP L0).map f).det=((rootChanged aP bP zP cP L1).map f).det
  rw [rootChanged_map,rootChanged_map]
  have hroot (t : Shape) (h:∃l r,t=Shape.node l r) :
      (rootChanged (f aP) (f bP) (f zP) (f cP) t).det=
        (treeMatrix (f aP) (f bP) (f zP) t).det+(f cP-f bP)*boundary (f aP) (f bP) (f zP) t := by
    obtain ⟨l,r,rfl⟩:=h
    exact root_change_node _ _ _ _ _ _ (rational_matrix_nonzero l) (rational_matrix_nonzero r)
  rw [hroot L0 (by unfold L0; exact ⟨_,_,rfl⟩),hroot L1 (by unfold L1; exact ⟨_,_,rfl⟩)]
  have h0:=matrix_profile (f aP) (f bP) (f zP) rational_matrix_nonzero L0
  have h1:=matrix_profile (f aP) (f bP) (f zP) rational_matrix_nonzero L1
  rw [h0.1,h1.1,h0.2,h1.2,exact_base_F,exact_base_B]

end
end TreeProfile

#print axioms TreeProfile.poly_matrix_nonzero
#print axioms TreeProfile.rational_matrix_nonzero
#print axioms TreeProfile.boundary_map
#print axioms TreeProfile.base_actual_universal
#print axioms TreeProfile.rootChanged_map
#print axioms TreeProfile.root_change_node
#print axioms TreeProfile.base_actual_root_absent

namespace TreeProfile
open Matrix Finset
open scoped BigOperators
noncomputable section
open Classical

local instance (priority := 2000) (p : Prop) : Decidable p := Classical.propDecidable p

def Adj : (t : Shape)→Vertex t→Vertex t→Prop
| .leaf, _, _ => False
| .node l _, .inl _, .inr (.inl i) => i=root l
| .node _ r, .inl _, .inr (.inr j) => j=root r
| .node l _, .inr (.inl i), .inl _ => i=root l
| .node _ r, .inr (.inr j), .inl _ => j=root r
| .node l _, .inr (.inl i), .inr (.inl j) => Adj l i j
| .node _ r, .inr (.inr i), .inr (.inr j) => Adj r i j
| .node _ _, _, _ => False

def leafVertex : (t : Shape)→Vertex t→Prop
| .leaf, _ => True
| .node _ _, .inl _ => False
| .node l _, .inr (.inl i) => leafVertex l i
| .node _ r, .inr (.inr i) => leafVertex r i


def leftEmbed (l r : Shape) : Vertex l↪Vertex (.node l r) :=
  ⟨fun i=>Sum.inr (Sum.inl i),fun _ _ h=>Sum.inl_injective (Sum.inr_injective h)⟩

def rightEmbed (l r : Shape) : Vertex r↪Vertex (.node l r) :=
  ⟨fun i=>Sum.inr (Sum.inr i),fun _ _ h=>Sum.inr_injective (Sum.inr_injective h)⟩

def neighbors : (t : Shape)→Vertex t→Finset (Vertex t)
| .leaf,_=>∅
| .node l r,.inl _=>{Sum.inr (Sum.inl (root l)),Sum.inr (Sum.inr (root r))}
| .node l r,.inr (.inl i)=>(neighbors l i).map (leftEmbed l r) ∪ (if i=root l then {Sum.inl ()} else ∅)
| .node l r,.inr (.inr i)=>(neighbors r i).map (rightEmbed l r) ∪ (if i=root r then {Sum.inl ()} else ∅)

def degree (t : Shape) (v : Vertex t) : ℕ := (neighbors t v).card

def degreePlus (t : Shape) (v : Vertex t) : ℕ :=
    degree t v+if v=root t then 1 else 0

theorem mem_neighbors (t : Shape) (i j : Vertex t) : j∈neighbors t i ↔ Adj t i j := by
  induction t with
  | leaf=>simp [neighbors,Adj]
  | node l r hl hr=>
    cases i with
    | inl u=>
      cases j with
      | inl v=>simp [neighbors,Adj]
      | inr j=>cases j <;> simp [neighbors,Adj]
    | inr i=>
      cases i with
      | inl i=>
        cases j with
        | inl u=>
          cases u
          by_cases h:i=root l <;> simp [neighbors,Adj,leftEmbed,h]
        | inr j=>
          cases j with
          | inl j=>by_cases h:i=root l <;> simp [neighbors,Adj,leftEmbed,hl,h]
          | inr j=>by_cases h:i=root l <;> simp [neighbors,Adj,leftEmbed,h]
      | inr i=>
        cases j with
        | inl u=>
          cases u
          by_cases h:i=root r <;> simp [neighbors,Adj,rightEmbed,h]
        | inr j=>
          cases j with
          | inl j=>by_cases h:i=root r <;> simp [neighbors,Adj,rightEmbed,h]
          | inr j=>by_cases h:i=root r <;> simp [neighbors,Adj,rightEmbed,hr,h]

theorem vertex_card (t : Shape) : Fintype.card (Vertex t)=t.vertices := by
  induction t with
  | leaf=>rfl
  | node l r hl hr=>
    change Fintype.card (Unit⊕(Vertex l⊕Vertex r))=1+l.vertices+r.vertices
    simp [Fintype.card_sum,hl,hr,add_assoc]

theorem adj_symm (t : Shape) : Symmetric (Adj t) := by
  induction t with
  | leaf => intro i j h; exact h
  | node l r hl hr=>
    intro i j h
    cases i <;> cases j
    · exact h
    · cases ‹Vertex l⊕Vertex r› <;> exact h
    · cases ‹Vertex l⊕Vertex r› <;> exact h
    · rename_i i j
      cases i <;> cases j
      · exact hl h
      · exact h
      · exact h
      · exact hr h

theorem adj_irrefl (t : Shape) : ∀i,¬Adj t i i := by
  induction t with
  | leaf=>intro i; exact id
  | node l r hl hr=>
    intro i
    cases i with
    | inl u=>exact id
    | inr x=>cases x with
      | inl i=>exact hl i
      | inr i=>exact hr i


theorem degree_node_root (l r : Shape) : degree (.node l r) (root (.node l r))=2 := by
  simp [degree,root,neighbors]

theorem degree_node_left (l r : Shape) (i : Vertex l) :
    degree (.node l r) (.inr (.inl i))=degreePlus l i := by
  unfold degreePlus
  by_cases h:i=root l
  · have hd : Disjoint ((neighbors l i).map (leftEmbed l r)) ({Sum.inl ()}:Finset (Vertex (.node l r))) := by
      rw [Finset.disjoint_left]
      intro x hx hy
      obtain ⟨j,hj,rfl⟩:=Finset.mem_map.mp hx
      simp [leftEmbed] at hy
    change ((neighbors l i).map (leftEmbed l r) ∪ (if i=root l then {Sum.inl ()} else ∅)).card=_
    rw [if_pos h,Finset.card_union_of_disjoint hd,Finset.card_map,Finset.card_singleton]
    simp [degree,h]
  · simp [degree,neighbors,h]

theorem degree_node_right (l r : Shape) (i : Vertex r) :
    degree (.node l r) (.inr (.inr i))=degreePlus r i := by
  unfold degreePlus
  by_cases h:i=root r
  · have hd : Disjoint ((neighbors r i).map (rightEmbed l r)) ({Sum.inl ()}:Finset (Vertex (.node l r))) := by
      rw [Finset.disjoint_left]
      intro x hx hy
      obtain ⟨j,hj,rfl⟩:=Finset.mem_map.mp hx
      simp [rightEmbed] at hy
    change ((neighbors r i).map (rightEmbed l r) ∪ (if i=root r then {Sum.inl ()} else ∅)).card=_
    rw [if_pos h,Finset.card_union_of_disjoint hd,Finset.card_map,Finset.card_singleton]
    simp [degree,h]
  · simp [degree,neighbors,h]

theorem degreePlus_exact (t : Shape) (i : Vertex t) :
    degreePlus t i=if leafVertex t i then 1 else 3 := by
  induction t with
  | leaf =>
    cases i
    simp [degreePlus,degree,neighbors,leafVertex,root]
  | node l r hl hr=>
    cases i with
    | inl u =>
      cases u
      change degree (.node l r) (root (.node l r))+ (if root (.node l r)=root (.node l r) then 1 else 0)=_
      rw [degree_node_root,if_pos rfl]
      simp [leafVertex]
    | inr x => cases x with
      | inl i =>
        unfold degreePlus
        rw [degree_node_left]
        change degreePlus l i+(if (Sum.inr (Sum.inl i):Unit⊕(Vertex l⊕Vertex r))=Sum.inl () then 1 else 0)=_
        simp [leafVertex,hl i]
      | inr i =>
        unfold degreePlus
        rw [degree_node_right]
        change degreePlus r i+(if (Sum.inr (Sum.inr i):Unit⊕(Vertex l⊕Vertex r))=Sum.inl () then 1 else 0)=_
        simp [leafVertex,hr i]

end
end TreeProfile

#print axioms TreeProfile.mem_neighbors
#print axioms TreeProfile.vertex_card
#print axioms TreeProfile.adj_symm
#print axioms TreeProfile.adj_irrefl
#print axioms TreeProfile.degree_node_root
#print axioms TreeProfile.degree_node_left
#print axioms TreeProfile.degree_node_right
#print axioms TreeProfile.degreePlus_exact

namespace TreeProfile
open Matrix Finset
open Classical
noncomputable section

theorem treeMatrix_entry {K : Type*} [CommRing K] (a b z : K)
    (t : Shape) (i j : Vertex t) :
    treeMatrix a b z t i j =
      if i=j then (if leafVertex t i then a else b) else if Adj t i j then z else 0 := by
  induction t with
  | leaf =>
    cases i; cases j
    simp [treeMatrix,leafVertex]
  | node l r hl hr =>
    cases i with
    | inl u =>
      cases j with
      | inl v =>
        cases u; cases v
        simp [treeMatrix,joinMatrix,leafVertex]
      | inr j =>
        cases j with
        | inl j =>
          change (if j=root l then z else 0)=_
          simp [Adj]
        | inr j =>
          change (if j=root r then z else 0)=_
          simp [Adj]
    | inr i =>
      cases j with
      | inl v =>
        cases i with
        | inl i =>
          change (if i=root l then z else 0)=_
          simp [Adj]
        | inr i =>
          change (if i=root r then z else 0)=_
          simp [Adj]
      | inr j =>
        cases i with
        | inl i =>
          cases j with
          | inl j =>
            change treeMatrix a b z l i j=_
            rw [hl i j]
            have hh : (Sum.inr (Sum.inl i):Unit⊕(Vertex l⊕Vertex r))=Sum.inr (Sum.inl j) ↔ i=j := by simp
            by_cases h:i=j
            · subst j; simp [leafVertex]
            · have hh' : ¬((Sum.inr (Sum.inl i):Vertex (.node l r))=Sum.inr (Sum.inl j)) := fun he=>h (hh.mp he)
              simp [h,hh',Adj]
          | inr j=>
            change (0:K)=_
            have hh : (Sum.inr (Sum.inl i):Vertex (.node l r))≠Sum.inr (Sum.inr j) := by simp
            rw [if_neg hh]
            simp [Adj]
        | inr i=>
          cases j with
          | inl j=>
            change (0:K)=_
            have hh : (Sum.inr (Sum.inr i):Vertex (.node l r))≠Sum.inr (Sum.inl j) := by simp
            rw [if_neg hh]
            simp [Adj]
          | inr j=>
            change treeMatrix a b z r i j=_
            rw [hr i j]
            have hh : (Sum.inr (Sum.inr i):Unit⊕(Vertex l⊕Vertex r))=Sum.inr (Sum.inr j) ↔ i=j := by simp
            by_cases h:i=j
            · subst j; simp [leafVertex]
            · have hh' : ¬((Sum.inr (Sum.inr i):Vertex (.node l r))=Sum.inr (Sum.inr j)) := fun he=>h (hh.mp he)
              simp [h,hh',Adj]

def actualPencil {K : Type*} [CommRing K] (x : ℕ→K) (z : K) (t : Shape) (parent : Bool) :
    Matrix (Vertex t) (Vertex t) K :=
  fun i j=>if i=j then x (if parent then degreePlus t i else degree t i) else if Adj t i j then z else 0

theorem actualPencil_present {K : Type*} [CommRing K] (x : ℕ→K) (z : K) (t : Shape) :
    actualPencil x z t true=treeMatrix (x 1) (x 3) z t := by
  ext i j
  rw [treeMatrix_entry]
  simp only [actualPencil,if_true,degreePlus_exact]
  split
  · split <;> rfl
  · rfl

theorem rootChanged_same_except {K : Type*} [CommRing K] (a b z c : K) (t : Shape)
    (i j : Vertex t) (h:¬(i=root t ∧ j=root t)) :
    rootChanged a b z c t i j=treeMatrix a b z t i j := by
  cases t with
  | leaf=>
    cases i; cases j
    exact (h ⟨rfl,rfl⟩).elim
  | node l r=>
    cases i <;> cases j
    · rename_i u v
      cases u; cases v
      exact (h ⟨rfl,rfl⟩).elim
    · rfl
    · rfl
    · rfl

theorem actualPencil_absent_node {K : Type*} [CommRing K] (x : ℕ→K) (z : K) (l r : Shape) :
    actualPencil x z (.node l r) false=rootChanged (x 1) (x 3) z (x 2) (.node l r) := by
  ext i j
  by_cases hi:i=root (.node l r)
  · by_cases hj:j=root (.node l r)
    · subst i; subst j
      change x (degree (.node l r) (root (.node l r)))=x 2
      rw [degree_node_root]
    · rw [rootChanged_same_except _ _ _ _ _ _ _ (by intro h;exact hj h.2),treeMatrix_entry]
      have hne:i≠j:=fun h=>hj (h.symm.trans hi)
      simp [actualPencil,hne]
  · rw [rootChanged_same_except _ _ _ _ _ _ _ (by intro h;exact hi h.1),treeMatrix_entry]
    have hd:degreePlus (.node l r) i=degree (.node l r) i:=by simp [degreePlus,hi]
    by_cases h:i=j
    · subst j
      rw [actualPencil,if_pos rfl]
      change x (degree (.node l r) i)=_
      rw [←hd,degreePlus_exact]
      by_cases hleaf:leafVertex (.node l r) i <;> simp [hleaf]
    · simp [actualPencil,h]

end
end TreeProfile

#print axioms TreeProfile.treeMatrix_entry
#print axioms TreeProfile.actualPencil_present
#print axioms TreeProfile.rootChanged_same_except
#print axioms TreeProfile.actualPencil_absent_node

namespace TreeProfile
open Matrix
noncomputable section

def xP (d : ℕ) : Poly := if d=1 then aP else if d=2 then cP else bP

theorem base_actual_degree_pencils :
    (actualPencil xP zP L0 true).det=(actualPencil xP zP L1 true).det ∧
    (actualPencil xP zP L0 false).det=(actualPencil xP zP L1 false).det ∧
    ((actualPencil xP zP L0 true).submatrix (tailEmbed L0) (tailEmbed L0)).det=
      ((actualPencil xP zP L1 true).submatrix (tailEmbed L1) (tailEmbed L1)).det := by
  have h1 : xP 1=aP := by simp [xP]
  have h2 : xP 2=cP := by simp [xP]
  have h3 : xP 3=bP := by simp [xP]
  constructor
  · rw [actualPencil_present,actualPencil_present,h1,h3]
    exact base_actual_universal.1
  · constructor
    · have h0 : actualPencil xP zP L0 false=rootChanged aP bP zP cP L0 := by
        calc
          _ = rootChanged (xP 1) (xP 3) zP (xP 2) L0 := actualPencil_absent_node _ _ _ _
          _ = _ := by rw [h1,h2,h3]
      have h1' : actualPencil xP zP L1 false=rootChanged aP bP zP cP L1 := by
        calc
          _ = rootChanged (xP 1) (xP 3) zP (xP 2) L1 := actualPencil_absent_node _ _ _ _
          _ = _ := by rw [h1,h2,h3]
      rw [h0,h1']
      exact base_actual_root_absent
    · rw [actualPencil_present,actualPencil_present,h1,h3]
      exact base_actual_universal.2

end
end TreeProfile

#print axioms TreeProfile.base_actual_degree_pencils
