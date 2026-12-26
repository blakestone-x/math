import CMRankOne
open Finset
open scoped BigOperators
namespace CM
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
set_option linter.unusedSectionVars false
set_option linter.unreachableTactic false
set_option linter.unusedTactic false
def rest (i j : ι) : Finset ι := (univ.erase i).erase j
theorem mem_rest {i j k : ι} : k∈rest i j ↔ k≠i ∧ k≠j := by
  simp [rest,and_comm]
theorem sum_rest (f : ι→ℝ) {i j : ι} (hij : i≠j) :
    (∑ k∈rest i j,f k)=(∑ k,f k)-f i-f j := by
  have hj : j∈(univ.erase i : Finset ι) := by simp [Ne.symm hij]
  have h := Finset.sum_erase_add (univ.erase i) f hj
  unfold rest
  linarith [sum_erase_add_univ f i]
theorem rest_double_sum {e : Mat ι} (he : Symmetric e) (hd : ZeroDiag e) (hr : ∀ i,row e i=0)
    {i j : ι} (hij : i≠j) :
    (∑ k∈rest i j,∑ l∈rest i j,e k l)=2*e i j := by
  have hrow (k : ι) : (∑ l∈rest i j,e k l)= -e k i-e k j := by
    rw [sum_rest _ hij]
    change row e k-e k i-e k j=_
    rw [hr k,zero_sub]
  have hc (a : ι) : (∑ k,e k a)=0 := by
    have hh : (∑ k,e k a)=row e a := by
      unfold row
      apply Finset.sum_congr rfl; intro k _
      exact he k a
    rw [hh,hr]
  simp_rw [hrow,Finset.sum_sub_distrib,Finset.sum_neg_distrib]
  rw [sum_rest (fun k=>e k i) hij,sum_rest (fun k=>e k j) hij,hc i,hc j,hd i,hd j,he j i]
  ring
noncomputable def jointCoeff (p q : ℝ) (i j k l : ι) : ℝ :=
    if (k=i ∧ l=j) ∨ (k=j ∧ l=i) then p
    else if k∈rest i j ∧ l∈rest i j then q else 0
theorem joint_term {e : Mat ι} (he : Symmetric e) (p q : ℝ) {i j : ι} (hij : i≠j) (k l : ι) :
    e k l*jointCoeff p q i j k l =
      (if k=i then if l=j then p*e i j else 0 else 0)+
      (if k=j then if l=i then p*e i j else 0 else 0)+
      (if k∈rest i j then if l∈rest i j then q*e k l else 0 else 0) := by
  by_cases hki : k=i <;> by_cases hkj : k=j <;> by_cases hli : l=i <;> by_cases hlj : l=j <;>
    simp_all [jointCoeff,mem_rest,he j i] <;> ring
theorem joint_row_sum {e : Mat ι} (he : Symmetric e) (hd : ZeroDiag e) (hr : ∀ i,row e i=0)
    (p q : ℝ) {i j : ι} (hij : i≠j) :
    (∑ k,∑ l,e k l*jointCoeff p q i j k l)=2*(p+q)*e i j := by
  have hA : (∑ k : ι,∑ l : ι,if k=i then if l=j then p*e i j else 0 else 0)=p*e i j := by simp
  have hB : (∑ k : ι,∑ l : ι,if k=j then if l=i then p*e i j else 0 else 0)=p*e i j := by simp
  have hC : (∑ k : ι,∑ l : ι,if k∈rest i j then if l∈rest i j then q*e k l else 0 else 0)
    = q*(∑ k∈rest i j,∑ l∈rest i j,e k l) := by
    calc
      _ = ∑ k : ι,if k∈rest i j then (∑ l : ι,if l∈rest i j then q*e k l else 0) else 0 := by
        apply Finset.sum_congr rfl; intro k _
        by_cases hk : k∈rest i j <;> simp [hk]
      _ = ∑ k∈rest i j,∑ l∈rest i j,q*e k l := by
        rw [←Finset.sum_filter]
        simp_rw [←Finset.sum_filter]
        simp
      _ = _ := by simp_rw [Finset.mul_sum]
  simp_rw [joint_term he p q hij,Finset.sum_add_distrib]
  rw [hA,hB,hC,rest_double_sum he hd hr hij]
  ring

structure Matching (ι : Type*) where
  π : Equiv.Perm ι
  noFix : ∀ i,π i≠i
  involutive : Function.Involutive π
variable {Ω : Type*} [Fintype Ω]
noncomputable def indicator (m : Ω→Matching ι) (ω : Ω) (i j : ι) : ℝ :=
    if (m ω).π i=j then 1 else 0
noncomputable def expect (μ : Ω→ℝ) (X : Ω→ℝ) : ℝ := ∑ ω,μ ω*X ω
noncomputable def variance (μ : Ω→ℝ) (X : Ω→ℝ) : ℝ :=
    expect μ (fun ω=> (X ω)^2)-(expect μ X)^2
noncomputable def Y (e : Mat ι) (m : Ω→Matching ι) (ω : Ω) : ℝ :=
    ∑ i,e i ((m ω).π i)
def MomentPremises (μ : Ω→ℝ) (m : Ω→Matching ι) (p q : ℝ) : Prop :=
    (∀ i j,i≠j→expect μ (fun ω=>indicator m ω i j)=p) ∧
    (∀ i j k l,i≠j→k≠l→expect μ (fun ω=>indicator m ω i j*indicator m ω k l)=jointCoeff p q i j k l)
theorem Y_eq_indicator (e : Mat ι) (m : Ω→Matching ι) (ω : Ω) :
    Y e m ω=∑ i,∑ j,e i j*indicator m ω i j := by
  unfold Y
  apply Finset.sum_congr rfl; intro i _
  simp [indicator,mul_ite]
theorem expect_sum (μ : Ω→ℝ) (f : ι→Ω→ℝ) :
    expect μ (fun ω=>∑ i,f i ω)=∑ i,expect μ (f i) := by
  unfold expect
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
theorem expect_const_mul (μ : Ω→ℝ) (f : Ω→ℝ) (c : ℝ) :
    expect μ (fun ω=>c*f ω)=c*expect μ f := by
  unfold expect
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl; intro ω _
  ring
theorem expect_Y (μ : Ω→ℝ) (e : Mat ι) (m : Ω→Matching ι) :
    expect μ (Y e m)=∑ i,∑ j,e i j*expect μ (fun ω=>indicator m ω i j) := by
  have hf : Y e m=(fun ω=>∑ i,∑ j,e i j*indicator m ω i j) := funext (Y_eq_indicator e m)
  rw [hf]
  simp_rw [expect_sum,expect_const_mul]
theorem expect_Y_sq (μ : Ω→ℝ) (e : Mat ι) (m : Ω→Matching ι) :
    expect μ (fun ω=>(Y e m ω)^2)=
      ∑ i,∑ j,∑ k,∑ l,e i j*e k l*expect μ (fun ω=>indicator m ω i j*indicator m ω k l) := by
  have hf : (fun ω=>(Y e m ω)^2) =
      (fun ω=>∑ i,∑ j,∑ k,∑ l,e i j*e k l*(indicator m ω i j*indicator m ω k l)) := by
    funext ω
    rw [Y_eq_indicator,pow_two]
    simp_rw [Finset.sum_mul,Finset.mul_sum]
    apply Finset.sum_congr rfl; intro i _
    apply Finset.sum_congr rfl; intro j _
    apply Finset.sum_congr rfl; intro k _
    apply Finset.sum_congr rfl; intro l _
    ring
  rw [hf]
  simp_rw [expect_sum,expect_const_mul]
theorem expect_Y_row_zero (μ : Ω→ℝ) (m : Ω→Matching ι) {e : Mat ι}
    (hd : ZeroDiag e) (hr : ∀ i,row e i=0) (p q : ℝ) (hm : MomentPremises μ m p q) :
    expect μ (Y e m)=0 := by
  rw [expect_Y]
  have hterm : ∀ i j,e i j*expect μ (fun ω=>indicator m ω i j)=p*e i j := by
    intro i j
    by_cases hij:i=j
    · subst j; simp [hd i]
    · rw [hm.1 i j hij,mul_comm]
  simp_rw [hterm,←Finset.mul_sum]
  change p*(∑ i,row e i)=0
  simp [hr]
theorem variance_row_zero (μ : Ω→ℝ) (m : Ω→Matching ι) {e : Mat ι}
    (he : Symmetric e) (hd : ZeroDiag e) (hr : ∀ i,row e i=0) (p q : ℝ) (hm : MomentPremises μ m p q) :
    variance μ (Y e m)=2*(p+q)*frob e e := by
  unfold variance
  rw [expect_Y_row_zero μ m hd hr p q hm,zero_pow (by norm_num),sub_zero,expect_Y_sq]
  have hterm : ∀ i j k l,e i j*e k l*expect μ (fun ω=>indicator m ω i j*indicator m ω k l)=e i j*(e k l*jointCoeff p q i j k l) := by
    intro i j k l
    by_cases hij:i=j
    · subst j; simp [hd i]
    · by_cases hkl:k=l
      · subst l; simp [hd k]
      · rw [hm.2 i j k l hij hkl]; ring
  simp_rw [hterm,←Finset.mul_sum]
  have hh (i j : ι) : e i j*(∑ k,∑ l,e k l*jointCoeff p q i j k l)=2*(p+q)*(e i j*e i j) := by
    by_cases hij:i=j
    · subst j; simp [hd i]
    · rw [joint_row_sum he hd hr p q hij]; ring
  simp_rw [hh,←Finset.mul_sum]
  rfl
theorem expect_const (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (c : ℝ) :
    expect μ (fun _=>c)=c := by
  unfold expect
  rw [←Finset.sum_mul,hμ,one_mul]
theorem expect_add (μ : Ω→ℝ) (X Z : Ω→ℝ) :
    expect μ (fun ω=>X ω+Z ω)=expect μ X+expect μ Z := by
  unfold expect
  simp [mul_add,Finset.sum_add_distrib]
theorem expect_add_const (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (X : Ω→ℝ) (c : ℝ) :
    expect μ (fun ω=>X ω+c)=expect μ X+c := by rw [expect_add,expect_const μ hμ]
theorem variance_add_const (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (X : Ω→ℝ) (c : ℝ) :
    variance μ (fun ω=>X ω+c)=variance μ X := by
  unfold variance
  rw [expect_add_const μ hμ]
  have he : (fun ω=>(X ω+c)^2)=(fun ω=>X ω^2+2*c*X ω+c^2) := by funext ω; ring
  rw [he,expect_add_const μ hμ,expect_add,expect_const_mul]
  ring
theorem variance_scale (μ : Ω→ℝ) (X : Ω→ℝ) (c : ℝ) :
    variance μ (fun ω=>c*X ω)=c^2*variance μ X := by
  unfold variance
  rw [expect_const_mul]
  have he : (fun ω=>(c*X ω)^2)=(fun ω=>c^2*(X ω)^2) := by funext ω; ring
  rw [he,expect_const_mul]; ring
theorem Y_corr_const (e : Mat ι) (m : Ω→Matching ι) (ω : Ω) (hn : (2:ℝ)<sizeR ι) :
    Y (corr e) m ω=total e/(sizeR ι-1) := by
  unfold Y
  have he : ∀ i,corr e i ((m ω).π i)=(row e i+row e ((m ω).π i))/(sizeR ι-2)-total e/((sizeR ι-1)*(sizeR ι-2)) :=
    fun i=>if_neg (Ne.symm ((m ω).noFix i))
  simp_rw [he,Finset.sum_sub_distrib,←Finset.sum_div,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul]
  rw [Equiv.sum_comp (m ω).π (row e)]
  change (total e+total e)/(sizeR ι-2)-sizeR ι*total e/((sizeR ι-1)*(sizeR ι-2))=_
  field_simp [show sizeR ι-1≠0 by linarith,show sizeR ι-2≠0 by linarith]
  ring
theorem Y_centered_shift (e : Mat ι) (m : Ω→Matching ι) (ω : Ω) (hn : (2:ℝ)<sizeR ι) :
    Y e m ω=Y (centered e) m ω+total e/(sizeR ι-1) := by
  have hh := Y_corr_const e m ω hn
  unfold Y centered at *
  rw [Finset.sum_sub_distrib]
  linarith
theorem variance_centering (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (e : Mat ι) (m : Ω→Matching ι) (hn : (2:ℝ)<sizeR ι) :
    variance μ (Y e m)=variance μ (Y (centered e) m) := by
  have h : Y e m=(fun ω=>Y (centered e) m ω+total e/(sizeR ι-1)) := funext (fun ω=>Y_centered_shift e m ω hn)
  rw [h,variance_add_const μ hμ]
theorem exact_matching_mean {e : Mat ι} (hd : ZeroDiag e)
    (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (m : Ω→Matching ι) (hn : (2:ℝ)<sizeR ι)
    (p q : ℝ) (hm : MomentPremises μ m p q) : expect μ (Y e m)=total e/(sizeR ι-1) := by
  have h : Y e m=(fun ω=>Y (centered e) m ω+total e/(sizeR ι-1)) := funext (fun ω=>Y_centered_shift e m ω hn)
  rw [h,expect_add_const μ hμ,expect_Y_row_zero μ m (centered_zero_diag hd) (centered_zero_row e hn) p q hm,zero_add]
theorem exact_matching_variance {e : Mat ι} (he : Symmetric e) (hd : ZeroDiag e)
    (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (m : Ω→Matching ι) (hn : (3:ℝ)<sizeR ι)
    (hm : MomentPremises μ m (1/(sizeR ι-1)) (1/((sizeR ι-1)*(sizeR ι-3)))) :
    variance μ (Y e m)=2*(sizeR ι-2)/((sizeR ι-1)*(sizeR ι-3))*frob (centered e) (centered e) := by
  have hn' : (2:ℝ)<sizeR ι := by linarith
  rw [variance_centering μ hμ e m hn',
    variance_row_zero μ m (centered_symmetric he) (centered_zero_diag hd) (centered_zero_row e hn') _ _ hm]
  field_simp [show sizeR ι-1≠0 by linarith,show sizeR ι-3≠0 by linarith]
  ring
theorem exact_rankOne_matching_variance (b : ι→ℝ) (hb : ∑ i,b i=0)
    (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (m : Ω→Matching ι) (hn : (3:ℝ)<sizeR ι)
    (hm : MomentPremises μ m (1/(sizeR ι-1)) (1/((sizeR ι-1)*(sizeR ι-3)))) :
    variance μ (Y (rankOne b) m)=2*(sizeR ι-2)/((sizeR ι-1)*(sizeR ι-3))*
      ((S2 b)^2-S4 b-2*S4 b/(sizeR ι-2)+(S2 b)^2/((sizeR ι-1)*(sizeR ι-2))) := by
  rw [exact_matching_variance (rankOne_symm b) (rankOne_diag b) μ hμ m hn hm,
    centered_rankOne_frob b hb (by linarith)]
noncomputable def Pearson (b : ι→ℝ) (m : Ω→Matching ι) (ω : Ω) : ℝ :=
    Y (rankOne b) m ω/S2 b
theorem exact_Pearson_mean_variance (b : ι→ℝ) (hb : ∑ i,b i=0) (hS : 0<S2 b)
    (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1) (m : Ω→Matching ι) (hn : (3:ℝ)<sizeR ι)
    (hm : MomentPremises μ m (1/(sizeR ι-1)) (1/((sizeR ι-1)*(sizeR ι-3)))) :
    expect μ (Pearson b m)= -1/(sizeR ι-1) ∧
    variance μ (Pearson b m)=
      (2*(sizeR ι-2)/((sizeR ι-1)*(sizeR ι-3))*
      ((S2 b)^2-S4 b-2*S4 b/(sizeR ι-2)+(S2 b)^2/((sizeR ι-1)*(sizeR ι-2))))/(S2 b)^2 := by
  have hscale : Pearson b m=(fun ω=>(S2 b)⁻¹*Y (rankOne b) m ω) := by funext ω; unfold Pearson; field_simp [hS.ne']
  rw [hscale,expect_const_mul,variance_scale,exact_matching_mean (rankOne_diag b) μ hμ m (by linarith) _ _ hm,
    rankOne_total b hb,exact_rankOne_matching_variance b hb μ hμ m hn hm]
  constructor <;> field_simp [hS.ne',show sizeR ι-1≠0 by linarith,show sizeR ι-2≠0 by linarith,show sizeR ι-3≠0 by linarith] <;> ring
noncomputable def markMean (a : ι→ℝ) : ℝ := (∑ i,a i)/sizeR ι
noncomputable def centeredMark (a : ι→ℝ) (i : ι) : ℝ := a i-markMean a
theorem sum_centeredMark (a : ι→ℝ) (hn : 0<sizeR ι) : ∑ i,centeredMark a i=0 := by
  unfold centeredMark markMean
  rw [Finset.sum_sub_distrib,Finset.sum_const,nsmul_eq_mul]
  change (∑ i,a i)-sizeR ι*((∑ i,a i)/sizeR ι)=0
  field_simp [hn.ne']
  ring
theorem S2_centeredMark (a : ι→ℝ) (hn : 0<sizeR ι) :
    S2 (centeredMark a)=(∑ i,(a i)^2)-(∑ i,a i)^2/sizeR ι := by
  unfold S2 centeredMark
  have he : ∀ i,(a i-markMean a)^2=a i^2-2*markMean a*a i+(markMean a)^2 := fun i=>by ring
  simp_rw [he,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_const,nsmul_eq_mul]
  change (∑ i,a i^2)-2*markMean a*(∑ i,a i)+sizeR ι*(markMean a)^2=_
  unfold markMean
  field_simp [hn.ne']
  ring
theorem rankOne_Y_eq_products (a : ι→ℝ) (m : Ω→Matching ι) (ω : Ω) :
    Y (rankOne a) m ω=∑ i,a i*a ((m ω).π i) := by
  unfold Y
  apply Finset.sum_congr rfl; intro i _
  exact if_neg (Ne.symm ((m ω).noFix i))
theorem Y_centeredMark (a : ι→ℝ) (m : Ω→Matching ι) (ω : Ω) (hn : 0<sizeR ι) :
    Y (rankOne (centeredMark a)) m ω=
      (∑ i,a i*a ((m ω).π i))-(∑ i,a i)^2/sizeR ι := by
  rw [rankOne_Y_eq_products]
  unfold centeredMark
  have he : ∀ i,(a i-markMean a)*(a ((m ω).π i)-markMean a)=a i*a ((m ω).π i)-markMean a*a i-markMean a*a ((m ω).π i)+(markMean a)^2 := by
    intro i; ring
  simp_rw [he,Finset.sum_add_distrib,Finset.sum_sub_distrib,←Finset.mul_sum,Finset.sum_const,nsmul_eq_mul]
  rw [Equiv.sum_comp (m ω).π a]
  change (∑ i,a i*a ((m ω).π i))-markMean a*(∑ i,a i)-markMean a*(∑ i,a i)+sizeR ι*(markMean a)^2=_
  unfold markMean
  field_simp [hn.ne']
  ring

theorem actual_Pearson_centered_representation (a : ι→ℝ) (m : Ω→Matching ι) (ω : Ω) (hn : 0<sizeR ι) :
    Pearson (centeredMark a) m ω =
      ((∑ i,a i*a ((m ω).π i))-(∑ i,a i)^2/sizeR ι)/
      ((∑ i,(a i)^2)-(∑ i,a i)^2/sizeR ι) := by
  unfold Pearson
  rw [Y_centeredMark a m ω hn,S2_centeredMark a hn]

theorem stub_degree_power_sum {V : Type*} [Fintype V] [DecidableEq V] (owner : ι→V) (d : V→ℕ)
    (hcount : ∀ v,(univ.filter (fun i=>owner i=v)).card=d v) (k : ℕ) :
    (∑ i,(d (owner i):ℝ)^k)=∑ v,(d v:ℝ)^(k+1) := by
  classical
  have hrow (i : ι) : (d (owner i):ℝ)^k=∑ v : V,if owner i=v then (d v:ℝ)^k else 0 := by simp
  simp_rw [hrow]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro v _
  rw [←Finset.sum_filter,Finset.sum_const,nsmul_eq_mul,hcount,pow_succ]
  ring
theorem stub_degree_S2 {V : Type*} [Fintype V] [DecidableEq V] (owner : ι→V) (d : V→ℕ)
    (hcount : ∀ v,(univ.filter (fun i=>owner i=v)).card=d v) (hn : 0<sizeR ι) :
    S2 (centeredMark (fun i=>(d (owner i):ℝ)))=(∑ v,(d v:ℝ)^3)-(∑ v,(d v:ℝ)^2)^2/sizeR ι := by
  rw [S2_centeredMark _ hn,stub_degree_power_sum owner d hcount 2]
  have hh := stub_degree_power_sum owner d hcount 1
  simp only [pow_one] at hh
  rw [hh]

noncomputable def loopMarks (A : Finset ι) (i : ι) : ℝ := if i∈A then 1 else 0
noncomputable def doubledLoopCount (A : Finset ι) (m : Ω→Matching ι) (ω : Ω) : ℝ :=
    Y (rankOne (loopMarks A)) m ω
theorem loop_count_literal (A : Finset ι) (m : Ω→Matching ι) (ω : Ω) :
    doubledLoopCount A m ω=∑ i∈A,if (m ω).π i∈A then 1 else 0 := by
  unfold doubledLoopCount
  rw [rankOne_Y_eq_products]
  unfold loopMarks
  simp_rw [ite_mul,one_mul,zero_mul]
  rw [←Finset.sum_filter]
  simp
theorem loopMarks_sum (A : Finset ι) : (∑ i,loopMarks A i)=(A.card:ℝ) := by
  unfold loopMarks
  rw [←Finset.sum_filter]
  simp
theorem loopMarks_power (A : Finset ι) (k : ℕ) (hk : k≠0) :
    (∑ i,(loopMarks A i)^k)=(A.card:ℝ) := by
  unfold loopMarks
  simp_rw [ite_pow,one_pow,zero_pow hk]
  rw [←Finset.sum_filter]
  simp
theorem rankOne_row_general (b : ι→ℝ) (i : ι) :
    row (rankOne b) i=b i*((∑ j,b j)-b i) := by
  unfold row
  rw [←sum_erase_add_univ (rankOne b i) i,rankOne_diag b i,add_zero]
  have hh : (∑ j∈univ.erase i,rankOne b i j)=∑ j∈univ.erase i,b i*b j := by
    apply Finset.sum_congr rfl; intro j hj
    simp [rankOne,Ne.symm (mem_erase.mp hj).1]
  rw [hh,←Finset.mul_sum]
  congr 1
  linarith [sum_erase_add_univ b i]
theorem loop_rankOne_row (A : Finset ι) (i : ι) :
    row (rankOne (loopMarks A)) i=if i∈A then (A.card:ℝ)-1 else 0 := by
  rw [rankOne_row_general,loopMarks_sum]
  unfold loopMarks
  by_cases hi:i∈A <;> simp [hi]
theorem loop_rankOne_total (A : Finset ι) :
    total (rankOne (loopMarks A))=(A.card:ℝ)*((A.card:ℝ)-1) := by
  unfold total
  simp_rw [loop_rankOne_row]
  rw [←Finset.sum_filter]
  simp
  ring
theorem loop_rankOne_row_sq (A : Finset ι) :
    (∑ i,(row (rankOne (loopMarks A)) i)^2)=(A.card:ℝ)*((A.card:ℝ)-1)^2 := by
  simp_rw [loop_rankOne_row,ite_pow,zero_pow (by norm_num : (2:ℕ)≠0)]
  rw [←Finset.sum_filter]
  simp
theorem loop_rankOne_frob (A : Finset ι) :
    frob (rankOne (loopMarks A)) (rankOne (loopMarks A))=(A.card:ℝ)*((A.card:ℝ)-1) := by
  rw [rankOne_frob]
  have h2 : S2 (loopMarks A)=(A.card:ℝ) := loopMarks_power A 2 (by norm_num)
  have h4 : S4 (loopMarks A)=(A.card:ℝ) := loopMarks_power A 4 (by norm_num)
  rw [h2,h4]
  ring
theorem doubled_loop_exact_mean_variance (A : Finset ι) (μ : Ω→ℝ) (hμ : ∑ ω,μ ω=1)
    (m : Ω→Matching ι) (hn : (3:ℝ)<sizeR ι)
    (hm : MomentPremises μ m (1/(sizeR ι-1)) (1/((sizeR ι-1)*(sizeR ι-3)))) :
    expect μ (doubledLoopCount A m)=(A.card:ℝ)*((A.card:ℝ)-1)/(sizeR ι-1) ∧
    variance μ (doubledLoopCount A m)=
      2*(A.card:ℝ)*((A.card:ℝ)-1)/(sizeR ι-1)+
      (A.card:ℝ)*((A.card:ℝ)-1)*((A.card:ℝ)-2)*((A.card:ℝ)-3)/((sizeR ι-1)*(sizeR ι-3))-
      ((A.card:ℝ)*((A.card:ℝ)-1))^2/(sizeR ι-1)^2 := by
  unfold doubledLoopCount
  constructor
  · rw [exact_matching_mean (rankOne_diag _) μ hμ m (by linarith) _ _ hm,loop_rankOne_total]
  · rw [exact_matching_variance (rankOne_symm _) (rankOne_diag _) μ hμ m hn hm,
      centered_frob_sq (rankOne_symm _) (rankOne_diag _) (by linarith),loop_rankOne_frob,loop_rankOne_row_sq,loop_rankOne_total]
    field_simp [show sizeR ι-1≠0 by linarith,show sizeR ι-2≠0 by linarith,show sizeR ι-3≠0 by linarith]
    ring
#print axioms loop_count_literal
#print axioms doubled_loop_exact_mean_variance
#print axioms stub_degree_S2
#print axioms actual_Pearson_centered_representation
#print axioms sum_centeredMark
#print axioms exact_Pearson_mean_variance
#print axioms exact_rankOne_matching_variance
#print axioms exact_matching_variance
#print axioms exact_matching_mean
#print axioms Y_centered_shift
#print axioms rest_double_sum
#print axioms joint_row_sum
#print axioms variance_row_zero
end CM
