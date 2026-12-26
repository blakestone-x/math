import Mathlib.Tactic
import Mathlib.Data.Finset.Max
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.MvPolynomial.Basic
open Finset
namespace FradecoLex
noncomputable section

def countIndex {n : ℕ} (x : Fin n → ℕ) (p : ℕ) : ℕ :=
  ∑ j, if x j=p then 1 else 0

def diagIndex {n : ℕ} (k : Fin n → ℕ) (j : Fin n) : ℕ := j.val+k j
def termIndex {n : ℕ} (k : Fin n → ℕ) (σ : Equiv.Perm (Fin n)) (a : Fin n → ℕ) (j : Fin n) : ℕ :=
  a j+k (σ j)

theorem diagonal_lex_max {n : ℕ} (k : Fin n → ℕ) (hk : StrictMono k)
    (σ : Equiv.Perm (Fin n)) (a : Fin n → ℕ) (ha : ∀ j,j.val≤a j)
    (hb : ∃ j, σ j≠j ∨ a j≠j.val) :
    ∃ p : ℕ, (∀ q < p, countIndex (diagIndex k) q=countIndex (termIndex k σ a) q) ∧
      countIndex (termIndex k σ a) p < countIndex (diagIndex k) p := by
  classical
  let B : Finset (Fin n) := univ.filter (fun j => σ j≠j ∨ a j≠j.val)
  have hB : B.Nonempty := by
    obtain ⟨j,hj⟩ := hb
    exact ⟨j,mem_filter.mpr ⟨mem_univ _,hj⟩⟩
  let i := B.min' hB
  have hi : σ i≠i ∨ a i≠i.val := (mem_filter.mp (min'_mem B hB)).2
  have hprefix (j : Fin n) (hj : j < i) : σ j=j ∧ a j=j.val := by
    by_contra hn
    have h : j∈B := mem_filter.mpr ⟨mem_univ _,by tauto⟩
    exact (not_lt_of_ge (min'_le B j h)) hj
  have htail (j : Fin n) (hj : i ≤ j) : i ≤ σ j := by
    by_contra h
    have H := (hprefix (σ j) (lt_of_not_ge h)).1
    have he : σ j=j := σ.injective H
    rw [he] at h
    exact h hj
  let p := diagIndex k i
  have hdiag (j : Fin n) (hj : i ≤ j) : p≤diagIndex k j := by
    unfold p diagIndex
    exact Nat.add_le_add hj (hk.monotone hj)
  have halt (j : Fin n) (hj : i ≤ j) : p≤termIndex k σ a j := by
    unfold p diagIndex termIndex
    exact Nat.add_le_add (le_trans hj (ha j)) (hk.monotone (htail j hj))
  have hno (j : Fin n) (hj : i ≤ j) : termIndex k σ a j≠p := by
    intro hh
    have h1 : i.val≤a j := le_trans hj (ha j)
    have h2 : k i≤k (σ j) := hk.monotone (htail j hj)
    change a j+k (σ j)=i.val+k i at hh
    have e1 : a j=i.val := by omega
    have e2 : k (σ j)=k i := by omega
    have hja := ha j
    change i.val ≤ j.val at hj
    have ej : j=i := Fin.ext (by omega)
    subst j
    have hσ := hk.injective e2
    exact hi.elim (fun h=>h hσ) (fun h=>h e1)
  refine ⟨p,?_⟩
  constructor
  · intro q hq
    unfold countIndex
    apply sum_congr rfl
    intro j hj
    by_cases hp : j < i
    · obtain ⟨h1,h2⟩ := hprefix j hp
      simp [diagIndex,termIndex,h1,h2]
    · have hj := le_of_not_gt hp
      have h1 : diagIndex k j≠q := by
        have H := hdiag j hj
        omega
      have h2 : termIndex k σ a j≠q := by
        have H := halt j hj
        omega
      simp [h1,h2]
  · unfold countIndex
    apply sum_lt_sum
    · intro j hj
      by_cases hp : j < i
      · obtain ⟨h1,h2⟩ := hprefix j hp
        simp [diagIndex,termIndex,h1,h2] <;> exact le_rfl
      · simp [hno j (le_of_not_gt hp)]
    · refine ⟨i,mem_univ _,?_⟩
      simp [hno i le_rfl,p]

theorem diag_gap {n : ℕ} (k : Fin n → ℕ) (hk : StrictMono k)
    (i j : Fin n) (hij : i < j) : diagIndex k i+2≤diagIndex k j := by
  have h1 := hk hij
  unfold diagIndex
  omega

open MvPolynomial

def exponent {n : ℕ} (x : Fin n → ℕ) : ℕ →₀ ℕ := ∑ i, Finsupp.single (x i) 1

theorem exponent_apply {n : ℕ} (x : Fin n → ℕ) (p : ℕ) :
    exponent x p=countIndex x p := by
  simp [exponent,countIndex,Finsupp.single_apply]

def shift {n : ℕ} (h : Fin n → ℕ) (v : Fin n → Bool) (i : Fin n) : ℕ :=
  if v i then h i else i.val

def chooseCoeff {n : ℕ} (c : Fin n → ℂ) (v : Fin n → Bool) (i : Fin n) : ℂ :=
  if v i then c i else 1

def shiftMatrix {n : ℕ} (k h : Fin n → ℕ) (c : Fin n → ℂ) :
    Matrix (Fin n) (Fin n) (MvPolynomial ℕ ℂ) := fun i j =>
    X (i.val+k j)+C (c i)*X (h i+k j)

theorem prod_monomial {ι : Type*} (S : Finset ι) (e : ι → ℕ →₀ ℕ) (c : ι → ℂ) :
    (∏ i ∈ S, monomial (e i) (c i)) = monomial (∑ i ∈ S,e i) (∏ i ∈ S,c i) := by
  classical
  induction S using Finset.induction_on with
  | empty => simp
  | insert i S hi ih => simp [hi,ih,monomial_mul]

theorem matrix_entry_expand {n : ℕ} (k h : Fin n → ℕ) (c : Fin n → ℂ)
    (i j : Fin n) :
    shiftMatrix k h c i j =
      ∑ v : Bool, monomial (Finsupp.single ((if v then h i else i.val)+k j) 1) (if v then c i else 1) := by
  simp [Fintype.sum_bool,shiftMatrix,X,C_mul_monomial,add_comm]

theorem det_expansion {n : ℕ} (k h : Fin n → ℕ) (c : Fin n → ℂ) :
    (shiftMatrix k h c).det =
      ∑ σ : Equiv.Perm (Fin n), ∑ v : Fin n → Bool,
      monomial (exponent (termIndex k σ (shift h v)))
        (( (Equiv.Perm.sign σ : ℤ) : ℂ)*∏ i,chooseCoeff c v i) := by
  rw [←Matrix.det_transpose,Matrix.det_apply']
  apply sum_congr rfl
  intro σ hσ
  simp only [Matrix.transpose_apply,matrix_entry_expand]
  rw [Fintype.prod_sum,mul_sum]
  apply sum_congr rfl
  intro v hv
  rw [prod_monomial]
  rw [←map_intCast (C : ℂ →+* MvPolynomial ℕ ℂ) (Equiv.Perm.sign σ : ℤ),C_mul_monomial]
  rfl

theorem exponent_equal_iff {n : ℕ} (k h : Fin n → ℕ) (hk : StrictMono k)
    (hh : ∀ i,i.val<h i) (σ : Equiv.Perm (Fin n)) (v : Fin n → Bool) :
    exponent (termIndex k σ (shift h v))=exponent (diagIndex k) ↔
      σ=Equiv.refl _ ∧ v=(fun _=>false) := by
  constructor
  · intro he
    have ha : ∀ j,j.val≤shift h v j := by
      intro j
      unfold shift
      split_ifs
      · exact (hh j).le
      · exact le_rfl
    have hNo : ¬∃ j,σ j≠j ∨ shift h v j≠j.val := by
      intro hb
      obtain ⟨p,hp,hl⟩ := diagonal_lex_max k hk σ (shift h v) ha hb
      have H := congrArg (fun e : ℕ →₀ ℕ => e p) he
      simp_rw [exponent_apply] at H
      omega
    push_neg at hNo
    refine ⟨Equiv.ext (fun i => (hNo i).1),?_⟩
    funext i
    have H := (hNo i).2
    cases hv : v i
    · rfl
    · simp [shift,hv] at H
      exact False.elim ((ne_of_gt (hh i)) H)
  · rintro ⟨rfl,rfl⟩
    rfl

theorem diagonal_coefficient {n : ℕ} (k h : Fin n → ℕ) (c : Fin n → ℂ)
    (hk : StrictMono k) (hh : ∀ i,i.val<h i) :
    coeff (exponent (diagIndex k)) (shiftMatrix k h c).det = 1 := by
  rw [det_expansion]
  simp_rw [coeff_sum,coeff_monomial]
  rw [sum_eq_single (Equiv.refl (Fin n))]
  · rw [sum_eq_single (fun _ : Fin n => false)]
    · simp [(exponent_equal_iff k h hk hh _ _).mpr ⟨rfl,rfl⟩,chooseCoeff]
    · intro v hv hne
      have H : exponent (termIndex k (Equiv.refl _) (shift h v))≠exponent (diagIndex k) :=
        fun he => hne ((exponent_equal_iff k h hk hh _ _).mp he).2
      simp [H,H.symm]
    · simp
  · intro σ hσ hne
    apply sum_eq_zero
    intro v hv
    have H : exponent (termIndex k σ (shift h v))≠exponent (diagIndex k) :=
      fun he => hne ((exponent_equal_iff k h hk hh _ _).mp he).1
    simp [H,H.symm]
  · simp

theorem diagonal_actual_lex {n : ℕ} (k h : Fin n → ℕ) (c : Fin n → ℂ)
    (hk : StrictMono k) (hh : ∀ i,i.val<h i) (e : ℕ →₀ ℕ)
    (hc : coeff e (shiftMatrix k h c).det≠0) (he : e≠exponent (diagIndex k)) :
    ∃ p, (∀ q<p,e q=exponent (diagIndex k) q) ∧ e p<exponent (diagIndex k) p := by
  have H : ∃ σ : Equiv.Perm (Fin n), ∃ v : Fin n → Bool,
      e=exponent (termIndex k σ (shift h v)) := by
    by_contra hn
    push_neg at hn
    apply hc
    rw [det_expansion]
    simp_rw [coeff_sum,coeff_monomial]
    apply sum_eq_zero
    intro σ hσ
    apply sum_eq_zero
    intro v hv
    simp [(hn σ v).symm]
  obtain ⟨σ,v,rfl⟩ := H
  have ha : ∀ j,j.val≤shift h v j := by
    intro j
    unfold shift
    split_ifs
    · exact (hh j).le
    · exact le_rfl
  have hb : ∃ j,σ j≠j ∨ shift h v j≠j.val := by
    by_contra hn
    push_neg at hn
    apply he
    congr 1
    funext j
    simp [termIndex,diagIndex,(hn j).1,(hn j).2]
  obtain ⟨p,hp,hl⟩ := diagonal_lex_max k hk σ (shift h v) ha hb
  exact ⟨p,fun q hq => by simp_rw [exponent_apply]; exact (hp q hq).symm,
    by simp_rw [exponent_apply]; exact hl⟩

#print axioms det_expansion
#print axioms diagonal_coefficient
#print axioms diagonal_actual_lex
#print axioms diagonal_lex_max
#print axioms diag_gap
end
end FradecoLex
