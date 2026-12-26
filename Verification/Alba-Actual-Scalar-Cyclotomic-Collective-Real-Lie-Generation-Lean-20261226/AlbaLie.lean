import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.LinearAlgebra.Matrix.Hermitian
import Mathlib.Tactic.Ring
open scoped BigOperators Polynomial
namespace AlbaLie
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
variable {K : Type*} [Fintype K] [DecidableEq K]
abbrev Tup (K : Type*) (n : ℕ) := K→Matrix (Fin n) (Fin n) ℂ

def U {n : ℕ} (f : K→ℂ) (i j : Fin n) : Tup K n :=
    fun k => Matrix.single i j (f k)
def D {n : ℕ} (f : K→ℂ) (i j : Fin n) : Tup K n := U f i i-U f j j

def br {n : ℕ} (A B : Tup K n) : Tup K n := A*B-B*A
def Closed {n : ℕ} (S : Submodule ℂ (Tup K n)) : Prop :=
    ∀ A∈S,∀ B∈S,br A B∈S
def HasUnits {n : ℕ} (S : Submodule ℂ (Tup K n)) (f : K→ℂ) : Prop :=
    ∀ i j : Fin n,i≠j→U f i j∈S

theorem U_add {n : ℕ} (f g : K→ℂ) (i j : Fin n) :
    U (f+g) i j=U f i j+U g i j := by
  ext k a b
  simp [U,Matrix.single,Matrix.of_apply]
  split <;> simp

theorem U_smul {n : ℕ} (c : ℂ) (f : K→ℂ) (i j : Fin n) :
    U (c • f) i j=c • U f i j := by
  ext k a b
  simp [U,Matrix.single,Matrix.of_apply,smul_eq_mul]

theorem U_zero {n : ℕ} (i j : Fin n) : U (0 : K→ℂ) i j=0 := by
  ext k a b
  simp [U,Matrix.single,Matrix.of_apply]

theorem U_mul {n : ℕ} (f g : K→ℂ) (a b c d : Fin n) :
    U f a b*U g c d=if b=c then U (f*g) a d else 0 := by
  funext k
  by_cases h : b=c
  · subst c
    rw [if_pos rfl]
    change Matrix.single a b (f k)*Matrix.single b d (g k)=Matrix.single a d (f k*g k)
    -- use matrix-unit multiplication including different scalars
    rw [Matrix.single_mul_single_same]
  · rw [if_neg h]
    change Matrix.single a b (f k)*Matrix.single c d (g k)=0
    exact Matrix.single_mul_single_of_ne (f k) a b c h (g k)

theorem br_chain {n : ℕ} (f g : K→ℂ) (a b c : Fin n) (hac : a≠c) :
    br (U f a b) (U g b c)=U (f*g) a c := by
  unfold br
  rw [U_mul,U_mul,if_pos rfl,if_neg hac.symm,sub_zero]

theorem br_reverse {n : ℕ} (f g : K→ℂ) (a b : Fin n) :
    br (U f a b) (U g b a)=D (f*g) a b := by
  unfold br D
  rw [U_mul,U_mul,if_pos rfl,if_pos rfl,mul_comm g f]

theorem br_diag_forward {n : ℕ} (f g : K→ℂ) (i j : Fin n) (hij : i≠j) :
    br (D f i j) (U g i j)=(2:ℂ) • U (f*g) i j := by
  unfold br D
  rw [sub_mul,mul_sub,U_mul,U_mul,U_mul,U_mul]
  simp [hij.symm,mul_comm f g,two_smul]

theorem br_diag_backward {n : ℕ} (f : K→ℂ) (i j : Fin n) (hij : i≠j) :
    br (D f i j) (U 1 j i)=(-2:ℂ) • U f j i := by
  have hh := br_diag_forward f (1:K→ℂ) j i hij.symm
  unfold D at hh ⊢
  rw [mul_one] at hh
  have he : U f i i-U f j j=-(U f j j-U f i i) := by abel
  rw [he]
  have hb (A B : Tup K n) : br (-A) B= -br A B := by
    unfold br
    rw [neg_mul,mul_neg]
    abel
  rw [hb,hh,neg_smul]

theorem const_units_from_neighbors {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hn : ∀ i j : Fin n,j.val=i.val+1→U 1 i j∈S ∧ U 1 j i∈S) : HasUnits S 1 := by
  have hchain : ∀ d,∀ i j : Fin n,j.val-i.val=d→i<j→U (1 : K→ℂ) i j∈S ∧ U 1 j i∈S := by
    intro d
    induction d using Nat.strong_induction_on with
    | h d ih =>
      intro i j hdist hij
      by_cases h : j.val=i.val+1
      · exact hn i j h
      · let k : Fin n := ⟨j.val-1,by omega⟩
        have hik : i<k := by change i.val<j.val-1; omega
        have hkj : j.val=k.val+1 := by change j.val=j.val-1+1; omega
        have hd' : k.val-i.val<d := by change j.val-1-i.val<d; omega
        obtain ⟨h1,h2⟩ := ih (k.val-i.val) hd' i k rfl hik
        obtain ⟨h3,h4⟩ := hn k j hkj
        constructor
        · have hh := hS _ h1 _ h3
          rw [br_chain _ _ _ _ _ hij.ne,mul_one] at hh
          exact hh
        · have hh := hS _ h4 _ h2
          rw [br_chain _ _ _ _ _ hij.ne.symm,mul_one] at hh
          exact hh
  intro i j hij
  rcases lt_or_gt_of_ne hij with hh|hh
  · exact (hchain (j.val-i.val) i j rfl hh).1
  · exact (hchain (i.val-j.val) j i rfl hh).2

theorem seed_to_units {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hconst : HasUnits S 1) (f : K→ℂ) {a b : Fin n} (hab : a≠b)
    (hseed : U f a b∈S) : HasUnits S f := by
  have hD := hS _ hseed _ (hconst b a hab.symm)
  rw [br_reverse,mul_one] at hD
  have hreverse := hS _ hD _ (hconst b a hab.symm)
  rw [br_diag_backward f a b hab] at hreverse
  have hba : U f b a∈S := by
    have hh := S.smul_mem ((-2:ℂ)⁻¹) hreverse
    rw [smul_smul,inv_mul_cancel₀ (by norm_num),one_smul] at hh
    exact hh
  have hrow : ∀ j : Fin n,a≠j→U f a j∈S := by
    intro j haj
    by_cases h : b=j
    · simpa [h] using hseed
    · have hh := hS _ hseed _ (hconst b j h)
      rw [br_chain _ _ _ _ _ haj,mul_one] at hh
      exact hh
  intro i j hij
  by_cases hja : j=a
  · subst j
    by_cases hib : i=b
    · simpa [hib] using hba
    · have hh := hS _ (hconst i b hib) _ hba
      rw [br_chain _ _ _ _ _ hij,one_mul] at hh
      exact hh
  · by_cases hia : i=a
    · subst i
      exact hrow j hij
    · have hh := hS _ (hconst i a hia) _ (hrow j (Ne.symm hja))
      rw [br_chain _ _ _ _ _ hij,one_mul] at hh
      exact hh

theorem multiply_hasUnits {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hconst : HasUnits S 1) (f g : K→ℂ) (hf : HasUnits S f) (hg : HasUnits S g) :
    HasUnits S (f*g) := by
  intro i j hij
  have hd := hS _ (hf i j hij) _ (hconst j i hij.symm)
  rw [br_reverse,mul_one] at hd
  have hh := hS _ hd _ (hg i j hij)
  rw [br_diag_forward f g i j hij] at hh
  have hx := S.smul_mem ((2:ℂ)⁻¹) hh
  rw [smul_smul,inv_mul_cancel₀ (by norm_num),one_smul] at hx
  exact hx

theorem powers_haveUnits {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hconst : HasUnits S 1) (z : K→ℂ) (hz : HasUnits S z) (p : ℕ) :
    HasUnits S (z^p) := by
  induction p with
  | zero => simpa using hconst
  | succ p ih =>
    rw [pow_succ]
    exact multiply_hasUnits S hS hconst _ _ ih hz

theorem units_add {n : ℕ} (S : Submodule ℂ (Tup K n)) {f g : K→ℂ}
    (hf : HasUnits S f) (hg : HasUnits S g) : HasUnits S (f+g) := by
  intro i j hij
  rw [U_add]
  exact S.add_mem (hf i j hij) (hg i j hij)

theorem units_smul {n : ℕ} (S : Submodule ℂ (Tup K n)) {f : K→ℂ}
    (c : ℂ) (hf : HasUnits S f) : HasUnits S (c • f) := by
  intro i j hij
  rw [U_smul]
  exact S.smul_mem c (hf i j hij)

theorem poly_units {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hconst : HasUnits S 1) (z : K→ℂ) (hz : HasUnits S z) (P : ℂ[X]) :
    HasUnits S (fun k => P.eval (z k)) := by
  induction P using Polynomial.induction_on' with
  | add p q hp hq =>
    simpa only [Polynomial.eval_add,Pi.add_apply] using units_add S hp hq
  | monomial p c =>
    have he : (fun k => (Polynomial.monomial p c).eval (z k))=c • (z^p) := by
      funext k
      simp [Polynomial.eval_monomial,smul_eq_mul]
    rw [he]
    exact units_smul S c (powers_haveUnits S hS hconst z hz p)

theorem arbitrary_units {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hconst : HasUnits S 1) (z : K→ℂ) (hzinj : Function.Injective z) (hz : HasUnits S z)
    (f : K→ℂ) : HasUnits S f := by
  let P := Lagrange.interpolate Finset.univ z f
  have he : (fun k => P.eval (z k))=f := by
    funext k
    exact Lagrange.eval_interpolate_at_node f (hzinj.injOn) (Finset.mem_univ k)
  rw [← he]
  exact poly_units S hS hconst z hz P

theorem U_sum {n : ℕ} {ι : Type*} (s : Finset ι) (f : ι→K→ℂ) (i j : Fin n) :
    U (∑ t∈s,f t) i j=∑ t∈s,U (f t) i j := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [U_zero]
  | insert a s ha ih => rw [Finset.sum_insert ha,Finset.sum_insert ha,U_add,ih]

def Traceless {n : ℕ} (A : Tup K n) : Prop := ∀ k,(A k).trace=0

theorem traceless_from_arbitrary_units {n : ℕ} (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hunit : ∀ f : K→ℂ,HasUnits S f) (p : Fin n) (A : Tup K n) (hA : Traceless A) :
    A∈S := by
  classical
  let V : Fin n→Fin n→Tup K n := fun i j =>
    if i=j then D (fun k => A k i i) i p else U (fun k => A k i j) i j
  have hv : ∀ i j,V i j∈S := by
    intro i j
    unfold V
    by_cases hij : i=j
    · rw [if_pos hij]
      by_cases hip : i=p
      · subst p
        simp [D]
      · have hh := hS (U (fun k => A k i i) i p) (hunit (fun k => A k i i) i p hip)
          (U 1 p i) (hunit 1 p i (Ne.symm hip))
        rw [br_reverse,mul_one] at hh
        exact hh
    · rw [if_neg hij]
      exact hunit _ _ _ hij
  have he : ∑ i : Fin n,∑ j : Fin n,V i j=A := by
    have hV : ∀ i j,V i j=U (fun k => A k i j) i j -
      if i=j then U (fun k => A k i i) p p else 0 := by
      intro i j
      by_cases hij : i=j
      · subst j
        simp [V,D]
      · simp [V,hij]
    simp_rw [hV,Finset.sum_sub_distrib]
    have hsum : (∑ i : Fin n,∑ j : Fin n,U (fun k => A k i j) i j)=A := by
      funext k
      simp only [Finset.sum_apply,U]
      exact Matrix.sum_sum_single (A k)
    rw [hsum]
    have hcorr : (∑ i : Fin n,∑ j : Fin n,if i=j then U (fun k => A k i i) p p else 0)=0 := by
      simp only [Finset.sum_ite_eq,Finset.mem_univ,if_true]
      rw [← U_sum]
      have hh : (∑ i : Fin n,(fun k => A k i i))=0 := by
        funext k
        simpa [Matrix.trace] using hA k
      rw [hh,U_zero]
    rw [hcorr,sub_zero]
  rw [← he]
  exact S.sum_mem (fun i _ => S.sum_mem (fun j _ => hv i j))

/-- Exact finite algebraic propagation of the actual nearest-neighbor and
twisted boundary matrix units, for every injective set of momentum phases. -/
theorem full_traceless_from_twisted {n : ℕ} (hn : 2≤n)
    (S : Submodule ℂ (Tup K n)) (hS : Closed S)
    (hneighbors : ∀ i j : Fin n,j.val=i.val+1→U 1 i j∈S ∧ U 1 j i∈S)
    (z : K→ℂ) (hz : Function.Injective z)
    (hboundary : U z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩∈S) :
    ∀ A : Tup K n,Traceless A→A∈S := by
  have hconst := const_units_from_neighbors S hS hneighbors
  have htwist : HasUnits S z := seed_to_units S hS hconst z
    (show (⟨0,by omega⟩ : Fin n)≠⟨n-1,by omega⟩ from fun h => by
      have he := congrArg Fin.val h
      change 0=n-1 at he
      omega) hboundary
  exact traceless_from_arbitrary_units S hS (arbitrary_units S hS hconst z hz htwist) ⟨0,by omega⟩

def conjugate (f : K→ℂ) : K→ℂ := fun k => (starRingEnd ℂ) (f k)
def noiseX {n : ℕ} (f : K→ℂ) (i j : Fin n) : Tup K n :=
    (-Complex.I) • (U f i j+U (conjugate f) j i)
def noiseY {n : ℕ} (f : K→ℂ) (i j : Fin n) : Tup K n :=
    U f i j-U (conjugate f) j i

theorem noise_to_units {n : ℕ} (S : Submodule ℂ (Tup K n)) (f : K→ℂ) (i j : Fin n)
    (hX : noiseX f i j∈S) (hY : noiseY f i j∈S) :
    U f i j∈S ∧ U (conjugate f) j i∈S := by
  have h := S.smul_mem Complex.I hX
  have he : Complex.I • noiseX f i j=U f i j+U (conjugate f) j i := by
    unfold noiseX
    rw [smul_smul,show Complex.I*(-Complex.I)=1 by rw [mul_neg,Complex.I_mul_I,neg_neg],one_smul]
  rw [he] at h
  have hx := S.smul_mem (1/2:ℂ) (S.add_mem h hY)
  have hy := S.smul_mem (1/2:ℂ) (S.sub_mem h hY)
  unfold noiseY at hx hy
  have hx' : U f i j+U (conjugate f) j i+(U f i j-U (conjugate f) j i) =
      (2:ℂ) • U f i j := by rw [two_smul]; abel
  have hy' : U f i j+U (conjugate f) j i-(U f i j-U (conjugate f) j i) =
      (2:ℂ) • U (conjugate f) j i := by rw [two_smul]; abel
  rw [hx',smul_smul,show (1/2:ℂ)*2=1 by norm_num,one_smul] at hx
  rw [hy',smul_smul,show (1/2:ℂ)*2=1 by norm_num,one_smul] at hy
  exact ⟨hx,hy⟩

theorem conjugate_one : conjugate (1:K→ℂ)=1 := by funext k; simp [conjugate]

def ContainsNoises {n : ℕ} (hn : 2≤n) (S : Submodule ℂ (Tup K n)) (z : K→ℂ) : Prop :=
  (∀ i j : Fin n,j.val=i.val+1→noiseX 1 j i∈S ∧ noiseY 1 j i∈S) ∧
  noiseX z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩∈S ∧
  noiseY z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩∈S

theorem full_traceless_from_noise {n : ℕ} (hn : 2≤n)
    (S : Submodule ℂ (Tup K n)) (hS : Closed S) (z : K→ℂ)
    (hz : Function.Injective z) (hnoise : ContainsNoises hn S z) :
    ∀ A : Tup K n,Traceless A→A∈S := by
  have hneigh : ∀ i j : Fin n,j.val=i.val+1→U 1 i j∈S ∧ U 1 j i∈S := by
    intro i j hij
    obtain ⟨hx,hy⟩ := hnoise.1 i j hij
    obtain ⟨h1,h2⟩ := noise_to_units S 1 j i hx hy
    rw [conjugate_one] at h2
    exact ⟨h2,h1⟩
  exact full_traceless_from_twisted hn S hS hneigh z hz (noise_to_units S z _ _ hnoise.2.1 hnoise.2.2).1

def TracelessSubmodule (K : Type*) [Fintype K] [DecidableEq K] (n : ℕ) :
    Submodule ℂ (Tup K n) where
  carrier := {A | Traceless A}
  zero_mem' := by intro k; simp
  add_mem' := by
    intro A B hA hB k
    change (A k+B k).trace=0
    rw [Matrix.trace_add,hA k,hB k,add_zero]
  smul_mem' := by
    intro c A hA k
    change (c • A k).trace=0
    rw [Matrix.trace_smul,hA k,smul_zero]

theorem traceless_closed (n : ℕ) : Closed (TracelessSubmodule K n) := by
  intro A hA B hB k
  change (A k * B k-B k*A k).trace=0
  rw [Matrix.trace_sub,Matrix.trace_mul_comm,sub_self]

theorem traceless_U {n : ℕ} (f : K→ℂ) {i j : Fin n} (hij : i≠j) : Traceless (U f i j) := by
  intro k
  exact Matrix.trace_single_eq_of_ne i j (f k) hij

theorem traceless_noise {n : ℕ} (f : K→ℂ) {i j : Fin n} (hij : i≠j) :
    noiseX f i j∈TracelessSubmodule K n ∧ noiseY f i j∈TracelessSubmodule K n := by
  have h1 : U f i j∈TracelessSubmodule K n := traceless_U f hij
  have h2 : U (conjugate f) j i∈TracelessSubmodule K n := traceless_U _ hij.symm
  exact ⟨(TracelessSubmodule K n).smul_mem _ ((TracelessSubmodule K n).add_mem h1 h2),
    (TracelessSubmodule K n).sub_mem h1 h2⟩

theorem traceless_contains_noises {n : ℕ} (hn : 2≤n) (z : K→ℂ) :
    ContainsNoises hn (TracelessSubmodule K n) z := by
  constructor
  · intro i j hij
    exact traceless_noise 1 (fun h => by have he := congrArg Fin.val h; omega)
  · exact traceless_noise z (show (⟨0,by omega⟩ : Fin n)≠⟨n-1,by omega⟩ from fun h => by
      have he := congrArg Fin.val h
      change 0=n-1 at he
      omega)

/-- The exact smallest complex Lie-bracket-closed linear subspace containing
the actual collective real-noise generators is the entire traceless tuple
space. Scalar momentum phases need only be pairwise distinct. -/
theorem actual_collective_complex_lie_generation {n : ℕ} (hn : 2≤n) (z : K→ℂ)
    (hz : Function.Injective z) :
    Closed (TracelessSubmodule K n) ∧ ContainsNoises hn (TracelessSubmodule K n) z ∧
      ∀ S : Submodule ℂ (Tup K n),Closed S→ContainsNoises hn S z→TracelessSubmodule K n≤S := by
  refine ⟨traceless_closed n,traceless_contains_noises hn z,fun S hS hnoise A hA => ?_⟩
  exact full_traceless_from_noise hn S hS z hz hnoise A hA

def Skew {n : ℕ} (A : Tup K n) : Prop := ∀ k,(A k).conjTranspose= -(A k)

def RealClosed {n : ℕ} (S : Submodule ℝ (Tup K n)) : Prop :=
  ∀ A∈S,∀ B∈S,br A B∈S

def RealContainsNoises {n : ℕ} (hn : 2≤n) (S : Submodule ℝ (Tup K n)) (z : K→ℂ) : Prop :=
  (∀ i j : Fin n,j.val=i.val+1→noiseX 1 j i∈S ∧ noiseY 1 j i∈S) ∧
  noiseX z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩∈S ∧
  noiseY z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩∈S

def Complexification {n : ℕ} (S : Submodule ℝ (Tup K n)) : Submodule ℂ (Tup K n) where
  carrier := {A | ∃ B∈S,∃ C∈S,A=B+Complex.I • C}
  zero_mem' := ⟨0,S.zero_mem,0,S.zero_mem,by simp⟩
  add_mem' := by
    rintro X Y ⟨A,hA,B,hB,rfl⟩ ⟨C,hC,D,hD,rfl⟩
    refine ⟨A+C,S.add_mem hA hC,B+D,S.add_mem hB hD,?_⟩
    rw [smul_add]
    abel
  smul_mem' := by
    rintro z X ⟨A,hA,B,hB,rfl⟩
    refine ⟨z.re • A-z.im • B,S.sub_mem (S.smul_mem _ hA) (S.smul_mem _ hB),
      z.im • A+z.re • B,S.add_mem (S.smul_mem _ hA) (S.smul_mem _ hB),?_⟩
    ext k i j
    simp only [Pi.smul_apply,Pi.add_apply,Pi.sub_apply,Matrix.smul_apply,Matrix.add_apply,
      Matrix.sub_apply,Complex.real_smul,smul_eq_mul]
    conv_lhs => rw [← Complex.re_add_im z]
    ring_nf
    rw [Complex.I_sq]
    ring

theorem real_to_complexification {n : ℕ} {S : Submodule ℝ (Tup K n)} {A : Tup K n}
    (hA : A∈S) : A∈Complexification S := ⟨A,hA,0,S.zero_mem,by simp⟩

theorem br_complexification_expansion {n : ℕ} (A B C D : Tup K n) :
    br (A+Complex.I • B) (C+Complex.I • D)=
      (br A C-br B D)+Complex.I • (br A D+br B C) := by
  funext k
  change (A k + Complex.I • B k)*(C k+Complex.I • D k)-
    (C k+Complex.I • D k)*(A k+Complex.I • B k) =
      ((A k*C k-C k*A k)-(B k*D k-D k*B k))+
      Complex.I • ((A k*D k-D k*A k)+(B k*C k-C k*B k))
  simp only [add_mul,mul_add,Matrix.smul_mul,Matrix.mul_smul,smul_smul,Complex.I_mul_I,
    neg_one_smul,smul_add,smul_sub]
  abel

theorem complexification_closed {n : ℕ} (S : Submodule ℝ (Tup K n)) (hS : RealClosed S) :
    Closed (Complexification S) := by
  rintro X ⟨A,hA,B,hB,rfl⟩ Y ⟨C,hC,D,hD,rfl⟩
  exact ⟨br A C-br B D,S.sub_mem (hS _ hA _ hC) (hS _ hB _ hD),
    br A D+br B C,S.add_mem (hS _ hA _ hD) (hS _ hB _ hC),br_complexification_expansion A B C D⟩

theorem complexification_contains {n : ℕ} (hn : 2≤n) (S : Submodule ℝ (Tup K n))
    (z : K→ℂ) (hS : RealContainsNoises hn S z) :
    ContainsNoises hn (Complexification S) z := by
  exact ⟨fun i j hij => ⟨real_to_complexification (hS.1 i j hij).1,
    real_to_complexification (hS.1 i j hij).2⟩, real_to_complexification hS.2.1,
    real_to_complexification hS.2.2⟩

theorem skew_U_conj {n : ℕ} (f : K→ℂ) (i j : Fin n) (k : K) :
    (U f i j k).conjTranspose=U (conjugate f) j i k := by
  ext a b
  change star (Matrix.single i j (f k) b a)=Matrix.single j i ((starRingEnd ℂ) (f k)) a b
  simp only [Matrix.single_apply]
  by_cases h : i=b ∧ j=a
  · have h' : j=a ∧ i=b := ⟨h.2,h.1⟩
    simp [h]
  · have h' : ¬(j=a ∧ i=b) := fun hh => h ⟨hh.2,hh.1⟩
    simp [h,h']

theorem noise_skew {n : ℕ} (f : K→ℂ) (i j : Fin n) :
    Skew (noiseX f i j) ∧ Skew (noiseY f i j) := by
  have hconj : conjugate (conjugate f)=f := by funext k; simp [conjugate]
  constructor
  · intro k
    change ((-Complex.I) • (U f i j k+U (conjugate f) j i k)).conjTranspose=
      -((-Complex.I) • (U f i j k+U (conjugate f) j i k))
    rw [Matrix.conjTranspose_smul,Matrix.conjTranspose_add,skew_U_conj,skew_U_conj,hconj]
    simp [add_comm,Complex.conj_I]
  · intro k
    change (U f i j k-U (conjugate f) j i k).conjTranspose= -(U f i j k-U (conjugate f) j i k)
    rw [Matrix.conjTranspose_sub,skew_U_conj,skew_U_conj,hconj]
    abel

theorem real_skew_extraction {n : ℕ} {S : Submodule ℝ (Tup K n)}
    (hS : ∀ A∈S,Skew A) {A : Tup K n} (ha : Skew A) (hA : A∈Complexification S) : A∈S := by
  obtain ⟨B,hB,C,hC,he⟩ := hA
  have hzero : C=0 := by
    ext k i j
    have hh := ha k
    rw [he] at hh
    change (B k+Complex.I • C k).conjTranspose= -(B k+Complex.I • C k) at hh
    rw [Matrix.conjTranspose_add,Matrix.conjTranspose_smul,hS B hB k,hS C hC k] at hh
    have hh' : (-B k)+Complex.I • C k = -(B k+Complex.I • C k) := by
      simpa [Complex.conj_I,neg_smul,smul_neg] using hh
    have hv := congrArg (fun M : Matrix (Fin n) (Fin n) ℂ => M i j) hh'
    simp only [Matrix.add_apply,Matrix.neg_apply,Matrix.smul_apply,smul_eq_mul] at hv
    have hm : (2*Complex.I)*(C k i j)=0 := by linear_combination hv
    exact (mul_eq_zero.mp hm).resolve_left (mul_ne_zero (by norm_num) Complex.I_ne_zero)
  rw [he,hzero,smul_zero,add_zero]
  exact hB

def RealSkewTracelessSubmodule (K : Type*) [Fintype K] [DecidableEq K] (n : ℕ) :
    Submodule ℝ (Tup K n) where
  carrier := {A | Skew A ∧ Traceless A}
  zero_mem' := ⟨fun k => by simp,fun k => by simp⟩
  add_mem' := by
    rintro A B ⟨hA,htA⟩ ⟨hB,htB⟩
    constructor
    · intro k
      change (A k+B k).conjTranspose= -(A k+B k)
      rw [Matrix.conjTranspose_add,hA k,hB k,neg_add]
    · intro k
      change (A k+B k).trace=0
      rw [Matrix.trace_add,htA k,htB k,add_zero]
  smul_mem' := by
    rintro c A ⟨hA,htA⟩
    constructor
    · intro k
      change (c • A k).conjTranspose= -(c • A k)
      have he : c • A k = (c:ℂ) • A k := by ext i j; simp [Complex.real_smul,smul_eq_mul]
      rw [he,Matrix.conjTranspose_smul,hA k]
      simp [Complex.conj_ofReal,smul_neg]
    · intro k
      change (c • A k).trace=0
      have he : c • A k=(c:ℂ) • A k := by ext i j; simp [Complex.real_smul,smul_eq_mul]
      rw [he,Matrix.trace_smul,htA k,smul_zero]

theorem real_skew_traceless_closed (n : ℕ) : RealClosed (RealSkewTracelessSubmodule K n) := by
  intro A hA B hB
  obtain ⟨hA,htA⟩ : Skew A ∧ Traceless A := hA
  obtain ⟨hB,htB⟩ : Skew B ∧ Traceless B := hB
  constructor
  · intro k
    change (A k*B k-B k*A k).conjTranspose= -(A k*B k-B k*A k)
    rw [Matrix.conjTranspose_sub,Matrix.conjTranspose_mul,Matrix.conjTranspose_mul,hA k,hB k]
    simp [neg_sub]
  · exact traceless_closed n A htA B htB

theorem real_skew_contains {n : ℕ} (hn : 2≤n) (z : K→ℂ) :
    RealContainsNoises hn (RealSkewTracelessSubmodule K n) z := by
  have h : ∀ (f : K→ℂ) (i j : Fin n),i≠j→
      noiseX f i j∈RealSkewTracelessSubmodule K n ∧ noiseY f i j∈RealSkewTracelessSubmodule K n := by
    intro f i j hij
    obtain ⟨h1,h2⟩ := noise_skew f i j
    obtain ⟨h3,h4⟩ := traceless_noise f hij
    exact ⟨⟨h1,h3⟩,⟨h2,h4⟩⟩
  exact ⟨fun i j hij => h 1 j i (fun he => by have hh := congrArg Fin.val he; omega),
    h z (⟨0,by omega⟩ : Fin n) ⟨n-1,by omega⟩ (fun he => by
      have hh := congrArg Fin.val he
      change 0=n-1 at hh
      omega)⟩

/-- Exact real Lie-generation theorem for the joint SU(n) noise directions:
the real skew-Hermitian traceless tuple space is the smallest bracket-closed
real linear subspace within it that contains the actual noises. -/
theorem actual_collective_real_lie_generation {n : ℕ} (hn : 2≤n) (z : K→ℂ)
    (hz : Function.Injective z) :
    RealClosed (RealSkewTracelessSubmodule K n) ∧
      RealContainsNoises hn (RealSkewTracelessSubmodule K n) z ∧
      ∀ S : Submodule ℝ (Tup K n),RealClosed S→RealContainsNoises hn S z→
        S≤RealSkewTracelessSubmodule K n→ S=RealSkewTracelessSubmodule K n := by
  refine ⟨real_skew_traceless_closed n,real_skew_contains hn z,fun S hS hnoise hle => ?_⟩
  apply le_antisymm hle
  intro A hA
  obtain ⟨hsA,htA⟩ : Skew A ∧ Traceless A := hA
  have hcomplex := full_traceless_from_noise hn (Complexification S) (complexification_closed S hS)
    z hz (complexification_contains hn S z hnoise) A htA
  exact real_skew_extraction (fun B hB => (hle hB).1) hsA hcomplex

theorem actual_real_lie_minimal {n : ℕ} (hn : 2≤n) (z : K→ℂ)
    (hz : Function.Injective z) :
    RealClosed (RealSkewTracelessSubmodule K n) ∧
      RealContainsNoises hn (RealSkewTracelessSubmodule K n) z ∧
      ∀ S : Submodule ℝ (Tup K n),RealClosed S→RealContainsNoises hn S z→
        RealSkewTracelessSubmodule K n≤S := by
  obtain ⟨ht,htn,hmin⟩ := actual_collective_real_lie_generation hn z hz
  refine ⟨ht,htn,fun S hS hnoise => ?_⟩
  let T := S ⊓ RealSkewTracelessSubmodule K n
  have hTc : RealClosed T := by
    intro A hA B hB
    exact ⟨hS _ hA.1 _ hB.1,ht _ hA.2 _ hB.2⟩
  have hTn : RealContainsNoises hn T z := by
    exact ⟨fun i j hij => ⟨⟨(hnoise.1 i j hij).1,(htn.1 i j hij).1⟩,
      ⟨(hnoise.1 i j hij).2,(htn.1 i j hij).2⟩⟩,
      ⟨hnoise.2.1,htn.2.1⟩,⟨hnoise.2.2,htn.2.2⟩⟩
  have he : T=RealSkewTracelessSubmodule K n := hmin T hTc hTn inf_le_right
  rw [← he]
  exact inf_le_left

theorem actual_fourier_real_lie_generation {n m : ℕ} (hn : 2≤n) {ζ : ℂ}
    (hζ : IsPrimitiveRoot ζ m) :
    RealClosed (RealSkewTracelessSubmodule (Fin m) n) ∧
      RealContainsNoises hn (RealSkewTracelessSubmodule (Fin m) n) (fun k => ζ^k.val) ∧
      ∀ S : Submodule ℝ (Tup (Fin m) n),RealClosed S→
        RealContainsNoises hn S (fun k => ζ^k.val)→RealSkewTracelessSubmodule (Fin m) n≤S :=
  actual_real_lie_minimal hn (fun k : Fin m => ζ^k.val)
    (fun i j he => Fin.ext (hζ.pow_inj i.isLt j.isLt he))

end
end AlbaLie




