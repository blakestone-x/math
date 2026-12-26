import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
open scoped BigOperators
namespace FHWParity
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unnecessarySimpa false
set_option linter.unusedSectionVars false
variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

def affine (a b : F) (ha : a≠0) : Equiv.Perm F where
  toFun x := a*x+b
  invFun y := (y-b)/a
  left_inv x := by field_simp; ring
  right_inv y := by field_simp; ring

theorem affine_apply (a b : F) (ha : a≠0) (x : F) : affine a b ha x=a*x+b := rfl

theorem odd_card_mul_half (hF : ringChar F≠2) :
    Fintype.card F*(Fintype.card F-1)/2=Fintype.card F*(Fintype.card F/2) := by
  have hh := FiniteField.odd_card_of_char_ne_two (F:=F) hF
  have he : Fintype.card F-1=2*(Fintype.card F/2) := by omega
  rw [he,← Nat.mul_assoc,Nat.mul_comm (Fintype.card F) 2,Nat.mul_assoc,Nat.mul_div_cancel_left _ (by decide)]
  
theorem affine_sign_field (hF : ringChar F≠2) (a b : F) (ha : a≠0) :
    (((Equiv.Perm.sign (affine a b ha):ℤ):F))=a^(Fintype.card F/2) := by
  classical
  let e : Fin (Fintype.card F) ≃ F := (Fintype.equivFin F).symm
  let σ : Equiv.Perm (Fin (Fintype.card F)) := (e.trans (affine a b ha)).trans e.symm
  let V := Matrix.vandermonde (fun i => e i)
  have hV : V.det≠0 := Matrix.det_vandermonde_ne_zero_iff.mpr e.injective
  have hsign : Equiv.Perm.sign σ=Equiv.Perm.sign (affine a b ha) :=
    Equiv.Perm.sign_trans_trans_symm _ _
  have hM : V.submatrix σ id = Matrix.vandermonde (fun i => a*e i+b) := by
    ext i j
    simp [V,σ,Matrix.vandermonde_apply,affine_apply]
  have hd := Matrix.det_permute σ V
  rw [hM,Matrix.det_vandermonde_add,hsign] at hd
  have he : Matrix.vandermonde (fun i => a*e i)=Matrix.of (fun i j : Fin (Fintype.card F) => a^(j:ℕ)*V i j) := by
    ext i j
    simp [Matrix.vandermonde_apply,V,mul_pow]
  rw [he,Matrix.det_mul_row] at hd
  have hprod : (∏ j : Fin (Fintype.card F),a^(j:ℕ)) =
      a^(Fintype.card F*(Fintype.card F-1)/2) := by
    rw [Finset.prod_pow_eq_pow_sum,Fin.sum_univ_eq_sum_range (fun i : ℕ => i),Finset.sum_range_id]
  rw [hprod,odd_card_mul_half hF,pow_mul,FiniteField.pow_card] at hd
  exact (mul_right_cancel₀ hV hd).symm

theorem affine_sign (hF : ringChar F≠2) (a b : F) (ha : a≠0) :
    (Equiv.Perm.sign (affine a b ha):ℤ)=quadraticChar F a := by
  have hh := affine_sign_field hF a b ha
  rw [← quadraticChar_eq_pow_of_char_ne_two' hF] at hh
  rcases Int.units_eq_one_or (Equiv.Perm.sign (affine a b ha)) with hs|hs <;>
    rcases quadraticChar_dichotomy ha with hq|hq <;>
    rw [hs,hq] at hh ⊢ <;> simp at *
  all_goals first | exact False.elim ((Ring.neg_one_ne_one_of_char_ne_two hF) hh) | exact False.elim ((Ring.neg_one_ne_one_of_char_ne_two hF) hh.symm)

def pairProjection (a b : F) (hab : a≠b) : Equiv.Perm (F×F) :=
  (Equiv.prodCongrLeft (fun y : F => affine 1 (a*y) one_ne_zero)).trans
    (Equiv.prodCongrRight (fun x : F => affine (b-a) x (sub_ne_zero.mpr hab.symm)))

theorem pairProjection_apply (a b : F) (hab : a≠b) (z : F×F) :
    pairProjection a b hab z=(z.1+a*z.2,z.1+b*z.2) := by
  rcases z with ⟨x,y⟩
  simp [pairProjection,Equiv.prodCongrLeft_apply,Equiv.prodCongrRight_apply,affine_apply]
  ring

theorem pairProjection_sign (hF : ringChar F≠2) (a b : F) (hab : a≠b) :
    (Equiv.Perm.sign (pairProjection a b hab):ℤ)=quadraticChar F (b-a) := by
  unfold pairProjection
  rw [Equiv.Perm.sign_trans,Equiv.Perm.sign_prodCongrLeft,Equiv.Perm.sign_prodCongrRight]
  push_cast
  rw [show (∏ y : F,(Equiv.Perm.sign (affine 1 (a*y) one_ne_zero):ℤ))=1 by
    simp_rw [affine_sign hF, map_one]
    simp]
  simp_rw [affine_sign hF]
  rw [Finset.prod_const,Finset.card_univ,mul_one]
  have ho : Odd (Fintype.card F) := Nat.odd_iff.mpr (FiniteField.odd_card_of_char_ne_two hF)
  rcases quadraticChar_dichotomy (sub_ne_zero.mpr hab.symm) with hh|hh
  · rw [hh,one_pow]
  · rw [hh,ho.neg_one_pow]

/-- Actual array on finite-field square with pairwise bijective projections. -/
def OA (A : (F×F)→Fin k→F) : Prop :=
    ∀ i j : Fin k,i≠j→Function.Bijective (fun x => (A x i,A x j))

def slopeArray {k : ℕ} (a : Fin k→F) : (F×F)→Fin k→F :=
    fun z i => z.1+a i*z.2

theorem slopeArray_OA {k : ℕ} (a : Fin k→F) (ha : Function.Injective a) :
    OA (slopeArray a) := by
  intro i j hij
  have hab : a i≠a j := fun h => hij (ha h)
  have he : (fun x => (slopeArray a x i,slopeArray a x j))=pairProjection (a i) (a j) hab :=
    funext (fun x => (pairProjection_apply _ _ hab x).symm)
  rw [he]
  exact (pairProjection _ _ hab).bijective

def Extension (F : Type*) [Field F] [Fintype F] [DecidableEq F] (k : ℕ) : Prop :=
    ∀ m<k,∀ a : Fin m→F,Function.Injective a →
      ∀ eps : Fin m→ℤ,(∀ i,eps i=1 ∨ eps i = -1) →
        ∃ x : F,(∀ i,x≠a i) ∧ ∀ i,quadraticChar F (x-a i)=eps i

/-- The exact ordered-sign realization from the credited Paley extension
property, including primes with nonsymmetric quadratic-character difference. -/
theorem ordered_patterns {k : ℕ} (h : Extension F k) (eps : Fin k→Fin k→ℤ)
    (he : ∀ i j,i<j→eps i j=1 ∨ eps i j = -1) :
    ∃ a : Fin k→F,Function.Injective a ∧
      ∀ i j,i<j→quadraticChar F (a j-a i)=eps i j := by
  have hh : ∀ m≤k,∀ eps : Fin m→Fin m→ℤ,
      (∀ i j,i<j→eps i j=1 ∨ eps i j = -1) →
      ∃ a : Fin m→F,Function.Injective a ∧ ∀ i j,i<j→quadraticChar F (a j-a i)=eps i j := by
    intro m
    induction m with
    | zero =>
      intro hm eps he
      exact ⟨Fin.elim0,fun i => Fin.elim0 i,fun i => Fin.elim0 i⟩
    | succ m ih =>
      intro hm eps he
      have hle : m≤k := by omega
      obtain ⟨a,ha,hs⟩ := ih hle (fun i j => eps i.castSucc j.castSucc)
        (fun i j hij => he _ _ (by exact hij))
      obtain ⟨x,hx,hxs⟩ := h m (by omega) a ha (fun i => eps i.castSucc (Fin.last m))
        (fun i => he _ _ (Fin.castSucc_lt_last i))
      let b : Fin (m+1)→F := Fin.snoc a x
      have hbi : ∀ i : Fin m,b i.castSucc=a i := by simp [b]
      have hbl : b (Fin.last m)=x := by simp [b]
      refine ⟨b,?_,?_⟩
      · intro i j
        refine Fin.lastCases ?_ (fun i => ?_) i <;> refine Fin.lastCases ?_ (fun j => ?_) j <;> intro hij
        · rfl
        · rw [hbl,hbi] at hij
          exact False.elim (hx j hij)
        · rw [hbi,hbl] at hij
          exact False.elim (hx i hij.symm)
        · rw [hbi,hbi] at hij
          exact congrArg Fin.castSucc (ha hij)
      · intro i j
        refine Fin.lastCases ?_ (fun i => ?_) i
        · intro hij
          exact False.elim (not_lt_of_ge (Fin.le_last j) hij)
        · refine Fin.lastCases ?_ (fun j => ?_) j <;> intro hij
          · rw [hbl,hbi]
            exact hxs i
          · rw [hbi,hbi]
            exact hs i j hij
  exact hh k le_rfl eps he

theorem actual_prime_order_parity {k : ℕ} (hF : ringChar F≠2) (h : Extension F k)
    (eps : Fin k→Fin k→ℤ) (he : ∀ i j,i<j→eps i j=1 ∨ eps i j = -1) :
    ∃ a : Fin k→F,∃ ha : Function.Injective a,OA (slopeArray a) ∧
      ∀ i j (hij : i<j),
        (Equiv.Perm.sign (pairProjection (a i) (a j) (fun h => hij.ne (ha h))):ℤ)=eps i j := by
  obtain ⟨a,ha,hs⟩ := ordered_patterns h eps he
  exact ⟨a,ha,slopeArray_OA a ha,fun i j hij => (pairProjection_sign hF _ _ (fun h => hij.ne (ha h))).trans (hs i j hij)⟩

/-- The credited classical Weil bound, applied only to products of distinct
linear factors. This exact deep theorem is an explicit premise here. -/
def WeilBound (F : Type*) [Field F] [Fintype F] [DecidableEq F] : Prop :=
  ∀ (m : ℕ) (a : Fin m→F),Function.Injective a →
    ∀ T : Finset (Fin m),T.Nonempty →
      |∑ x : F,∏ i∈T,(quadraticChar F (x-a i):ℝ)| ≤
        ((T.card:ℝ)-1)*Real.sqrt (Fintype.card F)

theorem char_range (x : F) : quadraticChar F x=0 ∨ quadraticChar F x=1 ∨ quadraticChar F x = -1 := by
  by_cases hx : x=0
  · left
    simp [hx]
  · exact Or.inr (quadraticChar_dichotomy hx)

theorem sign_factor_bounds (e : ℤ) (he : e=1 ∨ e = -1) (x : F) :
    0≤(1+(e:ℝ)*(quadraticChar F x:ℝ)) ∧ 1+(e:ℝ)*(quadraticChar F x:ℝ)≤2 := by
  rcases he with he|he <;> rcases char_range x with hh|hh|hh <;> norm_num [he,hh]

theorem sign_prod_abs {m : ℕ} (eps : Fin m→ℤ) (he : ∀ i,eps i=1 ∨ eps i = -1)
    (T : Finset (Fin m)) : |∏ i∈T,(eps i:ℝ)|=1 := by
  rw [Finset.abs_prod]
  have hh : ∀ i,|(eps i:ℝ)|=1 := fun i => (he i).elim (fun h => by simp [h]) (fun h => by simp [h])
  simp [hh]

theorem character_extension_count (weil : WeilBound F) {m : ℕ} (a : Fin m→F)
    (ha : Function.Injective a) (eps : Fin m→ℤ) (he : ∀ i,eps i=1 ∨ eps i = -1)
    (hbig : (Fintype.card F:ℝ)>2^m*((m:ℝ)*Real.sqrt (Fintype.card F)+m)) :
    ∃ x : F,(∀ i,x≠a i) ∧ ∀ i,quadraticChar F (x-a i)=eps i := by
  classical
  let Q := (Fintype.card F:ℝ)
  let W : F→ℝ := fun x => ∏ i : Fin m,(1+(eps i:ℝ)*(quadraticChar F (x-a i):ℝ))
  let U : Finset (Finset (Fin m)) := Finset.univ.powerset
  let E : Finset F := Finset.univ.image a
  have hW : ∀ x,0≤W x ∧ W x≤2^m := by
    intro x
    constructor
    · exact Finset.prod_nonneg (fun i _ => (sign_factor_bounds (eps i) (he i) (x-a i)).1)
    · calc
        W x ≤ ∏ i : Fin m,(2:ℝ) := Finset.prod_le_prod
          (fun i _ => (sign_factor_bounds (eps i) (he i) (x-a i)).1)
          (fun i _ => (sign_factor_bounds (eps i) (he i) (x-a i)).2)
        _ = 2^m := by simp
  let C : Finset (Fin m)→ℝ := fun T => (∏ i∈T,(eps i:ℝ)) *
    ∑ x : F,∏ i∈T,(quadraticChar F (x-a i):ℝ)
  have hsum : ∑ x : F,W x=∑ T∈U,C T := by
    unfold W U C
    simp_rw [Finset.prod_one_add]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro T hT
    simp_rw [Finset.prod_mul_distrib,Finset.mul_sum]
  have hC0 : C ∅=Q := by simp [C,Q]
  have hC : ∀ T∈U.erase ∅,-(m:ℝ)*Real.sqrt Q≤C T := by
    intro T hT
    have hn : T.Nonempty := Finset.nonempty_iff_ne_empty.mpr (Finset.mem_erase.mp hT).1
    have hh := weil m a ha T hn
    have hcard : T.card≤m := by simpa using Finset.card_le_univ T
    have hcard' : (T.card:ℝ)-1≤m := by exact_mod_cast (show (T.card:ℤ)-1≤m by omega)
    have hsqrt : 0≤Real.sqrt Q := Real.sqrt_nonneg Q
    have hbound : |C T|≤(m:ℝ)*Real.sqrt Q := by
      unfold C
      rw [abs_mul,sign_prod_abs eps he,one_mul]
      exact hh.trans (mul_le_mul_of_nonneg_right hcard' hsqrt)
    linarith [neg_abs_le (C T)]
  have hU : (∅ : Finset (Fin m))∈U := by simp [U]
  have hsum_split := Finset.sum_erase_add _ C hU
  have hCsum : (∑ T∈U.erase ∅, -(m:ℝ)*Real.sqrt Q) ≤ ∑ T∈U.erase ∅, C T :=
    Finset.sum_le_sum hC
  have hUcard : (U.erase ∅).card≤2^m := by
    have hh : (U.erase (∅ : Finset (Fin m))).card ≤ U.card := Finset.card_erase_le
    simpa [U,Finset.card_powerset] using hh
  have hcardR : ((U.erase ∅).card:ℝ)≤2^m := by exact_mod_cast hUcard
  have hlower : Q-2^m*(m:ℝ)*Real.sqrt Q≤∑ x : F,W x := by
    rw [hsum,← hsum_split,hC0]
    simp only [Finset.sum_const,nsmul_eq_mul] at hCsum
    have hh := mul_le_mul_of_nonneg_right hcardR (show 0≤(m:ℝ)*Real.sqrt Q by positivity)
    nlinarith
  by_contra! hno
  have hzero : ∀ x ∉ E,W x=0 := by
    intro x hx
    have hne : ∀ i,x≠a i := by
      intro i heq
      exact hx (Finset.mem_image.mpr ⟨i,Finset.mem_univ _,heq.symm⟩)
    obtain ⟨i,hi⟩ := hno x hne
    have hχ := quadraticChar_dichotomy (sub_ne_zero.mpr (hne i))
    have he0 : 1+(eps i:ℝ)*(quadraticChar F (x-a i):ℝ)=0 := by
      rcases he i with h|h <;> rcases hχ with hc|hc <;> simp_all
    unfold W
    exact Finset.prod_eq_zero (Finset.mem_univ i) he0
  have hupper : (∑ x : F,W x)≤2^m*(m:ℝ) := by
    rw [← Finset.sum_subset (Finset.subset_univ E) (fun x _ hx => hzero x hx)]
    calc
      (∑ x∈E,W x)≤∑ x∈E,(2:ℝ)^m := Finset.sum_le_sum (fun x _ => (hW x).2)
      _ ≤ 2^m*(m:ℝ) := by
        have hc : E.card≤m := by simpa [E] using (Finset.card_image_le (s:=Finset.univ) (f:=a))
        simp only [Finset.sum_const,nsmul_eq_mul]
        have hc' : (E.card:ℝ)≤m := by exact_mod_cast hc
        rw [mul_comm (E.card:ℝ)]
        exact mul_le_mul_of_nonneg_left hc' (by positivity)
  change Q>2^m*((m:ℝ)*Real.sqrt Q+m) at hbig
  nlinarith

theorem extension_from_weil (weil : WeilBound F) {k : ℕ}
    (hbig : (Fintype.card F:ℝ)>(k:ℝ)^2*4^k) :
    Extension F k := by
  intro m hm a ha eps he
  let Q := (Fintype.card F:ℝ)
  have hQ : 0≤Q := by positivity
  have hs := Real.sq_sqrt hQ
  have hpow : (4:ℝ)^k=(2^k)^2 := by
    rw [pow_two,← mul_pow]
    norm_num
  have hks : (k:ℝ)*2^k < Real.sqrt Q := by
    by_contra! hbad
    have hh := sq_le_sq' (show -((k:ℝ)*2^k)≤Real.sqrt Q by nlinarith [Real.sqrt_nonneg Q,show 0≤(k:ℝ)*2^k by positivity]) hbad
    rw [mul_pow,← hpow,hs] at hh
    exact (not_le_of_gt hbig) hh
  have hsqrt1 : 1≤Real.sqrt Q := by
    have hk : (1:ℝ)≤k := by exact_mod_cast (show 1≤k by omega)
    have hp : (1:ℝ)≤2^k := one_le_pow₀ (by norm_num)
    have hh := mul_le_mul hk hp (by positivity) (by positivity)
    linarith
  have hpowm : (2:ℝ)^(m+1)≤2^k := pow_le_pow_right₀ (by norm_num) (by omega)
  have hm' : (m:ℝ)≤k := by exact_mod_cast hm.le
  have hmul := mul_le_mul hm' hpowm (by positivity) (by positivity)
  rw [pow_succ] at hmul
  have hpos : 0<Real.sqrt Q := by linarith
  have hstrict := mul_lt_mul_of_pos_right hks hpos
  have hh := mul_le_mul_of_nonneg_right hmul hpos.le
  have hh2 := mul_le_mul_of_nonneg_left hsqrt1 (show 0≤(2:ℝ)^m*m by positivity)
  apply character_extension_count weil a ha eps he
  change Q>2^m*((m:ℝ)*Real.sqrt Q+m)
  nlinarith

theorem actual_parity_from_weil {k : ℕ} (hF : ringChar F≠2) (weil : WeilBound F)
    (hbig : (Fintype.card F:ℝ)>(k:ℝ)^2*4^k)
    (eps : Fin k→Fin k→ℤ) (he : ∀ i j,i<j→eps i j=1 ∨ eps i j = -1) :
    ∃ a : Fin k→F,∃ ha : Function.Injective a,OA (slopeArray a) ∧
      ∀ i j (hij : i<j), (Equiv.Perm.sign (pairProjection (a i) (a j) (fun h => hij.ne (ha h))):ℤ)=eps i j :=
  actual_prime_order_parity hF (extension_from_weil weil hbig) eps he

def pairSign {k : ℕ} (a : Fin k→F) (ha : Function.Injective a) (i j : Fin k) : ℤ :=
  if h : i≠j then Equiv.Perm.sign (pairProjection (a i) (a j) (fun he => h (ha he))) else 1

theorem pairSign_eq_char {k : ℕ} (hF : ringChar F≠2) (a : Fin k→F)
    (ha : Function.Injective a) {i j : Fin k} (hij : i≠j) :
    pairSign a ha i j=quadraticChar F (a j-a i) := by
  rw [pairSign,dif_pos hij,pairProjection_sign hF]

def PlausiblePairs (F : Type*) [Field F] [Fintype F] [DecidableEq F] {k : ℕ}
    (eps : Fin k→Fin k→ℤ) : Prop :=
  (∀ i j,i<j→eps i j=1 ∨ eps i j = -1) ∧
  ∀ i j,i<j→eps j i=quadraticChar F (-1)*eps i j

theorem all_plausible_pairs_from_weil {k : ℕ} (hF : ringChar F≠2) (weil : WeilBound F)
    (hbig : (Fintype.card F:ℝ)>(k:ℝ)^2*4^k)
    (eps : Fin k→Fin k→ℤ) (he : PlausiblePairs F eps) :
    ∃ a : Fin k→F,∃ ha : Function.Injective a,OA (slopeArray a) ∧
      ∀ i j,i≠j→pairSign a ha i j=eps i j := by
  obtain ⟨a,ha,hoa,hs⟩ := actual_parity_from_weil hF weil hbig eps he.1
  refine ⟨a,ha,hoa,fun i j hij => ?_⟩
  rcases lt_or_gt_of_ne hij with h|h
  · rw [pairSign,dif_pos hij]
    exact hs i j h
  · rw [pairSign_eq_char hF a ha hij,he.2 j i h]
    rw [← hs j i h,pairProjection_sign hF,← map_mul]
    congr 1
    ring

/-- Source τ-parity, expressed in signs instead of F₂ bits. Multiplication
of signs corresponds to addition of parity bits. -/
def Tau (eps : Fin k→Fin k→ℤ) (c i j : Fin k) : ℤ := eps c i*eps c j

theorem all_plausible_tau_from_weil {k : ℕ} (hF : ringChar F≠2) (weil : WeilBound F)
    (hbig : (Fintype.card F:ℝ)>(k:ℝ)^2*4^k)
    (eps : Fin k→Fin k→ℤ) (he : PlausiblePairs F eps) :
    ∃ a : Fin k→F,∃ ha : Function.Injective a,OA (slopeArray a) ∧
      ∀ c i j,c≠i→c≠j→i≠j→Tau (pairSign a ha) c i j=Tau eps c i j := by
  obtain ⟨a,ha,hoa,hs⟩ := all_plausible_pairs_from_weil hF weil hbig eps he
  exact ⟨a,ha,hoa,fun c i j hci hcj _ => by unfold Tau; rw [hs c i hci,hs c j hcj]⟩

theorem reverse_sign_source (hF : ringChar F≠2) :
    quadraticChar F (-1)=(-1:ℤ)^(Nat.choose (Fintype.card F) 2) := by
  rw [quadraticChar_neg_one hF,ZMod.χ₄_eq_neg_one_pow (FiniteField.odd_card_of_char_ne_two hF),
    Nat.choose_two_right,odd_card_mul_half hF,mul_comm,pow_mul]
  have ho : Odd (Fintype.card F) := Nat.odd_iff.mpr (FiniteField.odd_card_of_char_ne_two hF)
  rcases Nat.even_or_odd (Fintype.card F/2) with h|h
  · rw [h.neg_one_pow,one_pow]
  · rw [h.neg_one_pow,ho.neg_one_pow]

theorem sign_reorder_tau {k : ℕ} (a : Fin k→F) (ha : Function.Injective a)
    (ρ : Equiv.Perm (F×F)) (c i j : Fin k) (hci : c≠i) (hcj : c≠j) :
    (Equiv.Perm.sign (ρ.trans (pairProjection (a c) (a i) (fun h => hci (ha h)))):ℤ) *
    (Equiv.Perm.sign (ρ.trans (pairProjection (a c) (a j) (fun h => hcj (ha h)))):ℤ) =
    Tau (pairSign a ha) c i j := by
  unfold Tau
  rw [pairSign,dif_pos hci,pairSign,dif_pos hcj,Equiv.Perm.sign_trans,Equiv.Perm.sign_trans]
  push_cast
  rcases Int.units_eq_one_or (Equiv.Perm.sign ρ) with h|h <;> simp [h]

theorem all_plausible_source_tau_from_weil {k : ℕ} (hF : ringChar F≠2) (weil : WeilBound F)
    (hbig : (Fintype.card F:ℝ)>(k:ℝ)^2*4^k)
    (eps : Fin k→Fin k→ℤ)
    (he : ∀ i j,i<j→eps i j=1 ∨ eps i j = -1)
    (hr : ∀ i j,i<j→eps j i=(-1:ℤ)^(Nat.choose (Fintype.card F) 2)*eps i j) :
    ∃ a : Fin k→F,∃ ha : Function.Injective a,OA (slopeArray a) ∧
      ∀ c i j,c≠i→c≠j→i≠j→Tau (pairSign a ha) c i j=Tau eps c i j := by
  apply all_plausible_tau_from_weil hF weil hbig eps
  exact ⟨he,fun i j hij => by rw [reverse_sign_source hF]; exact hr i j hij⟩

end
end FHWParity





#print axioms FHWParity.affine_apply
#print axioms FHWParity.odd_card_mul_half
#print axioms FHWParity.affine_sign_field
#print axioms FHWParity.affine_sign
#print axioms FHWParity.pairProjection_apply
#print axioms FHWParity.pairProjection_sign
#print axioms FHWParity.slopeArray_OA
#print axioms FHWParity.ordered_patterns
#print axioms FHWParity.actual_prime_order_parity
#print axioms FHWParity.char_range
#print axioms FHWParity.sign_factor_bounds
#print axioms FHWParity.sign_prod_abs
#print axioms FHWParity.character_extension_count
#print axioms FHWParity.extension_from_weil
#print axioms FHWParity.actual_parity_from_weil
#print axioms FHWParity.pairSign_eq_char
#print axioms FHWParity.all_plausible_pairs_from_weil
#print axioms FHWParity.all_plausible_tau_from_weil
#print axioms FHWParity.reverse_sign_source
#print axioms FHWParity.sign_reorder_tau
#print axioms FHWParity.all_plausible_source_tau_from_weil
