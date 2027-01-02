import Upper
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Push
import Mathlib.Tactic.Positivity
open scoped BigOperators
namespace FreyerHenk
noncomputable section
def dotv {n : ℕ} (x y : RVec n) : ℝ := ∑ i,x i*y i
def nsq {n : ℕ} (x : RVec n) : ℝ := ∑ i,x i^2
theorem dotv_symm {n : ℕ} (x y : RVec n) : dotv x y=dotv y x := by
  unfold dotv
  apply Finset.sum_congr rfl
  intro i hi
  ring
theorem dotv_self {n : ℕ} (x : RVec n) : dotv x x=nsq x := by simp [dotv,nsq,pow_two]
theorem dotv_add_left {n : ℕ} (x y z : RVec n) : dotv (x+y) z=dotv x z+dotv y z := by
  simp [dotv,Pi.add_apply,add_mul,Finset.sum_add_distrib]
theorem dotv_add_right {n : ℕ} (x y z : RVec n) : dotv x (y+z)=dotv x y+dotv x z := by
  rw [dotv_symm x (y+z),dotv_add_left,dotv_symm y x,dotv_symm z x]
theorem dotv_smul_left {n : ℕ} (a : ℝ) (x y : RVec n) : dotv (a • x) y=a*dotv x y := by
  simp [dotv,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]
theorem dotv_smul_right {n : ℕ} (a : ℝ) (x y : RVec n) : dotv x (a • y)=a*dotv x y := by
  rw [dotv_symm x (a • y),dotv_smul_left,dotv_symm y x]
theorem dotv_neg_left {n : ℕ} (x y : RVec n) : dotv (-x) y= -dotv x y := by
  simpa using dotv_smul_left (-1) x y
theorem dotv_neg_right {n : ℕ} (x y : RVec n) : dotv x (-y)= -dotv x y := by
  simpa using dotv_smul_right (-1) x y
theorem dotv_sub_left {n : ℕ} (x y z : RVec n) : dotv (x-y) z=dotv x z-dotv y z := by
  simp only [sub_eq_add_neg,dotv_add_left,dotv_neg_left]
theorem dotv_sub_right {n : ℕ} (x y z : RVec n) : dotv x (y-z)=dotv x y-dotv x z := by
  simp only [sub_eq_add_neg,dotv_add_right,dotv_neg_right]
theorem nsq_nonneg {n : ℕ} (x : RVec n) : 0≤nsq x :=
  Finset.sum_nonneg (fun _ _=>sq_nonneg _)
theorem nsq_zero {n : ℕ} (x : RVec n) : nsq x=0↔x=0 := by
  constructor
  · intro h
    have hh := (Finset.sum_eq_zero_iff_of_nonneg (fun i (_ : i∈Finset.univ)=>sq_nonneg (x i))).mp h
    funext i
    exact eq_zero_of_pow_eq_zero (hh i (Finset.mem_univ _))
  · rintro rfl
    simp [nsq]
theorem nsq_pos {n : ℕ} {x : RVec n} (h : x≠0) : 0<nsq x :=
  lt_of_le_of_ne (nsq_nonneg x) (fun hz=>h ((nsq_zero x).mp hz.symm))
theorem nsq_smul {n : ℕ} (a : ℝ) (x : RVec n) : nsq (a • x)=a^2*nsq x := by
  simp [nsq,Pi.smul_apply,smul_eq_mul,mul_pow,Finset.mul_sum]
theorem dotv_cauchy {n : ℕ} (x y : RVec n) : (dotv x y)^2≤nsq x*nsq y :=
  Finset.sum_mul_sq_le_sq_mul_sq Finset.univ x y
theorem exists_separating_direction {n : ℕ} (D : Finset (RVec n)) (hD : ∀ z∈D,z≠0) :
    ∃ w : RVec n,∀ z∈D,dotv w z≠0 := by
  classical
  induction D using Finset.induction_on with
  | empty => exact ⟨0,by simp⟩
  | @insert z D hz ih =>
    have hzn : z≠0 := hD z (Finset.mem_insert_self _ _)
    obtain ⟨w,hw⟩ := ih (fun u hu=>hD u (Finset.mem_insert_of_mem hu))
    by_cases hh : dotv w z≠0
    · exact ⟨w,by intro u hu; rcases Finset.mem_insert.mp hu with rfl|hu; exact hh; exact hw u hu⟩
    · have hzero : dotv w z=0 := not_ne_iff.mp hh
      let t : ℝ := 1+∑ u∈D,|dotv w u/dotv z u|
      have ht : 0<t := by
        unfold t
        have hh' : 0≤∑ u∈D,|dotv w u/dotv z u| := Finset.sum_nonneg (fun _ _=>abs_nonneg _)
        linarith
      refine ⟨w+t • z,?_⟩
      intro u hu
      rw [dotv_add_left,dotv_smul_left]
      rcases Finset.mem_insert.mp hu with rfl|hu
      · rw [hzero,zero_add,dotv_self]
        exact mul_ne_zero ht.ne' (nsq_pos hzn).ne'
      · intro he
        by_cases hzu : dotv z u=0
        · rw [hzu,mul_zero,add_zero] at he
          exact hw u hu he
        · have he' : t= -(dotv w u/dotv z u) := by
            rw [←neg_div]
            exact (eq_div_iff hzu).mpr (by linarith)
          have habs : |dotv w u/dotv z u|≤∑ v∈D,|dotv w v/dotv z v| :=
            Finset.single_le_sum (f:=fun v=>|dotv w v/dotv z v|) (fun _ _=>abs_nonneg _) hu
          have ht' : t≤|dotv w u/dotv z u| := by rw [he']; exact neg_le_abs _
          unfold t at ht'
          linarith
theorem normalized_direction {n : ℕ} (D : Finset (RVec n)) (hD : ∀ z∈D,z≠0) :
    ∃ w : RVec n,nsq w≤1 ∧ ∀ z∈D,dotv w z≠0 := by
  obtain ⟨v,hv⟩ := exists_separating_direction D hD
  let a : ℝ := 1/(1+nsq v)
  have hvn := nsq_nonneg v
  have ha : 0<a := by unfold a; positivity
  refine ⟨a • v,?_,?_⟩
  · rw [nsq_smul]
    unfold a
    have hd : 0<1+nsq v := by linarith
    field_simp [hd.ne']
    nlinarith [sq_nonneg (nsq v)]
  · intro z hz
    rw [dotv_smul_left]
    exact mul_ne_zero ha.ne' (hv z hz)
def qnorm {n : ℕ} (w : RVec n) (δ : ℝ) (x : RVec n) : ℝ :=
  nsq x+δ*(dotv w x)^2
theorem qnorm_lower {n : ℕ} (w : RVec n) {δ : ℝ} (hδ : 0≤δ) (x : RVec n) :
    nsq x≤qnorm w δ x := by
  unfold qnorm
  exact le_add_of_nonneg_right (mul_nonneg hδ (sq_nonneg _))
theorem qnorm_upper {n : ℕ} (w : RVec n) {δ : ℝ} (_hδ : 0≤δ) (hδ' : δ≤1) (hw : nsq w≤1) (x : RVec n) :
    qnorm w δ x≤2*nsq x := by
  have h := (dotv_cauchy w x).trans (mul_le_of_le_one_left (nsq_nonneg x) hw)
  unfold qnorm
  have h' := mul_le_of_le_one_left (sq_nonneg (dotv w x)) hδ'
  linarith
theorem qnorm_pos {n : ℕ} (w : RVec n) {δ : ℝ} (hδ : 0≤δ) {x : RVec n} (hx : x≠0) :
    0<qnorm w δ x := (nsq_pos hx).trans_le (qnorm_lower w hδ x)
theorem qnorm_zero {n : ℕ} (w : RVec n) (δ : ℝ) : qnorm w δ 0=0 := by simp [qnorm,nsq,dotv]
theorem generic_tie_break {n : ℕ} (S : Finset (RVec n)) :
    ∃ (w : RVec n) (δ : ℝ), nsq w≤1 ∧ 0<δ ∧ δ<1 ∧
      ∀ x∈S,∀ y∈S,qnorm w δ x=qnorm w δ y→x=y∨x= -y := by
  classical
  let D := ((S.product S).image (fun p=>p.1-p.2) ∪ (S.product S).image (fun p=>p.1+p.2)).filter (fun z=>z≠0)
  obtain ⟨w,hw,hwD⟩ := normalized_direction D (fun z hz=>(Finset.mem_filter.mp hz).2)
  let bad := (S.product S).image (fun p=>(nsq p.2-nsq p.1)/((dotv w p.1)^2-(dotv w p.2)^2))
  have hI : (Set.Ioo (0:ℝ) 1 \ (bad : Set ℝ)).Infinite :=
    (Set.Ioo_infinite zero_lt_one).diff bad.finite_toSet
  obtain ⟨δ,hδ⟩ := hI.nonempty
  refine ⟨w,δ,hw,hδ.1.1,hδ.1.2,?_⟩
  intro x hx y hy he
  by_contra hn
  push Not at hn
  have hsub : x-y≠0 := sub_ne_zero.mpr hn.1
  have hadd : x+y≠0 := by
    intro hz
    exact hn.2 (eq_neg_of_add_eq_zero_left hz)
  have hm : x-y∈D := Finset.mem_filter.mpr ⟨Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(x,y),Finset.mem_product.mpr ⟨hx,hy⟩,rfl⟩),hsub⟩
  have hp : x+y∈D := Finset.mem_filter.mpr ⟨Finset.mem_union_right _ (Finset.mem_image.mpr ⟨(x,y),Finset.mem_product.mpr ⟨hx,hy⟩,rfl⟩),hadd⟩
  have h1 := hwD _ hm
  have h2 := hwD _ hp
  rw [dotv_sub_right] at h1
  rw [dotv_add_right] at h2
  have hd : (dotv w x)^2-(dotv w y)^2≠0 := by
    rw [show (dotv w x)^2-(dotv w y)^2=(dotv w x-dotv w y)*(dotv w x+dotv w y) by ring]
    exact mul_ne_zero h1 h2
  unfold qnorm at he
  have he' : δ=(nsq y-nsq x)/((dotv w x)^2-(dotv w y)^2) := (eq_div_iff hd).mpr (by linarith)
  apply hδ.2
  exact Finset.mem_image.mpr ⟨(x,y),Finset.mem_product.mpr ⟨hx,hy⟩,he'.symm⟩
end
end FreyerHenk
#print axioms FreyerHenk.dotv_symm
#print axioms FreyerHenk.dotv_self
#print axioms FreyerHenk.dotv_add_left
#print axioms FreyerHenk.dotv_add_right
#print axioms FreyerHenk.dotv_smul_left
#print axioms FreyerHenk.dotv_smul_right
#print axioms FreyerHenk.dotv_neg_left
#print axioms FreyerHenk.dotv_neg_right
#print axioms FreyerHenk.dotv_sub_left
#print axioms FreyerHenk.dotv_sub_right
#print axioms FreyerHenk.nsq_nonneg
#print axioms FreyerHenk.nsq_zero
#print axioms FreyerHenk.nsq_pos
#print axioms FreyerHenk.nsq_smul
#print axioms FreyerHenk.dotv_cauchy
#print axioms FreyerHenk.exists_separating_direction
#print axioms FreyerHenk.normalized_direction
#print axioms FreyerHenk.qnorm_lower
#print axioms FreyerHenk.qnorm_upper
#print axioms FreyerHenk.qnorm_pos
#print axioms FreyerHenk.qnorm_zero
#print axioms FreyerHenk.generic_tie_break
