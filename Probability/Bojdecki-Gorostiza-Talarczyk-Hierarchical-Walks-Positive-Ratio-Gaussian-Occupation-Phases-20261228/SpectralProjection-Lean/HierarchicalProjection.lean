import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Tactic
namespace HierarchicalProjection
open Finset
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

abbrev Config (M : ℕ) := ℕ→Fin M
abbrev Field (M : ℕ) := Config M→ℝ

def A (M i : ℕ) (f : Field M) (x : Config M) : ℝ :=
   (∑ c:Fin M,f (Function.update x i c))/(M:ℝ)

def E (M : ℕ) (j : ℕ) (f : Field M) : Field M :=
  match j with
  | 0 => f
  | k+1 => A M k (E M k f)

theorem A_sub (M i : ℕ) (f g : Field M) :
    A M i (f-g)=A M i f-A M i g := by
  funext x; simp [A,Finset.sum_sub_distrib,sub_div]

theorem A_idempotent {M : ℕ} (hM:0 < M) (i : ℕ) (f : Field M) :
    A M i (A M i f)=A M i f := by
  funext x
  have hm : (M:ℝ)≠0 := by positivity
  unfold A
  simp_rw [Function.update_idem]
  rw [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
  field_simp

theorem A_comm (M i j : ℕ) (f : Field M) :
    A M i (A M j f)=A M j (A M i f) := by
  by_cases hij:i=j
  · subst j; rfl
  funext x
  unfold A
  simp_rw [←Finset.sum_div]
  rw [Finset.sum_comm]
  congr 2
  apply Finset.sum_congr rfl
  intro c _
  apply Finset.sum_congr rfl
  intro b _
  rw [Function.update_comm hij]

theorem E_sub (M j : ℕ) (f g : Field M) :
    E M j (f-g)=E M j f-E M j g := by
  induction j with
  | zero => rfl
  | succ j ih => rw [E,ih,A_sub,E,E]

theorem A_E_comm (M i j : ℕ) (f : Field M) :
    A M i (E M j f)=E M j (A M i f) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [E,E,A_comm M i j,ih]

theorem A_absorb {M : ℕ} (hM : 0 < M) (i j : ℕ) (hi:i < j) (f : Field M) :
    A M i (E M j f)=E M j f := by
  induction j with
  | zero => omega
  | succ j ih =>
    by_cases hij:i=j
    · subst i; rw [E,A_idempotent hM]
    · rw [E,A_comm,ih (by omega)]

theorem E_absorb_le {M : ℕ} (hM:0 < M) (i j : ℕ) (hij:i ≤ j) (f : Field M) :
    E M i (E M j f)=E M j f := by
  induction i with
  | zero => rfl
  | succ i ih => rw [E,ih (by omega),A_absorb hM i j (by omega)]

theorem E_comm (M i j : ℕ) (f : Field M) :
    E M i (E M j f)=E M j (E M i f) := by
  induction i with
  | zero => rfl
  | succ i ih => rw [E,ih,A_E_comm,E]

theorem E_comp_max {M : ℕ} (hM:0 < M) (i j : ℕ) (f : Field M) :
    E M i (E M j f)=E M (max i j) f := by
  by_cases hij:i ≤ j
  · rw [max_eq_right hij,E_absorb_le hM i j hij]
  · rw [max_eq_left (by omega : j ≤ i),E_comm,E_absorb_le hM j i (by omega)]

def D (M j : ℕ) (f : Field M) : Field M := E M j f-E M (j+1) f

theorem E_D_low {M : ℕ} (hM:0 < M) (i j : ℕ) (hij:i ≤ j) (f : Field M) :
    E M i (D M j f)=D M j f := by
  unfold D
  rw [E_sub,E_absorb_le hM _ _ hij,E_absorb_le hM _ _ (by omega)]

theorem E_D_high {M : ℕ} (hM:0 < M) (i j : ℕ) (hij:j < i) (f : Field M) :
    E M i (D M j f)=0 := by
  unfold D
  rw [E_sub,E_comp_max hM,E_comp_max hM,max_eq_left (by omega : j ≤ i),
    max_eq_left (by omega : j+1 ≤ i),sub_self]

def S (M j : ℕ) (f : Field M) (x : Config M) : ℝ :=
    (∑ c∈univ.erase (x j), E M j f (Function.update x j c))/((M:ℝ)-1)

theorem sphere_identity {M : ℕ} (hM:1 < M) (j : ℕ) (f : Field M) (x : Config M) :
    S M j f x=((M:ℝ)*E M (j+1) f x-E M j f x)/((M:ℝ)-1) := by
  have hm : (M:ℝ)≠0 := by exact_mod_cast (show M≠0 by omega)
  unfold S
  change _ = ((M:ℝ)*((∑ c:Fin M,E M j f (Function.update x j c))/(M:ℝ))-E M j f x)/((M:ℝ)-1)
  have hs := Finset.sum_erase_add (f:=fun c:Fin M=>E M j f (Function.update x j c))
    univ (mem_univ (x j))
  simp only [Function.update_eq_self] at hs
  rw [mul_div_cancel₀ _ hm,←hs]
  ring

theorem sphere_D_before {M : ℕ} (hM:1 < M) (i j : ℕ) (hi:i < j) (f : Field M) :
    S M i (D M j f)=D M j f := by
  funext x
  rw [sphere_identity hM,E_D_low (by omega) _ _ (by omega),E_D_low (by omega) _ _ (by omega)]
  have hm : (M:ℝ)-1≠0 := by exact sub_ne_zero.mpr (by exact_mod_cast (show M≠1 by omega))
  field_simp

theorem sphere_D_at {M : ℕ} (hM:1 < M) (j : ℕ) (f : Field M) :
    S M j (D M j f) = -(1/((M:ℝ)-1)) • D M j f := by
  funext x
  rw [sphere_identity hM,E_D_high (by omega) _ _ (by omega),E_D_low (by omega) _ _ (by omega)]
  simp [div_eq_mul_inv]
  ring

theorem sphere_D_after {M : ℕ} (hM:1 < M) (i j : ℕ) (hi:j < i) (f : Field M) :
    S M i (D M j f)=0 := by
  funext x
  rw [sphere_identity hM,E_D_high (by omega) _ _ (by omega),E_D_high (by omega) _ _ hi]
  simp

def delta {M : ℕ} (z : Config M) : Field M := fun x=>if x=z then 1 else 0

def sameTail {M : ℕ} (j : ℕ) (x z : Config M) : Prop :=
  ∀ i, j ≤ i→x i=z i

theorem update_tail_iff {M : ℕ} (j : ℕ) (x z : Config M) (c : Fin M) :
    sameTail j (Function.update x j c) z ↔ c=z j ∧ sameTail (j+1) x z := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · simpa using h j le_rfl
    · intro i hi
      have hij : i≠j := by omega
      simpa [Function.update_of_ne hij] using h i (by omega)
  · rintro ⟨hc,ht⟩ i hi
    by_cases hij:i=j
    · subst i; simpa using hc
    · simpa [Function.update_of_ne hij] using ht i (by omega)

theorem E_delta {M : ℕ} (_hM:0 < M) (j : ℕ) (x z : Config M) :
    E M j (delta z) x = if sameTail j x z then ((M:ℝ)⁻¹)^j else 0 := by
  induction j generalizing x with
  | zero =>
    have he : sameTail 0 x z ↔ x=z := by
      constructor
      · intro h; funext i; exact h i (Nat.zero_le _)
      · rintro rfl i _; rfl
    simp [E,delta,he]
  | succ j ih =>
    rw [E,A]
    simp_rw [ih,update_tail_iff]
    by_cases h:sameTail (j+1) x z
    · simp [h,pow_succ,div_eq_mul_inv]
    · simp [h]

theorem E_delta_diagonal {M : ℕ} (hM:0 < M) (j : ℕ) (x : Config M) :
    E M j (delta x) x=((M:ℝ)⁻¹)^j := by
  rw [E_delta hM]
  simp [sameTail]

theorem D_delta_diagonal {M : ℕ} (hM:0 < M) (j : ℕ) (x : Config M) :
    D M j (delta x) x=(1-(M:ℝ)⁻¹)*((M:ℝ)⁻¹)^j := by
  simp only [D,Pi.sub_apply,E_delta_diagonal hM,pow_succ]
  ring

theorem D_idempotent {M : ℕ} (hM:0 < M) (j : ℕ) (f : Field M) :
    D M j (D M j f)=D M j f := by
  unfold D at ⊢
  change E M j (D M j f)-E M (j+1) (D M j f)=D M j f
  rw [E_D_low hM _ _ le_rfl,E_D_high hM _ _ (by omega),sub_zero]

theorem D_orthogonal {M : ℕ} (hM : 0 < M) (i j : ℕ) (hij : i≠j) (f : Field M) :
    D M i (D M j f)=0 := by
  change E M i (D M j f)-E M (i+1) (D M j f)=0
  by_cases h:i < j
  · rw [E_D_low hM _ _ h.le,E_D_low hM _ _ (by omega),sub_self]
  · rw [E_D_high hM _ _ (by omega),E_D_high hM _ _ (by omega),sub_self]

-- Rates r_i correspond to selecting hierarchical distance i+1.
def negGen (M n : ℕ) (r : ℕ→ℝ) (f : Field M) (x : Config M) : ℝ :=
    ∑ i∈range n,r i*(f x-S M i f x)

def lambda (M n j : ℕ) (r : ℕ→ℝ) : ℝ :=
  (M:ℝ)/((M:ℝ)-1)*r j+∑ i∈Ico (j+1) n,r i

theorem gen_eigen {M : ℕ} (hM:1 < M) (n j : ℕ) (hj:j < n)
    (r : ℕ→ℝ) (f : Field M) (x : Config M) :
    negGen M n r (D M j f) x=lambda M n j r*D M j f x := by
  let d := D M j f x
  let v := fun i=>r i*(D M j f x-S M i (D M j f) x)
  have hS : (∑ i∈range n,v i)=(∑ i∈range (j+1),v i)+∑ i∈Ico (j+1) n,v i := by
    rw [Finset.sum_range_add_sum_Ico _ (by omega : j+1 ≤ n)]
  have hfirst : (∑ i∈range (j+1),v i)=((M:ℝ)/((M:ℝ)-1))*r j*d := by
    rw [Finset.sum_eq_single j]
    · unfold v d
      rw [sphere_D_at hM]
      simp only [Pi.smul_apply,smul_eq_mul]
      have hm : (M:ℝ)-1≠0 := by exact sub_ne_zero.mpr (by exact_mod_cast (show M≠1 by omega))
      field_simp
      ring
    · intro i hi hne
      unfold v
      have hil : i < j := by have := mem_range.mp hi; omega
      rw [sphere_D_before hM _ _ hil,sub_self,mul_zero]
    · simp
  have htail : (∑ i∈Ico (j+1) n,v i)=(∑ i∈Ico (j+1) n,r i)*d := by
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i hi
    have hil : j < i := by have := (mem_Ico.mp hi).1; omega
    unfold v d
    rw [sphere_D_after hM _ _ hil]
    simp
  change (∑ i∈range n,v i)=_ 
  rw [hS,hfirst,htail,lambda,add_mul]

def lambdaInf (M j : ℕ) (r : ℕ→ℝ) : ℝ :=
  (M:ℝ)/((M:ℝ)-1)*r j+∑' i,r (i+(j+1))

def negGenInf (M : ℕ) (r : ℕ→ℝ) (f : Field M) (x : Config M) : ℝ :=
  ∑' i,r i*(f x-S M i f x)

theorem infinite_gen_eigen {M : ℕ} (hM:1 < M) (j : ℕ)
    (r : ℕ→ℝ) (hr : Summable r) (f : Field M) (x : Config M) :
    Summable (fun i=>r i*(D M j f x-S M i (D M j f) x)) ∧
    negGenInf M r (D M j f) x=lambdaInf M j r*D M j f x := by
  let v := fun i=>r i*(D M j f x-S M i (D M j f) x)
  have htail (i : ℕ) : v (i+(j+1))=r (i+(j+1))*D M j f x := by
    unfold v
    rw [sphere_D_after hM _ _ (by omega)]
    simp
  have hs : Summable (fun i=>v (i+(j+1))) := by
    simp_rw [htail]
    exact ((summable_nat_add_iff (j+1)).2 hr).mul_right _
  have hs' : Summable v := (summable_nat_add_iff (j+1)).1 hs
  refine ⟨hs',?_⟩
  change (∑' i,v i)=_
  rw [←hs'.sum_add_tsum_nat_add (j+1)]
  simp_rw [htail]
  rw [tsum_mul_right]
  have hfinite := gen_eigen hM (j+1) j (by omega) r f x
  change (∑ i∈range (j+1),v i)=_ at hfinite
  rw [lambda,Finset.Ico_self,Finset.sum_empty,add_zero] at hfinite
  rw [hfinite,lambdaInf,add_mul]

-- Finite deviations from a fixed baseline are the actual hierarchical group carrier
-- (after identifying its cyclic alphabet with Fin M and zero with base).
def finiteDeviation {M : ℕ} (base : Fin M) (x : Config M) : Prop :=
  {i:ℕ | x i≠base}.Finite

theorem finiteDev_update {M : ℕ} (base : Fin M) (x : Config M)
    (hx : finiteDeviation base x) (i : ℕ) (c : Fin M) :
    finiteDeviation base (Function.update x i c) := by
  unfold finiteDeviation at hx ⊢
  apply (hx.insert i).subset
  intro j hj
  by_cases hji:j=i
  · exact Set.mem_insert_iff.mpr (Or.inl hji)
  · exact Set.mem_insert_iff.mpr (Or.inr (by simpa [Set.mem_setOf_eq,Function.update_of_ne hji] using hj))

theorem A_finiteDev_congr {M : ℕ} (base : Fin M) (i : ℕ) (f g : Field M)
    (he : ∀ x,finiteDeviation base x→f x=g x)
    (x : Config M) (hx : finiteDeviation base x) :
    A M i f x=A M i g x := by
  unfold A
  congr 1
  apply Finset.sum_congr rfl
  intro c _
  exact he _ (finiteDev_update base x hx i c)

theorem E_finiteDev_congr {M : ℕ} (base : Fin M) (j : ℕ) (f g : Field M)
    (he : ∀ x,finiteDeviation base x→f x=g x)
    (x : Config M) (hx : finiteDeviation base x) :
    E M j f x=E M j g x := by
  induction j generalizing x with
  | zero => exact he x hx
  | succ j ih =>
    rw [E,E]
    exact A_finiteDev_congr base j _ _ ih x hx

theorem S_finiteDev_congr {M : ℕ} (base : Fin M) (j : ℕ) (f g : Field M)
    (he : ∀ x,finiteDeviation base x→f x=g x)
    (x : Config M) (hx : finiteDeviation base x) :
    S M j f x=S M j g x := by
  unfold S
  congr 1
  apply Finset.sum_congr rfl
  intro c _
  exact E_finiteDev_congr base j f g he _ (finiteDev_update base x hx j c)

#print axioms A_sub
#print axioms A_idempotent
#print axioms A_comm
#print axioms E_sub
#print axioms A_E_comm
#print axioms A_absorb
#print axioms E_absorb_le
#print axioms E_comm
#print axioms E_comp_max
#print axioms E_D_low
#print axioms E_D_high
#print axioms sphere_identity
#print axioms sphere_D_before
#print axioms sphere_D_at
#print axioms sphere_D_after
#print axioms update_tail_iff
#print axioms E_delta
#print axioms E_delta_diagonal
#print axioms D_delta_diagonal
#print axioms D_idempotent
#print axioms D_orthogonal
#print axioms gen_eigen
#print axioms infinite_gen_eigen
#print axioms finiteDev_update
#print axioms A_finiteDev_congr
#print axioms E_finiteDev_congr
#print axioms S_finiteDev_congr

end
end HierarchicalProjection