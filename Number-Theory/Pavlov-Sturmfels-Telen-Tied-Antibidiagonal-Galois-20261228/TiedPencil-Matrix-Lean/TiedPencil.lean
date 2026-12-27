import TiedChebyshev
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.Tactic
open Matrix Finset Polynomial
namespace TiedPencil
open Polynomial.Chebyshev (U)
variable {K : Type*} [Field K]
noncomputable section

/-- Main anti-diagonal weight 1, immediately adjacent anti-diagonal t. -/
def pencil (n : ℕ) (t : K) : Matrix (Fin (n+1)) (Fin (n+1)) K :=
  fun i j => if (i:ℕ)+(j:ℕ)=n then 1 else if (i:ℕ)+(j:ℕ)=n+1 then t else 0

def act (n : ℕ) (t : K) (x : ℕ → K) (i : ℕ) : K :=
  x (n-i) + if i=0 then 0 else t*x (n+1-i)

theorem act_congr (n : ℕ) (t : K) (x y : ℕ → K) (h : ∀ i ≤ n, x i = y i) :
    ∀ i ≤ n, act n t x i = act n t y i := by
  intro i hi
  unfold act
  rw [h _ (by omega)]
  split_ifs with hi0
  · rfl
  · rw [h _ (by omega)]

theorem act_smul (n : ℕ) (t μ : K) (x : ℕ → K) (i : ℕ) :
    act n t (fun j => μ*x j) i = μ*act n t x i := by
  unfold act
  split_ifs <;> ring

theorem square_first (n : ℕ) (hn : 0 < n) (t : K) (x : ℕ → K) :
    act n t (act n t x) 0 = x 0+t*x 1 := by
  simp [act, Nat.ne_of_gt hn, show n+1-n=1 by omega]

theorem square_interior (n i : ℕ) (hi : 0 < i) (hin : i < n) (t : K) (x : ℕ → K) :
    act n t (act n t x) i = t*x (i-1)+(1+t^2)*x i+t*x (i+1) := by
  unfold act
  simp only [if_neg (Nat.ne_of_gt hi), if_neg (show n-i ≠ 0 by omega),
    if_neg (show n+1-i ≠ 0 by omega),
    show n-(n-i)=i by omega, show n+1-(n-i)=i+1 by omega,
    show n-(n+1-i)=i-1 by omega, show n+1-(n+1-i)=i by omega]
  ring

theorem square_last (n : ℕ) (hn : 0 < n) (t : K) (x : ℕ → K) :
    act n t (act n t x) n = t*x (n-1)+(1+t^2)*x n := by
  unfold act
  simp [Nat.ne_of_gt hn, show n+1-n=1 by omega, show n+1-1=n by omega]
  ring

/-- Actual finite matrix action, with the same natural-coordinate formula. -/
theorem matrix_action (n : ℕ) (t : K) (x : ℕ → K) (i : Fin (n+1)) :
    (pencil n t).mulVec (fun j => x (j:ℕ)) i = act n t x i := by
  unfold Matrix.mulVec dotProduct
  have hentry (j : Fin (n+1)) : pencil n t i j =
    (if (i:ℕ)+(j:ℕ)=n then 1 else 0)+(if (i:ℕ)+(j:ℕ)=n+1 then t else 0) := by
    unfold pencil
    split_ifs <;> first | omega | simp
  simp_rw [hentry, add_mul]
  rw [Finset.sum_add_distrib]
  have hmain : (∑ j : Fin (n+1), (if (i:ℕ)+(j:ℕ)=n then 1 else 0)*x j) = x (n-i) := by
    let j₀ : Fin (n+1) := ⟨n-(i:ℕ), by omega⟩
    rw [Finset.sum_eq_single j₀]
    · have hh : (i:ℕ)+(j₀:ℕ)=n := by dsimp [j₀]; omega
      simp [hh,j₀]
    · intro j _ hj
      have hh : (i:ℕ)+(j:ℕ)≠n := by
        intro he; apply hj; apply Fin.ext; dsimp [j₀]; omega
      simp [hh]
    · simp
  rw [hmain]
  unfold act
  congr 1
  by_cases hi : (i:ℕ)=0
  · simp [hi, show ∀ j : Fin (n+1), (j:ℕ) ≠ n+1 by intro j; omega]
  · rw [if_neg hi]
    let j₀ : Fin (n+1) := ⟨n+1-(i:ℕ), by omega⟩
    rw [Finset.sum_eq_single j₀]
    · have hh : (i:ℕ)+(j₀:ℕ)=n+1 := by dsimp [j₀]; omega
      simp [hh,j₀]
    · intro j _ hj
      have hh : (i:ℕ)+(j:ℕ)≠n+1 := by
        intro he; apply hj; apply Fin.ext; dsimp [j₀]; omega
      simp [hh]
    · simp


def vec (z t : K) (j : ℕ) : K :=
  (U K (j:ℤ)).eval z+t*(U K ((j:ℤ)-1)).eval z

theorem vec_zero (z t : K) : vec z t 0 = 1 := by simp [vec]
theorem vec_one (z t : K) : vec z t 1 = 2*z+t := by simp [vec]

theorem vec_rec (z t : K) (j : ℕ) :
    vec z t (j+2) = 2*z*vec z t (j+1)-vec z t j := by
  unfold vec
  push_cast
  rw [show (j:ℤ)+2-1=(j:ℤ)+1 by omega, add_sub_cancel_right]
  rw [Chebyshev.U_add_two, Chebyshev.U_add_one K (j:ℤ)]
  simp only [eval_sub,eval_mul,eval_ofNat,eval_X]
  ring

theorem vec_neighbor (z t : K) (i : ℕ) (hi : 0 < i) :
    vec z t (i+1) + vec z t (i-1) = 2*z*vec z t i := by
  have h := vec_rec z t (i-1)
  rw [show i-1+2=i+1 by omega, show i-1+1=i by omega] at h
  linear_combination h

theorem vec_boundary (n : ℕ) (z t : K) (hf : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0) :
    vec z t (n+1) = 0 := by
  simpa [vec,TiedChebyshev.F] using hf

def energy (z t : K) := 1+t^2+2*t*z

theorem vec_squared (n : ℕ) (hn : 0 < n) (z t : K)
    (hf : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0) :
    ∀ i ≤ n, act n t (act n t (vec z t)) i = energy z t * vec z t i := by
  intro i hi
  by_cases h0 : i = 0
  · subst i
    rw [square_first n hn, vec_zero, vec_one, energy]
    ring
  by_cases hlast : i = n
  · subst i
    rw [square_last n hn, energy]
    have h := vec_neighbor z t n hn
    rw [vec_boundary n z t hf, zero_add] at h
    linear_combination t*h
  · rw [square_interior n i (by omega) (by omega), energy]
    linear_combination t * vec_neighbor z t i (by omega)

theorem squared_unique (n : ℕ) (hn : 0 < n) (t μ : K) (ht : t ≠ 0)
    (x y : ℕ → K)
    (hx : ∀ i ≤ n, act n t (act n t x) i = μ*x i)
    (hy : ∀ i ≤ n, act n t (act n t y) i = μ*y i)
    (h0 : x 0 = y 0) :
    ∀ i ≤ n, x i = y i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hin
    by_cases hi0 : i=0
    · simpa [hi0] using h0
    by_cases hi1 : i=1
    · subst i
      have h1 := hx 0 (by omega)
      have h2 := hy 0 (by omega)
      rw [square_first n hn,h0] at h1
      rw [square_first n hn] at h2
      apply mul_left_cancel₀ ht
      linear_combination h1-h2
    · have h1 := hx (i-1) (by omega)
      have h2 := hy (i-1) (by omega)
      rw [square_interior n (i-1) (by omega) (by omega),
        show i-1+1=i by omega,
        ih (i-1) (by omega) (by omega), ih (i-1-1) (by omega) (by omega)] at h1
      rw [square_interior n (i-1) (by omega) (by omega), show i-1+1=i by omega] at h2
      apply mul_left_cancel₀ ht
      linear_combination h1-h2

theorem act_eigenvec (n : ℕ) (hn : 0 < n) (z t : K) (ht : t ≠ 0)
    (hf : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0) :
    ∀ i ≤ n, act n t (vec z t) i = vec z t n * vec z t i := by
  let w := act n t (vec z t)
  let y := fun i => vec z t n * vec z t i
  have hv := vec_squared n hn z t hf
  have hw : ∀ i ≤ n, act n t (act n t w) i = energy z t * w i := by
    intro i hi
    change act n t (act n t (act n t (vec z t))) i = energy z t * act n t (vec z t) i
    rw [act_congr n t (act n t (act n t (vec z t))) (fun j => energy z t * vec z t j) hv i hi]
    exact act_smul n t (energy z t) (vec z t) i
  have hy : ∀ i ≤ n, act n t (act n t y) i = energy z t * y i := by
    intro i hi
    have h := act_smul n t (vec z t n) (vec z t)
    rw [act_congr n t (act n t y) (fun j => vec z t n * act n t (vec z t) j) (fun j _ => h j) i hi]
    rw [act_smul, hv i hi]
    dsimp [y]
    ring
  have h0 : w 0 = y 0 := by simp [w,y,act,vec_zero]
  exact squared_unique n hn t (energy z t) ht w y hw hy h0

theorem pencil_eigenvector (n : ℕ) (hn : 0 < n) (z t : K) (ht : t ≠ 0)
    (hf : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0) :
    ∀ i : Fin (n+1), (pencil n t).mulVec (fun j => vec z t (j:ℕ)) i =
      vec z t n * vec z t (i:ℕ) := by
  intro i
  rw [matrix_action]
  exact act_eigenvec n hn z t ht hf i (by omega)

theorem pencil_eigenvector_nonzero (n : ℕ) (z t : K) :
    (fun j : Fin (n+1) => vec z t (j:ℕ)) ≠ 0 := by
  intro h
  have hh := congrFun h 0
  simp [vec_zero] at hh


def extend {n : ℕ} (x : Fin (n+1) → K) (i : ℕ) : K :=
  if h : i < n+1 then x ⟨i,h⟩ else 0

theorem extend_eval {n : ℕ} (x : Fin (n+1) → K) (i : Fin (n+1)) :
    extend x i = x i := by simp [extend,i.isLt]

theorem from_matrix_eigenvector (n : ℕ) (hn : 0 < n) (t lam : K) (ht : t ≠ 0)
    (z : K) (hz : energy z t = lam^2)
    (x : Fin (n+1) → K) (hx0 : x ≠ 0)
    (hx : ∀ i : Fin (n+1), (pencil n t).mulVec x i = lam*x i) :
    (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0 ∧ lam = vec z t n := by
  let u := extend x
  have hact : ∀ i ≤ n, act n t u i = lam*u i := by
    intro i hi
    let k : Fin (n+1) := ⟨i,by omega⟩
    have hh := matrix_action n t u k
    have hux : (fun j : Fin (n+1) => u (j:ℕ)) = x := by
      funext j; exact extend_eval x j
    rw [hux,hx k] at hh
    rw [← extend_eval x k] at hh
    exact hh.symm
  have hsq : ∀ i ≤ n, act n t (act n t u) i = energy z t*u i := by
    intro i hi
    rw [act_congr n t (act n t u) (fun j => lam*u j) hact i hi,act_smul,hact i hi,hz]
    ring
  have huv : ∀ i ≤ n, u i = u 0*vec z t i := by
    intro i
    induction i using Nat.strong_induction_on with
    | h i ih =>
      intro hin
      by_cases h0 : i=0
      · subst i; simp [vec_zero]
      by_cases h1 : i=1
      · subst i
        have hh := hsq 0 (by omega)
        rw [square_first n hn, energy] at hh
        rw [vec_one]
        apply mul_left_cancel₀ ht
        linear_combination hh
      · have hh := hsq (i-1) (by omega)
        rw [square_interior n (i-1) (by omega) (by omega),
          show i-1+1=i by omega,
          ih (i-1) (by omega) (by omega), ih (i-1-1) (by omega) (by omega)] at hh
        have hr := vec_neighbor z t (i-1) (by omega)
        rw [show i-1+1=i by omega] at hr
        unfold energy at hh
        apply mul_left_cancel₀ ht
        linear_combination hh - t*u 0*hr
  have hu0 : u 0 ≠ 0 := by
    intro h
    apply hx0
    funext j
    rw [← extend_eval x j]
    change u (j:ℕ) = 0
    rw [huv j (by omega),h,zero_mul]
  have hl := hsq n (by omega)
  rw [square_last n hn,huv (n-1) (by omega),huv n (by omega),energy] at hl
  have hv := vec_neighbor z t n hn
  have hh : t*u 0*vec z t (n+1) = 0 := by
    linear_combination t*u 0*hv-hl
  have hvzero := (mul_eq_zero.mp hh).resolve_left (mul_ne_zero ht hu0)
  have hf : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0 := by
    simpa [vec,TiedChebyshev.F] using hvzero
  have ha := hact 0 (by omega)
  simp [act] at ha
  rw [huv n (by omega)] at ha
  refine ⟨hf, ?_⟩
  apply mul_right_cancel₀ hu0
  linear_combination -ha

variable [CharZero K]

theorem spectral_root_bijection (n : ℕ) (hn : 0 < n) (t lam : K) (ht : t ≠ 0) :
    (∃ x : Fin (n+1) → K, x ≠ 0 ∧
      ∀ i : Fin (n+1), (pencil n t).mulVec x i = lam*x i) ↔
    ∃ z : K, (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0 ∧ lam = vec z t n := by
  constructor
  · rintro ⟨x,hx0,hx⟩
    let z := (lam^2-1-t^2)/(2*t)
    have hz : energy z t = lam^2 := by
      dsimp [energy,z]
      field_simp [ht]
      ring
    exact ⟨z,from_matrix_eigenvector n hn t lam ht z hz x hx0 hx⟩
  · rintro ⟨z,hf,rfl⟩
    exact ⟨_,pencil_eigenvector_nonzero n z t,pencil_eigenvector n hn z t ht hf⟩


theorem actual_charpoly_roots (n : ℕ) (hn : 0 < n) (t lam : K) (ht : t ≠ 0) :
    (pencil n t).charpoly.IsRoot lam ↔
    ∃ z : K, (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0 ∧ lam = vec z t n := by
  rw [← spectral_root_bijection n hn t lam ht, ← Matrix.charpoly_toLin',
    ← Module.End.hasEigenvalue_iff_isRoot_charpoly]
  constructor
  · intro hh
    obtain ⟨x,hx⟩ := hh.exists_hasEigenvector
    obtain ⟨h1,h2⟩ := Module.End.hasEigenvector_iff.mp hx
    refine ⟨x,h2,fun i => ?_⟩
    have h := Module.End.mem_eigenspace_iff.mp h1
    rw [Matrix.toLin'_apply] at h
    exact congrFun h i
  · rintro ⟨x,hx0,hx⟩
    apply Module.End.hasEigenvalue_of_hasEigenvector (x:=x)
    apply Module.End.hasEigenvector_iff.mpr
    refine ⟨Module.End.mem_eigenspace_iff.mpr ?_,hx0⟩
    rw [Matrix.toLin'_apply]
    funext i
    exact hx i

theorem actual_inverse_root (n : ℕ) (hn : 0 < n) (t lam : K) (ht : t ≠ 0)
    (hr : (pencil n t).charpoly.IsRoot lam) :
    let z := (lam^2-1-t^2)/(2*t)
    (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0 ∧
      lam = 1/(U K (n:ℤ)).eval z := by
  obtain ⟨z,hz,he⟩ := (actual_charpoly_roots n hn t lam ht).mp hr
  have hi := TiedChebyshev.root_z_inverse n z t
    (mul_ne_zero (by norm_num) ht) hz
  change z = ((vec z t n)^2-1-t^2)/(2*t) at hi
  rw [← he] at hi
  dsimp only
  rw [← hi]
  exact ⟨hz, he.trans (TiedChebyshev.root_lambda_inverse n z t hz)⟩

theorem actual_forward_root (n : ℕ) (hn : 0 < n) (t z : K) (ht : t ≠ 0)
    (hr : (TiedChebyshev.F ((n:ℤ)+1) t).eval z = 0) :
    (pencil n t).charpoly.IsRoot (1/(U K (n:ℤ)).eval z) := by
  apply (actual_charpoly_roots n hn t _ ht).mpr
  refine ⟨z,hr,?_⟩
  exact (TiedChebyshev.root_lambda_inverse n z t hr).symm


/-- Original tied pencil with main anti-diagonal a and adjacent b.
The parameters may of course be renamed to match the source display. -/
def tied (n : ℕ) (a b : K) : Matrix (Fin (n+1)) (Fin (n+1)) K :=
  fun i j => if (i:ℕ)+(j:ℕ)=n then a else if (i:ℕ)+(j:ℕ)=n+1 then b else 0

omit [CharZero K] in
theorem tied_symm (n : ℕ) (a b : K) : (tied n a b).transpose = tied n a b := by
  ext i j
  simp [tied, Nat.add_comm]

omit [CharZero K] in
theorem tied_scaled (n : ℕ) (a b : K) (ha : a ≠ 0) :
    tied n a b = a • pencil n (b/a) := by
  ext i j
  simp only [tied,pencil,Matrix.smul_apply,smul_eq_mul]
  split_ifs <;> try simp
  field_simp [ha]

omit [CharZero K] in
theorem charpoly_root_iff_vector {n : ℕ} (M : Matrix (Fin (n+1)) (Fin (n+1)) K) (lam : K) :
    M.charpoly.IsRoot lam ↔ ∃ x : Fin (n+1) → K, x ≠ 0 ∧
      ∀ i, M.mulVec x i = lam*x i := by
  rw [← Matrix.charpoly_toLin', ← Module.End.hasEigenvalue_iff_isRoot_charpoly]
  constructor
  · intro hh
    obtain ⟨x,hx⟩ := hh.exists_hasEigenvector
    obtain ⟨h1,h2⟩ := Module.End.hasEigenvector_iff.mp hx
    refine ⟨x,h2,fun i => ?_⟩
    have h := Module.End.mem_eigenspace_iff.mp h1
    rw [Matrix.toLin'_apply] at h
    exact congrFun h i
  · rintro ⟨x,hx0,hx⟩
    apply Module.End.hasEigenvalue_of_hasEigenvector (x:=x)
    apply Module.End.hasEigenvector_iff.mpr
    refine ⟨Module.End.mem_eigenspace_iff.mpr ?_,hx0⟩
    rw [Matrix.toLin'_apply]
    funext i
    exact hx i

omit [CharZero K] in
theorem scaled_root_iff {n : ℕ} (M : Matrix (Fin (n+1)) (Fin (n+1)) K) (a lam : K)
    (ha : a ≠ 0) : (a • M).charpoly.IsRoot lam ↔ M.charpoly.IsRoot (lam/a) := by
  rw [charpoly_root_iff_vector, charpoly_root_iff_vector]
  constructor
  · rintro ⟨x,hx0,hx⟩
    refine ⟨x,hx0,fun i => ?_⟩
    have hh := hx i
    rw [Matrix.smul_mulVec,Pi.smul_apply,smul_eq_mul] at hh
    apply mul_left_cancel₀ ha
    rw [hh]
    field_simp
  · rintro ⟨x,hx0,hx⟩
    refine ⟨x,hx0,fun i => ?_⟩
    rw [Matrix.smul_mulVec,Pi.smul_apply,smul_eq_mul,hx]
    field_simp

theorem actual_tied_roots (n : ℕ) (hn : 0 < n) (a b lam : K)
    (ha : a ≠ 0) (hb : b ≠ 0) :
    (tied n a b).charpoly.IsRoot lam ↔
      ∃ z : K, (TiedChebyshev.F ((n:ℤ)+1) (b/a)).eval z = 0 ∧
        lam = a/(U K (n:ℤ)).eval z := by
  rw [tied_scaled n a b ha, scaled_root_iff _ a lam ha,
    actual_charpoly_roots n hn (b/a) _ (div_ne_zero hb ha)]
  constructor
  · rintro ⟨z,hz,hl⟩
    refine ⟨z,hz,?_⟩
    have hh := TiedChebyshev.root_lambda_inverse n z (b/a) hz
    change vec z (b/a) n = _ at hh
    rw [hh] at hl
    field_simp at hl
    exact hl
  · rintro ⟨z,hz,hl⟩
    refine ⟨z,hz,?_⟩
    have hh := TiedChebyshev.root_lambda_inverse n z (b/a) hz
    change vec z (b/a) n = _ at hh
    rw [hh,hl]
    field_simp

end
end TiedPencil
#print axioms TiedPencil.pencil
#print axioms TiedPencil.act
#print axioms TiedPencil.act_congr
#print axioms TiedPencil.act_smul
#print axioms TiedPencil.square_first
#print axioms TiedPencil.square_interior
#print axioms TiedPencil.square_last
#print axioms TiedPencil.matrix_action
#print axioms TiedPencil.vec
#print axioms TiedPencil.vec_zero
#print axioms TiedPencil.vec_one
#print axioms TiedPencil.vec_rec
#print axioms TiedPencil.vec_neighbor
#print axioms TiedPencil.vec_boundary
#print axioms TiedPencil.energy
#print axioms TiedPencil.vec_squared
#print axioms TiedPencil.squared_unique
#print axioms TiedPencil.act_eigenvec
#print axioms TiedPencil.pencil_eigenvector
#print axioms TiedPencil.pencil_eigenvector_nonzero
#print axioms TiedPencil.extend
#print axioms TiedPencil.extend_eval
#print axioms TiedPencil.from_matrix_eigenvector
#print axioms TiedPencil.spectral_root_bijection
#print axioms TiedPencil.actual_charpoly_roots
#print axioms TiedPencil.actual_inverse_root
#print axioms TiedPencil.actual_forward_root
#print axioms TiedPencil.tied
#print axioms TiedPencil.tied_symm
#print axioms TiedPencil.tied_scaled
#print axioms TiedPencil.charpoly_root_iff_vector
#print axioms TiedPencil.scaled_root_iff
#print axioms TiedPencil.actual_tied_roots
