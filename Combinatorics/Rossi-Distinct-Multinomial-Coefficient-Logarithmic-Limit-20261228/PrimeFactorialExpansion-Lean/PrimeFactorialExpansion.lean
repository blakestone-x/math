import Mathlib.Combinatorics.Enumerative.Composition
import Mathlib.Data.Nat.Choose.Factorization
import Mathlib.Combinatorics.Additive.PluenneckeRuzsa
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Tauto
import Mathlib.Tactic.GCongr

open Finset
open scoped BigOperators Pointwise

namespace PrimeFactorialExpansion
noncomputable local instance : DecidableEq (ℕ → ℤ) := Classical.typeDecidableEq _

def valuation (n : ℕ) : ℕ → ℤ := fun p => (n.factorization p : ℤ)

def factor (j b : ℕ) : ℕ → ℤ :=
  valuation (Nat.factorial (b+j)) - b • valuation (Nat.factorial (j+1))

theorem valuation_mul (a b : ℕ) (ha : a ≠ 0) (hb : b ≠ 0) :
    valuation (a*b) = valuation a + valuation b := by
  ext p
  simp [valuation,Nat.factorization_mul ha hb]

theorem valuation_injective {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0)
    (h : valuation a = valuation b) : a = b := by
  apply Nat.eq_of_factorization_eq ha hb
  intro p
  have hh : (a.factorization p : ℤ) = (b.factorization p : ℤ) := congrFun h p
  exact_mod_cast hh

noncomputable def rawProd (j : ℕ) (l : List ℕ) : ℕ :=
  (l.map (fun b => Nat.factorial (b+j))).prod

def signature (j : ℕ) (l : List ℕ) : ℕ → ℤ := (l.map (factor j)).sum

theorem rawProd_pos (j : ℕ) (l : List ℕ) : 0 < rawProd j l := by
  induction l with
  | nil => simp [rawProd]
  | cons b l ih =>
    exact Nat.mul_pos (Nat.factorial_pos _) ih

theorem signature_formula (j : ℕ) (l : List ℕ) :
    signature j l = valuation (rawProd j l) - l.sum • valuation (Nat.factorial (j+1)) := by
  induction l with
  | nil =>
    ext p
    simp [signature,rawProd,valuation]
  | cons b l ih =>
    simp only [signature,List.map_cons,List.sum_cons] at ih ⊢
    have hv := valuation_mul (Nat.factorial (b+j)) (rawProd j l)
      (Nat.factorial_ne_zero _) (rawProd_pos j l).ne'
    change factor j b + (List.map (factor j) l).sum =
      valuation (Nat.factorial (b+j) * rawProd j l) - (b+l.sum) • valuation (Nat.factorial (j+1))
    rw [ih,hv,add_nsmul]
    unfold factor
    abel

theorem signature_eq_iff {j : ℕ} {l m : List ℕ} (h : l.sum = m.sum) :
    signature j l = signature j m ↔ rawProd j l = rawProd j m := by
  rw [signature_formula,signature_formula,h,sub_left_inj]
  exact ⟨valuation_injective (rawProd_pos j l).ne' (rawProd_pos j m).ne',
    congrArg valuation⟩

noncomputable def spectrum (j n : ℕ) : Finset (ℕ → ℤ) :=
  univ.image (fun c : Composition n => signature j c.blocks)

noncomputable def rawSpectrum (j n : ℕ) : Finset ℕ :=
  univ.image (fun c : Composition n => rawProd j c.blocks)

theorem mem_spectrum (j n : ℕ) (v : ℕ→ℤ) :
    v ∈ spectrum j n ↔ ∃ c : Composition n, signature j c.blocks = v := by
  simp [spectrum]

theorem mem_rawSpectrum (j n : ℕ) (v : ℕ) :
    v ∈ rawSpectrum j n ↔ ∃ c : Composition n, rawProd j c.blocks = v := by
  simp [rawSpectrum]

theorem spectrum_card (j n : ℕ) :
    (spectrum j n).card = (rawSpectrum j n).card := by
  let f : ℕ → (ℕ→ℤ) := fun u => valuation u - n • valuation (Nat.factorial (j+1))
  have he : spectrum j n = (rawSpectrum j n).image f := by
    ext x
    rw [mem_spectrum,mem_image]
    constructor
    · rintro ⟨c,rfl⟩
      exact ⟨rawProd j c.blocks,(mem_rawSpectrum j n _).2 ⟨c,rfl⟩,by
        simp [f,signature_formula]⟩
    · rintro ⟨u,hu,rfl⟩
      obtain ⟨c,rfl⟩ := (mem_rawSpectrum j n u).1 hu
      exact ⟨c,by simp [f,signature_formula]⟩
  rw [he,card_image_of_injOn]
  intro a ha b hb hab
  obtain ⟨c,hc⟩ := (mem_rawSpectrum j n a).1 ha
  obtain ⟨d,hd⟩ := (mem_rawSpectrum j n b).1 hb
  apply valuation_injective (ha := hc ▸ (rawProd_pos j c.blocks).ne')
    (hb := hd ▸ (rawProd_pos j d.blocks).ne')
  exact sub_left_inj.mp hab

theorem factor_one (j : ℕ) : factor j 1 = 0 := by
  simp [factor,add_comm]

theorem signature_ones (j n : ℕ) :
    signature j (Composition.ones n).blocks = 0 := by
  simp [signature,Composition.ones_blocks,List.map_replicate,factor_one]

theorem zero_mem_spectrum (j n : ℕ) : 0 ∈ spectrum j n :=
  (mem_spectrum j n _).2 ⟨Composition.ones n,signature_ones j n⟩

theorem spectrum_nonempty (j n : ℕ) : (spectrum j n).Nonempty :=
  ⟨0,zero_mem_spectrum j n⟩

theorem signature_append (j : ℕ) (l m : List ℕ) :
    signature j (l++m) = signature j l + signature j m := by
  simp [signature,List.map_append,List.sum_append]

theorem spectrum_add_subset (j k l : ℕ) :
    spectrum j k + spectrum j l ⊆ spectrum j (k+l) := by
  intro u hu
  obtain ⟨a,ha,b,hb,rfl⟩ := mem_add.1 hu
  obtain ⟨c,rfl⟩ := (mem_spectrum j k a).1 ha
  obtain ⟨d,rfl⟩ := (mem_spectrum j l b).1 hb
  exact (mem_spectrum j (k+l) _).2
    ⟨c.append d,signature_append j c.blocks d.blocks⟩

theorem spectrum_mono (j : ℕ) {k n : ℕ} (h : k ≤ n) :
    spectrum j k ⊆ spectrum j n := by
  intro u hu
  have hm : u+0 ∈ spectrum j k + spectrum j (n-k) :=
    mem_add.2 ⟨u,hu,0,zero_mem_spectrum j (n-k),rfl⟩
  have hh := spectrum_add_subset j k (n-k) hm
  rwa [add_zero,Nat.add_sub_cancel' h] at hh

theorem factor_mem_spectrum (j b : ℕ) (hb : 0 < b) :
    factor j b ∈ spectrum j b := by
  exact (mem_spectrum j b _).2 ⟨Composition.single b hb,by simp [signature]⟩

theorem prime_factorial_self_val (p : ℕ) (hp : p.Prime) :
    valuation p.factorial p = 1 := by
  have hpos := hp.pos
  have he : p=p-1+1 := by omega
  have hf : p.factorial = p * (p-1).factorial := by
    conv_lhs => rw [he,Nat.factorial_succ]
    rw [← he]
  rw [hf,valuation_mul p (p-1).factorial hp.ne_zero (Nat.factorial_ne_zero _)]
  simp only [Pi.add_apply,valuation,Nat.Prime.factorization_self hp,
    Nat.factorization_factorial_eq_zero_of_lt (show p-1<p by omega),Nat.cast_one,Nat.cast_zero,add_zero]

theorem prime_factor_diag (j p : ℕ) (hp : p.Prime) (hj : j+1 < p) :
    factor j (p-j) p = 1 := by
  simp only [factor,Pi.sub_apply,Pi.smul_apply]
  rw [Nat.sub_add_cancel (by omega : j≤p),prime_factorial_self_val p hp]
  have h0 : valuation (Nat.factorial (j+1)) p = 0 := by
    simp [valuation,Nat.factorization_factorial_eq_zero_of_lt hj]
  rw [h0,nsmul_zero,sub_zero]

theorem prime_factor_upper_zero (j p q : ℕ) (hj : j+1 < p) (hpq : p < q) :
    factor j (p-j) q = 0 := by
  have h0 : p-j+j = p := Nat.sub_add_cancel (by omega)
  simp [factor,valuation,h0,Nat.factorization_factorial_eq_zero_of_lt hpq,
    Nat.factorization_factorial_eq_zero_of_lt (by omega : j+1<q)]

variable (P : Finset ℕ)

def gen (j : ℕ) (i : P) : ℕ → ℤ := factor j (i.val-j)

def linComb (j : ℕ) (z : P → ℤ) : ℕ → ℤ :=
  ∑ i : P, z i • gen P j i

theorem linComb_add (j : ℕ) (z w : P → ℤ) :
    linComb P j (z+w) = linComb P j z + linComb P j w := by
  simp [linComb,add_smul,sum_add_distrib]

theorem linComb_zero (j : ℕ) : linComb P j 0 = 0 := by simp [linComb]

theorem linComb_sub (j : ℕ) (z w : P → ℤ) :
    linComb P j (z-w) = linComb P j z - linComb P j w := by
  simp [linComb,sub_smul,sum_sub_distrib]

/-- Actual signed integer linear independence of normalized prime-factorial
valuation vectors, by the largest nonzero prime coordinate. -/
theorem linComb_eq_zero (j : ℕ) (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p)
    (z : P → ℤ) (hz : linComb P j z = 0) : z = 0 := by
  classical
  by_contra h
  have hn : ∃ i, z i ≠ 0 := by
    by_contra! hh
    apply h
    ext i
    exact hh i
  let S : Finset P := univ.filter (fun i => z i ≠ 0)
  have hS : S.Nonempty := by
    obtain ⟨i,hi⟩ := hn
    exact ⟨i,mem_filter.2 ⟨mem_univ _,hi⟩⟩
  let q : P := S.max' hS
  have hq : z q ≠ 0 := (mem_filter.1 (max'_mem S hS)).2
  have hh := congrFun hz q.val
  simp only [linComb,Finset.sum_apply,zsmul_eq_mul,Pi.zero_apply] at hh
  rw [sum_eq_single q] at hh
  · change z q * gen P j q q.val = 0 at hh
    rw [gen,prime_factor_diag j q.val (hP q.val q.prop).1 (hP q.val q.prop).2,mul_one] at hh
    exact hq hh
  · intro i hi hiq
    by_cases hzi : z i = 0
    · simp [hzi]
    · have hiS : i ∈ S := mem_filter.2 ⟨mem_univ _,hzi⟩
      have hle : i ≤ q := le_max' S i hiS
      have hlt : i.val < q.val := (lt_of_le_of_ne hle (fun h => hiq (Subtype.ext h)))
      change z i * gen P j i q.val = 0
      rw [gen,prime_factor_upper_zero j i.val q.val (hP i.val i.prop).2 hlt,mul_zero]
  · simp

theorem linComb_injective (j : ℕ) (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) :
    Function.Injective (linComb P j) := by
  intro z w h
  have hs : linComb P j (z-w) = 0 := by rw [linComb_sub,h,sub_self]
  exact sub_eq_zero.mp (linComb_eq_zero P j hP (z-w) hs)

noncomputable def digitCube (j m : ℕ) : Finset (ℕ→ℤ) :=
  univ.image (fun f : P → Fin (m+1) => linComb P j (fun i => (f i).val))

theorem digitCube_card (j m : ℕ) (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) :
    (digitCube P j m).card = (m+1)^P.card := by
  rw [digitCube,card_image_of_injective]
  · simp
  · intro f g h
    have hh := linComb_injective P j hP h
    funext i
    apply Fin.ext
    exact_mod_cast congrFun hh i

theorem digitCube_zero (j : ℕ) : digitCube P j 0 = {0} := by
  ext x
  simp only [digitCube,mem_image,mem_univ,true_and,mem_singleton]
  constructor
  · rintro ⟨f,rfl⟩
    have hh : (fun i => ((f i).val : ℤ)) = 0 := by
      ext i
      have hi := (f i).isLt
      simp only [Pi.zero_apply]
      omega
    rw [hh,linComb_zero]
  · rintro rfl
    exact ⟨fun _ => 0,by simp [linComb]⟩

theorem digitCube_succ_subset (j m : ℕ) :
    digitCube P j (m+1) ⊆ digitCube P j m + digitCube P j 1 := by
  intro x hx
  obtain ⟨f,hf,rfl⟩ := mem_image.1 hx
  let a : P → Fin (m+1) := fun i => ⟨min (f i).val m,by omega⟩
  let b : P → Fin (1+1) := fun i => if m < (f i).val then 1 else 0
  let z : P → ℤ := fun i => (a i).val
  let w : P → ℤ := fun i => (b i).val
  have hsplit : (fun i => ((f i).val : ℤ)) = z+w := by
    ext i
    dsimp [z,w,a,b]
    split <;> simp_all
    all_goals omega
  rw [hsplit,linComb_add]
  exact mem_add.2 ⟨_,mem_image.2 ⟨a,mem_univ _,rfl⟩,_,mem_image.2 ⟨b,mem_univ _,rfl⟩,rfl⟩

theorem digitCube_subset_nsmul (j m : ℕ) :
    digitCube P j m ⊆ m • digitCube P j 1 := by
  induction m with
  | zero => simp [digitCube_zero]
  | succ m ih =>
    rw [succ_nsmul]
    exact (digitCube_succ_subset P j m).trans (add_subset_add_right ih)

/-- The total possible binary subset budget, with each prime p using p−j
positive parts in the shifted factorial normalization. -/
def budget (j : ℕ) : ℕ := ∑ p ∈ P, (p-j)

theorem digitCube_one_subset_spectrum (j : ℕ)
    (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) :
    digitCube P j 1 ⊆ spectrum j (budget P j) := by
  intro x hx
  obtain ⟨f,hf,rfl⟩ := mem_image.1 hx
  change (∑ i : P, ((f i).val : ℤ) • gen P j i) ∈ spectrum j (budget P j)
  have hB : budget P j = ∑ i : P, (i.val-j) := by
    change ∑ p ∈ P, (p-j) = ∑ i ∈ P.attach, (i.val-j)
    exact (Finset.sum_attach P (fun p => p-j)).symm
  rw [hB]
  have hsub (s : Finset P) :
      (∑ i ∈ s, ((f i).val : ℤ) • gen P j i) ∈ spectrum j (∑ i ∈ s, (i.val-j)) := by
    induction s using Finset.induction_on with
    | empty =>
      simp [zero_mem_spectrum]
    | @insert i s hi ih =>
      rw [sum_insert hi,sum_insert hi]
      have hcost : 0 < i.val-j := by have h := (hP i.val i.prop).2; omega
      have hmem : ((f i).val : ℤ) • gen P j i ∈ spectrum j (i.val-j) := by
        have hval : (f i).val = 0 ∨ (f i).val = 1 := by have hh := (f i).isLt; omega
        rcases hval with hv|hv
        · simp [hv,zero_mem_spectrum]
        · simp only [hv,Nat.cast_one,one_smul,gen]
          exact factor_mem_spectrum j (i.val-j) hcost
      exact spectrum_add_subset j _ _ (mem_add.2 ⟨_,hmem,_,ih,rfl⟩)
  exact hsub univ

/-- Classical Plünnecke–Ruzsa, combined with actual independent prime
factorial digits, gives a finite spectrum expansion without assuming
any lattice-coset disjointness or a leading asymptotic constant. -/
theorem finite_expansion_nnrat (j k n m : ℕ)
    (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) (hb : k+budget P j ≤ n) :
    ((m+1 : ℚ≥0)^P.card) ≤
      (((rawSpectrum j n).card : ℚ≥0)/(rawSpectrum j k).card)^m*(rawSpectrum j k).card := by
  let A := spectrum j k
  let B := digitCube P j 1
  have hA : A.Nonempty := spectrum_nonempty j k
  have hAB : A+B ⊆ spectrum j n := by
    intro x hx
    obtain ⟨a,ha,b,hb',rfl⟩ := mem_add.1 hx
    exact spectrum_mono j hb (spectrum_add_subset j k (budget P j)
      (mem_add.2 ⟨a,ha,b,digitCube_one_subset_spectrum P j hP hb',rfl⟩))
  have hcard := card_le_card hAB
  have hCube := card_le_card (digitCube_subset_nsmul P j m)
  have hpl := pluennecke_ruzsa_inequality_nsmul_add hA B m
  rw [digitCube_card P j m hP] at hCube
  have h1 : ((m+1:ℚ≥0)^P.card) ≤ ((m • B).card : ℚ≥0) := by exact_mod_cast hCube
  have hh : ((A+B).card : ℚ≥0) ≤ (spectrum j n).card := by exact_mod_cast hcard
  have h2 : (((A+B).card : ℚ≥0)/A.card)^m*A.card ≤
      (((spectrum j n).card : ℚ≥0)/A.card)^m*A.card := by gcongr
  have h3 := h1.trans (hpl.trans h2)
  simpa [A,spectrum_card] using h3

theorem finite_expansion (j k n m : ℕ)
    (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) (hb : k+budget P j ≤ n) :
    ((m+1 : ℝ)^P.card) ≤
      (((rawSpectrum j n).card : ℝ)/(rawSpectrum j k).card)^m*(rawSpectrum j k).card := by
  have h := NNRat.cast_mono (K:=ℝ) (finite_expansion_nnrat P j k n m hP hb)
  change (NNRat.castHom ℝ) ((m+1:ℚ≥0)^P.card) ≤
    (NNRat.castHom ℝ) ((((rawSpectrum j n).card:ℚ≥0)/(rawSpectrum j k).card)^m*(rawSpectrum j k).card) at h
  rw [map_pow,map_mul,map_pow] at h
  simpa [NNRat.castHom,NNRat.cast_add,NNRat.cast_div,NNRat.cast_natCast] using h

theorem rawSpectrum_card_pos (j n : ℕ) : 0 < (rawSpectrum j n).card := by
  rw [← spectrum_card]
  exact card_pos.2 (spectrum_nonempty j n)

/-- Logarithmic finite growth ratio, from the true finite spectrum. -/
theorem log_expansion (j k n m : ℕ)
    (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) (hb : k+budget P j ≤ n) :
    (P.card:ℝ)*Real.log (m+1) ≤
      (m:ℝ)*(Real.log (rawSpectrum j n).card-Real.log (rawSpectrum j k).card) +
        Real.log (rawSpectrum j k).card := by
  have hN : 0 < ((rawSpectrum j n).card:ℝ) := by exact_mod_cast rawSpectrum_card_pos j n
  have hK : 0 < ((rawSpectrum j k).card:ℝ) := by exact_mod_cast rawSpectrum_card_pos j k
  have hM : 0 < (m+1:ℝ) := by positivity
  have hpow := (Real.log_le_log (pow_pos hM P.card) (finite_expansion P j k n m hP hb))
  rw [Real.log_pow,Real.log_mul (pow_pos (div_pos hN hK) m).ne' hK.ne',
    Real.log_pow,Real.log_div hN.ne' hK.ne'] at hpow
  exact hpow

/-- Uniform finite exponential-growth mechanism. Under the stated cardinal
cap and number of independent chosen primes, choose any fixed m with
c log(m+1)>C; then the strict growth rate follows, with exact coefficient. -/
theorem quantitative_log_growth (j k n m : ℕ)
    (hP : ∀ p ∈ P, Nat.Prime p ∧ j+1 < p) (hb : k+budget P j ≤ n)
    (hm : 0 < m) (Y C c : ℝ) (_hY : 0 ≤ Y) (_hc : 0 < c)
    (hcard : Real.log (rawSpectrum j k).card ≤ C*Y)
    (hdim : c*Y ≤ P.card) :
    ((c*Real.log (m+1)-C)/(m:ℝ))*Y ≤
      Real.log (rawSpectrum j n).card-Real.log (rawSpectrum j k).card := by
  have h := log_expansion P j k n m hP hb
  have hm0 : (0:ℝ) ≤ m := by positivity
  have hlog : 0 ≤ Real.log (m+1:ℝ) := Real.log_nonneg (by linarith)
  have hD := mul_le_mul_of_nonneg_right hdim hlog
  have hmR : 0 < (m:ℝ) := by exact_mod_cast hm
  rw [div_mul_eq_mul_div,div_le_iff₀ hmR]
  nlinarith

/-- All spectra with parts satisfying a predicate and budget at most n. -/
noncomputable def partialSpectrum (j n : ℕ) (pred : ℕ → Bool) : Finset (ℕ → ℤ) :=
  (range (n+1)).biUnion (fun k => ((univ : Finset (Composition k)).filter
    (fun c => ∀ b ∈ c.blocks, pred b = true)).image (fun c => signature j c.blocks))

def middle (small large : ℕ → Bool) (b : ℕ) : Bool := !small b && !large b

noncomputable def badSpectrum (j n k : ℕ) (small large : ℕ → Bool) : Finset (ℕ → ℤ) :=
  ((univ : Finset (Composition n)).filter
    (fun c => (c.blocks.filter (middle small large)).sum ≤ k)).image (fun c => signature j c.blocks)

theorem signature_split (j : ℕ) (l : List ℕ) (small large : ℕ → Bool) :
    signature j l =
      signature j (l.filter small) + signature j (l.filter (middle small large)) +
        signature j (l.filter (fun b => !small b && large b)) := by
  induction l with
  | nil => simp [signature]
  | cons b l ih =>
    cases hs : small b <;> cases hl : large b <;>
      simp [signature,middle,hs,hl] at ih ⊢ <;> rw [ih] <;> abel

theorem filter_sum_le (l : List ℕ) (pred : ℕ → Bool) :
    (l.filter pred).sum ≤ l.sum := by
  induction l with
  | nil => simp
  | cons b l ih =>
    cases h : pred b <;> simp [h] <;> omega

def filterComp {n : ℕ} (c : Composition n) (pred : ℕ → Bool) :
    Composition (c.blocks.filter pred).sum where
  blocks := c.blocks.filter pred
  blocks_pos := fun h => c.blocks_pos (List.mem_filter.1 h).1
  blocks_sum := rfl

theorem filter_mem_partialSpectrum (j n : ℕ) (c : Composition n) (pred : ℕ → Bool) :
    signature j (c.blocks.filter pred) ∈ partialSpectrum j n pred := by
  apply mem_biUnion.2
  refine ⟨(c.blocks.filter pred).sum,mem_range.2 ?_,mem_image.2 ?_⟩
  · have h := filter_sum_le c.blocks pred
    rw [c.blocks_sum] at h
    omega
  · refine ⟨filterComp c pred,mem_filter.2 ⟨mem_univ _,?_⟩,rfl⟩
    intro b hb
    exact (List.mem_filter.1 hb).2

/-- Every bad representation yields a sum of three signatures, including
the padded middle spectrum of budget k. This is a bound on distinct
products, not on compositions or on a selected canonical representation. -/
theorem badSpectrum_subset (j n k : ℕ) (small large : ℕ → Bool) :
    badSpectrum j n k small large ⊆
      partialSpectrum j n small + spectrum j k +
        partialSpectrum j n (fun b => !small b && large b) := by
  intro x hx
  obtain ⟨c,hc,rfl⟩ := mem_image.1 hx
  have h := (mem_filter.1 hc).2
  rw [signature_split j c.blocks small large]
  apply mem_add.2
  refine ⟨_,mem_add.2 ⟨_,filter_mem_partialSpectrum j n c small,_,?_,rfl⟩,
    _,filter_mem_partialSpectrum j n c (fun b => !small b && large b),rfl⟩
  apply spectrum_mono j h
  exact (mem_spectrum j _ _).2 ⟨filterComp c (middle small large),rfl⟩

theorem badSpectrum_card_bound (j n k : ℕ) (small large : ℕ → Bool) :
    (badSpectrum j n k small large).card ≤
      (partialSpectrum j n small).card * (rawSpectrum j k).card *
        (partialSpectrum j n (fun b => !small b && large b)).card := by
  rw [← spectrum_card]
  exact (card_le_card (badSpectrum_subset j n k small large)).trans
    (card_add_le.trans (Nat.mul_le_mul_right _ card_add_le))

end PrimeFactorialExpansion

#print axioms PrimeFactorialExpansion.valuation
#print axioms PrimeFactorialExpansion.factor
#print axioms PrimeFactorialExpansion.valuation_mul
#print axioms PrimeFactorialExpansion.valuation_injective
#print axioms PrimeFactorialExpansion.rawProd
#print axioms PrimeFactorialExpansion.signature
#print axioms PrimeFactorialExpansion.rawProd_pos
#print axioms PrimeFactorialExpansion.signature_formula
#print axioms PrimeFactorialExpansion.signature_eq_iff
#print axioms PrimeFactorialExpansion.spectrum
#print axioms PrimeFactorialExpansion.rawSpectrum
#print axioms PrimeFactorialExpansion.mem_spectrum
#print axioms PrimeFactorialExpansion.mem_rawSpectrum
#print axioms PrimeFactorialExpansion.spectrum_card
#print axioms PrimeFactorialExpansion.factor_one
#print axioms PrimeFactorialExpansion.signature_ones
#print axioms PrimeFactorialExpansion.zero_mem_spectrum
#print axioms PrimeFactorialExpansion.spectrum_nonempty
#print axioms PrimeFactorialExpansion.signature_append
#print axioms PrimeFactorialExpansion.spectrum_add_subset
#print axioms PrimeFactorialExpansion.spectrum_mono
#print axioms PrimeFactorialExpansion.factor_mem_spectrum
#print axioms PrimeFactorialExpansion.prime_factorial_self_val
#print axioms PrimeFactorialExpansion.prime_factor_diag
#print axioms PrimeFactorialExpansion.prime_factor_upper_zero
#print axioms PrimeFactorialExpansion.gen
#print axioms PrimeFactorialExpansion.linComb
#print axioms PrimeFactorialExpansion.linComb_add
#print axioms PrimeFactorialExpansion.linComb_zero
#print axioms PrimeFactorialExpansion.linComb_sub
#print axioms PrimeFactorialExpansion.linComb_eq_zero
#print axioms PrimeFactorialExpansion.linComb_injective
#print axioms PrimeFactorialExpansion.digitCube
#print axioms PrimeFactorialExpansion.digitCube_card
#print axioms PrimeFactorialExpansion.digitCube_zero
#print axioms PrimeFactorialExpansion.digitCube_succ_subset
#print axioms PrimeFactorialExpansion.digitCube_subset_nsmul
#print axioms PrimeFactorialExpansion.budget
#print axioms PrimeFactorialExpansion.digitCube_one_subset_spectrum
#print axioms PrimeFactorialExpansion.finite_expansion_nnrat
#print axioms PrimeFactorialExpansion.finite_expansion
#print axioms PrimeFactorialExpansion.rawSpectrum_card_pos
#print axioms PrimeFactorialExpansion.log_expansion
#print axioms PrimeFactorialExpansion.quantitative_log_growth
#print axioms PrimeFactorialExpansion.partialSpectrum
#print axioms PrimeFactorialExpansion.middle
#print axioms PrimeFactorialExpansion.badSpectrum
#print axioms PrimeFactorialExpansion.signature_split
#print axioms PrimeFactorialExpansion.filter_sum_le
#print axioms PrimeFactorialExpansion.filterComp
#print axioms PrimeFactorialExpansion.filter_mem_partialSpectrum
#print axioms PrimeFactorialExpansion.badSpectrum_subset
#print axioms PrimeFactorialExpansion.badSpectrum_card_bound
