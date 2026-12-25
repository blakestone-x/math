module
public import LX9Counterexample
public import Mathlib.Order.Zorn
public import Mathlib.Tactic.Abel
public import Mathlib.Analysis.Normed.Group.Uniform
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Algebra.Group.Pointwise

@[expose] public section
namespace LX9

open Set

def Cover (P : Set Point) : Prop := ∀ x : Point,∃ z : ZTriple,x-castZ z∈P
def Symmetric (P : Set Point) : Prop := ∀ x∈P,-x∈P
def LatticePoints : Set Point := Set.range castZ

theorem castZ_neg (z : ZTriple) : castZ (-z)=-castZ z := by
  apply Prod.ext
  · simp [castZ]
  · apply Prod.ext <;> simp [castZ]

theorem latticePoints_closed : IsClosed LatticePoints := by
  have he : LatticePoints =
      Set.range ((↑) : ℤ→ℝ) ×ˢ (Set.range ((↑) : ℤ→ℝ) ×ˢ Set.range ((↑) : ℤ→ℝ)) := by
    ext p
    constructor
    · rintro ⟨z,rfl⟩
      exact ⟨⟨z.1,rfl⟩,⟨z.2.1,rfl⟩,⟨z.2.2,rfl⟩⟩
    · rintro ⟨⟨i,hi⟩,⟨j,hj⟩,⟨k,hk⟩⟩
      exact ⟨(i,j,k),Prod.ext hi (Prod.ext hj hk)⟩
  rw [he]
  exact Real.isClosed_range_intCast.prod (Real.isClosed_range_intCast.prod Real.isClosed_range_intCast)

def cosetRep (x : Point) : Set Point := (fun y=>x-y) ⁻¹' LatticePoints
theorem cosetRep_closed (x : Point) : IsClosed (cosetRep x) :=
  latticePoints_closed.preimage (continuous_const.sub continuous_id)

theorem cover_iff_rep (P : Set Point) : Cover P ↔ ∀ x,(P∩cosetRep x).Nonempty := by
  constructor
  · intro h x
    obtain ⟨z,hz⟩:=h x
    refine ⟨x-castZ z,hz,?_⟩
    exact ⟨z,by abel⟩
  · intro h x
    obtain ⟨y,hy,hz⟩:=h x
    obtain ⟨z,hz⟩:=hz
    refine ⟨z,?_⟩
    have he : x-castZ z=y := by rw [hz]; exact sub_sub_cancel _ _
    rwa [he]

def SymCoverInside (P : Set Point) : Prop :=
  P⊆K ∧ IsClosed P ∧ Convex ℝ P ∧ Symmetric P ∧ Cover P

theorem K_symCover : SymCoverInside K :=
  ⟨Subset.rfl,K_closed,K_convex,fun _=>K_symmetric,cover_all⟩

/-- Zorn's lemma in the class of symmetric covering subbodies; compact
intersection of closed coset representatives supplies the lower bound. -/
theorem exists_minimal_symmetric :
    ∃ P : Set Point, SymCoverInside P ∧
      ∀ Q, SymCoverInside Q → Q⊆P → Q=P := by
  classical
  let S : Set (Set Point) := {P | SymCoverInside P}
  have hK : K∈S := K_symCover
  obtain ⟨P,_,hm⟩:=zorn_superset_nonempty S (fun C hCs hc hne=>by
    let P0 := ⋂₀ C
    have hsub : P0⊆K := by
      obtain ⟨Q,hQ⟩:=hne
      exact (sInter_subset_of_mem hQ).trans (hCs hQ).1
    have hcl : IsClosed P0 :=
      isClosed_sInter fun Q hQ=>(hCs hQ).2.1
    have hcv : Convex ℝ P0 :=
      convex_sInter fun Q hQ=>(hCs hQ).2.2.1
    have hsy : Symmetric P0 := by
      intro x hx
      simp only [P0,mem_sInter] at hx ⊢
      intro Q hQ
      exact (hCs hQ).2.2.2.1 _ (hx _ hQ)
    have hcover : Cover P0 := by
      rw [cover_iff_rep]
      intro x
      let t : C→Set Point := fun Q=>Q.val∩cosetRep x
      letI : Nonempty C := by
        obtain ⟨Q,hQ⟩:=hne
        exact ⟨⟨Q,hQ⟩⟩
      have hdir : Directed (· ⊇ ·) t := by
        intro i j
        rcases hc.total i.2 j.2 with h|h
        · exact ⟨i,Subset.rfl,inter_subset_inter_left _ h⟩
        · exact ⟨j,inter_subset_inter_left _ h,Subset.rfl⟩
      have hne' : ∀ i,(t i).Nonempty := fun i=>(cover_iff_rep i.val).mp (hCs i.2).2.2.2.2 x
      have hcl' : ∀ i,IsClosed (t i) := fun i=>(hCs i.2).2.1.inter (cosetRep_closed x)
      have hcomp : ∀ i,IsCompact (t i) := by
        intro i
        exact K_compact.of_isClosed_subset (hcl' i) (inter_subset_left.trans (hCs i.2).1)
      obtain ⟨y,hy⟩:=IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t hdir hne' hcomp hcl'
      refine ⟨y,?_⟩
      have hy' : ∀ i:C,y∈t i := mem_iInter.mp hy
      exact ⟨mem_sInter.mpr fun Q hQ=>(hy' ⟨Q,hQ⟩).1,(hy' (Classical.choice (inferInstance : Nonempty C))).2⟩
    exact ⟨P0,⟨hsub,hcl,hcv,hsy,hcover⟩,fun _ hQ=>sInter_subset_of_mem hQ⟩) K hK
  exact ⟨P,hm.prop,fun Q hQ hsub=>hm.eq_of_subset hQ hsub⟩

theorem cover_nonempty_interior {P : Set Point} (hcl : IsClosed P) (hc : Cover P) :
    (interior P).Nonempty := by
  let t : ZTriple→Set Point := fun z=>(fun x=>x-castZ z) ⁻¹' P
  have hcl' : ∀ z,IsClosed (t z) := fun z=>hcl.preimage (continuous_id.sub continuous_const)
  have hU : (⋃ z,t z)=univ := by
    apply Set.eq_univ_of_forall
    intro x
    obtain ⟨z,hz⟩:=hc x
    exact mem_iUnion.mpr ⟨z,hz⟩
  obtain ⟨z,⟨x,hx⟩⟩:=nonempty_interior_of_iUnion_of_closed hcl' hU
  let f : Point≃ₜPoint := Homeomorph.subRight (castZ z)
  have ho : IsOpen (f '' interior (t z)) := f.isOpenMap _ isOpen_interior
  have hsub : f '' interior (t z)⊆P := by
    rintro _ ⟨y,hy,rfl⟩
    change y-castZ z ∈ P
    exact (interior_subset hy : y ∈ t z)
  exact ⟨f x,interior_maximal hsub ho ⟨x,hx,rfl⟩⟩

#print axioms exists_minimal_symmetric
#print axioms cover_nonempty_interior

end LX9
