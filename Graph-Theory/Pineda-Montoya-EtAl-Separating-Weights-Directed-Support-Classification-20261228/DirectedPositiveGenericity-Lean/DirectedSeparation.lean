import DirectedMoving
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.FieldTheory.Normal.Basic
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Eigenspace.Semisimple
import Mathlib.LinearAlgebra.Eigenspace.Zero
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable

noncomputable section
namespace DirectedSeparation
open Matrix Finset
open scoped BigOperators
open DirectedCycleCoeff DirectedConnectivity DirectedMoving

set_option linter.unusedSectionVars false

variable {V F L : Type*} [Fintype V] [DecidableEq V] [Field F] [Field L] [Algebra F L]

def linFunc (f : V → L) : (V → L) →ₗ[L] L where
  toFun x := dotProduct f x
  map_add' x y := dotProduct_add f x y
  map_smul' r x := dotProduct_smul r f x

theorem linFunc_apply (f x : V → L) : linFunc f x = dotProduct f x := rfl

theorem map_eigen (A : Matrix V V F) (σ : L ≃ₐ[F] L) (μ : L) (x : V → L)
    (hx : (A.map (algebraMap F L)).mulVec x = μ • x) :
    (A.map (algebraMap F L)).mulVec (fun i => σ (x i)) =
      σ μ • (fun i => σ (x i)) := by
  funext i
  have hi := congrArg (fun y : V → L => σ (y i)) hx
  simp only [Matrix.mulVec, dotProduct, Matrix.map_apply, Pi.smul_apply, smul_eq_mul,
    map_sum, map_mul, AlgEquiv.commutes] at hi ⊢
  exact hi

theorem map_dot (f : V → F) (σ : L ≃ₐ[F] L) (x : V → L) :
    dotProduct (fun i => algebraMap F L (f i)) (fun i => σ (x i)) =
      σ (dotProduct (fun i => algebraMap F L (f i)) x) := by
  simp [dotProduct, map_sum, map_mul, AlgEquiv.commutes]

theorem eigenspace_proportional
    (T : Module.End L (V → L)) (hsep : T.charpoly.Separable) (μ : L)
    (x y : V → L) (hx : x ≠ 0)
    (he : T x = μ • x) (hy : T y = μ • y) :
    ∃ c : L, y = c • x := by
  let S := T.eigenspace μ
  let xv : S := ⟨x,Module.End.mem_eigenspace_iff.mpr he⟩
  let yv : S := ⟨y,Module.End.mem_eigenspace_iff.mpr hy⟩
  have hxv : xv ≠ 0 := by
    intro hh
    exact hx (congrArg Subtype.val hh)
  have hle : Module.finrank L S ≤ 1 :=
    (LinearMap.finrank_eigenspace_le T μ).trans (Polynomial.rootMultiplicity_le_one_of_separable hsep μ)
  have hge : 1 ≤ Module.finrank L S := Submodule.one_le_finrank_iff.mpr (by
    intro hh
    apply hx
    exact (Submodule.mem_bot L).mp (hh ▸ xv.property))
  have hd : Module.finrank L S = 1 := le_antisymm hle hge
  obtain ⟨c,hc⟩ := (finrank_eq_one_iff_of_nonzero' xv hxv).mp hd yv
  exact ⟨c,(congrArg Subtype.val hc).symm⟩

theorem eigen_root (A : Matrix V V F) (p : Polynomial F)
    (h : A.charpoly = Polynomial.X * p) (μ : L) (hμ : μ ≠ 0)
    (x : V → L) (hx : x ≠ 0)
    (he : (A.map (algebraMap F L)).mulVec x = μ • x) :
    Polynomial.aeval μ p = 0 := by
  let T := (A.map (algebraMap F L)).toLin'
  have hx' : Module.End.HasEigenvector T μ x := ⟨Module.End.mem_eigenspace_iff.mpr
    (by simpa [T, Matrix.toLin'_apply] using he),hx⟩
  have hr := (Module.End.hasEigenvalue_iff_isRoot_charpoly T μ).mp (Module.End.hasEigenvalue_of_hasEigenvector hx')
  have hc : T.charpoly = Polynomial.X * p.map (algebraMap F L) := by
    change ((A.map (algebraMap F L)).toLin').charpoly = _
    rw [Matrix.charpoly_toLin',Matrix.charpoly_map,h,Polynomial.map_mul,Polynomial.map_X]
  rw [hc,Polynomial.IsRoot,Polynomial.eval_mul,Polynomial.eval_X,Polynomial.eval_map] at hr
  exact (mul_eq_zero.mp hr).resolve_left hμ

theorem conjugate_irreducible_roots [Normal F L] (p : Polynomial F)
    (hi : Irreducible p) (hm : p.Monic) (z μ : L)
    (hz : Polynomial.aeval z p = 0) (hμ : Polynomial.aeval μ p = 0) :
    ∃ σ : L ≃ₐ[F] L, σ z = μ := by
  have hmin := minpoly.eq_of_irreducible_of_monic hi hz hm
  have ha : IsAlgebraic F z := ⟨p,hi.ne_zero,hz⟩
  rw [hmin] at hμ
  exact minpoly.exists_algEquiv_of_root' ha hμ


theorem functional_nonzero_on_moving_eigenvector [Normal F L] [IsAlgClosed L]
    (A : Matrix V V F) (p : Polynomial F)
    (hfull : A.charpoly = Polynomial.X * p) (hm : p.Monic)
    (hi : Irreducible p) (hsep : A.charpoly.Separable)
    (f : V → F) (hf : f ᵥ* A ≠ 0)
    (z : L) (hz : z ≠ 0) (x : V → L) (hx : x ≠ 0)
    (hex : (A.map (algebraMap F L)).mulVec x = z • x) :
    dotProduct (fun i => algebraMap F L (f i)) x ≠ 0 := by
  classical
  intro hbad
  let B := A.map (algebraMap F L)
  let T : Module.End L (V → L) := B.toLin'
  let fl : V → L := fun i => algebraMap F L (f i)
  let g : (V → L) →ₗ[L] L := (linFunc fl).comp T
  have htsep : T.charpoly.Separable := by
    change ((A.map (algebraMap F L)).toLin').charpoly.Separable
    rw [Matrix.charpoly_toLin',Matrix.charpoly_map]
    exact hsep.map
  have htsemi : T.IsSemisimple :=
    Module.End.isSemisimple_of_squarefree_aeval_eq_zero htsep.squarefree
      (LinearMap.aeval_self_charpoly T)
  have hrootz := eigen_root A p hfull z hz x hx hex
  have hkill : ∀ μ : L, T.eigenspace μ ≤ g.ker := by
    intro μ y hy
    have hye := Module.End.mem_eigenspace_iff.mp hy
    rw [LinearMap.mem_ker]
    change linFunc fl (T y) = 0
    rw [hye,linFunc_apply,dotProduct_smul]
    by_cases hμ : μ = 0
    · simp [hμ]
    by_cases hy0 : y = 0
    · simp [hy0]
    have hrootμ := eigen_root A p hfull μ hμ y hy0 (by
      change B.mulVec y = _
      exact hye)
    obtain ⟨σ,hσ⟩ := conjugate_irreducible_roots p hi hm z μ hrootz hrootμ
    let x' : V → L := fun i => σ (x i)
    have hnx' : x' ≠ 0 := by
      intro hzero
      apply hx
      funext i
      apply σ.injective
      simpa [x'] using congrArg (fun w : V → L => w i) hzero
    have he' : T x' = μ • x' := by
      change B.mulVec x' = _
      simpa [B,x',hσ] using map_eigen A σ z x hex
    have hfx' : dotProduct fl x' = 0 := by
      change dotProduct (fun i => algebraMap F L (f i)) (fun i => σ (x i)) = 0
      rw [map_dot,hbad,map_zero]
    obtain ⟨c,hc⟩ := eigenspace_proportional T htsep μ x' y hnx' he' hye
    rw [hc,dotProduct_smul,hfx']
    simp
  have htop : g.ker = ⊤ := by
    apply top_le_iff.mp
    rw [← htsemi.iSup_eigenspace_eq_top]
    exact iSup_le hkill
  have hg : g = 0 := LinearMap.ker_eq_top.mp htop
  apply hf
  funext i
  apply (algebraMap F L).injective
  have he := congrArg (fun h : (V → L) →ₗ[L] L => h (Pi.single i 1)) hg
  change dotProduct fl (B.mulVec (Pi.single i 1)) = 0 at he
  rw [Matrix.dotProduct_mulVec,dotProduct_single,mul_one] at he
  simp only [Matrix.vecMul, dotProduct, Pi.zero_apply, map_zero, map_sum, map_mul]
  simpa [B,fl,Matrix.vecMul,dotProduct] using he


section Graph

variable {E K : Type*} [Fintype E] [DecidableEq E] [Field K]

abbrev WF (E K : Type*) [Field K] := FractionRing (MvPolynomial E K)

def genericA (s t : E → V) : Matrix V V (WF E K) :=
  (symL (K:=K) s t).map (algebraMap (MvPolynomial E K) (WF E K))

def genericP (s t : E → V) : Polynomial (WF E K) :=
  (moving (K:=K) s t).map (algebraMap (MvPolynomial E K) (WF E K))

theorem generic_full [Nonempty V] (s t : E → V) :
    (genericA (K:=K) s t).charpoly = Polynomial.X * genericP s t := by
  rw [genericA,Matrix.charpoly_map,← full,full_eq_X_moving,Polynomial.map_mul,Polynomial.map_X]
  rfl

theorem genericP_monic [Nonempty V] (s t : E → V) :
    (genericP (K:=K) s t).Monic := (moving_monic s t).map _

theorem symbolic_functional_nonzero [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e ≠ t e) (hconn : strong s t) (f : V → K)
    (hf : ∃ v, f v ≠ 0) :
    (fun i => MvPolynomial.C (f i)) ᵥ* symL (K:=K) s t ≠ 0 := by
  classical
  obtain ⟨v,hv⟩ := hf
  obtain ⟨a,ha⟩ := incoming_exists s t hconn v
  let w : E → K := fun e => if e=a then 1 else 0
  intro hzero
  have hh := congrArg (fun g : V → MvPolynomial E K => MvPolynomial.eval w (g v)) hzero
  change MvPolynomial.eval w (((fun i => MvPolynomial.C (f i)) ᵥ* symL (K:=K) s t) v) = 0 at hh
  have hL : ∀ i : V, MvPolynomial.eval w (symL (K:=K) s t i v) = L s t w i v := by
    intro i
    exact congrFun (congrFun (eval_symbolic_L s t w) i) v
  simp only [Matrix.vecMul,dotProduct,map_sum,map_mul,MvPolynomial.eval_C,hL] at hh
  have hentry : ∀ i : V, L s t w i v = indicator i v := by
    intro i
    rw [laplacian_entry,Finset.sum_eq_single a]
    · simp [w,ha,indicator,show v ≠ s a from by rw [←ha]; exact Ne.symm (hloop a)]
    · intro e _ he
      simp [w,he]
    · simp
  simp only [hentry] at hh
  have hsum : ∑ i : V, f i * indicator i v = f v := by
    simp [indicator]
  rw [hsum] at hh
  exact hv hh

theorem generic_functional_nonzero [Nonempty E] (s t : E → V)
    (hloop : ∀ e,s e ≠ t e) (hconn : strong s t) (f : V → K)
    (hf : ∃ v, f v ≠ 0) :
    (fun i => algebraMap (MvPolynomial E K) (WF E K) (MvPolynomial.C (f i))) ᵥ*
      genericA (K:=K) s t ≠ 0 := by
  intro hzero
  apply symbolic_functional_nonzero s t hloop hconn f hf
  funext i
  apply IsFractionRing.injective (MvPolynomial E K) (WF E K)
  have h := congrArg (fun v : V → WF E K => v i) hzero
  simp only [Matrix.vecMul,dotProduct,Pi.zero_apply,map_zero,map_sum,map_mul,Matrix.map_apply,
    genericA] at h ⊢
  exact h

variable {H : Type*} [Field H] [Algebra (WF E K) H] [Normal (WF E K) H] [IsAlgClosed H]

def genericIn (s t : E → V) : Matrix V V H :=
  (genericA (K:=K) s t).map (algebraMap (WF E K) H)

def baseMap (k : K) : H :=
  algebraMap (WF E K) H (algebraMap (MvPolynomial E K) (WF E K) (MvPolynomial.C k))

theorem graph_nonzero_functional [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e ≠ t e) (hconn : strong s t)
    (f : V → K) (hf : ∃ v, f v ≠ 0)
    (z : H) (hz : z ≠ 0) (x : V → H) (hx : x ≠ 0)
    (hex : (genericIn (K:=K) s t : Matrix V V H).mulVec x = z • x) :
    dotProduct (fun i => baseMap (E:=E) (H:=H) (f i)) x ≠ 0 := by
  apply functional_nonzero_on_moving_eigenvector (genericA (K:=K) s t) (genericP s t)
    (generic_full s t) (genericP_monic s t) (moving_strong_fraction_irreducible s t hloop hconn)
  · rw [genericA,Matrix.charpoly_map,← full]
    exact full_fraction_separable s t hloop hconn
  · exact generic_functional_nonzero s t hloop hconn f hf
  · exact hz
  · exact hx
  · exact hex

theorem graph_nonzero_coordinate [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e ≠ t e) (hconn : strong s t)
    (z : H) (hz : z ≠ 0) (x : V → H) (hx : x ≠ 0)
    (hex : (genericIn (K:=K) s t : Matrix V V H).mulVec x = z • x) (i : V) :
    x i ≠ 0 := by
  let f : V → K := fun j => if j=i then 1 else 0
  have hf : ∃ v, f v ≠ 0 := ⟨i,by simp [f]⟩
  have h := graph_nonzero_functional s t hloop hconn f hf z hz x hx hex
  have he : dotProduct (fun j => baseMap (E:=E) (H:=H) (f j)) x = x i := by
    classical
    simp [dotProduct,f,baseMap,apply_ite]
  rwa [he] at h

theorem graph_distinct_coordinates [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e ≠ t e) (hconn : strong s t)
    (z : H) (hz : z ≠ 0) (x : V → H) (hx : x ≠ 0)
    (hex : (genericIn (K:=K) s t : Matrix V V H).mulVec x = z • x)
    (i j : V) (hij : i ≠ j) :
    x i ≠ x j := by
  let f : V → K := fun k => (if k=i then 1 else 0) - (if k=j then 1 else 0)
  have hf : ∃ v, f v ≠ 0 := ⟨i,by simp [f,hij]⟩
  have h := graph_nonzero_functional s t hloop hconn f hf z hz x hx hex
  have he : dotProduct (fun k => baseMap (E:=E) (H:=H) (f k)) x = x i - x j := by
    classical
    have hbase : ∀ k : V, baseMap (E:=E) (H:=H) (f k) =
        (if k=i then (1:H) else 0) - (if k=j then 1 else 0) := by
      intro k
      by_cases hki : k=i <;> by_cases hkj : k=j <;> simp [f,hki,hkj,baseMap]
    simp_rw [dotProduct,hbase,sub_mul,Finset.sum_sub_distrib]
    simp
  rwa [he,sub_ne_zero] at h


theorem generic_rows_zero [Nonempty V] (s t : E → V) :
    (genericIn (K:=K) (H:=H) s t : Matrix V V H).mulVec (fun _ => 1) = 0 := by
  funext i
  have h := congrArg (fun x : V → MvPolynomial E K => x i)
    (symbolic_rows_zero (K:=K) s t)
  change ((symL (K:=K) s t).mulVec (fun _ => 1)) i = 0 at h
  simp only [Matrix.mulVec,dotProduct,mul_one] at h
  simp only [Matrix.mulVec,dotProduct,mul_one,Pi.zero_apply,genericIn,genericA,Matrix.map_apply]
  change ∑ j, algebraMap (WF E K) H
      (algebraMap (MvPolynomial E K) (WF E K) (symL (K:=K) s t i j)) = 0
  rw [← map_sum,← map_sum,h,map_zero,map_zero]

theorem graph_zero_eigenvector_constant [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) (hconn : strong s t)
    (x : V → H) (hx : x ≠ 0)
    (hex : (genericIn (K:=K) (H:=H) s t : Matrix V V H).mulVec x = 0) :
    ∃ c : H, c ≠ 0 ∧ x = fun _ => c := by
  let A := genericIn (K:=K) (H:=H) s t
  let T : Module.End H (V → H) := A.toLin'
  have htsep : T.charpoly.Separable := by
    change (genericIn (K:=K) (H:=H) s t).toLin'.charpoly.Separable
    rw [Matrix.charpoly_toLin',genericIn,Matrix.charpoly_map,genericA,Matrix.charpoly_map,← full]
    exact (full_fraction_separable s t hloop hconn).map
  let ones : V → H := fun _ => 1
  have hon : ones ≠ 0 := by
    intro h
    let i : V := Classical.choice inferInstance
    exact one_ne_zero (congrArg (fun x : V → H => x i) h)
  have he : T ones = (0:H) • ones := by
    change A.mulVec ones = _
    simpa [A,ones] using (generic_rows_zero (K:=K) (H:=H) s t)
  have hxe : T x = (0:H) • x := by
    change A.mulVec x = _
    simpa [A] using hex
  obtain ⟨c,hc⟩ := eigenspace_proportional T htsep (0:H) ones x hon he hxe
  have hcx : x = fun _ => c := by
    funext i
    rw [hc]
    simp [ones,Pi.smul_apply,smul_eq_mul]
  exact ⟨c,fun hz => hx (by simpa [hz] using hcx),hcx⟩

theorem graph_all_eigenvectors_nowhere_zero [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) (hconn : strong s t)
    (z : H) (x : V → H) (hx : x ≠ 0)
    (hex : (genericIn (K:=K) (H:=H) s t : Matrix V V H).mulVec x = z • x) :
    ∀ i : V, x i ≠ 0 := by
  by_cases hz : z=0
  · obtain ⟨c,hc,hx'⟩ := graph_zero_eigenvector_constant s t hloop hconn x hx
      (by simpa [hz] using hex)
    intro i
    rw [hx']
    exact hc
  · exact graph_nonzero_coordinate s t hloop hconn z hz x hx hex

-- Actual algebraic-closure formulation of all three separating requirements.
theorem generic_graph_separating [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) (hconn : strong s t) :
    let A := (genericA (K:=K) s t).map
      (algebraMap (WF E K) (AlgebraicClosure (WF E K)))
    A.charpoly.Separable ∧
    (∀ (z : AlgebraicClosure (WF E K)) (x : V → AlgebraicClosure (WF E K)),
      x ≠ 0 → A.mulVec x = z • x → ∀ i, x i ≠ 0) ∧
    (∀ (z : AlgebraicClosure (WF E K)) (x : V → AlgebraicClosure (WF E K)),
      z ≠ 0 → x ≠ 0 → A.mulVec x = z • x → Function.Injective x) := by
  letI : Normal (WF E K) (AlgebraicClosure (WF E K)) :=
    Normal.mk (fun _ => IsAlgClosed.splits _)
  dsimp
  refine ⟨?_,?_,?_⟩
  · rw [Matrix.charpoly_map,genericA,Matrix.charpoly_map,← full]
    exact (full_fraction_separable s t hloop hconn).map
  · exact graph_all_eigenvectors_nowhere_zero s t hloop hconn
  · intro z x hz hx he i j hij
    by_contra hn
    exact graph_distinct_coordinates s t hloop hconn z hz x hx he i j hn hij

end Graph

section Obstruction
variable {E K : Type*} [Fintype E] [DecidableEq E] [Field K] [IsAlgClosed K]

theorem closed_support_eigenvector (A : Matrix V V K) (S : Set V)
    (hS : S.Nonempty) (v : V) (hv : v ∉ S)
    (hzero : ∀ i j : V, i ∉ S → j ∈ S → A i j = 0) :
    ∃ z : K, ∃ x : V → K, x ≠ 0 ∧ A.mulVec x = z • x ∧ x v = 0 := by
  classical
  letI : Nonempty S := hS.to_subtype
  let C : Matrix S S K := A.submatrix Subtype.val Subtype.val
  let T : Module.End K (S → K) := C.toLin'
  obtain ⟨z,hz⟩ := Module.End.exists_eigenvalue T
  obtain ⟨y,hy⟩ := hz.exists_hasEigenvector
  let x : V → K := fun i => if hi : i ∈ S then y ⟨i,hi⟩ else 0
  have hx : x ≠ 0 := by
    intro h
    apply hy.2
    funext i
    have hh := congrArg (fun f : V → K => f i.val) h
    simpa [x,i.property] using hh
  refine ⟨z,x,hx,?_,by simp [x,hv]⟩
  funext i
  change ∑ j, A i j * x j = z*x i
  rw [← Fintype.sum_subtype_add_sum_subtype (fun j : V => j∈S) (fun j => A i j*x j)]
  have hcomp : ∑ j : {j : V // j ∉ S}, A i j.val * x j.val = 0 := by
    apply Finset.sum_eq_zero
    intro j _
    simp [x,j.property]
  rw [hcomp,add_zero]
  simp only [x,dif_pos,Subtype.property]
  by_cases hi : i ∈ S
  · have h := congrArg (fun f : S → K => f ⟨i,hi⟩) (Module.End.mem_eigenspace_iff.mp hy.1)
    change C.mulVec y ⟨i,hi⟩ = z * y ⟨i,hi⟩ at h
    simpa [C,Matrix.mulVec,dotProduct,hi] using h
  · simp only [dif_neg hi,mul_zero]
    apply Finset.sum_eq_zero
    intro j _
    rw [hzero i j.val hi j.property,zero_mul]

theorem nonstrong_has_zero_coordinate (s t : E → V) (h : ¬strong s t) (w : E → K) :
    ∃ z : K, ∃ x : V → K, x ≠ 0 ∧ (DirectedCycleCoeff.L s t w).mulVec x = z • x ∧ ∃ v : V, x v = 0 := by
  classical
  unfold strong at h
  push Not at h
  obtain ⟨u,v,hv⟩ := h
  let S : Set V := {j | Relation.ReflTransGen (step s t) u j}
  have hS : S.Nonempty := ⟨u,Relation.ReflTransGen.refl⟩
  have hz : ∀ i j : V, i ∉ S → j ∈ S → (DirectedCycleCoeff.L s t w) i j = 0 := by
    intro i j hi hj
    rw [laplacian_entry]
    apply Finset.sum_eq_zero
    intro e _
    by_cases hit : i=t e
    · have hjt : j ≠ t e := by
        intro hjt
        exact hi ((hit.trans hjt.symm) ▸ hj)
      have hjs : j ≠ s e := by
        intro hjs
        apply hi
        exact hj.tail ⟨e,hjs.symm,hit.symm⟩
      simp [indicator,hit,hjt,hjs]
    · simp [indicator,hit]
  obtain ⟨z,x,hx,he,hzero⟩ := closed_support_eigenvector (DirectedCycleCoeff.L s t w) S hS v hv hz
  exact ⟨z,x,hx,he,v,hzero⟩


end Obstruction

section Classification
variable {E K : Type*} [Fintype E] [DecidableEq E] [Field K]

def Separating {C : Type*} [Field C] (A : Matrix V V C) : Prop :=
  A.charpoly.Separable ∧
    (∀ (z : C) (x : V → C), x ≠ 0 → A.mulVec x = z • x → ∀ i, x i ≠ 0) ∧
    (∀ (z : C) (x : V → C), z ≠ 0 → x ≠ 0 → A.mulVec x = z • x →
      Function.Injective x)

theorem map_laplacian {R C : Type*} [CommRing R] [CommRing C]
    (φ : R →+* C) (s t : E → V) (w : E → R) :
    (DirectedCycleCoeff.L s t w).map φ = DirectedCycleCoeff.L s t (fun e => φ (w e)) := by
  classical
  apply Matrix.ext
  intro i j
  change φ (DirectedCycleCoeff.L s t w i j) = _
  simp only [laplacian_entry,map_sum,map_mul,map_sub]
  apply Finset.sum_congr rfl
  intro e _
  by_cases hi : i = t e <;> by_cases hj : j = t e <;> by_cases hk : j = s e <;>
    simp [indicator,hi,hj,hk]

theorem nonstrong_not_separating [IsAlgClosed K] (s t : E → V) (h : ¬strong s t)
    (w : E → K) :
    ¬Separating (DirectedCycleCoeff.L s t w) := by
  intro hs
  obtain ⟨z,x,hx,he,v,hzero⟩ := nonstrong_has_zero_coordinate s t h w
  exact hs.2.1 z x hx he v hzero

theorem generic_separating_iff_strong [CharZero K] [Nonempty V] [Nonempty E]
    (s t : E → V) (hloop : ∀ e,s e≠t e) :
    Separating ((genericA (K:=K) s t).map
      (algebraMap (WF E K) (AlgebraicClosure (WF E K)))) ↔ strong s t := by
  constructor
  · intro hs
    by_contra hn
    apply (nonstrong_not_separating s t hn
      (fun e => algebraMap (WF E K) (AlgebraicClosure (WF E K))
        (algebraMap (MvPolynomial E K) (WF E K) (MvPolynomial.X e))))
    simpa [genericA,symL,map_laplacian] using hs
  · intro hs
    exact generic_graph_separating (K:=K) s t hloop hs

end Classification
end DirectedSeparation





#print axioms DirectedSeparation.linFunc_apply
#print axioms DirectedSeparation.map_eigen
#print axioms DirectedSeparation.map_dot
#print axioms DirectedSeparation.eigenspace_proportional
#print axioms DirectedSeparation.eigen_root
#print axioms DirectedSeparation.conjugate_irreducible_roots
#print axioms DirectedSeparation.functional_nonzero_on_moving_eigenvector
#print axioms DirectedSeparation.generic_full
#print axioms DirectedSeparation.genericP_monic
#print axioms DirectedSeparation.symbolic_functional_nonzero
#print axioms DirectedSeparation.generic_functional_nonzero
#print axioms DirectedSeparation.graph_nonzero_functional
#print axioms DirectedSeparation.graph_nonzero_coordinate
#print axioms DirectedSeparation.graph_distinct_coordinates
#print axioms DirectedSeparation.generic_rows_zero
#print axioms DirectedSeparation.graph_zero_eigenvector_constant
#print axioms DirectedSeparation.graph_all_eigenvectors_nowhere_zero
#print axioms DirectedSeparation.generic_graph_separating
#print axioms DirectedSeparation.closed_support_eigenvector
#print axioms DirectedSeparation.nonstrong_has_zero_coordinate
#print axioms DirectedSeparation.map_laplacian
#print axioms DirectedSeparation.nonstrong_not_separating
#print axioms DirectedSeparation.generic_separating_iff_strong
