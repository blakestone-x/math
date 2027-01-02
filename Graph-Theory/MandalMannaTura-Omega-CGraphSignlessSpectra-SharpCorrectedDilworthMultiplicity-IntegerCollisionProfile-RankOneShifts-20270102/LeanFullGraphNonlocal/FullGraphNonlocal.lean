import GraphCorrespondence
import Mathlib.Combinatorics.SimpleGraph.Metric
open scoped Matrix BigOperators
namespace CGraphFull
open CGraphSeq CGraphTrace CGraphQuotient CGraphActual
noncomputable section
def δ (i : ℕ) : ℝ := if i%2=0 then 1 else 0
def localValue (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) : ℝ :=
  (graph k a b).degree u-δ u.1.val
theorem same_degree (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b) (h : u.1=v.1) :
    (graph k a b).degree u=(graph k a b).degree v := by
  rw [degree_sum_cells,degree_sum_cells]
  apply Finset.sum_congr rfl
  intro j hj
  rw [countCell_formula,countCell_formula,h]
theorem adjacency_row_diff (k : ℕ) (a b : ℕ→ℕ) (u v w : V k a b) (h : u.1=v.1) :
    (graph k a b).adjMatrix ℝ u w-(graph k a b).adjMatrix ℝ v w =
      δ u.1.val*((if v=w then (1:ℝ) else 0)-(if u=w then 1 else 0)) := by
  by_cases huv : u=v
  · subst v; simp
  · by_cases hwu : w=u
    · subst w
      have hh := adjacent_same k a b v u h.symm (Ne.symm huv)
      by_cases hp : u.1.val%2=0
      · have ha := hh.mpr (by rwa [←h])
        simp [SimpleGraph.adjMatrix_apply,δ,hp,ha,(Ne.symm huv)]
      · have ha : ¬(graph k a b).Adj v u := fun hg => hp (by simpa [h] using hh.mp hg)
        simp [SimpleGraph.adjMatrix_apply,δ,hp,ha,(Ne.symm huv)]
    · by_cases hwv : w=v
      · subst w
        have hh := adjacent_same k a b u v h huv
        by_cases hp : u.1.val%2=0
        · have ha := hh.mpr hp
          simp [SimpleGraph.adjMatrix_apply,δ,hp,ha,huv]
        · have ha := hh.not.mpr hp
          simp [SimpleGraph.adjMatrix_apply,δ,hp,ha,huv]
      · have he : (graph k a b).Adj u w ↔ (graph k a b).Adj v w := by
          simp [graph,(Ne.symm hwu),(Ne.symm hwv),h]
        simp [SimpleGraph.adjMatrix_apply,he,(Ne.symm hwv),(Ne.symm hwu)]
theorem adjacency_diff (k : ℕ) (a b : ℕ→ℕ) (f : V k a b→ℝ)
    (u v : V k a b) (h : u.1=v.1) :
    ((graph k a b).adjMatrix ℝ*ᵥf) u-((graph k a b).adjMatrix ℝ*ᵥf) v =
      δ u.1.val*(f v-f u) := by
  change (∑ w, (graph k a b).adjMatrix ℝ u w*f w)-(∑ w, (graph k a b).adjMatrix ℝ v w*f w)=_
  rw [←Finset.sum_sub_distrib]
  simp_rw [←sub_mul,adjacency_row_diff k a b u v _ h,mul_assoc]
  rw [←Finset.mul_sum]
  simp_rw [sub_mul]
  rw [Finset.sum_sub_distrib]
  simp
theorem shifted_diff (k : ℕ) (a b : ℕ→ℕ) (s : ℝ) (f : V k a b→ℝ)
    (u v : V k a b) (h : u.1=v.1) :
    (shiftedGraph k a b s*ᵥf) u-(shiftedGraph k a b s*ᵥf) v =
      localValue k a b u*(f u-f v) := by
  rw [shiftedGraph,Matrix.add_mulVec,Matrix.add_mulVec,Matrix.smul_mulVec]
  simp only [Pi.add_apply,Pi.smul_apply,smul_eq_mul,SimpleGraph.degMatrix,Matrix.mulVec_diagonal]
  have hh := adjacency_diff k a b f u v h
  have hd := same_degree k a b u v h
  have he : ((Matrix.of fun _ _ : V k a b=> (1:ℝ))*ᵥf) u =
      ((Matrix.of fun _ _ : V k a b=> (1:ℝ))*ᵥf) v := by rfl
  rw [←hd,he]
  unfold localValue
  nlinarith [hh]
theorem same_cell_large (k : ℕ) (a b : ℕ→ℕ) (u v : V k a b)
    (h : u.1=v.1) (hn : u≠v) : 2 ≤ α a b u.1.val := by
  rcases u with ⟨i,p⟩
  rcases v with ⟨j,q⟩
  dsimp at h
  subst j
  have hpq : p.val≠q.val := fun h' => hn (congrArg (Sigma.mk i) (Fin.ext h'))
  have hp := p.isLt
  have hq := q.isLt
  change 2 ≤ α a b i.val
  omega
theorem nonlocal_constant (k : ℕ) (a b : ℕ→ℕ) (x s : ℝ)
    (hx : ∀ u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x)
    (f : V k a b→ℝ) (hf : shiftedGraph k a b s*ᵥf=x•f)
    (u v : V k a b) (h : u.1=v.1) : f u=f v := by
  by_cases hn : u=v
  · subst v; rfl
  have he := shifted_diff k a b s f u v h
  rw [hf] at he
  simp only [Pi.smul_apply,smul_eq_mul] at he
  have hprod : (localValue k a b u-x)*(f u-f v)=0 := by nlinarith [he]
  exact sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_left (sub_ne_zero.mpr (hx u (same_cell_large k a b u v h hn))))
theorem lift_injective (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) :
    Function.Injective (liftConst k a b) := by
  intro v w h
  funext i
  exact congrFun h (rep k a b ha hb i)
def restrictConst (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (v : V k a b→ℝ) : Fin (2*k)→ℝ :=
  fun i => v (rep k a b ha hb i)
theorem lift_restrict (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (x s : ℝ) (hx : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x)
    (f : V k a b→ℝ) (hf : shiftedGraph k a b s*ᵥf=x•f) :
    liftConst k a b (restrictConst k a b ha hb f)=f := by
  funext u
  exact nonlocal_constant k a b x s hx f hf (rep k a b ha hb u.1) u rfl
theorem kernel_iff_eigen {T : Type*} [Fintype T] [DecidableEq T] (M : Matrix T T ℝ)
    (x : ℝ) (v : T→ℝ) : v∈LinearMap.ker (M-x•1).mulVecLin ↔ M*ᵥv=x•v := by
  change (M-x•1)*ᵥv=0 ↔ _
  rw [Matrix.sub_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec,sub_eq_zero]
theorem quotient_restrict_eigen (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (x s : ℝ) (hx : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x)
    (f : V k a b→ℝ) (hf : shiftedGraph k a b s*ᵥf=x•f) :
    quotient k a b s*ᵥrestrictConst k a b ha hb f=x•restrictConst k a b ha hb f := by
  apply lift_injective k a b ha hb
  rw [←quotient_action k a b ha hb s]
  rw [lift_restrict k a b ha hb x s hx f hf,hf]
  funext u
  change x*f u=x*restrictConst k a b ha hb f u.1
  have h := congrFun (lift_restrict k a b ha hb x s hx f hf) u
  change restrictConst k a b ha hb f u.1=f u at h
  rw [h]
theorem graph_lift_eigen (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (x s : ℝ) (v : Fin (2*k)→ℝ) (hv : quotient k a b s*ᵥv=x•v) :
    shiftedGraph k a b s*ᵥliftConst k a b v=x•liftConst k a b v := by
  rw [quotient_action k a b ha hb s v,hv]
  rfl
noncomputable def graphKernelEquiv (k : ℕ) (a b : ℕ→ℕ) (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (x s : ℝ) (hx : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x) :
    LinearMap.ker (shiftedGraph k a b s-x•1).mulVecLin ≃ₗ[ℝ]
      LinearMap.ker (quotient k a b s-x•1).mulVecLin where
  toFun f := ⟨restrictConst k a b ha hb f.val,(kernel_iff_eigen _ _ _).mpr
    (quotient_restrict_eigen k a b ha hb x s hx f.val ((kernel_iff_eigen _ _ _).mp f.property))⟩
  invFun v := ⟨liftConst k a b v.val,(kernel_iff_eigen _ _ _).mpr
    (graph_lift_eigen k a b ha hb x s v.val ((kernel_iff_eigen _ _ _).mp v.property))⟩
  left_inv f := by
    apply Subtype.ext
    exact lift_restrict k a b ha hb x s hx f.val ((kernel_iff_eigen _ _ _).mp f.property)
  right_inv v := by ext; rfl
  map_add' f g := rfl
  map_smul' r f := rfl
theorem full_nonlocal_bound (k : ℕ) (a b : ℕ→ℕ) (hk : 0<k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (x s : ℝ)
    (hx : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x) :
    Module.finrank ℝ (LinearMap.ker (shiftedGraph k a b s-x•1).mulVecLin)≤(CGraphBound.largeSet k a b).card+2 := by
  rw [(graphKernelEquiv k a b ha hb x s hx).finrank_eq]
  exact quotient_sharp_bound k a b hk ha hb x s
theorem full_noninteger_simple (k : ℕ) (a b : ℕ→ℕ)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (x s : ℝ) (hx : ∀n : ℤ, (n:ℝ)≠x) :
    Module.finrank ℝ (LinearMap.ker (shiftedGraph k a b s-x•1).mulVecLin)≤1 := by
  have hlocal : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x := by
    intro u _
    unfold localValue δ
    split
    · have hh := hx (((graph k a b).degree u:ℤ)-1)
      simpa using hh
    · simpa using hx ((graph k a b).degree u:ℤ)
  rw [(graphKernelEquiv k a b ha hb x s hlocal).finrank_eq]
  exact quotient_simple_outside_candidate k a b ha hb x s (fun i _=>hx _)
end
end CGraphFull

namespace CGraphDistance
open CGraphSeq CGraphActual CGraphFull
noncomputable section
def J (k : ℕ) (a b : ℕ→ℕ) : Matrix (V k a b) (V k a b) ℝ :=
  Matrix.of (fun _ _ => 1)
def Dist (k : ℕ) (a b : ℕ→ℕ) : Matrix (V k a b) (V k a b) ℝ := fun u v => (graph k a b).dist u v
def Transmission (k : ℕ) (a b : ℕ→ℕ) (u : V k a b) : ℝ :=
  ∑ v, Dist k a b u v
def DQ (k : ℕ) (a b : ℕ→ℕ) : Matrix (V k a b) (V k a b) ℝ :=
  Matrix.diagonal (Transmission k a b) + Dist k a b
theorem nonedge_common (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (u v : V k a b) (_hne : u≠v) (hn : ¬(graph k a b).Adj u v) :
    ((graph k a b).commonNeighbors u v).Nonempty := by
  let last : Fin (2*k) := ⟨2*k-1,by omega⟩
  have hlast : last.val%2=1 := by dsimp [last]; omega
  by_cases hu : u.1=last
  · by_cases hv : v.1=last
    · let z := rep k a b ha hb (⟨0,by omega⟩ : Fin (2*k))
      have huz : z.1.val < u.1.val := by change 0 < u.1.val; rw [hu]; dsimp [last]; omega
      have hvz : z.1.val < v.1.val := by change 0 < v.1.val; rw [hv]; dsimp [last]; omega
      exact ⟨z, ((adjacent_earlier k a b z u huz).mpr (by simpa [hu] using hlast)).symm,
        ((adjacent_earlier k a b z v hvz).mpr (by simpa [hv] using hlast)).symm⟩
    · have hlt : v.1.val < u.1.val := by
        have hvn : v.1.val ≠ 2*k-1 := fun h' => hv (Fin.ext h')
        have hvi := v.1.isLt
        rw [hu]
        change v.1.val < 2*k-1
        omega
      exact False.elim (hn (((adjacent_earlier k a b v u hlt).mpr (by simpa [hu] using hlast)).symm))
  · by_cases hv : v.1=last
    · have hlt : u.1.val < v.1.val := by
        have hun : u.1.val ≠ 2*k-1 := fun h' => hu (Fin.ext h')
        have hui := u.1.isLt
        rw [hv]
        change u.1.val < 2*k-1
        omega
      exact False.elim (hn ((adjacent_earlier k a b u v hlt).mpr (by simpa [hv] using hlast)))
    · let z := rep k a b ha hb last
      have hul : u.1.val < z.1.val := by
        have hun : u.1.val ≠ 2*k-1 := fun h' => hu (Fin.ext h')
        have hui := u.1.isLt
        change u.1.val < 2*k-1
        omega
      have hvl : v.1.val < z.1.val := by
        have hvn : v.1.val ≠ 2*k-1 := fun h' => hv (Fin.ext h')
        have hvi := v.1.isLt
        change v.1.val < 2*k-1
        omega
      exact ⟨z,(adjacent_earlier k a b u z hul).mpr hlast,(adjacent_earlier k a b v z hvl).mpr hlast⟩
theorem dist_nonedge (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p)
    (u v : V k a b) (hne : u≠v) (hn : ¬(graph k a b).Adj u v) :
    (graph k a b).dist u v=2 := by
  unfold SimpleGraph.dist
  rw [SimpleGraph.edist_eq_two_iff.mpr ⟨hne,hn,nonedge_common k a b hk ha hb u v hne hn⟩]
  decide
theorem dist_identity (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) :
    Dist k a b=(2:ℝ)•(J k a b-1)-(graph k a b).adjMatrix ℝ := by
  ext u v
  by_cases he : u=v
  · subst v
    simp [Dist,J,SimpleGraph.adjMatrix_apply]
  · by_cases h : (graph k a b).Adj u v
    · norm_num [Dist,J,SimpleGraph.adjMatrix_apply,he,h,SimpleGraph.dist_eq_one_iff_adj.mpr h]
    · simp [Dist,J,SimpleGraph.adjMatrix_apply,he,h,dist_nonedge k a b hk ha hb u v he h]
theorem transmission_identity (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (u : V k a b) :
    Transmission k a b u=2*((Fintype.card (V k a b):ℝ)-1)-(graph k a b).degree u := by
  rw [Transmission,dist_identity k a b hk ha hb]
  simp [Matrix.sub_apply,Matrix.smul_apply,smul_eq_mul,Finset.sum_sub_distrib,←Finset.mul_sum,
    J,Matrix.one_apply,SimpleGraph.adjMatrix_apply]
  rw [←(graph k a b).card_neighborFinset_eq_degree,(graph k a b).neighborFinset_eq_filter]
theorem DQ_identity (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) :
    DQ k a b=(2*((Fintype.card (V k a b):ℝ)-2))•1-shiftedGraph k a b (-2) := by
  rw [DQ,dist_identity k a b hk ha hb]
  ext u v
  by_cases he : u=v
  · subst v
    simp [transmission_identity k a b hk ha hb,shiftedGraph,J,SimpleGraph.degMatrix,SimpleGraph.adjMatrix_apply]
    ring
  · simp [shiftedGraph,J,SimpleGraph.degMatrix,SimpleGraph.adjMatrix_apply,he]
    ring
theorem DQ_local_eq (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (u : V k a b) :
    2*((Fintype.card (V k a b):ℝ)-2)-localValue k a b u =
      Transmission k a b u-2+δ u.1.val := by
  rw [transmission_identity k a b hk ha hb,localValue]
  ring
theorem DQ_ker_reflect (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (θ : ℝ) :
    LinearMap.ker (DQ k a b-θ•1).mulVecLin =
      LinearMap.ker (shiftedGraph k a b (-2)-(2*((Fintype.card (V k a b):ℝ)-2)-θ)•1).mulVecLin := by
  have he : DQ k a b-θ•1 =
      -(shiftedGraph k a b (-2)-(2*((Fintype.card (V k a b):ℝ)-2)-θ)•1) := by
    rw [DQ_identity k a b hk ha hb]
    ext i j
    simp [sub_smul]
    ring
  rw [he]
  ext v
  change (-(shiftedGraph k a b (-2)-(2*((Fintype.card (V k a b):ℝ)-2)-θ)•1))*ᵥv=0 ↔
    (shiftedGraph k a b (-2)-(2*((Fintype.card (V k a b):ℝ)-2)-θ)•1)*ᵥv=0
  rw [Matrix.neg_mulVec,neg_eq_zero]
theorem DQ_nonlocal_bound (k : ℕ) (a b : ℕ→ℕ) (hk : 0 < k)
    (ha : ∀ p<k,0 < a p) (hb : ∀ p<k,0 < b p) (θ : ℝ)
    (hθ : ∀ u : V k a b, 2 ≤ α a b u.1.val → Transmission k a b u-2+δ u.1.val≠θ) :
    Module.finrank ℝ (LinearMap.ker (DQ k a b-θ•1).mulVecLin) ≤
      min k ((CGraphBound.largeSet k a b).card+2) := by
  let x := 2*((Fintype.card (V k a b):ℝ)-2)-θ
  have hx : ∀u : V k a b, 2 ≤ α a b u.1.val → localValue k a b u≠x := by
    intro u hu h
    have he := DQ_local_eq k a b hk ha hb u
    apply hθ u hu
    dsimp [x] at h
    linarith
  rw [DQ_ker_reflect k a b hk ha hb θ]
  change Module.finrank ℝ (LinearMap.ker (shiftedGraph k a b (-2)-x•1).mulVecLin)≤_
  rw [(graphKernelEquiv k a b ha hb x (-2) hx).finrank_eq]
  exact le_min (CGraphHalf.quotient_half k a b hk ha hb x (-2) (by norm_num))
    (CGraphQuotient.quotient_sharp_bound k a b hk ha hb x (-2))
end
end CGraphDistance

#print axioms CGraphFull.same_degree
#print axioms CGraphFull.adjacency_row_diff
#print axioms CGraphFull.adjacency_diff
#print axioms CGraphFull.shifted_diff
#print axioms CGraphFull.same_cell_large
#print axioms CGraphFull.nonlocal_constant
#print axioms CGraphFull.lift_injective
#print axioms CGraphFull.lift_restrict
#print axioms CGraphFull.kernel_iff_eigen
#print axioms CGraphFull.quotient_restrict_eigen
#print axioms CGraphFull.graph_lift_eigen
#print axioms CGraphFull.full_nonlocal_bound
#print axioms CGraphFull.full_noninteger_simple
#print axioms CGraphDistance.nonedge_common
#print axioms CGraphDistance.dist_nonedge
#print axioms CGraphDistance.dist_identity
#print axioms CGraphDistance.transmission_identity
#print axioms CGraphDistance.DQ_identity
#print axioms CGraphDistance.DQ_local_eq
#print axioms CGraphDistance.DQ_ker_reflect
#print axioms CGraphDistance.DQ_nonlocal_bound
