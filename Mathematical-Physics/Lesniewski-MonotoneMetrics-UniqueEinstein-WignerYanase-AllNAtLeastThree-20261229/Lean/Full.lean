import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic
namespace RicciRigidity
open Matrix
open scoped BigOperators

/- The actual symmetric two-coordinate Hessian rank-one fact. -/
theorem pair_rank_one (H : Matrix (Fin 2) (Fin 2) ℝ) (s t : ℝ)
    (_hs : 0<s) (ht : 0<t) (hsym : H 0 1=H 1 0)
    (hk : H.mulVec ![s,t]=0) :
    ∃c : ℝ,∀ i j : Fin 2,H i j=c*(![t,-s]:Fin 2→ℝ) i*(![t,-s]:Fin 2→ℝ) j := by
  have h0 : H 0 0*s+H 0 1*t=0 := by
    have he := congrFun hk 0
    simpa [Matrix.mulVec,dotProduct,Fin.sum_univ_two] using he
  have h1 : H 1 0*s+H 1 1*t=0 := by
    have he := congrFun hk 1
    simpa [Matrix.mulVec,dotProduct,Fin.sum_univ_two] using he
  let c := H 0 0/t^2
  have ha : H 0 0=c*t*t := by dsimp [c]; field_simp
  have hb : H 0 1=c*t*(-s) := by
    apply (mul_right_cancel₀ ht.ne')
    linear_combination h0 - ha*s
  have hd : H 1 1=c*(-s)*(-s) := by
    rw [←hsym,hb] at h1
    apply (mul_right_cancel₀ ht.ne')
    linear_combination h1
  refine ⟨c,?_⟩
  intro i j
  fin_cases i <;> fin_cases j
  · exact ha
  · exact hb
  · change H 1 0=c*(-s)*t
    rw [←hsym,hb]; ring
  · exact hd

def basis {n : ℕ} (i : Fin n) : Fin n→ℝ := Pi.single i 1

noncomputable def tangent {n : ℕ} (x : Fin n→ℝ) (i : Fin n) : Fin n→ℝ :=
    basis i-(x i/4)•x

theorem tangent_orth {n : ℕ} (x : Fin n→ℝ) (h : x⬝ᵥx=4) (i : Fin n) :
    x⬝ᵥtangent x i=0 := by
  rw [tangent,dotProduct_sub,dotProduct_smul,h,basis,dotProduct_single]
  simp

theorem tangent_dot {n : ℕ} (x : Fin n→ℝ) (h : x⬝ᵥx=4) (i j : Fin n) :
    tangent x i⬝ᵥtangent x j=(if i=j then 1 else 0)-x i*x j/4 := by
  rw [show tangent x j=basis j-(x j/4)•x by rfl,dotProduct_sub,dotProduct_smul,
    dotProduct_comm (tangent x i) x,tangent_orth x h i,basis,dotProduct_single]
  simp [tangent,basis,Pi.single_apply]
  by_cases he : i=j
  · subst j; simp; ring
  · simp [he,Ne.symm he]; ring

/- Generic symmetric ambient matrix annihilating x. Exact tangent
   isotropy implies its full orthogonal-projection matrix, even when
   the scalar k depends on the point. -/
theorem ambient_projection {n : ℕ} (M : Matrix (Fin n) (Fin n) ℝ) (x : Fin n→ℝ)
    (hNorm : x⬝ᵥx=4) (hSym : M.transpose=M) (hKer : M.mulVec x=0)
    (k : ℝ)
    (hIso : ∀u v : Fin n→ℝ,x⬝ᵥu=0 → x⬝ᵥv=0 → u⬝ᵥM.mulVec v=k*(u⬝ᵥv)) :
    ∀i j : Fin n,M i j=k*((if i=j then 1 else 0)-x i*x j/4) := by
  have hxM : Matrix.vecMul x M=0 := by
    rw [←hSym,Matrix.vecMul_transpose,hKer]
  have hOrth : ∀j : Fin n,x⬝ᵥM.mulVec (basis j)=0 := by
    intro j
    rw [Matrix.dotProduct_mulVec,hxM]
    simp
  have hTang : ∀j : Fin n,M.mulVec (tangent x j)=M.mulVec (basis j) := by
    intro j
    rw [tangent,Matrix.mulVec_sub,Matrix.mulVec_smul,hKer]
    simp
  have hEntry : ∀i j : Fin n,(M.mulVec (basis j)) i=M i j := by
    intro i j
    simp [basis,Matrix.mulVec_single,Matrix.col]
  intro i j
  have he := hIso (tangent x i) (tangent x j)
    (tangent_orth x hNorm i) (tangent_orth x hNorm j)
  rw [hTang,tangent_dot x hNorm i j] at he
  have hl : tangent x i⬝ᵥM.mulVec (basis j)=M i j := by
    rw [dotProduct_comm,tangent,dotProduct_sub,dotProduct_smul,
      dotProduct_comm (M.mulVec (basis j)) x,hOrth]
    rw [show basis i=Pi.single i (1:ℝ) by rfl,dotProduct_single]
    simp [hEntry]
  rwa [hl] at he

/- Every offdiagonal position belongs to just its own pair term.
   The diagonal sums correspond exactly to the pair rank-one matrices. -/
def pairMatrix {n : ℕ} (C : ℝ→ℝ→ℝ) (x : Fin n→ℝ) :
    Matrix (Fin n) (Fin n) ℝ :=
  fun i j => if i=j then ∑ l ∈ Finset.univ.erase i,C (x i) (x l)*(x l)^2
    else -C (x i) (x j)*x i*x j

theorem pairMatrix_symmetric {n : ℕ} (C : ℝ→ℝ→ℝ) (x : Fin n→ℝ)
    (hC : ∀s t,C s t=C t s) : (pairMatrix C x).transpose=pairMatrix C x := by
  ext i j
  by_cases he : i=j
  · subst j; rfl
  · simp [pairMatrix,he,Ne.symm he,hC (x j) (x i)]
    ring

theorem pairMatrix_kernel {n : ℕ} (C : ℝ→ℝ→ℝ) (x : Fin n→ℝ) :
    (pairMatrix C x).mulVec x=0 := by
  ext i
  simp only [Matrix.mulVec,dotProduct,Pi.zero_apply]
  rw [←Finset.sum_erase_add Finset.univ (fun j => pairMatrix C x i j*x j) (Finset.mem_univ i)]
  have hsum : (∑ j ∈ Finset.univ.erase i,pairMatrix C x i j*x j)=
      -(∑ j ∈ Finset.univ.erase i,C (x i) (x j)*(x j)^2)*x i := by
    calc
      _ = ∑ j ∈ Finset.univ.erase i,-(C (x i) (x j)*(x j)^2*x i) := by
        apply Finset.sum_congr rfl
        intro j hj
        simp [pairMatrix,Ne.symm (Finset.mem_erase.mp hj).1]
        ring
      _ = _ := by rw [Finset.sum_neg_distrib,←Finset.sum_mul]; ring
  rw [hsum]
  simp [pairMatrix]
  ring

def TangentIsotropic {n : ℕ} (C : ℝ→ℝ→ℝ) (x : Fin n→ℝ) : Prop :=
    ∃ k : ℝ,∀u v : Fin n→ℝ,x⬝ᵥu=0 → x⬝ᵥv=0 →
      u⬝ᵥ(pairMatrix C x).mulVec v=k*(u⬝ᵥv)

theorem offdiag_coefficient {n : ℕ} (C : ℝ→ℝ→ℝ) (x : Fin n→ℝ)
    (hC : ∀s t,C s t=C t s) (hNorm : x⬝ᵥx=4) (hx : ∀i,0<x i)
    (hIso : TangentIsotropic C x) :
    ∃k : ℝ,∀i j : Fin n,i≠j → C (x i) (x j)=k/4 := by
  obtain ⟨k,hk⟩ := hIso
  have he := ambient_projection (pairMatrix C x) x hNorm
    (pairMatrix_symmetric C x hC) (pairMatrix_kernel C x) k hk
  refine ⟨k,?_⟩
  intro i j hij
  have hh := he i j
  simp [pairMatrix,hij] at hh
  have hxx : 0<x i*x j := mul_pos (hx i) (hx j)
  apply mul_right_cancel₀ hxx.ne'
  linear_combination hh


/- Extend any positive distinct triple to any fixed n≥3 with further
   positive distinct coordinates, then normalize onto radius-two sphere. -/
noncomputable def tripleTuple {n : ℕ} (u v w : ℝ) (i : Fin n) : ℝ :=
    if i.val=0 then u else if i.val=1 then v else if i.val=2 then w
    else max u (max v w)+1+(i.val : ℝ)

theorem tripleTuple_pos {n : ℕ} (u v w : ℝ) (hu : 0<u) (hv : 0<v) (hw : 0<w) :
    ∀i : Fin n,0<tripleTuple u v w i := by
  intro i
  unfold tripleTuple
  split
  · exact hu
  · split
    · exact hv
    · split
      · exact hw
      · have hM := le_max_left u (max v w)
        positivity

theorem tripleTuple_injective {n : ℕ} (u v w : ℝ)
    (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    Function.Injective (@tripleTuple n u v w) := by
  intro i j he
  have hM1 := le_max_left u (max v w)
  have hM2 : v≤max u (max v w) := le_trans (le_max_left v w) (le_max_right u (max v w))
  have hM3 : w≤max u (max v w) := le_trans (le_max_right v w) (le_max_right u (max v w))
  have hi : 0≤(i.val:ℝ) := by positivity
  have hj : 0≤(j.val:ℝ) := by positivity
  unfold tripleTuple at he
  repeat' split at he
  all_goals first
    | (apply Fin.ext; omega)
    | exact False.elim (huv he)
    | exact False.elim (huv he.symm)
    | exact False.elim (huw he)
    | exact False.elim (huw he.symm)
    | exact False.elim (hvw he)
    | exact False.elim (hvw he.symm)
    | (exfalso; linarith)
    | (apply Fin.ext
       have hh : (i.val:ℝ)=(j.val:ℝ) := by linarith
       exact_mod_cast hh)

noncomputable def normalizeScale {n : ℕ} (x : Fin n→ℝ) : ℝ :=
    2/Real.sqrt (x⬝ᵥx)

theorem norm_pos {n : ℕ} (hn : 0<n) (x : Fin n→ℝ) (hx : ∀i,0<x i) :
    0<x⬝ᵥx := by
  unfold dotProduct
  apply Finset.sum_pos
  · intro i _
    exact mul_pos (hx i) (hx i)
  · exact ⟨⟨0,hn⟩,Finset.mem_univ _⟩

theorem normalizeScale_pos {n : ℕ} (hn : 0<n) (x : Fin n→ℝ) (hx : ∀i,0<x i) :
    0<normalizeScale x := by
  unfold normalizeScale
  exact div_pos (by norm_num) (Real.sqrt_pos.2 (norm_pos hn x hx))

theorem normalized_norm {n : ℕ} (hn : 0<n) (x : Fin n→ℝ) (hx : ∀i,0<x i) :
    (normalizeScale x • x)⬝ᵥ(normalizeScale x • x)=4 := by
  rw [dotProduct_smul,smul_dotProduct]
  have hN := norm_pos hn x hx
  have hS := Real.sqrt_pos.2 hN
  have hsq := Real.sq_sqrt hN.le
  unfold normalizeScale
  change (2/Real.sqrt (x⬝ᵥx))*(2/Real.sqrt (x⬝ᵥx)*(x⬝ᵥx))=4
  field_simp
  nlinarith

def SphereCondition (n : ℕ) (C : ℝ→ℝ→ℝ) : Prop :=
    ∀x : Fin n→ℝ,(∀i,0<x i)→Function.Injective x→x⬝ᵥx=4→TangentIsotropic C x

def DegreeNegFour (C : ℝ→ℝ→ℝ) : Prop :=
    ∀k s t,0<k→0<s→0<t→s≠t→C (k*s) (k*t)=C s t/k^4

theorem three_coefficient_equal (n : ℕ) (hn : 3≤n) (C : ℝ→ℝ→ℝ)
    (hC : ∀s t,C s t=C t s) (hHom : DegreeNegFour C) (hSphere : SphereCondition n C)
    (u v w : ℝ) (hu : 0<u) (hv : 0<v) (hw : 0<w)
    (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    C u v=C u w ∧ C u v=C v w := by
  let y : Fin n→ℝ := tripleTuple u v w
  let k := normalizeScale y
  let x : Fin n→ℝ := k•y
  have hy : ∀i,0<y i := tripleTuple_pos u v w hu hv hw
  have hk : 0<k := normalizeScale_pos (by omega) y hy
  have hx : ∀i,0<x i := by intro i; exact mul_pos hk (hy i)
  have hinj : Function.Injective x := by
    intro i j he
    apply tripleTuple_injective u v w huv huw hvw
    exact mul_left_cancel₀ hk.ne' he
  have hnorm : x⬝ᵥx=4 := normalized_norm (by omega) y hy
  obtain ⟨c,hc⟩ := offdiag_coefficient C x hC hnorm hx (hSphere x hx hinj hnorm)
  let i0 : Fin n := ⟨0,by omega⟩
  let i1 : Fin n := ⟨1,by omega⟩
  let i2 : Fin n := ⟨2,by omega⟩
  have h01 : i0≠i1 := by intro he; have := congrArg Fin.val he; simp [i0,i1] at this
  have h02 : i0≠i2 := by intro he; have := congrArg Fin.val he; simp [i0,i2] at this
  have h12 : i1≠i2 := by intro he; have := congrArg Fin.val he; simp [i1,i2] at this
  have hx0 : x i0=k*u := by simp [x,y,i0,tripleTuple]
  have hx1 : x i1=k*v := by simp [x,y,i1,tripleTuple]
  have hx2 : x i2=k*w := by simp [x,y,i2,tripleTuple]
  have e01 := hc i0 i1 h01
  have e02 := hc i0 i2 h02
  have e12 := hc i1 i2 h12
  rw [hx0,hx1,hHom k u v hk hu hv huv] at e01
  rw [hx0,hx2,hHom k u w hk hu hw huw] at e02
  rw [hx1,hx2,hHom k v w hk hv hw hvw] at e12
  have hpow : k^4≠0 := pow_ne_zero _ hk.ne'
  exact ⟨mul_right_cancel₀ hpow ((div_eq_div_iff hpow hpow).1 (e01.trans e02.symm)),
    mul_right_cancel₀ hpow ((div_eq_div_iff hpow hpow).1 (e01.trans e12.symm))⟩

/- Homogeneity and triple equality force zero without assuming the
   horizontal Einstein scalar is constant across states. -/
theorem coefficient_zero (n : ℕ) (hn : 3≤n) (C : ℝ→ℝ→ℝ)
    (hC : ∀s t,C s t=C t s) (hHom : DegreeNegFour C) (hSphere : SphereCondition n C)
    (s t : ℝ) (hs : 0<s) (ht : 0<t) (hst : s≠t) : C s t=0 := by
  let z := max (max s t) (max (2*s) (2*t))+1
  have hz1 : s<z := by dsimp [z]; linarith [le_max_left s t,le_max_left (max s t) (max (2*s) (2*t))]
  have hz2 : t<z := by dsimp [z]; linarith [le_max_right s t,le_max_left (max s t) (max (2*s) (2*t))]
  have hz3 : 2*s<z := by dsimp [z]; linarith [le_max_left (2*s) (2*t),le_max_right (max s t) (max (2*s) (2*t))]
  have hz4 : 2*t<z := by dsimp [z]; linarith [le_max_right (2*s) (2*t),le_max_right (max s t) (max (2*s) (2*t))]
  have hz : 0<z := hs.trans hz1
  have hss : s≠2*s := by intro he; linarith
  have hst2 : 2*s≠2*t := by intro he; apply hst; linarith
  have h1 := (three_coefficient_equal n hn C hC hHom hSphere s t z hs ht hz hst (ne_of_lt hz1) (ne_of_lt hz2)).1
  have h2 := (three_coefficient_equal n hn C hC hHom hSphere (2*s) (2*t) z
    (by positivity) (by positivity) hz hst2 (ne_of_lt hz3) (ne_of_lt hz4)).1
  obtain ⟨h3,h4⟩ := three_coefficient_equal n hn C hC hHom hSphere s (2*s) z hs
    (by positivity) hz hss (ne_of_lt hz1) (ne_of_lt hz3)
  have he : C s t=C (2*s) (2*t) := h1.trans (h3.symm.trans (h4.trans h2.symm))
  rw [hHom 2 s t (by norm_num) hs ht hst] at he
  norm_num at he
  linarith

end RicciRigidity

#print axioms RicciRigidity.pair_rank_one
#print axioms RicciRigidity.tangent_orth
#print axioms RicciRigidity.tangent_dot
#print axioms RicciRigidity.ambient_projection
#print axioms RicciRigidity.pairMatrix_symmetric
#print axioms RicciRigidity.pairMatrix_kernel
#print axioms RicciRigidity.offdiag_coefficient
#print axioms RicciRigidity.tripleTuple_pos
#print axioms RicciRigidity.tripleTuple_injective
#print axioms RicciRigidity.norm_pos
#print axioms RicciRigidity.normalizeScale_pos
#print axioms RicciRigidity.normalized_norm
#print axioms RicciRigidity.three_coefficient_equal
#print axioms RicciRigidity.coefficient_zero
