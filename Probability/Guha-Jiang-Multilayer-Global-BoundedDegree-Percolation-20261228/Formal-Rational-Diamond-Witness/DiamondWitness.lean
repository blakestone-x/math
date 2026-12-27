/- Exact source M=2, k=16, q=3/10 refined conditional site-bond diamond witness.
Guha–Towsley–Nain–Çapar–Swami–Basu arXiv:1402.7057v4 §IV.A.
Actual mark enumeration and parallel failure sum, rational matrix and strict test,
with generic positive-eigenpair implication and explicit geometric path decay.
Branching-process, giant-component and general-M asymptotics remain prose. -/
import Mathlib.Tactic
import Mathlib.Data.Fin.VecNotation
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.Fintype.BigOperators

open scoped BigOperators
namespace DiamondWitness

def q : ℚ := 3/10

def mark (i : Fin 4) : Finset (Fin 2) :=
  ![∅, {0}, {1}, {0,1}] i

def hub (i : Fin 3) : Finset (Fin 2) :=
  ![{0},{1},{0,1}] i

def mass (s : Finset (Fin 2)) : ℚ :=
  q ^ s.card * (1-q)^(2-s.card)

def bridgeSuccess (a b : Finset (Fin 2)) : ℚ :=
  ∑ i : Fin 4, if (mark i ∩ a).Nonempty ∧ (mark i ∩ b).Nonempty then mass (mark i) else 0

def blockSuccess (k : ℕ) (a b : Finset (Fin 2)) : ℚ :=
  1 - (1-bridgeSuccess a b)^k

def kernel (k : ℕ) : Matrix (Fin 3) (Fin 3) ℚ :=
  fun i j => mass (hub j) * blockSuccess k (hub i) (hub j)

def s : ℚ := 1-(1-q)^2

def p : ℚ := 1-(1-q^2)^2

def comparatorT : ℚ := p^2/s^3

def comparatorProduct (k : ℕ) : ℚ := s*(1-(1-comparatorT)^k)

theorem mark_exhaustive (a : Finset (Fin 2)) : ∃ i, mark i = a := by
  have he : a = ∅ ∨ a = {0} ∨ a = {1} ∨ a = {0,1} := by
    by_cases h0 : (0 : Fin 2) ∈ a <;> by_cases h1 : (1 : Fin 2) ∈ a
    · right; right; right
      ext x; fin_cases x <;> simp_all
    · right; left
      ext x; fin_cases x <;> simp_all
    · right; right; left
      ext x; fin_cases x <;> simp_all
    · left
      ext x; fin_cases x <;> simp_all
  rcases he with rfl|rfl|rfl|rfl
  · exact ⟨0,rfl⟩
  · exact ⟨1,rfl⟩
  · exact ⟨2,rfl⟩
  · exact ⟨3,rfl⟩

theorem hub_exhaustive (a : Finset (Fin 2)) (ha : a.Nonempty) :
    ∃ i, hub i = a := by
  obtain ⟨i,hi⟩ := mark_exhaustive a
  fin_cases i
  · rw [← hi] at ha
    simp [mark] at ha
  · exact ⟨0,hi⟩
  · exact ⟨1,hi⟩
  · exact ⟨2,hi⟩

theorem mark_distinct : Function.Injective mark := by
  intro i j
  fin_cases i <;> fin_cases j <;> decide

theorem hub_distinct : Function.Injective hub := by
  intro i j
  fin_cases i <;> fin_cases j <;> decide

theorem mark_mass_exact : (fun i : Fin 4 => mass (mark i)) = ![49/100,21/100,21/100,9/100] := by
  funext i; fin_cases i <;> norm_num [mass,mark,q]

theorem bridge_matrix_exact :
    (fun i j : Fin 3 => bridgeSuccess (hub i) (hub j)) =
      !![q,q^2,q; q^2,q,q; q,q,s] := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [bridgeSuccess,Fin.sum_univ_succ,mark,hub,mass,q,s]

def vs (k : ℕ) : ℚ := 1-(7/10)^k
def vd (k : ℕ) : ℚ := 1-(91/100)^k
def vf (k : ℕ) : ℚ := 1-(49/100)^k

theorem kernel_exact (k : ℕ) :
    kernel k = !![21/100*vs k,21/100*vd k,9/100*vs k;
      21/100*vd k,21/100*vs k,9/100*vs k;
      21/100*vs k,21/100*vs k,9/100*vf k] := by
  ext i j
  have hh := congrFun (congrFun bridge_matrix_exact i) j
  simp only [kernel,blockSuccess,hh]
  fin_cases i <;> fin_cases j <;>
    norm_num [hub,mass,q,s,vs,vd,vf]

theorem comparator_values : s = 51/100 ∧ p = 1719/10000 ∧
    comparatorT = 2954961/13265100 := by
  norm_num [s,p,q,comparatorT]

theorem comparator_supercritical : 1/2 < comparatorProduct 16 := by
  norm_num [comparatorProduct,comparatorT,s,p,q]

def test : Fin 3 → ℚ := ![1,1,11/10]

theorem test_pos (i : Fin 3) : 0 < test i := by
  fin_cases i <;> norm_num [test]

theorem kernel_nonnegative (i j : Fin 3) : 0 ≤ kernel 16 i j := by
  rw [kernel_exact]
  fin_cases i <;> fin_cases j <;> norm_num [vs,vd,vf]

theorem kernel_strict_test (i : Fin 3) :
    (∑ j, kernel 16 i j * test j) < (1/2)*test i := by
  rw [kernel_exact]
  fin_cases i <;> norm_num [Fin.sum_univ_succ,test,vs,vd,vf]


theorem positive_eigenvalue_lt_of_strict_test {ι : Type*} [Fintype ι] [Nonempty ι]
    (B : ι → ι → ℝ) (hB : ∀ i j, 0 ≤ B i j)
    (h v : ι → ℝ) (hh : ∀ i, 0 < h i) (hv : ∀ i, 0 < v i)
    (r R : ℝ) (heig : ∀ i, ∑ j, B i j * v j = r * v i)
    (hstrict : ∀ i, ∑ j, B i j * h j < R * h i) : r < R := by
  classical
  obtain ⟨i,_,hi⟩ := Finset.exists_max_image (Finset.univ : Finset ι) (fun j => v j / h j) Finset.univ_nonempty
  let t := v i / h i
  have ht : 0 < t := div_pos (hv i) (hh i)
  have hle : ∀ j, v j ≤ t * h j := by
    intro j
    exact (div_le_iff₀ (hh j)).mp (hi j (Finset.mem_univ j))
  have hvi : v i = t*h i := by dsimp [t]; rw [div_mul_cancel₀ _ (hh i).ne']
  have hsum : (∑ j, B i j * v j) ≤ t * (∑ j, B i j * h j) := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum; intro j _
    calc
      _ ≤ B i j * (t * h j) := mul_le_mul_of_nonneg_left (hle j) (hB i j)
      _ = _ := by ring
  rw [heig] at hsum
  have hlt := hsum.trans_lt (mul_lt_mul_of_pos_left (hstrict i) ht)
  rw [hvi] at hlt
  have hlt' : (t*h i)*r < (t*h i)*R := by linarith
  exact lt_of_mul_lt_mul_left hlt' (mul_nonneg ht.le (hh i).le)

noncomputable def realKernel (i j : Fin 3) : ℝ := kernel 16 i j
noncomputable def realTest (i : Fin 3) : ℝ := test i

theorem realKernel_nonnegative (i j : Fin 3) : 0 ≤ realKernel i j := by
  unfold realKernel
  exact_mod_cast kernel_nonnegative i j

theorem realTest_pos (i : Fin 3) : 0 < realTest i := by
  unfold realTest
  exact_mod_cast test_pos i

theorem realKernel_strict_test (i : Fin 3) :
    (∑ j, realKernel i j * realTest j) < (1/2)*realTest i := by
  unfold realKernel realTest
  have h := (Rat.cast_lt (K := ℝ)).mpr (kernel_strict_test i)
  push_cast at h
  exact h

theorem actual_positive_eigenvalue_subcritical (v : Fin 3 → ℝ) (r : ℝ)
    (hv : ∀ i, 0 < v i) (heig : ∀ i, ∑ j, realKernel i j * v j = r * v i) :
    r < 1/2 :=
  positive_eigenvalue_lt_of_strict_test realKernel realKernel_nonnegative realTest v realTest_pos hv r _ heig realKernel_strict_test

theorem exact_separation (v : Fin 3 → ℝ) (r : ℝ)
    (hv : ∀ i, 0 < v i) (heig : ∀ i, ∑ j, realKernel i j * v j = r * v i) :
    r < 1/2 ∧ (1/2 : ℚ) < comparatorProduct 16 :=
  ⟨actual_positive_eigenvalue_subcritical v r hv heig, comparator_supercritical⟩


theorem kernel_strict_test_49 (i : Fin 3) :
    (∑ j, kernel 16 i j * test j) < (49/100)*test i := by
  rw [kernel_exact]
  fin_cases i <;> norm_num [Fin.sum_univ_succ,test,vs,vd,vf]

def pathMass : ℕ → Fin 3 → ℚ
  | 0 => fun _ => 1
  | n+1 => fun i => ∑ j, kernel 16 i j * pathMass n j

theorem pathMass_upper (n : ℕ) (i : Fin 3) :
    pathMass n i ≤ (49/100)^n * test i := by
  induction n generalizing i with
  | zero => fin_cases i <;> norm_num [pathMass,test]
  | succ n ih =>
    calc
      _ ≤ ∑ j, kernel 16 i j * ((49/100)^n * test j) :=
        Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (ih j) (kernel_nonnegative i j)
      _ = (49/100)^n * (∑ j, kernel 16 i j * test j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl; intro j _; ring
      _ ≤ (49/100)^n * ((49/100) * test i) :=
        mul_le_mul_of_nonneg_left (kernel_strict_test_49 i).le (pow_nonneg (by norm_num) _)
      _ = _ := by rw [pow_succ]; ring

theorem pathMass_unconditional_upper (n : ℕ) :
    (∑ i : Fin 3, mass (hub i) * pathMass n i) ≤ (519/1000)*(49/100)^n := by
  have hmass (i : Fin 3) : 0 ≤ mass (hub i) := by
    fin_cases i <;> norm_num [mass,hub,q]
  calc
    _ ≤ ∑ i : Fin 3, mass (hub i) * ((49/100)^n * test i) :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (pathMass_upper n i) (hmass i)
    _ = (49/100)^n * (∑ i : Fin 3, mass (hub i) * test i) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro j _; ring
    _ = _ := by norm_num [Fin.sum_univ_succ,mass,hub,test,q]; ring


def failsWeight (a b : Finset (Fin 2)) (i : Fin 4) : ℚ :=
    if (mark i ∩ a).Nonempty ∧ (mark i ∩ b).Nonempty then 0 else mass (mark i)

theorem mark_mass_sum : (∑ i : Fin 4, mass (mark i)) = 1 := by
  norm_num [Fin.sum_univ_succ,mass,mark,q]

theorem failsWeight_sum (a b : Finset (Fin 2)) :
    (∑ i, failsWeight a b i) = 1-bridgeSuccess a b := by
  unfold failsWeight bridgeSuccess
  rw [← mark_mass_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl; intro i _
  split <;> simp_all

def allFailWeight (a b : Finset (Fin 2)) (k : ℕ) (f : Fin k → Fin 4) : ℚ :=
  ∏ i, failsWeight a b (f i)

theorem allFailMass_exact (a b : Finset (Fin 2)) (k : ℕ) :
    (∑ f : Fin k → Fin 4, allFailWeight a b k f) = (1-bridgeSuccess a b)^k := by
  induction k with
  | zero => simp [allFailWeight]
  | succ n ih =>
    calc
      _ = ∑ f : Fin 4 × (Fin n → Fin 4), failsWeight a b f.1 * allFailWeight a b n f.2 := by
        apply Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (n+1) => Fin 4)).symm
        intro f
        simp [allFailWeight,Fin.prod_univ_succ,Fin.tail]
      _ = (∑ i, failsWeight a b i) * (∑ f : Fin n → Fin 4, allFailWeight a b n f) := by
        rw [Fintype.sum_prod_type, Finset.sum_mul]
        simp only [Finset.mul_sum]
      _ = _ := by rw [failsWeight_sum, ih, pow_succ]; ring

theorem blockSuccess_exact (a b : Finset (Fin 2)) (k : ℕ) :
    blockSuccess k a b = 1-∑ f : Fin k → Fin 4, allFailWeight a b k f := by
  rw [allFailMass_exact,blockSuccess]


theorem allFailWeight_actual (a b : Finset (Fin 2)) (k : ℕ) (f : Fin k → Fin 4) :
    allFailWeight a b k f =
      if ∀ i, ¬ ((mark (f i) ∩ a).Nonempty ∧ (mark (f i) ∩ b).Nonempty)
      then ∏ i, mass (mark (f i)) else 0 := by
  classical
  unfold allFailWeight
  split_ifs with h
  · apply Finset.prod_congr rfl; intro i _
    simp [failsWeight,h i]
  · push Not at h
    obtain ⟨i,hi⟩ := h
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [failsWeight,hi])

end DiamondWitness

#print axioms DiamondWitness.q
#print axioms DiamondWitness.mark
#print axioms DiamondWitness.hub
#print axioms DiamondWitness.mass
#print axioms DiamondWitness.bridgeSuccess
#print axioms DiamondWitness.blockSuccess
#print axioms DiamondWitness.kernel
#print axioms DiamondWitness.s
#print axioms DiamondWitness.p
#print axioms DiamondWitness.comparatorT
#print axioms DiamondWitness.comparatorProduct
#print axioms DiamondWitness.mark_exhaustive
#print axioms DiamondWitness.hub_exhaustive
#print axioms DiamondWitness.mark_distinct
#print axioms DiamondWitness.hub_distinct
#print axioms DiamondWitness.mark_mass_exact
#print axioms DiamondWitness.bridge_matrix_exact
#print axioms DiamondWitness.vs
#print axioms DiamondWitness.vd
#print axioms DiamondWitness.vf
#print axioms DiamondWitness.kernel_exact
#print axioms DiamondWitness.comparator_values
#print axioms DiamondWitness.comparator_supercritical
#print axioms DiamondWitness.test
#print axioms DiamondWitness.test_pos
#print axioms DiamondWitness.kernel_nonnegative
#print axioms DiamondWitness.kernel_strict_test
#print axioms DiamondWitness.positive_eigenvalue_lt_of_strict_test
#print axioms DiamondWitness.realKernel
#print axioms DiamondWitness.realTest
#print axioms DiamondWitness.realKernel_nonnegative
#print axioms DiamondWitness.realTest_pos
#print axioms DiamondWitness.realKernel_strict_test
#print axioms DiamondWitness.actual_positive_eigenvalue_subcritical
#print axioms DiamondWitness.exact_separation
#print axioms DiamondWitness.kernel_strict_test_49
#print axioms DiamondWitness.pathMass
#print axioms DiamondWitness.pathMass_upper
#print axioms DiamondWitness.pathMass_unconditional_upper
#print axioms DiamondWitness.failsWeight
#print axioms DiamondWitness.mark_mass_sum
#print axioms DiamondWitness.failsWeight_sum
#print axioms DiamondWitness.allFailWeight
#print axioms DiamondWitness.allFailMass_exact
#print axioms DiamondWitness.blockSuccess_exact
#print axioms DiamondWitness.allFailWeight_actual
