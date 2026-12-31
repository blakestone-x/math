import Weights.Grid
open scoped BigOperators
open MvPolynomial
namespace Weights
noncomputable section
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]
variable (r : ℕ)
variable {A : Type v} [AddGroup A] [Fintype A] [DecidableEq A]

def dot (v a : Fin r→K) : K := ∑ i, v i*a i
def linPoly (a : Fin r→K) : MvPolynomial (Fin r) K := ∑ i,C (a i)*X i
def nzA : Finset A := Finset.univ.erase 0
def denominator : K := ∏ x∈nonzero K,x
def hyperProduct (e : A→+ (Fin r→K)) : MvPolynomial (Fin r) K :=
    C ((denominator K)⁻¹)* ∏ a∈nzA,(linPoly K r (e a))

def incidence (e : A→+ (Fin r→K)) (v : Fin r→K) : Prop := ∃ a : A,a≠0 ∧ dot K r v (e a)=0

theorem denominator_ne : denominator K≠0 := Finset.prod_ne_zero_iff.mpr (fun _ hx=>Finset.ne_of_mem_erase hx)

omit [Fintype K] [DecidableEq K] in
theorem eval_linPoly (a v : Fin r→K) : eval v (linPoly K r a)=dot K r v a := by
  unfold linPoly dot
  simp [mul_comm]

omit [Fintype K] [DecidableEq K] in
theorem linPoly_degree (a : Fin r→K) : (linPoly K r a).totalDegree≤1 := by
  apply totalDegree_finsetSum_le
  intro i _
  exact (totalDegree_mul _ _).trans (by simp [totalDegree_C,totalDegree_X])

omit [Fintype K] [DecidableEq K] in
theorem linPoly_coeff (a : Fin r→K) (j : Fin r) : coeff (Finsupp.single j 1) (linPoly K r a)=a j := by
  unfold linPoly
  simp [coeff_sum,coeff_C_mul]

omit [Fintype K] [DecidableEq K] in
theorem linPoly_ne (a : Fin r→K) (h : a≠0) : linPoly K r a≠0 := by
  intro he
  apply h
  funext i
  have hh := linPoly_coeff K r a i
  rw [he,coeff_zero] at hh
  exact hh.symm

theorem hyperProduct_degree (e : A→+ (Fin r→K)) (hcard : Fintype.card A=Fintype.card K) :
    (hyperProduct K r e).totalDegree<Fintype.card K := by
  unfold hyperProduct
  have h1 := totalDegree_mul (C ((denominator K)⁻¹)) (∏ a∈nzA,(linPoly K r (e a)))
  rw [totalDegree_C,zero_add] at h1
  refine h1.trans_lt ?_
  refine (totalDegree_finset_prod _ _).trans_lt ?_
  calc _≤∑ _a∈(nzA:Finset A),1 := Finset.sum_le_sum (fun x _=>linPoly_degree K r (e x))
    _=Fintype.card K-1 := by simp [nzA,hcard]
    _<_:=by have hq : 0<Fintype.card K := Fintype.card_pos;omega

theorem hyperProduct_ne (e : A→+ (Fin r→K)) (he : Function.Injective e) :
    hyperProduct K r e≠0 := by
  unfold hyperProduct
  apply mul_ne_zero (by simp [denominator_ne])
  apply Finset.prod_ne_zero_iff.mpr
  intro a ha
  apply linPoly_ne K r
  intro h
  exact Finset.ne_of_mem_erase ha (he (h.trans (map_zero e).symm))

def dotMap (e : A→+ (Fin r→K)) (v : Fin r→K) : A→+K where
  toFun a:=dot K r v (e a)
  map_zero' := by simp [dot]
  map_add' := by intro a b; simp [dot,Finset.sum_add_distrib,mul_add]

omit [Fintype K] [DecidableEq K] [Fintype A] in
theorem dotMap_injective (e : A→+ (Fin r→K)) (v : Fin r→K)
    (hv : ¬incidence K r e v) : Function.Injective (dotMap K r e v) := by
  intro a b he
  by_contra hn
  apply hv
  refine ⟨a-b,sub_ne_zero.mpr hn,?_⟩
  change dotMap K r e v (a-b)=0
  rw [map_sub,he,sub_self]

theorem hyper_eval_zero (e : A→+ (Fin r→K)) (v : Fin r→K) (hv : incidence K r e v) :
    eval v (hyperProduct K r e)=0 := by
  obtain ⟨a,ha,hd⟩ := hv
  unfold hyperProduct
  simp only [map_mul,eval_C,map_prod,eval_linPoly]
  have hm : a∈(nzA:Finset A) := Finset.mem_erase.mpr ⟨ha,Finset.mem_univ _⟩
  rw [Finset.prod_eq_zero hm hd,mul_zero]

theorem dotMap_prod (e : A→+ (Fin r→K)) (v : Fin r→K)
    (hcard : Fintype.card A=Fintype.card K) (hv : ¬incidence K r e v) :
    ∏ a∈nzA,dotMap K r e v a = denominator K := by
  let f := dotMap K r e v
  have hi := dotMap_injective K r e v hv
  have hs : Function.Surjective f := (Fintype.bijective_iff_injective_and_card _).mpr ⟨hi,hcard⟩ |>.2
  unfold denominator
  apply Finset.prod_bij (fun a _=>f a)
  · intro a ha
    apply Finset.mem_erase.mpr
    refine ⟨?_,Finset.mem_univ _⟩
    intro he
    exact Finset.ne_of_mem_erase ha (hi (he.trans (map_zero f).symm))
  · intro a _ b _ he;exact hi he
  · intro x hx
    obtain ⟨a,ha⟩ := hs x
    have hn : a≠0 := by intro he;rw [he,map_zero] at ha;exact Finset.ne_of_mem_erase hx ha.symm
    exact ⟨a,Finset.mem_erase.mpr ⟨hn,Finset.mem_univ _⟩,ha⟩
  · intro a _;rfl

theorem hyper_eval_one (e : A→+ (Fin r→K)) (v : Fin r→K)
    (hcard : Fintype.card A=Fintype.card K) (hv : ¬incidence K r e v) :
    eval v (hyperProduct K r e)=1 := by
  unfold hyperProduct
  simp only [map_mul,eval_C,map_prod,eval_linPoly]
  change (denominator K)⁻¹*(∏ a∈nzA,dotMap K r e v a)=1
  rw [dotMap_prod K r e v hcard hv,inv_mul_cancel₀ (denominator_ne K)]

theorem hyper_eval (e : A→+ (Fin r→K)) (v : Fin r→K)
    (hcard : Fintype.card A=Fintype.card K) :
    (eval v (hyperProduct K r e)=0 ↔ incidence K r e v) ∧
      (eval v (hyperProduct K r e)=1 ↔ ¬incidence K r e v) := by
  by_cases h : incidence K r e v
  · rw [hyper_eval_zero K r e v h];simp [h]
  · rw [hyper_eval_one K r e v hcard h];simp [h]

theorem hyper_product_equal {B : Type*} [AddGroup B] [Fintype B] [DecidableEq B]
    (e : A→+ (Fin r→K)) (f : B→+ (Fin r→K))
    (he : Fintype.card A=Fintype.card K) (hf : Fintype.card B=Fintype.card K)
    (hinc : ∀ v,incidence K r e v↔incidence K r f v) :
    hyperProduct K r e=hyperProduct K r f := by
  apply grid_unique K r _ _ (hyperProduct_degree K r e he) (hyperProduct_degree K r f hf)
  intro v
  by_cases h : incidence K r e v
  · rw [hyper_eval_zero K r e v h,hyper_eval_zero K r f v ((hinc v).mp h)]
  · rw [hyper_eval_one K r e v he h,hyper_eval_one K r f v hf (mt (hinc v).mpr h)]

end
end Weights

#print axioms Weights.dot
#print axioms Weights.linPoly
#print axioms Weights.nzA
#print axioms Weights.denominator
#print axioms Weights.hyperProduct
#print axioms Weights.incidence
#print axioms Weights.denominator_ne
#print axioms Weights.eval_linPoly
#print axioms Weights.linPoly_degree
#print axioms Weights.linPoly_coeff
#print axioms Weights.linPoly_ne
#print axioms Weights.hyperProduct_degree
#print axioms Weights.hyperProduct_ne
#print axioms Weights.dotMap
#print axioms Weights.dotMap_injective
#print axioms Weights.hyper_eval_zero
#print axioms Weights.dotMap_prod
#print axioms Weights.hyper_eval_one
#print axioms Weights.hyper_eval
#print axioms Weights.hyper_product_equal
