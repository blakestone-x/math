module

public import LianXue104Minimality
public import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.LinearAlgebra.AffineSpace.AffineEquiv
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Analysis.Normed.Group.Real

@[expose] public section

namespace LX104

open Set
noncomputable section
open scoped BigOperators Topology

def ell (a b c : ℝ) : RTriple→ₗ[ℝ]ℝ where
  toFun p := a*p.1+b*p.2.1+c*p.2.2
  map_add' x y := by simp; ring
  map_smul' r x := by simp; ring

theorem ell_continuous (a b c : ℝ) : Continuous (ell a b c) := by
  change Continuous (fun p : RTriple=>a*p.1+b*p.2.1+c*p.2.2)
  fun_prop

def normals : Fin 7→RTriple := ![(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
def lo : Fin 7→ℝ := ![0,0,0,1,1,1,2]
def hi : Fin 7→ℝ := ![9,9,9,10,10,10,11]
def row (i : Fin 7) := ell (normals i).1 (normals i).2.1 (normals i).2.2

theorem H_eq_rows : H=⋂ i : Fin 7,(row i) ⁻¹' Icc (lo i) (hi i) := by
  ext p
  simp only [H,mem_setOf_eq,mem_iInter,mem_preimage,mem_Icc]
  rw [Fin.forall_fin_succ]
  repeat rw [Fin.forall_fin_succ]
  simp [insideH,row,ell,normals,lo,hi]
  tauto

theorem H_closed : IsClosed H := by
  rw [H_eq_rows]
  exact isClosed_iInter fun i=>isClosed_Icc.preimage (ell_continuous _ _ _)

theorem H_convex : Convex ℝ H := by
  rw [H_eq_rows]
  exact convex_iInter fun i=>(convex_Icc _ _).linear_preimage (row i)

theorem H_compact : IsCompact H := by
  have h : IsCompact (Icc (0:ℝ) 9 ×ˢ (Icc (0:ℝ) 9 ×ˢ Icc (0:ℝ) 9)) :=
    isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  apply h.of_isClosed_subset H_closed
  intro x hx
  obtain ⟨h0,h1,h2,h3,h4,h5,_,_,_,_,_,_,_,_⟩:=hx
  exact ⟨⟨h0,h1⟩,⟨h2,h3⟩,⟨h4,h5⟩⟩

def Hstrict : Set RTriple := {p | strictH p.1 p.2.1 p.2.2}

theorem Hstrict_eq_rows : Hstrict=⋂ i : Fin 7,(row i) ⁻¹' Ioo (lo i) (hi i) := by
  ext p
  simp only [Hstrict,mem_setOf_eq,mem_iInter,mem_preimage,mem_Ioo]
  repeat rw [Fin.forall_fin_succ]
  simp [strictH,row,ell,normals,lo,hi]
  tauto

theorem Hstrict_open : IsOpen Hstrict := by
  rw [Hstrict_eq_rows]
  exact isOpen_iInter_of_finite fun i=>isOpen_Ioo.preimage (ell_continuous _ _ _)

theorem Hstrict_interior : Hstrict⊆interior H := by
  apply interior_maximal _ Hstrict_open
  rw [H_eq_rows,Hstrict_eq_rows]
  exact iInter_mono fun i=>preimage_mono Ioo_subset_Icc_self

theorem castZ_add (p q : ZTriple) : castZ (p+q)=castZ p+castZ q := by
  unfold castZ
  apply Prod.ext
  · simp
  · apply Prod.ext <;> simp

theorem castZ_neg (p : ZTriple) : castZ (-p)=-castZ p := by
  unfold castZ
  apply Prod.ext
  · simp
  · apply Prod.ext <;> simp

def lattice : AddSubgroup RTriple where
  carrier := L
  zero_mem' := by
    refine ⟨(0,0,0),by decide,?_⟩
    apply Prod.ext
    · simp [castZ]
    · apply Prod.ext <;> simp [castZ]
  add_mem' := by
    rintro x y ⟨u,hu,rfl⟩ ⟨v,hv,rfl⟩
    refine ⟨u+v,?_,(castZ_add _ _).symm⟩
    unfold resZ at *
    change (u.1+v.1+32*(u.2.1+v.2.1)+57*(u.2.2+v.2.2))%104=0
    omega
  neg_mem' := by
    rintro x ⟨u,hu,rfl⟩
    refine ⟨-u,?_,(castZ_neg _).symm⟩
    unfold resZ at *
    change (-u.1+32*(-u.2.1)+57*(-u.2.2))%104=0
    omega

theorem lattice_discrete : DiscreteTopology lattice := by
  rw [discreteTopology_iff_isOpen_singleton_zero]
  have h : ({0} : Set lattice)=Subtype.val ⁻¹' Metric.ball (0:RTriple) 1 := by
    ext x
    constructor
    · intro hx
      rcases Set.mem_singleton_iff.mp hx with rfl
      simp
    · intro hx
      change dist (x:RTriple) 0<1 at hx
      obtain ⟨p,hp,he⟩:=x.property
      have hh : ‖castZ p‖<1 := by simpa [he,dist_zero_right] using hx
      unfold castZ at hh
      simp only [Prod.norm_def,Real.norm_eq_abs,max_lt_iff,abs_lt] at hh
      have h1 : p.1=0 := by
        have h1l : -1<p.1 := by exact_mod_cast hh.1.1
        have h1r : p.1<1 := by exact_mod_cast hh.1.2
        omega
      have h2 : p.2.1=0 := by
        have h2l : -1<p.2.1 := by exact_mod_cast hh.2.1.1
        have h2r : p.2.1<1 := by exact_mod_cast hh.2.1.2
        omega
      have h3 : p.2.2=0 := by
        have h3l : -1<p.2.2 := by exact_mod_cast hh.2.2.1
        have h3r : p.2.2<1 := by exact_mod_cast hh.2.2.2
        omega
      apply Set.mem_singleton_iff.mpr
      apply Subtype.ext
      simp [he,castZ,h1,h2,h3]
  rw [h]
  exact Metric.isOpen_ball.preimage continuous_subtype_val

def vertices (i : Fin 4) : RTriple := castZ (![0,p1-p0,p2-p0,p3-p0] i)
def Q : Set RTriple := convexHull ℝ (range vertices)

theorem vertices_in_lattice : ∀ i,vertices i∈lattice := by
  intro i
  refine ⟨![0,p1-p0,p2-p0,p3-p0] i,?_,rfl⟩
  fin_cases i <;> decide

/-- Exact inverse barycentric coefficients of the tetrahedron, in ambient
coordinates, with the positive coefficient set open. -/
def t1 (p : RTriple) : ℝ := (-37*p.1-40*p.2.1-29*p.2.2)/208
def t2 (p : RTriple) : ℝ := (11*p.1+40*p.2.1+3*p.2.2)/208
def t3 (p : RTriple) : ℝ := (29*p.1-8*p.2.1-11*p.2.2)/208
def weights (p : RTriple) : Fin 4→ℝ := ![1-t1 p-t2 p-t3 p,t1 p,t2 p,t3 p]
def innerQ : Set RTriple := ⋂ i : Fin 4,{p | 0<weights p i}

theorem innerQ_open : IsOpen innerQ := by
  apply isOpen_iInter_of_finite
  intro i
  apply isOpen_lt continuous_const
  fin_cases i <;> simp [weights,t1,t2,t3] <;> fun_prop

theorem innerQ_nonempty : innerQ.Nonempty := by
  refine ⟨(1/2,3/2,-9/2),?_⟩
  simp only [innerQ,mem_iInter,mem_setOf_eq]
  intro i
  fin_cases i <;> norm_num [weights,t1,t2,t3]

theorem innerQ_subset_Q : innerQ⊆Q := by
  intro p hp
  have hw0 : ∀ i∈(Finset.univ:Finset (Fin 4)),0≤weights p i := by
    intro i hi
    exact (mem_iInter.mp hp i).le
  have hw1 : ∑ i : Fin 4,weights p i=1 := by simp [Fin.sum_univ_succ,weights]; ring
  have hv : ∀ i∈(Finset.univ:Finset (Fin 4)),vertices i∈Q :=
    fun i _=>subset_convexHull ℝ _ (mem_range_self i)
  have hsum : (∑ i : Fin 4,weights p i • vertices i)∈Q :=
    (convex_convexHull ℝ _).sum_mem hw0 hw1 hv
  have he : (∑ i : Fin 4,weights p i • vertices i)=p := by
    apply Prod.ext
    · simp [Fin.sum_univ_succ,weights,vertices,castZ,p0,p1,p2,p3,t1,t2,t3]
      ring
    · apply Prod.ext <;>
        simp [Fin.sum_univ_succ,weights,vertices,castZ,p0,p1,p2,p3,t1,t2,t3] <;> ring
  rwa [he] at hsum

theorem Q_full_dim : (interior Q).Nonempty :=
  innerQ_nonempty.mono (interior_maximal innerQ_subset_Q innerQ_open)

def shift : RTriple := castZ p0+(1/4,1/4,1/4)

theorem shifted_vertices_inside : ∀ i : Fin 4,shift+vertices i∈interior H := by
  intro i
  apply Hstrict_interior
  fin_cases i <;> norm_num [Hstrict,strictH,shift,vertices,castZ,p0,p1,p2,p3]

theorem shifted_Q_inside : ∀ q∈Q,shift+q∈interior H := by
  let f : RTriple ≃ᵃ[ℝ] RTriple := AffineEquiv.constVAdd ℝ RTriple shift
  have hconv : Convex ℝ (f ⁻¹' interior H) :=
    H_convex.interior.affine_preimage f.toAffineMap
  have hsub : range vertices⊆f ⁻¹' interior H := by
    rintro _ ⟨i,rfl⟩
    exact shifted_vertices_inside i
  exact fun q hq=>convexHull_min hsub hconv hq

theorem lattice_full_rank : Submodule.span ℝ (lattice:Set RTriple)=⊤ := by
  rw [eq_top_iff]
  intro x _
  let S := Submodule.span ℝ (lattice:Set RTriple)
  have he1 : castZ (104,0,0)∈S := Submodule.subset_span ⟨(104,0,0),by decide,rfl⟩
  have he2 : castZ (0,104,0)∈S := Submodule.subset_span ⟨(0,104,0),by decide,rfl⟩
  have he3 : castZ (0,0,104)∈S := Submodule.subset_span ⟨(0,0,104),by decide,rfl⟩
  have h := S.add_mem (S.smul_mem (x.1/104) he1) (S.add_mem (S.smul_mem (x.2.1/104) he2) (S.smul_mem (x.2.2/104) he3))
  have he : (x.1/104) • castZ (104,0,0) + ((x.2.1/104) • castZ (0,104,0)+(x.2.2/104) • castZ (0,0,104)) = x := by
    apply Prod.ext
    · simp [castZ]
    · apply Prod.ext <;> simp [castZ]
  rwa [he] at h

theorem H_nonempty : (interior H).Nonempty := ⟨_,shifted_vertices_inside 0⟩

/-- An actual counterexample: compact convex full-dimensional inclusion-minimal
covering body, discrete additive subgroup covering, and a finite lattice
tetrahedron with nonempty interior wholly inside the body's interior.
The spanning lattice condition also follows from the full-dimensional lattice
tetrahedron. -/
theorem counterexample_LX34 :
    IsCompact H ∧ Convex ℝ H ∧ (interior H).Nonempty ∧ DiscreteTopology lattice ∧
    Submodule.span ℝ (lattice:Set RTriple)=⊤ ∧
    (∀ p : RTriple,∃ h∈H,∃ l∈(lattice:Set RTriple),p=h+l) ∧
    (∀ C⊆H,IsClosed C→Convex ℝ C→
      (∀ p : RTriple,∃ h∈C,∃ l∈(lattice:Set RTriple),p=h+l)→C=H) ∧
    (∀ i,vertices i∈lattice) ∧ (interior Q).Nonempty ∧
    (∀ q∈Q,shift+q∈interior H) :=
  ⟨H_compact,H_convex,H_nonempty,lattice_discrete,lattice_full_rank,cover_H,H_minimal,
    vertices_in_lattice,Q_full_dim,shifted_Q_inside⟩

#print axioms H_closed
#print axioms H_convex
#print axioms H_compact
#print axioms lattice_discrete
#print axioms lattice_full_rank
#print axioms Q_full_dim
#print axioms shifted_Q_inside
#print axioms counterexample_LX34

end
end LX104
