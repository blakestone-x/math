import Mathlib
set_option linter.unusedVariables false
namespace ABP
variable {R : Type*} [CommRing R] [DecidableEq R]
abbrev Coeffs (R : Type*) := ℕ → R
def step (f : Coeffs R) : Coeffs R := fun i => if f 0=0 then f (i+1) else f (i+1)+f i
def residue : ℕ → Coeffs R → R
  | 0,f => f 0
  | n+1,f => residue n (step f)
lemma residue_iterate (n : ℕ) (f : Coeffs R) : residue n f=(step^[n] f) 0 := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [residue,ih,Function.iterate_succ_apply]
theorem residues_determine_prefix (n : ℕ) (f g : Coeffs R)
    (h : ∀ k < n, residue k f=residue k g) :
    ∀ k < n, f k=g k := by
  induction n generalizing f g with
  | zero => omega
  | succ n ih =>
    have h0 : f 0=g 0 := h 0 (by omega)
    have ht : ∀ k < n, step f k=step g k := by
      apply ih
      intro k hk
      exact h (k+1) (by omega)
    intro k hk
    induction k with
    | zero => exact h0
    | succ j hj =>
      have hh := ht j (by omega)
      have hprev := hj (by omega)
      unfold step at hh
      rw [h0] at hh
      split_ifs at hh with hz
      · exact hh
      · exact add_right_cancel (hh.trans (congrArg (fun x => g (j+1)+x) hprev.symm))
def slots (d : ℕ) (a : R) (v : Fin d → R) : Coeffs R :=
  fun i => if h:i < d then v ⟨i,h⟩ else if i=d then a else 0
def wordMap (d : ℕ) (a : R) (v : Fin d → R) : Fin d → R := fun i => residue i (slots d a v)
theorem wordMap_injective (d : ℕ) (a : R) : Function.Injective (wordMap d a) := by
  intro v w h
  have hh : ∀ k < d, residue k (slots d a v)=residue k (slots d a w) := by
    intro k hk
    exact congrFun h ⟨k,hk⟩
  funext i
  have h' := residues_determine_prefix d _ _ hh i i.isLt
  simpa [slots,i.isLt] using h'
theorem wordMap_bijective [Fintype R] (d : ℕ) (a : R) : Function.Bijective (wordMap d a) := by
  exact (Finite.injective_iff_bijective).mp (wordMap_injective d a)
def degreeTop (d : ℕ) (a : R) (f : Coeffs R) : Prop := f d=a ∧ ∀ i>d, f i=0
lemma slots_degreeTop (d : ℕ) (a : R) (v : Fin d → R) : degreeTop d a (slots d a v) := by
  refine ⟨by simp [slots], ?_⟩
  intro i hi
  simp [slots,show ¬i < d by omega,show i≠d by omega]
lemma zero_step_degreeTop (d : ℕ) (a : R) (ha : a≠0) (f : Coeffs R)
    (hf : degreeTop d a f) (h0 : f 0=0) :
    0 < d ∧ degreeTop (d-1) a (step f) := by
  have hd : 0 < d := by
    by_contra! h
    have he : d=0 := by omega
    have ht := hf.1
    rw [he,h0] at ht
    exact ha ht.symm
  refine ⟨hd, ?_, ?_⟩
  · simp [step,h0,show d-1+1=d by omega,hf.1]
  · intro i hi
    simp [step,h0,hf.2 (i+1) (by omega)]
lemma nonzero_step_degreeTop (d : ℕ) (a : R) (f : Coeffs R)
    (hf : degreeTop d a f) (h0 : f 0≠0) :
    degreeTop d a (step f) := by
  refine ⟨?_, ?_⟩
  · simp [step,h0,hf.1,hf.2 (d+1) (by omega)]
  · intro i hi
    simp [step,h0,hf.2 i hi,hf.2 (i+1) (by omega)]
def reverse (d : ℕ) (f : Coeffs R) : Coeffs R := fun i => if i ≤ d then f (d-i) else 0
def pascal (f : Coeffs R) : Coeffs R := fun i => f i + if i=0 then 0 else f (i-1)
lemma reverse_zero_step (d : ℕ) (a : R) (ha : a≠0) (f : Coeffs R)
    (hf : degreeTop d a f) (h0 : f 0=0) (i : ℕ) (hi : i ≤ d-1) :
    reverse (d-1) (step f) i=reverse d f i := by
  have hd := (zero_step_degreeTop d a ha f hf h0).1
  simp [reverse,hi,show i ≤ d by omega,step,h0,show d-1-i+1=d-i by omega]
lemma reverse_nonzero_step (d : ℕ) (a : R) (f : Coeffs R)
    (hf : degreeTop d a f) (h0 : f 0≠0) (i : ℕ) (hi : i ≤ d) :
    reverse d (step f) i=pascal (reverse d f) i := by
  unfold reverse pascal step
  simp only [if_pos hi,if_neg h0]
  by_cases hz : i=0
  · subst i
    simp [hf.2 (d+1) (by omega)]
  · have hh : i-1 ≤ d := by omega
    simp [hz,hh,show d-(i-1)=d-i+1 by omega,add_comm]
lemma pascal_prefix (d : ℕ) (f g : Coeffs R) (h : ∀ i ≤ d, f i=g i) :
    ∀ i ≤ d, pascal f i=pascal g i := by
  intro i hi
  simp [pascal,h i hi,h (i-1) (by omega)]
def next (s : ℕ×ℕ×Coeffs R) : ℕ×ℕ×Coeffs R :=
  if s.2.2 0=0 then (s.1-1,s.2.1,step s.2.2) else (s.1,s.2.1+1,step s.2.2)
def run (n : ℕ) (f : Coeffs R) : ℕ → ℕ×ℕ×Coeffs R
  | 0 => (n,0,f)
  | t+1 => next (run n f t)
theorem reverse_state_family (n : ℕ) (a : R) (ha : a≠0) (f : Coeffs R)
    (hf : degreeTop n a f) (t : ℕ) :
    let s := run n f t
    s.1 ≤ n ∧ degreeTop s.1 a s.2.2 ∧
      ∀ i ≤ s.1, reverse s.1 s.2.2 i=(pascal^[s.2.1] (reverse n f)) i := by
  induction t with
  | zero => simpa [run] using (show n ≤ n ∧ degreeTop n a f ∧ ∀ i ≤ n, reverse n f i=reverse n f i by exact ⟨le_rfl,hf,fun _ _ => rfl⟩)
  | succ t ih =>
    dsimp only at ih ⊢
    rw [run]
    generalize he : run n f t=s at ih ⊢
    rcases s with ⟨d,k,g⟩
    rcases ih with ⟨hd,hg,hh⟩
    unfold next
    dsimp only
    split_ifs with h0
    · have h := zero_step_degreeTop d a ha g hg h0
      refine ⟨by omega,h.2,?_⟩
      intro i hi
      rw [reverse_zero_step d a ha g hg h0 i hi]
      exact hh i (by omega)
    · refine ⟨hd,nonzero_step_degreeTop d a g hg h0,?_⟩
      intro i hi
      rw [reverse_nonzero_step d a g hg h0 i hi,Function.iterate_succ_apply']
      exact pascal_prefix d _ _ hh i hi
#print axioms wordMap_bijective
#print axioms reverse_state_family
end ABP

namespace ABP
variable {R : Type*} [CommRing R] [DecidableEq R]
lemma pascal_zero (f : Coeffs R) : pascal f 0=f 0 := by simp [pascal]
lemma pascal_iterate_zero (k : ℕ) (f : Coeffs R) : (pascal^[k] f) 0=f 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Function.iterate_succ_apply',pascal_zero,ih]
lemma pascal_prefix_injective (d : ℕ) (f g : Coeffs R)
    (h : ∀ i ≤ d, pascal f i=pascal g i) : ∀ i ≤ d, f i=g i := by
  intro i hi
  induction i with
  | zero => simpa [pascal] using h 0 (by omega)
  | succ i ih =>
    have h' := h (i+1) hi
    have hp := ih (by omega)
    simpa [pascal,hp] using h'
lemma pascal_iterate_prefix_injective (k d : ℕ) (f g : Coeffs R)
    (h : ∀ i ≤ d, (pascal^[k] f) i=(pascal^[k] g) i) : ∀ i ≤ d, f i=g i := by
  induction k with
  | zero => exact h
  | succ k ih =>
    apply ih
    apply pascal_prefix_injective
    intro i hi
    simpa only [Function.iterate_succ_apply'] using h i hi
lemma pascal_iterate_prefix (k d : ℕ) (f g : Coeffs R)
    (h : ∀ i ≤ d, f i=g i) : ∀ i ≤ d, (pascal^[k] f) i=(pascal^[k] g) i := by
  induction k with
  | zero => exact h
  | succ k ih =>
    intro i hi
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    exact pascal_prefix d _ _ ih i hi
def reverseInput (d : ℕ) (a : R) (v : Fin d → R) : Coeffs R :=
   fun i => if i=0 then a else if h:i-1 < d then v ⟨i-1,h⟩ else 0
def candidateMap (k d : ℕ) (a : R) (v : Fin d → R) : Fin d → R :=
   fun i => (pascal^[k] (reverseInput d a v)) (i+1)
theorem candidateMap_injective (k d : ℕ) (a : R) : Function.Injective (candidateMap k d a) := by
  intro v w h
  have hp : ∀ i ≤ d, (pascal^[k] (reverseInput d a v)) i =
      (pascal^[k] (reverseInput d a w)) i := by
    intro i hi
    cases i with
    | zero => simp [pascal_iterate_zero,reverseInput]
    | succ i =>
      exact congrFun h ⟨i, by omega⟩
  funext i
  have hh := pascal_iterate_prefix_injective k d _ _ hp (i+1) (by omega)
  simpa [reverseInput, i.isLt] using hh
theorem candidateMap_bijective [Fintype R] (k d : ℕ) (a : R) :
    Function.Bijective (candidateMap k d a) :=
  (Finite.injective_iff_bijective).mp (candidateMap_injective k d a)
theorem candidate_prefix_restriction (k n d : ℕ) (a : R) (hd : d ≤ n) (v : Fin n → R) :
     ∀ i : Fin d, candidateMap k d a (fun j => v (Fin.castLE hd j)) i =
       candidateMap k n a v (Fin.castLE hd i) := by
  intro i
  unfold candidateMap
  apply pascal_iterate_prefix k d
  · intro j hj
    by_cases hz : j=0
    · simp [reverseInput,hz]
    · have hh : j-1 < d := by omega
      have hn : j-1 < n := by omega
      simp [reverseInput,hz,hh,hn,Fin.castLE]
  · omega
#print axioms pascal_iterate_prefix_injective
#print axioms candidateMap_bijective
#print axioms candidate_prefix_restriction
end ABP

namespace ABP
open Polynomial Finset BigOperators
variable {R : Type*} [CommRing R] [DecidableEq R]
noncomputable def polyStep (f : R[X]) : R[X] :=
  if f.coeff 0=0 then f.divX else ((1+X)*f-C (f.coeff 0)).divX
lemma polyStep_coeff (f : R[X]) : (polyStep f).coeff=step f.coeff := by
  funext i
  unfold polyStep step
  split_ifs with h
  · simp [Polynomial.coeff_divX]
  · simp [Polynomial.coeff_divX, add_mul, Polynomial.coeff_add,Polynomial.coeff_sub,
      Polynomial.coeff_X_mul,Polynomial.coeff_C]
lemma polyStep_iterate_coeff (t : ℕ) (f : R[X]) : (polyStep^[t] f).coeff=(step^[t] f.coeff) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply',polyStep_coeff,ih,Function.iterate_succ_apply']
lemma run_coeff (n t : ℕ) (f : Coeffs R) : (run n f t).2.2=(step^[t] f) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [run,Function.iterate_succ_apply']
    unfold next
    split_ifs <;> exact congrArg step ih
noncomputable def polynomialFromSlots (d : ℕ) (a : R) (v : Fin d → R) : R[X] :=
    ∑ i ∈ range (d+1), monomial i (slots d a v i)
lemma polynomialFromSlots_coeff (d : ℕ) (a : R) (v : Fin d → R) :
    (polynomialFromSlots d a v).coeff=slots d a v := by
  funext i
  unfold polynomialFromSlots
  rw [Polynomial.finset_sum_coeff]
  simp only [Polynomial.coeff_monomial]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · have hi : d < i := by simp [Finset.mem_range] at h; omega
    simp [slots,show ¬i < d by omega,show i≠d by omega]
lemma polynomial_degreeTop_inverse (d : ℕ) (a : R) (f : R[X]) (h : degreeTop d a f.coeff) :
    polynomialFromSlots d a (fun i => f.coeff i)=f := by
  ext i
  rw [show (polynomialFromSlots d a fun i => f.coeff i).coeff i =
     slots d a (fun i => f.coeff i) i by rw [polynomialFromSlots_coeff]]
  unfold slots
  split_ifs with hi hd
  · rfl
  · subst i; exact h.1.symm
  · exact (h.2 i (by omega)).symm
theorem actual_polynomial_word_bijective [Fintype R] (d : ℕ) (a : R) :
    Function.Bijective (fun f : {f : R[X] // degreeTop d a f.coeff} =>
      fun i : Fin d => (polyStep^[i.val] f.val).coeff 0) := by
  have h : Function.Bijective (fun v : Fin d → R =>
      (⟨polynomialFromSlots d a v, by rw [polynomialFromSlots_coeff]; exact slots_degreeTop d a v⟩ :
          {f : R[X] // degreeTop d a f.coeff})) := by
    constructor
    · intro v w hh
      have he := congrArg (fun f : {f : R[X] // degreeTop d a f.coeff} => f.val.coeff) hh
      simp only [polynomialFromSlots_coeff] at he
      funext i
      have h' := congrFun he i
      simpa [slots,i.isLt] using h'
    · intro f
      refine ⟨fun i => f.val.coeff i,?_⟩
      apply Subtype.ext
      exact polynomial_degreeTop_inverse d a f.val f.property
  have hh := wordMap_bijective d a
  have he : (fun v : Fin d → R => fun i : Fin d => (polyStep^[i.val] (polynomialFromSlots d a v)).coeff 0) =
      wordMap d a := by
    funext v i
    rw [polyStep_iterate_coeff,polynomialFromSlots_coeff,wordMap,residue_iterate]
  constructor
  · intro f g hfg
    obtain ⟨v,hv⟩ := h.2 f
    obtain ⟨w,hw⟩ := h.2 g
    have hwv : v=w := by
      apply hh.1
      rw [← he]
      simpa [← hv,← hw] using hfg
    rw [← hv,← hw,hwv]
  · intro w
    obtain ⟨v,hv⟩ := hh.2 w
    refine ⟨⟨polynomialFromSlots d a v, by rw [polynomialFromSlots_coeff]; exact slots_degreeTop d a v⟩,?_⟩
    rw [← he] at hv
    exact hv
noncomputable def revPoly (d : ℕ) (f : R[X]) : R[X] :=
   ∑ i ∈ range (d+1), monomial i (f.coeff (d-i))
lemma revPoly_coeff (d : ℕ) (f : R[X]) : (revPoly d f).coeff=reverse d f.coeff := by
  funext i
  unfold revPoly reverse
  rw [Polynomial.finset_sum_coeff]
  simp only [Polynomial.coeff_monomial]
  rw [Finset.sum_ite_eq']
  simp [Finset.mem_range,show i < d+1 ↔ i ≤ d by omega]
lemma pascal_poly_coeff (f : R[X]) : ((1+X)*f).coeff=pascal f.coeff := by
  funext i
  cases i with
  | zero => simp [add_mul,pascal,coeff_X_mul_zero]
  | succ i => simp [add_mul,pascal,Polynomial.coeff_X_mul]
lemma pascal_power_coeff (k : ℕ) (f : R[X]) :
     (((1+X)^k)*f).coeff=(pascal^[k] f.coeff) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ',mul_assoc,pascal_poly_coeff,ih,Function.iterate_succ_apply']
theorem actual_polynomial_reverse_state_family (n : ℕ) (a : R) (ha : a≠0) (f : R[X])
    (hf : degreeTop n a f.coeff) (t : ℕ) :
    let s := run n f.coeff t
    s.1 ≤ n ∧ degreeTop s.1 a (polyStep^[t] f).coeff ∧
      ∀ i ≤ s.1, (polyStep^[t] f).coeff (s.1-i) =
        (((1+X)^s.2.1)*revPoly n f).coeff i := by
  have h := reverse_state_family n a ha f.coeff hf t
  dsimp only at h ⊢
  rw [polyStep_iterate_coeff,← run_coeff]
  refine ⟨h.1,h.2.1,?_⟩
  intro i hi
  rw [pascal_power_coeff,revPoly_coeff]
  simpa [reverse,hi] using h.2.2 i hi
#print axioms polyStep_iterate_coeff
#print axioms actual_polynomial_word_bijective
#print axioms actual_polynomial_reverse_state_family
end ABP

namespace ABP
open Polynomial Finset BigOperators
variable {R : Type*} [CommRing R] [DecidableEq R]
theorem degreeTop_iff (d : ℕ) (a : R) (ha : a≠0) (f : R[X]) :
    degreeTop d a f.coeff ↔ f.natDegree=d ∧ f.leadingCoeff=a := by
  constructor
  · intro h
    have hd : f.natDegree=d := natDegree_eq_of_le_of_coeff_ne_zero (natDegree_le_iff_coeff_eq_zero.mpr h.2) (by rw [h.1]; exact ha)
    exact ⟨hd,by rw [← Polynomial.coeff_natDegree,hd,h.1]⟩
  · rintro ⟨hd,hc⟩
    refine ⟨?_,?_⟩
    · rw [← hd,Polynomial.coeff_natDegree,hc]
    · intro i hi
      exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
noncomputable def polyT (f : R[X]) : R[X] :=
   if f.coeff 0=0 then f.divX else (1+X)*f-C (f.coeff 0)
lemma polyT_coeff_zero (f : R[X]) (h : f.coeff 0≠0) : (polyT f).coeff 0=0 := by
  simp [polyT,h,add_mul,Polynomial.coeff_sub,Polynomial.coeff_add]
theorem polyStep_accelerates_T (f : R[X]) :
    polyStep f=if f.coeff 0=0 then polyT f else polyT (polyT f) := by
  by_cases h : f.coeff 0=0
  · simp [polyStep,polyT,h]
  · rw [if_neg h]
    have h' := polyT_coeff_zero f h
    unfold polyT
    rw [show ((if f.coeff 0=0 then f.divX else (1+X)*f-C (f.coeff 0)):R[X]).coeff 0=0 from h']
    simp [polyStep,h]
#print axioms degreeTop_iff
#print axioms polyStep_accelerates_T
end ABP

namespace ABP
variable {R : Type*} [CommRing R] [DecidableEq R]
def slotPrefix (d n : ℕ) (hd : d ≤ n) (v : Fin n → R) : Fin d → R :=
  fun i => v (Fin.castLE hd i)
def suffix (d n : ℕ) (hd : d ≤ n) (v : Fin n → R) : Fin (n-d) → R :=
  fun i => v ⟨d+i.val, by omega⟩
def combineSlots (d n : ℕ) (hd : d ≤ n) (u : Fin d → R) (v : Fin (n-d) → R) : Fin n → R :=
    fun i => if h:i.val < d then u ⟨i.val,h⟩ else v ⟨i.val-d, by omega⟩
lemma prefix_combineSlots (d n : ℕ) (hd : d ≤ n) (u : Fin d → R) (v : Fin (n-d) → R) :
    slotPrefix d n hd (combineSlots d n hd u v)=u := by
  funext i
  simp [slotPrefix,combineSlots,Fin.castLE,i.isLt]
lemma suffix_combineSlots (d n : ℕ) (hd : d ≤ n) (u : Fin d → R) (v : Fin (n-d) → R) :
    suffix d n hd (combineSlots d n hd u v)=v := by
  funext i
  simp [suffix,combineSlots,show ¬d+i.val < d by omega]
lemma combineSlots_prefix_suffix (d n : ℕ) (hd : d ≤ n) (v : Fin n → R) :
    combineSlots d n hd (slotPrefix d n hd v) (suffix d n hd v)=v := by
  funext i
  unfold combineSlots
  split_ifs with h
  · rfl
  · unfold suffix
    congr 1
    apply Fin.ext
    simp
    omega
noncomputable def candidateFiberEquiv [Fintype R] (k d n : ℕ) (hd : d ≤ n)
    (a : R) (target : Fin d → R) :
    {v : Fin n → R // candidateMap k d a (slotPrefix d n hd v)=target} ≃ (Fin (n-d) → R) := by
  classical
  let u := Classical.choose ((candidateMap_bijective k d a).2 target)
  have hu : candidateMap k d a u=target := Classical.choose_spec ((candidateMap_bijective k d a).2 target)
  refine ⟨fun v => suffix d n hd v.val, fun v => ⟨combineSlots d n hd u v,?_⟩, ?_, ?_⟩
  · rw [prefix_combineSlots,hu]
  · intro v
    apply Subtype.ext
    have hv : slotPrefix d n hd v.val=u := (candidateMap_injective k d a) (v.property.trans hu.symm)
    change combineSlots d n hd u (suffix d n hd v.val)=v.val
    rw [← hv,combineSlots_prefix_suffix]
  · intro v
    exact suffix_combineSlots d n hd u v
theorem candidateFiber_card [Fintype R] (k d n : ℕ) (hd : d ≤ n) (a : R) (target : Fin d → R) :
    Nat.card {v : Fin n → R // candidateMap k d a (slotPrefix d n hd v)=target}=(Fintype.card R)^(n-d) := by
  classical
  rw [Nat.card_congr (candidateFiberEquiv k d n hd a target),Nat.card_eq_fintype_card]
  simp
#print axioms candidateFiber_card
end ABP

namespace ABP
variable {R : Type*} [CommRing R] [DecidableEq R]
def candidateForward (k d : ℕ) (a : R) (v : Fin d → R) : Fin d → R :=
   fun i => candidateMap k d a v i.rev
def reverseWord (d : ℕ) (v : Fin d → R) : Fin d → R := fun i => v i.rev
lemma reverseWord_involutive (d : ℕ) : Function.Involutive (reverseWord (R:=R) d) := by
  intro v; funext i; simp [reverseWord]
theorem candidateForward_bijective [Fintype R] (k d : ℕ) (a : R) :
    Function.Bijective (candidateForward k d a) :=
  (reverseWord_involutive (R:=R) d).bijective.comp (candidateMap_bijective k d a)
def candidateResidues (k d n : ℕ) (hd : d ≤ n) (a : R) (v : Fin n → R) : Fin d → R :=
   wordMap d a (candidateForward k d a (slotPrefix d n hd v))
theorem candidateResidueFiber_card [Fintype R] (k d n : ℕ) (hd : d ≤ n) (a : R) (target : Fin d → R) :
    Nat.card {v : Fin n → R // candidateResidues k d n hd a v=target}=(Fintype.card R)^(n-d) := by
  classical
  have hb := (wordMap_bijective d a).comp (reverseWord_involutive (R:=R) d).bijective
  obtain ⟨u,hu⟩ := hb.2 target
  have he : ∀ v : Fin n → R, candidateResidues k d n hd a v=target ↔ candidateMap k d a (slotPrefix d n hd v)=u := by
    intro v
    change (wordMap d a ∘ reverseWord d) (candidateMap k d a (slotPrefix d n hd v))=target ↔ _
    rw [← hu]
    exact hb.1.eq_iff
  let e : {v : Fin n → R // candidateResidues k d n hd a v=target} ≃
      {v : Fin n → R // candidateMap k d a (slotPrefix d n hd v)=u} :=
    Equiv.subtypeEquivRight he
  rw [Nat.card_congr e,candidateFiber_card]
#print axioms candidateResidueFiber_card
end ABP
