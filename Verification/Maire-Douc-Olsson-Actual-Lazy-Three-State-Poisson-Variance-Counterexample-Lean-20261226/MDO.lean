import Mathlib.Data.Rat.Defs
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
open scoped BigOperators
namespace MDO
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
abbrev Ix := Fin 3
abbrev Vec := Ix→ℚ
abbrev Ker := Ix→Ix→ℚ
abbrev Sched := Ix→Ker
abbrev PhaseVec := Ix→Vec
@[local simp] theorem vec3_two {α : Type*} (a b c : α) : (![a,b,c] : Fin 3→α) 2=c := rfl
def A : Ker := ![![4/5,1/10,1/10],![1/10,4/5,1/10],![1/10,1/10,4/5]]
def B : Ker := ![![3/4,1/20,1/5],![1/20,9/10,1/20],![1/5,1/20,3/4]]
def C : Ker := ![![11/15,2/15,2/15],![2/15,11/15,2/15],![2/15,2/15,11/15]]
def e : Vec := ![1,-1,0]
def A' : Ker := fun i j=> A i j-e i*e j/20
def P : Sched := ![A,B,C]
def Q : Sched := ![A',B,C]
def pi : Vec := fun _=>1/3
def f : Vec := ![19,12,-31]
def next (p : Ix) : Ix := ⟨(p.val+1)%3,by omega⟩
def prev (p : Ix) : Ix := ⟨(p.val+2)%3,by omega⟩
def gP : PhaseVec :=
    ![![22927245/494467,27540/643,-44105505/494467],
      ![19331960/494467,28320/643,-41110040/494467],
      ![23151220/494467,24240/643,-41791780/494467]]
def hP : PhaseVec :=
    ![![21289210/494467,25320/643,-40760290/494467],
      ![24297320/494467,25440/643,-43860680/494467],
      ![19823895/494467,29340/643,-42386355/494467]]
def gQ : PhaseVec :=
    ![![12355855/264593,11237540/264593,-3370485/37799],
      ![1483150/37799,11605110/264593,-21987160/264593],
      ![12440780/264593,9917640/264593,-3194060/37799]]
def hQ : PhaseVec :=
    ![![3246925/75598,20910345/529186,-21819410/264593],
      ![12936780/264593,10539190/264593,-3353710/37799],
      ![3017605/75598,24266855/529186,-22695045/264593]]

def Mean (x : Vec) : ℚ := ∑ i,pi i*x i
def Centered (x : PhaseVec) : Prop := ∀ p,Mean (x p)=0
def Rows (K : Sched) : Prop := ∀ p i,(∑ j,K p i j)=1
def Positive (K : Sched) : Prop := ∀ p i j,0<K p i j
def Lazy (K : Sched) : Prop := ∀ p i,1/2<K p i i
def Reversible (K : Sched) : Prop := ∀ p i j,pi i*K p i j=pi j*K p j i
def Stationary (K : Sched) : Prop := ∀ p j,(∑ i,pi i*K p i j)=pi j
def Peskun (K L : Sched) : Prop := ∀ p i j,i≠j→K p i j≤L p i j
def Forward (K : Sched) (x : PhaseVec) : Prop :=
    ∀ p i,x p i=f i+∑ j,K p i j*x (next p) j
def Backward (K : Sched) (x : PhaseVec) : Prop :=
    ∀ p i,x p i=f i+∑ j,K (prev p) i j*x (prev p) j
def Variance (g : PhaseVec) : ℚ :=
    2*((∑ p,∑ i,pi i*f i*g p i)/3)-(∑ i,pi i*(f i)^2)

theorem pi_probability : (∀ i,0<pi i) ∧ (∑ i,pi i)=1 := by
  constructor
  · intro i; norm_num [pi]
  · norm_num [pi,Fin.sum_univ_three]

theorem f_center : Mean f=0 := by norm_num [Mean,pi,f,Fin.sum_univ_three]

theorem P_rows : Rows P := by intro p i; fin_cases p <;> fin_cases i <;> norm_num [P,A,B,C,Fin.sum_univ_three]
theorem Q_rows : Rows Q := by intro p i; fin_cases p <;> fin_cases i <;> norm_num [Q,A',A,B,C,e,Fin.sum_univ_three]
theorem P_positive : Positive P := by intro p i j; fin_cases p <;> fin_cases i <;> fin_cases j <;> norm_num [P,A,B,C]
theorem Q_positive : Positive Q := by intro p i j; fin_cases p <;> fin_cases i <;> fin_cases j <;> norm_num [Q,A',A,B,C,e]
theorem P_lazy : Lazy P := by intro p i; fin_cases p <;> fin_cases i <;> norm_num [P,A,B,C]
theorem Q_lazy : Lazy Q := by intro p i; fin_cases p <;> fin_cases i <;> norm_num [Q,A',A,B,C,e]
theorem P_reversible : Reversible P := by intro p i j; fin_cases p <;> fin_cases i <;> fin_cases j <;> norm_num [P,A,B,C,pi]
theorem Q_reversible : Reversible Q := by intro p i j; fin_cases p <;> fin_cases i <;> fin_cases j <;> norm_num [Q,A',A,B,C,e,pi]
theorem P_stationary : Stationary P := by intro p j; fin_cases p <;> fin_cases j <;> norm_num [P,A,B,C,pi,Fin.sum_univ_three]
theorem Q_stationary : Stationary Q := by intro p j; fin_cases p <;> fin_cases j <;> norm_num [Q,A',A,B,C,e,pi,Fin.sum_univ_three]
theorem strict_peskun : Peskun P Q ∧ P 0 0 1<Q 0 0 1 ∧ P 0 1 0<Q 0 1 0 := by
  refine ⟨?_,?_,?_⟩
  · intro p i j hij
    fin_cases p <;> fin_cases i <;> fin_cases j <;> first | exact False.elim (hij rfl) | norm_num [P,Q,A',A,B,C,e]
  · norm_num [P,Q,A',A,B,C,e]
  · norm_num [P,Q,A',A,B,C,e]

theorem only_one_pair : ∀ p i j, i≠j → (P p i j≠Q p i j ↔ p=0 ∧ (i=0 ∧ j=1 ∨ i=1 ∧ j=0)) := by
  intro p i j hij
  fin_cases p <;> fin_cases i <;> fin_cases j <;> first | exact False.elim (hij rfl) | norm_num [P,Q,A',A,B,C,e]

theorem P_centered_forward : Centered gP ∧ Forward P gP := by
  constructor
  · intro p; fin_cases p <;> norm_num [Mean,pi,gP,Fin.sum_univ_three]
  · intro p i; fin_cases p <;> fin_cases i <;> norm_num [P,A,B,C,gP,f,next,Fin.sum_univ_three]
theorem Q_centered_forward : Centered gQ ∧ Forward Q gQ := by
  constructor
  · intro p; fin_cases p <;> norm_num [Mean,pi,gQ,Fin.sum_univ_three]
  · intro p i; fin_cases p <;> fin_cases i <;> norm_num [Q,A',A,B,C,e,gQ,f,next,Fin.sum_univ_three]
theorem P_centered_backward : Centered hP ∧ Backward P hP := by
  constructor
  · intro p; fin_cases p <;> norm_num [Mean,pi,hP,Fin.sum_univ_three]
  · intro p i; fin_cases p <;> fin_cases i <;> norm_num [P,A,B,C,hP,f,prev,Fin.sum_univ_three]
theorem Q_centered_backward : Centered hQ ∧ Backward Q hQ := by
  constructor
  · intro p; fin_cases p <;> norm_num [Mean,pi,hQ,Fin.sum_univ_three]
  · intro p i; fin_cases p <;> fin_cases i <;> norm_num [Q,A',A,B,C,e,hQ,f,prev,Fin.sum_univ_three]

theorem exact_P_variance : Variance gP=3221236678/1483401 := by
  norm_num [Variance,pi,f,gP,Fin.sum_univ_three]
theorem exact_Q_variance : Variance gQ=5171573426/2381337 := by
  norm_num [Variance,pi,f,gQ,Fin.sum_univ_three]
theorem exact_variance_difference : Variance gQ-Variance gP=222368207780/1177492562379 := by
  rw [exact_P_variance,exact_Q_variance]; norm_num
theorem exact_reverse_variance : Variance gP<Variance gQ := by
  rw [exact_P_variance,exact_Q_variance]; norm_num
theorem exact_P_gradients : gP 1 0-gP 1 1= -2446120/494467 ∧
    hP 0 0-hP 0 1=1818130/494467 := by norm_num [gP,hP]
theorem opposite_gradients : gP 1 0-gP 1 1<0 ∧ 0<hP 0 0-hP 0 1 := by norm_num [gP,hP]


/-- A centered homogeneous cyclic Poisson solution is zero for any
strictly positive stochastic row schedule, not just the witness. -/
theorem centered_homogeneous_zero (K : Sched) (n : Ix→Ix) (z : PhaseVec)
    (hrows : Rows K) (hpos : Positive K) (hc : Centered z)
    (he : ∀ p i,z p i=∑ j,K p i j*z (n p) j) : z=0 := by
  classical
  let z' : Ix×Ix→ℚ := fun w=>z w.1 w.2
  obtain ⟨w,hw,hmax⟩ := Finset.exists_max_image Finset.univ z' (by simp)
  let M := z w.1 w.2
  have hle : ∀ p i,z p i≤M := fun p i=>hmax (p,i) (Finset.mem_univ _)
  have hsum : ∑ j,K w.1 w.2 j*(M-z (n w.1) j)=0 := by
    simp only [mul_sub,Finset.sum_sub_distrib,←Finset.sum_mul]
    rw [hrows w.1 w.2,one_mul,←he w.1 w.2]
    simp [M]
  have hsol : ∀ j,z (n w.1) j=M := by
    intro j
    have hterm : K w.1 w.2 j*(M-z (n w.1) j)≤
        ∑ l,K w.1 w.2 l*(M-z (n w.1) l) := by
      exact Finset.single_le_sum (f:=fun l=>K w.1 w.2 l*(M-z (n w.1) l))
        (fun i _=>mul_nonneg (hpos _ _ _).le (sub_nonneg.mpr (hle _ _))) (Finset.mem_univ j)
    rw [hsum] at hterm
    have heq : K w.1 w.2 j*(M-z (n w.1) j)=0 := le_antisymm hterm
      (mul_nonneg (hpos _ _ _).le (sub_nonneg.mpr (hle _ _)))
    exact (sub_eq_zero.mp ((mul_eq_zero.mp heq).resolve_left (ne_of_gt (hpos _ _ _)))).symm
  have hM : M=0 := by
    have h := hc (n w.1)
    simp [Mean,pi,hsol,Fin.sum_univ_three] at h
    linarith only [h]
  ext p i
  change z p i=0
  have hp : ∀ j,z p j≤0 := fun j=>by simpa [hM] using hle p j
  have h := hc p
  simp [Mean,pi,Fin.sum_univ_three] at h
  fin_cases i
  · change z p 0=0; linarith only [h,hp 0,hp 1,hp 2]
  · change z p 1=0; linarith only [h,hp 0,hp 1,hp 2]
  · change z p 2=0; linarith only [h,hp 0,hp 1,hp 2]

theorem forward_unique (K : Sched) (hr : Rows K) (hp : Positive K)
    (x y : PhaseVec) (hx : Centered x) (hy : Centered y)
    (hxf : Forward K x) (hyf : Forward K y) : x=y := by
  let z : PhaseVec := fun p i=>x p i-y p i
  have hc : Centered z := by
    intro p
    have he : Mean (z p)=Mean (x p)-Mean (y p) := by simp [Mean,z,mul_sub,Finset.sum_sub_distrib]
    rw [he,hx p,hy p,sub_zero]
  have hh : ∀ p i,z p i=∑ j,K p i j*z (next p) j := by
    intro p i
    simp only [z,mul_sub,Finset.sum_sub_distrib]
    rw [hxf p i,hyf p i]; ring
  have hz := centered_homogeneous_zero K next z hr hp hc hh
  ext p i
  have h := congrFun (congrFun hz p) i
  change x p i-y p i=0 at h
  linarith only [h]

theorem backward_unique (K : Sched) (hr : Rows K) (hp : Positive K)
    (x y : PhaseVec) (hx : Centered x) (hy : Centered y)
    (hxf : Backward K x) (hyf : Backward K y) : x=y := by
  let z : PhaseVec := fun p i=>x p i-y p i
  let J : Sched := fun p=>K (prev p)
  have hc : Centered z := by
    intro p
    have he : Mean (z p)=Mean (x p)-Mean (y p) := by simp [Mean,z,mul_sub,Finset.sum_sub_distrib]
    rw [he,hx p,hy p,sub_zero]
  have hh : ∀ p i,z p i=∑ j,J p i j*z (prev p) j := by
    intro p i
    simp only [J,z,mul_sub,Finset.sum_sub_distrib]
    rw [hxf p i,hyf p i]; ring
  have hz := centered_homogeneous_zero J prev z (fun p i=>hr (prev p) i)
    (fun p i j=>hp (prev p) i j) hc hh
  ext p i
  have h := congrFun (congrFun hz p) i
  change x p i-y p i=0 at h
  linarith only [h]

theorem P_exact_solution : ∃! x : PhaseVec,Centered x ∧ Forward P x := by
  refine ⟨gP,P_centered_forward,?_⟩
  intro y hy
  exact forward_unique P P_rows P_positive y gP hy.1 P_centered_forward.1 hy.2 P_centered_forward.2
theorem Q_exact_solution : ∃! x : PhaseVec,Centered x ∧ Forward Q x := by
  refine ⟨gQ,Q_centered_forward,?_⟩
  intro y hy
  exact forward_unique Q Q_rows Q_positive y gQ hy.1 Q_centered_forward.1 hy.2 Q_centered_forward.2
theorem P_exact_backward : ∃! x : PhaseVec,Centered x ∧ Backward P x := by
  refine ⟨hP,P_centered_backward,?_⟩
  intro y hy
  exact backward_unique P P_rows P_positive y hP hy.1 P_centered_backward.1 hy.2 P_centered_backward.2
theorem Q_exact_backward : ∃! x : PhaseVec,Centered x ∧ Backward Q x := by
  refine ⟨hQ,Q_centered_backward,?_⟩
  intro y hy
  exact backward_unique Q Q_rows Q_positive y hQ hy.1 Q_centered_backward.1 hy.2 Q_centered_backward.2

/-- Exact complete finite rational witness. Variance denotes the normalized
Poisson formula; its stochastic limit interpretation is separate prose. -/
theorem exact_strictly_lazy_rational_counterexample :
    (Rows P ∧ Positive P ∧ Lazy P ∧ Reversible P ∧ Stationary P) ∧
    (Rows Q ∧ Positive Q ∧ Lazy Q ∧ Reversible Q ∧ Stationary Q) ∧
    (∀ i,0<pi i) ∧ (∑ i,pi i)=1 ∧ Mean f=0 ∧
    Peskun P Q ∧ P 0 0 1<Q 0 0 1 ∧
    (Centered gP ∧ Forward P gP) ∧ (Centered gQ ∧ Forward Q gQ) ∧
    Variance gP=3221236678/1483401 ∧ Variance gQ=5171573426/2381337 ∧
    ∀ x y : PhaseVec,Centered x→Forward P x→Centered y→Forward Q y→Variance x<Variance y := by
  refine ⟨⟨P_rows,P_positive,P_lazy,P_reversible,P_stationary⟩,
    ⟨Q_rows,Q_positive,Q_lazy,Q_reversible,Q_stationary⟩,pi_probability.1,
    pi_probability.2,f_center,strict_peskun.1,strict_peskun.2.1,P_centered_forward,Q_centered_forward,
    exact_P_variance,exact_Q_variance,?_⟩
  intro x y hx hxf hy hyf
  rw [forward_unique P P_rows P_positive x gP hx P_centered_forward.1 hxf P_centered_forward.2,
    forward_unique Q Q_rows Q_positive y gQ hy Q_centered_forward.1 hyf Q_centered_forward.2]
  exact exact_reverse_variance


end MDO
