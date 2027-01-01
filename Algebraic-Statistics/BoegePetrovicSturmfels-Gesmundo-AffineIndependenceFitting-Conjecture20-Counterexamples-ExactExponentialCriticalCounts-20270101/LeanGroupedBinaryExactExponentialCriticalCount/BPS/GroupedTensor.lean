import BPS.Count
import Mathlib.Algebra.BigOperators.Ring.Finset
open scoped BigOperators
namespace BPS
abbrev Cell := Bool×Bool×Bool

noncomputable def blockData (t : ℝ) (c : Cell) : ℝ :=
  if c.1=c.2.1 ∧ c.2.1=c.2.2 then (1+3*t)/8 else (1-t)/8
noncomputable def blockFit (x y z : ℝ) (c : Cell) : ℝ := product x y z c.1 c.2.1 c.2.2
theorem blockData_pos {t : ℝ} (ht : 0<t) (ht1 : t<1) (c : Cell) : 0<blockData t c := by
  unfold blockData; split_ifs <;> linarith
theorem blockData_sum (t : ℝ) : ∑ c : Cell,blockData t c=1 := by
  norm_num [blockData,Fintype.sum_prod_type,Fintype.sum_bool]; ring
theorem blockFit_norm (x y z : ℝ) : ∑ c : Cell,(blockFit x y z c)^2=N x y z/8 := by
  norm_num [blockFit,product,factor,N,q,Fintype.sum_prod_type,Fintype.sum_bool]
  ring
theorem blockFit_cross (t x y z : ℝ) : ∑ c : Cell,blockFit x y z c*blockData t c=H t x y z/8 := by
  norm_num [blockFit,blockData,product,factor,H,Fintype.sum_prod_type,Fintype.sum_bool]
  ring

variable {ι : Type*} [Fintype ι] [DecidableEq ι]
noncomputable def tensorData (t : ℝ) (c : ι→Cell) := ∏ i,blockData t (c i)
noncomputable def tensorFit (x y z : ι→ℝ) (c : ι→Cell) := ∏ i,blockFit (x i) (y i) (z i) (c i)
noncomputable def tensorDistance (t : ℝ) (x y z : ι→ℝ) := ∑ c : ι→Cell,(tensorFit x y z c-tensorData t c)^2

omit [DecidableEq ι] in
theorem tensorData_positive {t : ℝ} (ht : 0<t) (ht1 : t<1) (c : ι→Cell) : 0<tensorData t c :=
  Finset.prod_pos (fun i _=>blockData_pos ht ht1 (c i))
theorem tensorData_sum (t : ℝ) : ∑ c : ι→Cell,tensorData t c=1 := by
  unfold tensorData
  rw [←Fintype.prod_sum]
  simp [blockData_sum]

theorem tensorFit_norm (x y z : ι→ℝ) :
    ∑ c : ι→Cell,(tensorFit x y z c)^2=(∏i,N (x i) (y i) (z i))/(8:ℝ)^(Fintype.card ι) := by
  unfold tensorFit
  simp only [←Finset.prod_pow]
  rw [←Fintype.prod_sum (fun i (c : Cell)=>(blockFit (x i) (y i) (z i) c)^2)]
  simp only [blockFit_norm,Finset.prod_div_distrib,Finset.prod_const,Finset.card_univ]

theorem tensorFit_cross (t : ℝ) (x y z : ι→ℝ) :
    ∑ c : ι→Cell,tensorFit x y z c*tensorData t c=(∏ i,H t (x i) (y i) (z i))/(8:ℝ)^(Fintype.card ι) := by
  unfold tensorFit tensorData
  simp only [←Finset.prod_mul_distrib]
  rw [←Fintype.prod_sum (fun i (c : Cell)=>blockFit (x i) (y i) (z i) c*blockData t c)]
  simp only [blockFit_cross,Finset.prod_div_distrib,Finset.prod_const,Finset.card_univ]

theorem actual_distance_affine (t : ℝ) (x y z : ι→ℝ) :
    (8:ℝ)^(Fintype.card ι)*(tensorDistance t x y z-(∑ c : ι→Cell,(tensorData t c)^2)) =
       groupObjective t x y z := by
  unfold tensorDistance
  simp only [sub_sq,Finset.sum_add_distrib,Finset.sum_sub_distrib]
  rw [tensorFit_norm]
  have h : (∑ c : ι→Cell,2*tensorFit x y z c*tensorData t c)=
      2*(∑ c : ι→Cell,tensorFit x y z c*tensorData t c) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _; ring
  rw [h,tensorFit_cross]
  unfold groupObjective
  have hp : (8:ℝ)^(Fintype.card ι)≠0 := by positivity
  field_simp [hp]; ring

theorem blockFit_sum (x y z : ℝ) : ∑ c : Cell,blockFit x y z c=1 := by
  norm_num [blockFit,product,factor,Fintype.sum_prod_type,Fintype.sum_bool]
  ring

theorem tensorFit_block_marginal (x y z : ι→ℝ) (i : ι) (c : Cell) :
    (∑ a : ι→Cell,if a i=c then tensorFit x y z a else 0)=blockFit (x i) (y i) (z i) c := by
  classical
  let f : ι→Cell→ℝ := fun j d=>if j=i then (if d=c then blockFit (x j) (y j) (z j) d else 0)
       else blockFit (x j) (y j) (z j) d
  have ha (a : ι→Cell) : (if a i=c then tensorFit x y z a else 0)=∏ j,f j (a j) := by
    rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
    have hprod : (∏ j∈Finset.univ.erase i,f j (a j))=∏j∈Finset.univ.erase i,blockFit (x j) (y j) (z j) (a j) := by
      apply Finset.prod_congr rfl
      intro j hj
      simp [f,(Finset.mem_erase.mp hj).1]
    rw [hprod]
    unfold tensorFit
    rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
    simp [f]
  rw [Finset.sum_congr rfl (fun a _=>ha a),←Fintype.prod_sum]
  rw [←Finset.prod_erase_mul _ _ (Finset.mem_univ i)]
  have hprod : (∏ j∈Finset.univ.erase i,∑ d,f j d)=1 := by
    apply Finset.prod_eq_one
    intro j hj
    simp [f,(Finset.mem_erase.mp hj).1,blockFit_sum]
  rw [hprod,one_mul]
  simp [f]

theorem tensorFit_injective {x y z x' y' z' : ι→ℝ}
    (h : ∀c,tensorFit x y z c=tensorFit x' y' z' c) : x=x' ∧ y=y' ∧ z=z' := by
  have hh (i : ι) : x i=x' i ∧ y i=y' i ∧ z i=z' i := by
    apply product_injective
    intro a b c
    have he : (∑ d : ι→Cell,if d i=(a,b,c) then tensorFit x y z d else 0)=
       (∑ d : ι→Cell,if d i=(a,b,c) then tensorFit x' y' z' d else 0) := by simp only [h]
    rw [tensorFit_block_marginal,tensorFit_block_marginal] at he
    exact he
  exact ⟨funext (fun i=>(hh i).1),funext (fun i=>(hh i).2.1),funext (fun i=>(hh i).2.2)⟩

def tensorCritical (t : ℝ) (x y z : ι→ℝ) : Prop :=
  ∀i,deriv (fun u=>tensorDistance t (Function.update x i u) y z) (x i)=0 ∧
    deriv (fun u=>tensorDistance t x (Function.update y i u) z) (y i)=0 ∧
    deriv (fun u=>tensorDistance t x y (Function.update z i u)) (z i)=0

theorem actual_critical_iff (t : ℝ) (x y z : ι→ℝ) : tensorCritical t x y z ↔ groupCritical t x y z := by
  let n := (8:ℝ)^(Fintype.card ι)
  let c := ∑ a : ι→Cell,(tensorData t a)^2
  have hn : 0<n := by unfold n; positivity
  have he (a b d : ι→ℝ) : tensorDistance t a b d=groupObjective t a b d/n+c := by
    have H := actual_distance_affine t a b d
    change n*(tensorDistance t a b d-c)=groupObjective t a b d at H
    field_simp [hn.ne']; linarith
  have hzero (f g : ℝ→ℝ) (a : ℝ) (hfun : ∀u,f u=g u/n+c) (hd : DifferentiableAt ℝ g a) :
      deriv f a=0 ↔ deriv g a=0 := by
    have hfun' : f=fun u=>g u/n+c := funext hfun
    rw [hfun',((hd.hasDerivAt.div_const n).add_const c).deriv]
    exact div_eq_zero_iff.trans (by simp [hn.ne'])
  have dx (a b d : ι→ℝ) (i : ι) :
      DifferentiableAt ℝ (fun u=>groupObjective t (Function.update a i u) b d) (a i) :=
    (partial_derivative_x t a b d i).differentiableAt
  unfold tensorCritical groupCritical
  constructor <;> intro h i
  · have H := h i
    refine ⟨(hzero _ _ _ (fun _=>he _ _ _) (dx x y z i)).1 H.1,?_ ,?_⟩
    · have hd : DifferentiableAt ℝ (fun u=>groupObjective t x (Function.update y i u) z) (y i) := by
        simpa only [groupObjective_perm_xy t x] using dx y x z i
      exact (hzero _ _ _ (fun _=>he _ _ _) hd).1 H.2.1
    · have hd : DifferentiableAt ℝ (fun u=>groupObjective t x y (Function.update z i u)) (z i) := by
        have H' : (fun u=>groupObjective t x y (Function.update z i u))=fun u=>groupObjective t (Function.update z i u) y x := funext (fun _=>groupObjective_perm_xz _ _ _ _)
        rw [H']; exact dx z y x i
      exact (hzero _ _ _ (fun _=>he _ _ _) hd).1 H.2.2
  · have H := h i
    refine ⟨(hzero _ _ _ (fun _=>he _ _ _) (dx x y z i)).2 H.1,?_ ,?_⟩
    · have hd : DifferentiableAt ℝ (fun u=>groupObjective t x (Function.update y i u) z) (y i) := by
        simpa only [groupObjective_perm_xy t x] using dx y x z i
      exact (hzero _ _ _ (fun _=>he _ _ _) hd).2 H.2.1
    · have hd : DifferentiableAt ℝ (fun u=>groupObjective t x y (Function.update z i u)) (z i) := by
        have H' : (fun u=>groupObjective t x y (Function.update z i u))=fun u=>groupObjective t (Function.update z i u) y x := funext (fun _=>groupObjective_perm_xz _ _ _ _)
        rw [H']; exact dx z y x i
      exact (hzero _ _ _ (fun _=>he _ _ _) hd).2 H.2.2

theorem tensor_critical_positive {t : ℝ} (ht : 1/2<t) (ht2 : t<2/3) (x y z : ι→ℝ)
    (hc : tensorCritical t x y z) : ∀ c,0<tensorFit x y z c := by
  have hgs := (group_critical_iff _ _ _ _).1 ((actual_critical_iff _ _ _ _).1 hc)
  have hb := group_bound_and_positive (by linarith : 0<t) ht2 x y z hgs
  have hp (a : ℝ) (ha : |a|≤t) (b : Bool) : 0<factor a b := by
    have h := abs_le.mp ha
    cases b <;> simp [factor] <;> linarith [h.1,h.2]
  intro c
  unfold tensorFit blockFit product
  exact Finset.prod_pos (fun j _=>mul_pos (mul_pos (hp _ (hb j).1 _) (hp _ (hb j).2.1 _)) (hp _ (hb j).2.2.1 _))

theorem tensor_critical_count (t : ℝ) (ht : 1/2<t) (ht2 : t<2/3) :
    Nat.card {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // tensorCritical t p.1 p.2.1 p.2.2}=3^(Fintype.card ι) := by
  let e : {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // tensorCritical t p.1 p.2.1 p.2.2} ≃
      {p : (ι→ℝ)×(ι→ℝ)×(ι→ℝ) // groupCritical t p.1 p.2.1 p.2.2} :=
    Equiv.subtypeEquivRight (fun p=>actual_critical_iff t p.1 p.2.1 p.2.2)
  rw [Nat.card_congr e,exact_exponential_critical_count t ht ht2]
end BPS

#print axioms BPS.blockData_pos
#print axioms BPS.blockData_sum
#print axioms BPS.blockFit_norm
#print axioms BPS.blockFit_cross
#print axioms BPS.tensorData_positive
#print axioms BPS.tensorData_sum
#print axioms BPS.tensorFit_norm
#print axioms BPS.tensorFit_cross
#print axioms BPS.actual_distance_affine
#print axioms BPS.blockFit_sum
#print axioms BPS.tensorFit_block_marginal
#print axioms BPS.tensorFit_injective
#print axioms BPS.actual_critical_iff
#print axioms BPS.tensor_critical_positive
#print axioms BPS.tensor_critical_count
