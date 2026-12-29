import Mathlib.Tactic
import Mathlib.Algebra.Polynomial.Roots
open Finset Polynomial
namespace DegreeProfiles
def code (B : ℕ) : {n : ℕ} → (Fin n → ℕ) → ℕ
  | 0, _ => 0
  | n+1, v => v 0+B*code B (fun i : Fin n => v i.succ)
theorem code_eq_sum (B n : ℕ) (v : Fin n → ℕ) :
    code B v = ∑ i,v i*B^i.val := by
  induction n with
  | zero => simp [code]
  | succ n ih =>
    rw [code,Fin.sum_univ_succ,ih]
    simp only [Fin.val_zero,pow_zero,mul_one,Fin.val_succ,pow_succ,mul_sum]
    congr 1
    apply sum_congr rfl
    intro i _
    ring
theorem code_injective_bounded (B n : ℕ) (hB : 0<B) (v w : Fin n → ℕ)
    (hv : ∀ i,v i<B) (hw : ∀ i,w i<B) (he : code B v=code B w) : v=w := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    rw [code,code] at he
    have h0 : v 0=w 0 := by
      have h := congrArg (fun x : ℕ => x%B) he
      simpa [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (hv 0),Nat.mod_eq_of_lt (hw 0)] using h
    have htail : code B (fun i : Fin n => v i.succ)=code B (fun i : Fin n => w i.succ) := by
      have h := congrArg (fun x : ℕ => x/B) he
      simpa [Nat.add_mul_div_left _ _ hB,Nat.div_eq_of_lt (hv 0),Nat.div_eq_of_lt (hw 0)] using h
    have hh := ih _ _ (fun i => hv i.succ) (fun i => hw i.succ) htail
    funext i
    cases i using Fin.cases
    · exact h0
    · exact congrFun hh _
noncomputable def factor (a : ℕ) : ℝ[X] := 1-C (a:ℝ)*X
noncomputable def prod (M : Multiset ℕ) : ℝ[X] := (M.map factor).prod
theorem factor_eval (a : ℕ) (t : ℝ) : (factor a).eval t=1-(a:ℝ)*t := by simp [factor]
theorem prod_eval (M : Multiset ℕ) (t : ℝ) :
    (prod M).eval t=(M.map (fun a : ℕ => 1-(a:ℝ)*t)).prod := by
  unfold prod
  rw [eval_multiset_prod,Multiset.map_map]
  simp [factor_eval]
theorem prod_nonzero (M : Multiset ℕ) : prod M≠0 := by
  intro h
  have hh := prod_eval M 0
  simp [h] at hh
theorem roots_factor (a : ℕ) (ha : a≠0) :
    (factor a).roots = {(a:ℝ)⁻¹} := by
  have ha' : (a:ℝ)≠0 := by exact_mod_cast ha
  have he : factor a=C (-(a:ℝ))*(X-C ((a:ℝ)⁻¹)) := by
    unfold factor
    rw [mul_sub,← C_mul]
    have h : -(a:ℝ)*(a:ℝ)⁻¹ = -1 := by field_simp
    rw [h,C_neg,C_neg,C_1]
    ring
  rw [he,roots_C_mul _ (neg_ne_zero.mpr ha'),roots_X_sub_C]
theorem roots_prod (M : Multiset ℕ) :
    (prod M).roots=(M.filter (fun a => a≠0)).map (fun a : ℕ => (a:ℝ)⁻¹) := by
  induction M using Multiset.induction_on with
  | empty => simp [prod]
  | cons a M ih =>
    have he : prod (a ::ₘ M)=factor a*prod M := by simp [prod]
    rw [he,roots_mul (by rw [← he]; exact prod_nonzero _),ih]
    by_cases ha : a=0
    · subst a; simp [factor]
    · simp [ha,roots_factor a ha]
theorem nonzero_profiles_eq (M N : Multiset ℕ) (h : prod M=prod N) :
    M.filter (fun a => a≠0)=N.filter (fun a => a≠0) := by
  apply Multiset.map_injective (f:=fun a : ℕ => (a:ℝ)⁻¹)
  · intro a b hab
    exact_mod_cast (inv_injective hab)
  · rw [← roots_prod,← roots_prod,h]
theorem all_codes_eq (M N : Multiset ℕ) (hcard : M.card=N.card) (h : prod M=prod N) :
    M=N := by
  have hn := nonzero_profiles_eq M N h
  have hM := Multiset.filter_add_not (fun a : ℕ => a≠0) M
  have hN := Multiset.filter_add_not (fun a : ℕ => a≠0) N
  have hM' := congrArg Multiset.card hM
  have hN' := congrArg Multiset.card hN
  simp only [Multiset.card_add] at hM' hN'
  rw [hn,hcard] at hM'
  have hz : (M.filter (fun a : ℕ => ¬a≠0)).card=(N.filter (fun a : ℕ => ¬a≠0)).card := by omega
  have hzm : (M.filter (fun a : ℕ => ¬a≠0))=
      Multiset.replicate (M.filter (fun a : ℕ => ¬a≠0)).card 0 := by
    apply Multiset.eq_replicate_card.mpr
    intro a ha
    exact not_not.mp (Multiset.mem_filter.mp ha).2
  have hzn : (N.filter (fun a : ℕ => ¬a≠0))=
      Multiset.replicate (N.filter (fun a : ℕ => ¬a≠0)).card 0 := by
    apply Multiset.eq_replicate_card.mpr
    intro a ha
    exact not_not.mp (Multiset.mem_filter.mp ha).2
  rw [hzm,hz,← hzn,hn,hN] at hM
  exact hM.symm
def Profile (B n : ℕ) := {v : Fin n → ℕ // ∀ i,v i<B}
def enc {B n : ℕ} (v : Profile B n) : ℕ := code B v.val
theorem enc_injective {B n : ℕ} (hB : 0<B) : Function.Injective (@enc B n) := by
  intro v w h
  apply Subtype.ext
  exact code_injective_bounded B n hB v.val w.val v.property w.property h
noncomputable def profile_product {B n : ℕ} (M : Multiset (Profile B n)) (z : Fin n → ℝ) :
    ℝ := (M.map (fun v => 1-∑ i,(v.val i:ℝ)*z i)).prod
theorem profile_specialization {B n : ℕ} (M : Multiset (Profile B n)) (t : ℝ) :
    profile_product M (fun i => t*(B:ℝ)^i.val)=(prod (M.map enc)).eval t := by
  unfold profile_product
  rw [prod_eval,Multiset.map_map]
  congr 1
  apply Multiset.map_congr rfl
  intro v _
  simp only [Function.comp_apply,enc,code_eq_sum,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow]
  congr 1
  rw [sum_mul]
  apply sum_congr rfl
  intro i _
  ring
theorem all_neighbor_profiles {B n : ℕ} (hB : 0<B)
    (M N : Multiset (Profile B n)) (hcard : M.card=N.card)
    (h : ∀ z : Fin n → ℝ, (∀ i, 0 < z i) → profile_product M z=profile_product N z) :
    M=N := by
  have he : prod (M.map enc)=prod (N.map enc) := by
    apply eq_of_infinite_eval_eq
    apply Set.Infinite.mono _ (Set.Ioi_infinite (0:ℝ))
    intro t ht
    have ht' : 0<t := ht
    change (prod (M.map enc)).eval t=(prod (N.map enc)).eval t
    rw [← profile_specialization,← profile_specialization]
    apply h
    intro i
    have hB' : 0 < (B:ℝ) := by exact_mod_cast hB
    positivity
  exact Multiset.map_injective (enc_injective hB) (all_codes_eq _ _ (by simpa using hcard) he)
theorem resonance_weights (eps z : ℝ) (he : 0<eps) (hz : 0<z)
    (hr : 0≤1+eps-eps/z) :
    (1+eps)-(Real.sqrt (1+eps-eps/z))^2=eps/z ∧
    eps/((1+eps)-(Real.sqrt (1+eps-eps/z))^2)=z := by
  rw [Real.sq_sqrt hr]
  constructor
  · ring
  · have h : (1+eps)-(1+eps-eps/z)=eps/z := by ring
    rw [h]
    field_simp [he.ne',hz.ne']
theorem diagonal_resonance (eps : ℝ) :
    (1+eps)^2-eps^2=1+2*eps := by ring
noncomputable def K {V : Type*} [DecidableEq V]
    (d a : V → ℝ) (A : Matrix V V ℝ) (eps : ℝ) : Matrix V V ℝ :=
  Matrix.diagonal (fun v => d v + eps*(1+eps)/(1+2*eps)*a v) +
    (eps^2/(1+2*eps)) • A
theorem K_zero {V : Type*} [DecidableEq V] (d a : V → ℝ) (A : Matrix V V ℝ) :
    K d a A 0=Matrix.diagonal d := by simp [K]
theorem determinant_zero {V : Type*} [Fintype V] [DecidableEq V]
    (d a : V → ℝ) (A : Matrix V V ℝ) :
    (1-K d a A 0).det=∏ v, (1-d v) := by
  rw [K_zero]
  have h : 1-Matrix.diagonal d=Matrix.diagonal (fun v => 1-d v) := by
    ext i j
    by_cases he : i=j <;> simp [he]
  rw [h,Matrix.det_diagonal]
theorem K_entry_continuous {V : Type*} [DecidableEq V]
    (d a : V → ℝ) (A : Matrix V V ℝ) (i j : V) :
    ContinuousAt (fun (eps:ℝ) => K d a A eps i j) 0 := by
  unfold K
  simp only [Matrix.add_apply,Matrix.diagonal_apply,Matrix.smul_apply,smul_eq_mul]
  by_cases he : i=j <;> simp only [he,if_true,if_false]
  all_goals fun_prop (disch := norm_num)
theorem determinant_continuous {V : Type*} [Fintype V] [DecidableEq V]
    (d a : V → ℝ) (A : Matrix V V ℝ) :
    ContinuousAt (fun (eps:ℝ) => (1-K d a A eps).det) 0 := by
  simp only [Matrix.det_apply,Matrix.sub_apply,Matrix.one_apply]
  have hK := K_entry_continuous d a A
  fun_prop
theorem determinant_limit {V : Type*} [Fintype V] [DecidableEq V]
    (d a : V → ℝ) (A : Matrix V V ℝ) :
    Filter.Tendsto (fun (eps:ℝ) => (1-K d a A eps).det) (nhds 0) (nhds (Finset.univ.prod (fun v : V => (1:ℝ)-d v))) := by
  rw [← determinant_zero d a A]
  exact determinant_continuous d a A
end DegreeProfiles
#print axioms DegreeProfiles.code_eq_sum
#print axioms DegreeProfiles.code_injective_bounded
#print axioms DegreeProfiles.factor_eval
#print axioms DegreeProfiles.prod_eval
#print axioms DegreeProfiles.prod_nonzero
#print axioms DegreeProfiles.roots_factor
#print axioms DegreeProfiles.roots_prod
#print axioms DegreeProfiles.nonzero_profiles_eq
#print axioms DegreeProfiles.all_codes_eq
#print axioms DegreeProfiles.enc_injective
#print axioms DegreeProfiles.profile_specialization
#print axioms DegreeProfiles.all_neighbor_profiles
#print axioms DegreeProfiles.resonance_weights
#print axioms DegreeProfiles.diagonal_resonance
#print axioms DegreeProfiles.K_zero
#print axioms DegreeProfiles.determinant_zero
#print axioms DegreeProfiles.K_entry_continuous
#print axioms DegreeProfiles.determinant_continuous
#print axioms DegreeProfiles.determinant_limit
