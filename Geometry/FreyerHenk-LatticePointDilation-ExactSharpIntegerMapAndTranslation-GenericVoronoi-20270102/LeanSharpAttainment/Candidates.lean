import Compact
import Quadratic
import Mathlib.Data.Finset.Max
import Mathlib.Data.Pi.Interval
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Data.Real.Archimedean
import Mathlib.Data.Int.Interval
open scoped BigOperators
namespace FreyerHenk
noncomputable section
local instance : ∀ p : Prop, Decidable p := Classical.propDecidable
def shifted {n : ℕ} (t : RVec n) (x : ZVec n) : RVec n := castVec x-t
def candidateSet {n : ℕ} (t : RVec n) (R : ℝ) : Set (ZVec n) :=
  {x | nsq (shifted t x)≤R}
theorem shifted_coordinate_bound {n : ℕ} (t : RVec n) {R : ℝ} {x : ZVec n}
    (hx : x∈candidateSet t R) (i : Fin n) : |shifted t x i|≤R+1 := by
  have hs : (shifted t x i)^2≤nsq (shifted t x) :=
    Finset.single_le_sum (f:=fun j=> (shifted t x j)^2) (fun j _=>sq_nonneg (shifted t x j)) (Finset.mem_univ i)
  have hn := sq_nonneg (|shifted t x i|-(1/2:ℝ))
  have hsq : |shifted t x i|^2=(shifted t x i)^2 := sq_abs _
  change nsq (shifted t x)≤R at hx
  nlinarith [hs,hx,hn,hsq]
theorem candidate_finite {n : ℕ} (t : RVec n) (R : ℝ) : (candidateSet t R).Finite := by
  let lo : ZVec n := fun i=>⌊t i-(R+1)⌋
  let hi : ZVec n := fun i=>⌈t i+(R+1)⌉
  apply (Set.finite_Icc lo hi).subset
  intro x hx
  refine ⟨fun i=>?_,fun i=>?_⟩
  · have hh := (abs_le.mp (shifted_coordinate_bound t hx i)).1
    change -(R+1)≤(x i:ℝ)-t i at hh
    have h : ((lo i:ℤ):ℝ)≤(x i:ℝ) := (Int.floor_le _).trans (by linarith)
    exact_mod_cast h
  · have hh := (abs_le.mp (shifted_coordinate_bound t hx i)).2
    change (x i:ℝ)-t i≤R+1 at hh
    have h : (x i:ℝ)≤((hi i:ℤ):ℝ) := (show (x i:ℝ)≤t i+(R+1) by linarith).trans (Int.le_ceil _)
    exact_mod_cast h
def candidateFinset {n : ℕ} (t : RVec n) (R : ℝ) : Finset (ZVec n) :=
  (candidate_finite t R).toFinset
theorem candidateFinset_mem {n : ℕ} (t : RVec n) (R : ℝ) (x : ZVec n) :
    x∈candidateFinset t R ↔ nsq (shifted t x)≤R := Set.Finite.mem_toFinset _
theorem qClass_out {n : ℕ} (A : ZVec n→+ZVec n) (c : ZVec n ⧸ latticeL A) :
    qClass A c.out=c := Quotient.out_eq c
theorem castVec_injective {n : ℕ} : Function.Injective (castVec (n:=n)) := by
  intro x y h
  funext i
  have hi := congrFun h i
  change (x i:ℝ)=(y i:ℝ) at hi
  exact_mod_cast hi
theorem shifted_injective {n : ℕ} (t : RVec n) : Function.Injective (shifted t) := by
  intro x y h
  apply castVec_injective
  exact sub_left_inj.mp h
structure MinSystem {n : ℕ} (A : ZVec n→+ZVec n) (t : RVec n) where
  w : RVec n
  δ : ℝ
  w_norm : nsq w≤1
  δpos : 0<δ
  δlt : δ<1
  rep : (ZVec n ⧸ latticeL A)→ZVec n
  rep_class : ∀ c,qClass A (rep c)=c
  rep_min : ∀ c y,qClass A y=c→qnorm w δ (shifted t (rep c))≤qnorm w δ (shifted t y)
  rep_tie : ∀ c y,qClass A y=c→qnorm w δ (shifted t (rep c))=qnorm w δ (shifted t y)→
    shifted t (rep c)=shifted t y∨shifted t (rep c)= -shifted t y
theorem exists_min_system {n : ℕ} (A : ZVec n→+ZVec n) [Fintype (ZVec n ⧸ latticeL A)] (t : RVec n) :
    Nonempty (MinSystem A t) := by
  classical
  let R : ℝ := 1+∑ c : ZVec n ⧸ latticeL A,2*nsq (shifted t c.out)
  let S := candidateFinset t R
  have hbound (c : ZVec n ⧸ latticeL A) : 2*nsq (shifted t c.out)≤R := by
    have h := Finset.single_le_sum
      (f:=fun d : ZVec n ⧸ latticeL A=>2*nsq (shifted t d.out))
      (fun d _=>mul_nonneg (by norm_num) (nsq_nonneg _)) (Finset.mem_univ c)
    unfold R
    linarith
  have hmem (c : ZVec n ⧸ latticeL A) : c.out∈S := by
    apply (candidateFinset_mem t R _).mpr
    linarith [hbound c,nsq_nonneg (shifted t c.out)]
  obtain ⟨w,δ,hw,hδ,hδ',htie⟩ := generic_tie_break (S.image (shifted t))
  let F (c : ZVec n ⧸ latticeL A) := S.filter (fun x=>qClass A x=c)
  have hne (c : ZVec n ⧸ latticeL A) : (F c).Nonempty :=
    ⟨c.out,Finset.mem_filter.mpr ⟨hmem c,qClass_out A c⟩⟩
  have hmin (c : ZVec n ⧸ latticeL A) : ∃ x∈F c,∀ y∈F c,qnorm w δ (shifted t x)≤qnorm w δ (shifted t y) :=
    Finset.exists_min_image (F c) (fun x=>qnorm w δ (shifted t x)) (hne c)
  let rep (c : ZVec n ⧸ latticeL A) := Classical.choose (hmin c)
  have hrep (c : ZVec n ⧸ latticeL A) := Classical.choose_spec (hmin c)
  have hclass (c : ZVec n ⧸ latticeL A) : qClass A (rep c)=c := (Finset.mem_filter.mp (hrep c).1).2
  have hmemrep (c : ZVec n ⧸ latticeL A) : rep c∈S := (Finset.mem_filter.mp (hrep c).1).1
  have hqbound (c : ZVec n ⧸ latticeL A) : qnorm w δ (shifted t (rep c))≤R :=
    ((hrep c).2 c.out (Finset.mem_filter.mpr ⟨hmem c,qClass_out A c⟩)).trans
      ((qnorm_upper w hδ.le hδ'.le hw _).trans (hbound c))
  refine ⟨⟨w,δ,hw,hδ,hδ',rep,hclass,?_,?_⟩⟩
  · intro c y hy
    by_cases hs : y∈S
    · exact (hrep c).2 y (Finset.mem_filter.mpr ⟨hs,hy⟩)
    · have hn : R<nsq (shifted t y) := lt_of_not_ge (fun h=>hs ((candidateFinset_mem t R y).mpr h))
      exact (hqbound c).trans ((hn.trans_le (qnorm_lower w hδ.le _)).le)
  · intro c y hy he
    have hqy : qnorm w δ (shifted t y)≤R := by rw [←he]; exact hqbound c
    have hys : y∈S := (candidateFinset_mem t R y).mpr
      ((qnorm_lower w hδ.le _).trans hqy)
    exact htie _ (Finset.mem_image_of_mem _ (hmemrep c)) _ (Finset.mem_image_of_mem _ hys) he
theorem opposite_shift_implies_integral {n : ℕ} (A : ZVec n→+ZVec n)
    (t : RVec n) (x y : ZVec n) (hc : qClass A x=qClass A y)
    (hop : shifted t x= -shifted t y) : ∃ z : ZVec n,castVec z=t := by
  obtain ⟨z,hz⟩ := (qClass_eq_iff A x y).mp hc
  refine ⟨x-A z,?_⟩
  funext i
  have hi := congrFun hop i
  change (x i:ℝ)-t i= -((y i:ℝ)-t i) at hi
  rw [map_nsmul] at hz
  have hj := congrFun hz i
  simp only [two_nsmul,Pi.add_apply,Pi.sub_apply] at hj
  have hj' : (A z i:ℝ)+(A z i:ℝ)=(x i:ℝ)-(y i:ℝ) := by exact_mod_cast hj
  change ((x i-A z i:ℤ):ℝ)=t i
  push_cast
  linarith
theorem min_unique_nonintegral {n : ℕ} (A : ZVec n→+ZVec n) (t : RVec n) (M : MinSystem A t)
    (ht : ¬∃ z : ZVec n,castVec z=t) (c : ZVec n ⧸ latticeL A) (y : ZVec n)
    (hy : qClass A y=c) (hne : y≠M.rep c) :
    qnorm M.w M.δ (shifted t (M.rep c))<qnorm M.w M.δ (shifted t y) := by
  apply lt_of_le_of_ne (M.rep_min c y hy)
  intro he
  rcases M.rep_tie c y hy he with h|h
  · exact hne ((shifted_injective t h).symm)
  · exact ht (opposite_shift_implies_integral A t (M.rep c) y ((M.rep_class c).trans hy.symm) h)
end
end FreyerHenk
#print axioms FreyerHenk.shifted_coordinate_bound
#print axioms FreyerHenk.candidate_finite
#print axioms FreyerHenk.candidateFinset_mem
#print axioms FreyerHenk.qClass_out
#print axioms FreyerHenk.castVec_injective
#print axioms FreyerHenk.shifted_injective
#print axioms FreyerHenk.exists_min_system
#print axioms FreyerHenk.opposite_shift_implies_integral
#print axioms FreyerHenk.min_unique_nonintegral
