import Mathlib.Analysis.MeanInequalities
import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
import Mathlib.RingTheory.Polynomial.Vieta
import Mathlib.Analysis.Complex.Polynomial.Basic
open Finset
open scoped BigOperators
namespace HittingRoots
noncomputable section

variable {K : Type*} [Field K]

def moment (s : Finset K) (w : K → K) (k : ℕ) : K :=
  ∑ x ∈ s, w x * x ^ k

theorem moment_linear (s : Finset K) (w : K → K) (a : K) (k : ℕ) :
    moment s (fun x => w x * (x-a)) k =
      moment s w (k+1) - a * moment s w k := by
  unfold moment
  rw [mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro x hx
  rw [pow_succ]
  ring

/-- Vandermonde nonsingularity, proved by killing one node at each induction step. -/
theorem weights_zero (s : Finset K) (w : K → K)
    (hn : ∀ x ∈ s, x ≠ 0)
    (hm : ∀ k : ℕ, 1 ≤ k → k ≤ s.card → moment s w k = 0) :
    ∀ x ∈ s, w x = 0 := by
  classical
  induction s using Finset.induction_on generalizing w with
  | empty => simp
  | @insert a s ha ih =>
    have hs : ∀ x ∈ s, x ≠ 0 := fun x hx => hn x (mem_insert_of_mem hx)
    have hc : (insert a s).card = s.card+1 := card_insert_of_not_mem ha
    have hk : ∀ k : ℕ, 1 ≤ k → k ≤ s.card →
        moment s (fun x => w x * (x-a)) k = 0 := by
      intro k hk1 hks
      have hv := moment_linear (insert a s) w a k
      rw [hm (k+1) (by omega) (by omega), hm k hk1 (by omega), mul_zero, sub_zero] at hv
      unfold moment at hv ⊢
      simpa [sum_insert ha] using hv
    have hw : ∀ x ∈ s, w x = 0 := by
      intro x hx
      have hz := ih (fun x => w x * (x-a)) hs hk x hx
      exact (mul_eq_zero.mp hz).resolve_right (sub_ne_zero.mpr (by
        intro h; subst x; exact ha hx))
    have hzero := hm 1 (by omega) (by omega)
    unfold moment at hzero
    rw [sum_insert ha, sum_eq_zero (fun x hx => by simp [hw x hx]), add_zero, pow_one] at hzero
    have hwa := (mul_eq_zero.mp hzero).resolve_right (hn a (mem_insert_self _ _))
    intro x hx
    rcases mem_insert.mp hx with rfl | hx
    · exact hwa
    · exact hw x hx

theorem distinct_nonzero_bound (s : Finset K) (w : K → K) (r : ℕ)
    (hn : ∀ x ∈ s, x ≠ 0) (hw : ∃ x ∈ s, w x ≠ 0)
    (hm : ∀ k : ℕ, 1 ≤ k → k < r → moment s w k = 0) :
    r ≤ s.card := by
  by_contra! h
  obtain ⟨x,hx,hwx⟩ := hw
  exact hwx (weights_zero s w hn (fun k hk1 hk => hm k hk1 (by omega)) x hx)

theorem moment_product (s roots : Finset K) (w : K → K) (k : ℕ)
    (hm : ∀ j : ℕ, k ≤ j → j ≤ k+roots.card → moment s w j = 0) :
    (∑ x ∈ s, w x * x^k * ∏ a ∈ roots, (x-a)) = 0 := by
  classical
  induction roots using Finset.induction_on generalizing k with
  | empty =>
    simpa [moment] using hm k le_rfl (by simp)
  | @insert a roots ha ih =>
    have hc : (insert a roots).card = roots.card + 1 := card_insert_of_not_mem ha
    have h1 := ih (k+1) (fun j hj1 hj2 => hm j (by omega) (by omega))
    have h0 := ih k (fun j hj1 hj2 => hm j hj1 (by omega))
    calc
      (∑ x ∈ s, w x * x^k * ∏ b ∈ insert a roots, (x-b)) =
          (∑ x ∈ s, w x * x^(k+1) * ∏ b ∈ roots, (x-b)) -
          a * (∑ x ∈ s, w x * x^k * ∏ b ∈ roots, (x-b)) := by
        rw [mul_sum, ← sum_sub_distrib]
        apply sum_congr rfl
        intro x hx
        rw [prod_insert ha,pow_succ]
        ring
      _ = 0 := by rw [h1,h0,mul_zero,sub_zero]

/-- Repeated or conjugate factors work equally well without polynomial imports. -/
theorem moment_list_product (s : Finset K) (roots : List K) (w : K → K) (k : ℕ)
    (hm : ∀ j : ℕ, k ≤ j → j ≤ k+roots.length → moment s w j = 0) :
    (∑ x ∈ s, w x * x^k * (roots.map (fun a => x-a)).prod) = 0 := by
  induction roots generalizing k with
  | nil => simpa [moment] using hm k le_rfl (by simp)
  | cons a roots ih =>
    have hc : (a::roots).length = roots.length+1 := rfl
    have h1 := ih (k+1) (fun j hj1 hj2 => hm j (by omega) (by omega))
    have h0 := ih k (fun j hj1 hj2 => hm j hj1 (by omega))
    calc
      (∑ x ∈ s, w x * x^k * ((a::roots).map (fun b => x-b)).prod) =
          (∑ x ∈ s, w x * x^(k+1) * (roots.map (fun b => x-b)).prod) -
          a * (∑ x ∈ s, w x * x^k * (roots.map (fun b => x-b)).prod) := by
        rw [mul_sum, ← sum_sub_distrib]
        apply sum_congr rfl
        intro x hx
        simp only [List.map_cons,List.prod_cons,pow_succ]
        ring
      _ = 0 := by rw [h1,h0,mul_zero,sub_zero]

open Complex
local notation "cj" => starRingEnd ℂ

def upper (s : Finset ℂ) : Finset ℂ := by classical exact s.filter (fun z => 0 < z.im)
def lower (s : Finset ℂ) : Finset ℂ := by classical exact s.filter (fun z => z.im < 0)
def nonreal (s : Finset ℂ) : Finset ℂ := by classical exact s.filter (fun z => z.im ≠ 0)

@[simp] theorem mem_upper {s : Finset ℂ} {z : ℂ} :
    z ∈ upper s ↔ z ∈ s ∧ 0 < z.im := by classical simp [upper]
@[simp] theorem mem_lower {s : Finset ℂ} {z : ℂ} :
    z ∈ lower s ↔ z ∈ s ∧ z.im < 0 := by classical simp [lower]
@[simp] theorem mem_nonreal {s : Finset ℂ} {z : ℂ} :
    z ∈ nonreal s ↔ z ∈ s ∧ z.im ≠ 0 := by classical simp [nonreal]

def conjClosed (s : Finset ℂ) : Prop := ∀ z ∈ s, cj z ∈ s

theorem lower_image (s : Finset ℂ) (hs : conjClosed s) :
    lower s = (upper s).image cj := by
  classical
  ext z
  simp only [mem_lower,mem_image,mem_upper]
  constructor
  · rintro ⟨hz,hi⟩
    exact ⟨cj z,⟨hs z hz,by simp [hi]⟩,conj_conj z⟩
  · rintro ⟨a,⟨ha,hi⟩,rfl⟩
    exact ⟨hs a ha,by simp [hi]⟩

theorem nonreal_union (s : Finset ℂ) : nonreal s = upper s ∪ lower s := by
  classical
  ext z
  simp only [mem_nonreal,mem_union,mem_upper,mem_lower]
  constructor
  · rintro ⟨hz,hi⟩
    rcases lt_or_gt_of_ne hi with h|h
    · exact Or.inr ⟨hz,h⟩
    · exact Or.inl ⟨hz,h⟩
  · rintro (⟨hz,hi⟩|⟨hz,hi⟩) <;> exact ⟨hz,by linarith⟩

theorem upper_lower_disjoint (s : Finset ℂ) : Disjoint (upper s) (lower s) := by
  rw [disjoint_left]
  intro z hz hl
  have h1 := (mem_upper.mp hz).2
  have h2 := (mem_lower.mp hl).2
  linarith

theorem nonreal_even (s : Finset ℂ) (hs : conjClosed s) :
    (nonreal s).card = 2 * (upper s).card := by
  classical
  rw [nonreal_union,card_union_of_disjoint (upper_lower_disjoint s),lower_image s hs,
    card_image_of_injective _ (by intro a b h; exact star_injective h)]
  omega

theorem nonreal_product (s : Finset ℂ) (hs : conjClosed s) (x : ℂ) :
    (∏ z ∈ nonreal s, (x-z)) = ∏ z ∈ upper s, ((x-z)*(x-cj z)) := by
  classical
  rw [nonreal_union,prod_union (upper_lower_disjoint s),lower_image s hs,
    prod_image (g := cj) (fun a ha b hb hab => star_injective hab),prod_mul_distrib]

theorem conj_pair_real (x : ℝ) (z : ℂ) :
    ((x:ℂ)-z)*((x:ℂ)-cj z) = (((x-z.re)^2+z.im^2 : ℝ):ℂ) := by
  apply Complex.ext
  · simp only [mul_re,sub_re,sub_im,ofReal_re,ofReal_im,conj_re,conj_im]
    ring
  · simp only [mul_im,sub_re,sub_im,ofReal_re,ofReal_im,conj_re,conj_im]
    ring

def witness (s : Finset ℂ) (x : ℂ) : ℂ :=
  x^2 * ∏ z ∈ nonreal s, (x-z)

def realWitness (s : Finset ℂ) (x : ℝ) : ℝ :=
  x^2 * ∏ z ∈ upper s, ((x-z.re)^2+z.im^2)

theorem witness_real (s : Finset ℂ) (hs : conjClosed s) (x : ℝ) :
    witness s (x:ℂ) = (realWitness s x : ℂ) := by
  unfold witness realWitness
  rw [nonreal_product s hs,ofReal_mul,ofReal_pow,ofReal_prod]
  congr 1
  exact prod_congr rfl (fun z hz => conj_pair_real x z)

theorem realWitness_nonneg (s : Finset ℂ) (x : ℝ) : 0 ≤ realWitness s x := by
  unfold realWitness
  exact mul_nonneg (sq_nonneg _) (prod_nonneg (fun z hz => by positivity))

theorem realWitness_pos (s : Finset ℂ) (x : ℝ) (hx : x ≠ 0) : 0 < realWitness s x := by
  unfold realWitness
  apply mul_pos (sq_pos_of_ne_zero hx)
  apply prod_pos
  intro z hz
  have h := (mem_upper.mp hz).2
  positivity

theorem witness_zero_nonreal (s : Finset ℂ) {x : ℂ} (hx : x ∈ s) (hi : x.im ≠ 0) :
    witness s x = 0 := by
  unfold witness
  rw [prod_eq_zero (mem_nonreal.mpr ⟨hx,hi⟩) (sub_self x),mul_zero]

theorem witness_re_nonneg (s : Finset ℂ) (hs : conjClosed s) (x : ℂ) (hx : x ∈ s) :
    0 ≤ (witness s x).re := by
  by_cases hi : x.im = 0
  · have he : x = (x.re : ℂ) := Complex.ext (by simp) (by simp [hi])
    rw [he,witness_real s hs]
    simpa using realWitness_nonneg s x.re
  · rw [witness_zero_nonreal s hx hi]
    simp

theorem weighted_witness_positive (s : Finset ℂ) (hs : conjClosed s)
    (w : ℂ → ℕ) (h1 : (1:ℂ) ∈ s) (hw : 0 < w 1) :
    0 < (∑ x ∈ s, (w x : ℂ) * witness s x).re := by
  change 0 < Complex.reAddGroupHom (∑ x ∈ s, (w x:ℂ) * witness s x)
  rw [map_sum]
  change 0 < ∑ x ∈ s, ((w x:ℂ) * witness s x).re
  simp only [Complex.mul_re, Complex.natCast_re, Complex.natCast_im, zero_mul,sub_zero]
  apply sum_pos'
  · intro x hx
    exact mul_nonneg (Nat.cast_nonneg _) (witness_re_nonneg s hs x hx)
  · refine ⟨1,h1,?_⟩
    have h := witness_real s hs 1
    simp only [Complex.ofReal_one] at h
    rw [h,Complex.ofReal_re]
    exact mul_pos (by exact_mod_cast hw) (realWitness_pos s 1 one_ne_zero)

/-- Both the lower estimate on the number of distinct nonreal roots and its parity,
from the exact shifted power sums alone. The weights are natural multiplicities. -/
theorem nonreal_bound (s : Finset ℂ) (hs : conjClosed s) (w : ℂ → ℕ)
    (h1 : (1:ℂ) ∈ s) (hw : 0 < w 1) (r : ℕ)
    (hm : ∀ k : ℕ, 1 ≤ k → k < r → moment s (fun x => (w x:ℂ)) k = 0) :
    r ≤ (nonreal s).card + 2 ∧ (nonreal s).card = 2 * (upper s).card := by
  refine ⟨?_,nonreal_even s hs⟩
  by_contra! h
  have hz := moment_product s (nonreal s) (fun x => (w x:ℂ)) 2
    (fun j hj1 hj2 => hm j (by omega) (by omega))
  have hp := weighted_witness_positive s hs w h1 hw
  have hzero : (∑ x ∈ s, (w x : ℂ) * witness s x) = 0 := by
    simpa only [witness,← mul_assoc] using hz
  rw [hzero,zero_re] at hp
  exact (lt_irrefl 0) hp


theorem multiset_newton_vanishing (roots : Multiset ℂ) (r : ℕ)
    (he : ∀ k : ℕ, 1 ≤ k → k < r → roots.esymm k = 0)
    (k : ℕ) (hk1 : 1 ≤ k) (hkr : k < r) :
    (roots.map (fun x => x^k)).sum = 0 := by
  classical
  let β : Fin roots.toList.length → ℂ := roots.toList.get
  have hβ : (univ : Finset (Fin roots.toList.length)).val.map β = roots := by
    rw [Fin.univ_val_map]
    change (↑(List.ofFn roots.toList.get) : Multiset ℂ) = roots
    rw [List.ofFn_get,Multiset.coe_toList]
  let ev := MvPolynomial.aeval (R := ℂ) β
  have hes (j : ℕ) : ev (MvPolynomial.esymm _ ℂ j) = roots.esymm j := by
    rw [MvPolynomial.aeval_esymm_eq_multiset_esymm, hβ]
  have hps (j : ℕ) : ev (MvPolynomial.psum _ ℂ j) = (roots.map (fun x => x^j)).sum := by
    unfold MvPolynomial.psum
    simp only [ev, map_sum, map_pow, MvPolynomial.aeval_X]
    change ((univ : Finset (Fin roots.toList.length)).val.map (fun i => β i ^ j)).sum = _
    calc
      _ = ((univ : Finset (Fin roots.toList.length)).val.map β |>.map (fun x => x^j)).sum := by
        rw [Multiset.map_map]; rfl
      _ = _ := congrArg (fun s : Multiset ℂ => (s.map (fun x => x^j)).sum) hβ
  have h := congrArg ev (MvPolynomial.psum_eq_mul_esymm_sub_sum (Fin roots.toList.length) ℂ k (by omega))
  simp only [map_sub,map_mul,map_pow,map_neg,map_one,map_natCast,map_sum,hes,hps] at h
  rw [he k hk1 hkr,mul_zero,zero_sub] at h
  have hz : (∑ a ∈ (antidiagonal k).filter (fun a => a.1 ∈ Set.Ioo 0 k),
      (-1:ℂ)^a.1 * roots.esymm a.1 * (roots.map (fun x => x^a.2)).sum) = 0 := by
    apply sum_eq_zero
    intro a ha
    have ha' := (mem_filter.mp ha).2
    change 0 < a.1 ∧ a.1 < k at ha'
    rw [he a.1 (by omega) (by omega),mul_zero,zero_mul]
  rw [hz,neg_zero] at h
  exact h

theorem multiset_moment (roots : Multiset ℂ) (k : ℕ) :
    moment roots.toFinset (fun x => (roots.count x : ℂ)) k =
      (roots.map (fun x => x^k)).sum := by
  classical
  simpa [moment,nsmul_eq_mul] using
    (Finset.sum_multiset_map_count roots (fun x : ℂ => x^k)).symm

open Polynomial

def complexPoly (F : Polynomial ℝ) := F.map Complex.ofRealHom

theorem complexPoly_conj (F : Polynomial ℝ) :
    (complexPoly F).map cj = complexPoly F := by
  unfold complexPoly
  rw [Polynomial.map_map]
  congr 1
  ext x
  simp [Complex.ofRealHom]

theorem roots_conjClosed (F : Polynomial ℝ) (hF : F ≠ 0) :
    conjClosed (complexPoly F).roots.toFinset := by
  classical
  have hn : complexPoly F ≠ 0 := Polynomial.map_ne_zero hF
  intro z hz
  rw [Multiset.mem_toFinset, Polynomial.mem_roots hn] at hz ⊢
  unfold Polynomial.IsRoot at hz ⊢
  calc
    eval (cj z) (complexPoly F) = eval (cj z) ((complexPoly F).map cj) := by rw [complexPoly_conj]
    _ = cj (eval z (complexPoly F)) := by rw [Polynomial.eval_map, Polynomial.eval₂_at_apply]
    _ = 0 := by rw [hz,map_zero]

theorem coeff_gap_moments (F : Polynomial ℝ) (hF : F ≠ 0) (r : ℕ)
    (hr : r ≤ F.natDegree)
    (hgap : ∀ k : ℕ, 1 ≤ k → k < r → F.coeff (F.natDegree-k) = 0)
    (k : ℕ) (hk1 : 1 ≤ k) (hkr : k < r) :
    moment (complexPoly F).roots.toFinset (fun x => ((complexPoly F).roots.count x:ℂ)) k = 0 := by
  classical
  let G := complexPoly F
  have hn : G ≠ 0 := Polynomial.map_ne_zero hF
  have hd : G.natDegree = F.natDegree := Polynomial.natDegree_map _
  have hsplit := IsAlgClosed.splits G
  have he : ∀ j : ℕ, 1 ≤ j → j < r → G.roots.esymm j = 0 := by
    intro j hj1 hjr
    have hle : G.natDegree-j ≤ G.natDegree := Nat.sub_le _ _
    have hv := Polynomial.coeff_eq_esymm_roots_of_splits hsplit hle
    have hj : G.natDegree - (G.natDegree-j) = j := by omega
    have hcoeff : G.coeff (G.natDegree-j) = 0 := by
      rw [hd]
      change (F.map Complex.ofRealHom).coeff (F.natDegree-j) = 0
      rw [Polynomial.coeff_map,hgap j hj1 hjr,map_zero]
    rw [hcoeff,hj] at hv
    have hh : G.leadingCoeff * (-1:ℂ)^j ≠ 0 :=
      mul_ne_zero (Polynomial.leadingCoeff_ne_zero.mpr hn) (pow_ne_zero _ (by norm_num))
    exact (mul_eq_zero.mp hv.symm).resolve_left hh
  rw [multiset_moment]
  exact multiset_newton_vanishing G.roots r he k hk1 hkr

def nonzeroRoots (s : Finset ℂ) : Finset ℂ := by classical exact s.filter (fun x => x ≠ 0)

@[simp] theorem mem_nonzeroRoots {s : Finset ℂ} {z : ℂ} :
    z ∈ nonzeroRoots s ↔ z ∈ s ∧ z ≠ 0 := by classical simp [nonzeroRoots]

theorem nonzero_moment (s : Finset ℂ) (w : ℂ → ℂ) (k : ℕ) (hk : 1 ≤ k) :
    moment (nonzeroRoots s) w k = moment s w k := by
  classical
  unfold moment nonzeroRoots
  rw [sum_filter]
  apply sum_congr rfl
  intro x hx
  by_cases h : x = 0
  · subst x; simp [zero_pow (by omega : k ≠ 0)]
  · simp [h]

/-- The entire shifted polynomial lemma: actual real polynomial, complex roots with
multiplicity, exact top coefficient gap, and both distinct-root lower bounds. -/
theorem shifted_polynomial_bounds (F : Polynomial ℝ) (hF : F ≠ 0) (r : ℕ)
    (hr : r ≤ F.natDegree) (h1 : F.eval 1 = 0)
    (hgap : ∀ k : ℕ, 1 ≤ k → k < r → F.coeff (F.natDegree-k) = 0) :
    r ≤ (nonzeroRoots (complexPoly F).roots.toFinset).card ∧
    2*((r-1)/2) ≤ (nonreal (complexPoly F).roots.toFinset).card := by
  classical
  let G := complexPoly F
  let S := G.roots.toFinset
  let w : ℂ → ℕ := fun x => G.roots.count x
  have hn : G ≠ 0 := Polynomial.map_ne_zero hF
  have hz : (1:ℂ) ∈ S := by
    rw [show S = G.roots.toFinset from rfl,Multiset.mem_toFinset,Polynomial.mem_roots hn,Polynomial.IsRoot.def]
    change (F.map Complex.ofRealHom).eval 1 = 0
    rw [Polynomial.eval_map,← map_one Complex.ofRealHom,Polynomial.eval₂_at_apply,h1,map_zero]
  have hw : 0 < w 1 := Multiset.count_pos.mpr (Multiset.mem_toFinset.mp hz)
  have hm : ∀ k : ℕ, 1 ≤ k → k < r → moment S (fun x => (w x:ℂ)) k = 0 :=
    coeff_gap_moments F hF r hr hgap
  have hd := distinct_nonzero_bound (nonzeroRoots S) (fun x => (w x:ℂ)) r
    (fun x hx => (mem_nonzeroRoots.mp hx).2)
    ⟨1,mem_nonzeroRoots.mpr ⟨hz,one_ne_zero⟩,by change (w 1 : ℂ) ≠ 0; exact_mod_cast hw.ne'⟩
    (fun k hk1 hkr => by rw [nonzero_moment S _ k hk1]; exact hm k hk1 hkr)
  have ⟨hbound,heven⟩ := nonreal_bound S (roots_conjClosed F hF) w hz hw r hm
  change r ≤ (nonzeroRoots S).card ∧ 2*((r-1)/2) ≤ (nonreal S).card
  exact ⟨hd,by omega⟩


def awayMinusOne (s : Finset ℂ) : Finset ℂ := by classical exact s.filter (fun x => x ≠ -1)

@[simp] theorem mem_awayMinusOne {s : Finset ℂ} {z : ℂ} :
    z ∈ awayMinusOne s ↔ z ∈ s ∧ z ≠ -1 := by classical simp [awayMinusOne]

def shift (P : Polynomial ℝ) := P.comp (X - C 1)

theorem shift_eval (P : Polynomial ℝ) (z : ℂ) :
    (complexPoly (shift P)).eval z = (complexPoly P).eval (z-1) := by
  simp [complexPoly,shift,Polynomial.map_comp,Polynomial.eval_comp]

theorem shift_degree (P : Polynomial ℝ) : (shift P).natDegree = P.natDegree := by
  unfold shift
  rw [Polynomial.natDegree_comp,Polynomial.natDegree_X_sub_C,mul_one]

theorem shift_root_iff (P : Polynomial ℝ) (hP : P ≠ 0) (hpos : 0 < P.natDegree)
    (z : ℂ) :
    z ∈ (complexPoly (shift P)).roots.toFinset ↔
      z-1 ∈ (complexPoly P).roots.toFinset := by
  have hn : shift P ≠ 0 := by
    intro hz
    have h := shift_degree P
    rw [hz,Polynomial.natDegree_zero] at h
    omega
  have hnc : complexPoly (shift P) ≠ 0 := Polynomial.map_ne_zero hn
  have hpc : complexPoly P ≠ 0 := Polynomial.map_ne_zero hP
  rw [Multiset.mem_toFinset,Multiset.mem_toFinset,
    Polynomial.mem_roots hnc,
    Polynomial.mem_roots hpc,Polynomial.IsRoot.def,Polynomial.IsRoot.def,shift_eval]

theorem shifted_nonzero_image (P : Polynomial ℝ) (hP : P ≠ 0) (hpos : 0 < P.natDegree) :
    (nonzeroRoots (complexPoly (shift P)).roots.toFinset).image (fun z => z-1) =
      awayMinusOne (complexPoly P).roots.toFinset := by
  classical
  ext z
  simp only [mem_image,mem_nonzeroRoots,mem_awayMinusOne,shift_root_iff P hP hpos]
  constructor
  · rintro ⟨a,⟨ha,hn⟩,rfl⟩
    refine ⟨ha,?_⟩
    intro h
    apply hn
    linear_combination h
  · rintro ⟨hz,hn⟩
    refine ⟨z+1,⟨?_,?_⟩,by ring⟩
    · simpa using hz
    · intro h
      apply hn
      linear_combination h

theorem shifted_nonreal_image (P : Polynomial ℝ) (hP : P ≠ 0) (hpos : 0 < P.natDegree) :
    (nonreal (complexPoly (shift P)).roots.toFinset).image (fun z => z-1) =
      nonreal (complexPoly P).roots.toFinset := by
  classical
  ext z
  simp only [mem_image,mem_nonreal,shift_root_iff P hP hpos]
  constructor
  · rintro ⟨a,⟨ha,hi⟩,rfl⟩
    exact ⟨ha,by simpa using hi⟩
  · rintro ⟨hz,hi⟩
    exact ⟨z+1,⟨by simpa using hz,by simpa using hi⟩,by ring⟩

/-- Original (unshifted) polynomial lemma, actual distinct complex roots.
The input degree m and leading power hypothesis match the manuscript. -/
theorem polynomial_bounds (P H : Polynomial ℝ) (m r : ℕ)
    (hr1 : 1 ≤ r) (hrm : r ≤ m) (hdeg : P.natDegree = m)
    (hzero : P.eval 0 = 0) (hform : P = (X + C 1)^m + H)
    (hH : H.natDegree ≤ m-r) :
    r ≤ (awayMinusOne (complexPoly P).roots.toFinset).card ∧
    2*((r-1)/2) ≤ (nonreal (complexPoly P).roots.toFinset).card := by
  have hp : 0 < P.natDegree := by omega
  have hn : P ≠ 0 := by intro h; rw [h,Polynomial.natDegree_zero] at hp; omega
  let F := shift P
  have hf : F.natDegree = m := (shift_degree P).trans hdeg
  have hfn : F ≠ 0 := by intro h; rw [h,Polynomial.natDegree_zero] at hf; omega
  have hf1 : F.eval 1 = 0 := by
    simp [F,shift,Polynomial.eval_comp,hzero]
  have hfForm : F = X^m + shift H := by
    change P.comp (X-C 1) = _
    rw [hform,Polynomial.add_comp,Polynomial.pow_comp,Polynomial.add_comp,
      Polynomial.X_comp,Polynomial.C_comp]
    simp [shift,sub_add_cancel]
  have hfGap : ∀ k : ℕ, 1 ≤ k → k < r → F.coeff (F.natDegree-k) = 0 := by
    intro k hk hkr
    rw [hf,hfForm,Polynomial.coeff_add,Polynomial.coeff_X_pow]
    have hne : m-k ≠ m := by omega
    rw [if_neg hne,Polynomial.coeff_eq_zero_of_natDegree_lt,add_zero]
    have hh := shift_degree H
    omega
  have ⟨hA,hB⟩ := shifted_polynomial_bounds F hfn r (by omega) hf1 hfGap
  have hinj : Function.Injective (fun z : ℂ => z-1) := by
    intro a b h
    linear_combination h
  classical
  rw [← shifted_nonzero_image P hn hp, Finset.card_image_of_injective _ hinj,
      ← shifted_nonreal_image P hn hp, Finset.card_image_of_injective _ hinj]
  exact ⟨hA,hB⟩


variable {m : ℕ}

def hits (family : Finset (Finset (Fin m))) (T : Finset (Fin m)) : Prop :=
  ∀ A ∈ family, (T ∩ A).Nonempty

def hitSets (family : Finset (Finset (Fin m))) : Finset (Finset (Fin m)) := by
  classical exact univ.filter (hits family)

def hitPoly (family : Finset (Finset (Fin m))) : Polynomial ℝ :=
  ∑ T ∈ hitSets family, X^T.card

@[simp] theorem mem_hitSets {family : Finset (Finset (Fin m))} {T : Finset (Fin m)} :
    T ∈ hitSets family ↔ hits family T := by classical simp [hitSets]

theorem large_hits (family : Finset (Finset (Fin m))) (r : ℕ)
    (hsize : ∀ A ∈ family, r ≤ A.card) (T : Finset (Fin m)) (hT : m-r < T.card) :
    hits family T := by
  classical
  intro A hA
  by_contra! h
  have hsub : A ⊆ Tᶜ := by
    intro x hx
    rw [mem_compl]
    intro ht
    exact h ⟨x,mem_inter.mpr ⟨ht,hx⟩⟩
  have hle := card_le_card hsub
  rw [card_compl,Fintype.card_fin] at hle
  have ha := hsize A hA
  have hc : T.card ≤ m := by simpa using card_le_univ T
  omega

theorem hit_coeff (family : Finset (Finset (Fin m))) (k : ℕ) :
    (hitPoly family).coeff k = (((hitSets family).filter (fun T => T.card = k)).card : ℝ) := by
  classical
  unfold hitPoly
  rw [Polynomial.finset_sum_coeff,Finset.card_filter,Nat.cast_sum]
  apply sum_congr rfl
  intro T hT
  rw [Polynomial.coeff_X_pow]
  by_cases h : T.card = k
  · simp [h]
  · simp [h,Ne.symm h]

theorem hit_coeff_large (family : Finset (Finset (Fin m))) (r k : ℕ)
    (hsize : ∀ A ∈ family, r ≤ A.card) (hk : m-r < k) :
    (hitPoly family).coeff k = (m.choose k : ℝ) := by
  classical
  rw [hit_coeff]
  have he : (hitSets family).filter (fun T => T.card = k) =
      (univ : Finset (Fin m)).powersetCard k := by
    ext T
    simp only [mem_filter,mem_hitSets,mem_powersetCard_univ]
    constructor
    · exact And.right
    · intro h
      exact ⟨large_hits family r hsize T (by omega),h⟩
  rw [he,card_powersetCard,card_univ,Fintype.card_fin]

theorem hit_degree (family : Finset (Finset (Fin m))) (r : ℕ)
    (hr1 : 1 ≤ r) (hrm : r ≤ m) (hsize : ∀ A ∈ family, r ≤ A.card) :
    (hitPoly family).natDegree = m := by
  apply Polynomial.natDegree_eq_of_le_of_coeff_ne_zero
  · rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
    intro N hN
    rw [hit_coeff_large family r N hsize (by omega),Nat.choose_eq_zero_of_lt hN,Nat.cast_zero]
  · rw [hit_coeff_large family r m hsize (by omega),Nat.choose_self,Nat.cast_one]
    exact one_ne_zero

theorem empty_not_hits (family : Finset (Finset (Fin m))) (hf : family.Nonempty) :
    ¬hits family ∅ := by
  intro h
  obtain ⟨A,hA⟩ := hf
  simpa using h A hA

theorem hit_eval_zero (family : Finset (Finset (Fin m))) (hf : family.Nonempty) :
    (hitPoly family).eval 0 = 0 := by
  classical
  rw [← Polynomial.coeff_zero_eq_eval_zero,hit_coeff]
  have he : (hitSets family).filter (fun T => T.card = 0) = ∅ := by
    ext T
    simp only [mem_filter,mem_hitSets,card_eq_zero,not_mem_empty,iff_false]
    rintro ⟨hh,rfl⟩
    exact empty_not_hits family hf hh
  rw [he,card_empty,Nat.cast_zero]

/-- Full finite hitting-set distinct-root bounds (not just the moment implication).
The integer r is any positive common lower bound on constraint sizes. -/
theorem hitting_set_bounds (family : Finset (Finset (Fin m))) (hf : family.Nonempty)
    (r : ℕ) (hr1 : 1 ≤ r) (hsize : ∀ A ∈ family, r ≤ A.card) :
    r ≤ (awayMinusOne (complexPoly (hitPoly family)).roots.toFinset).card ∧
    2*((r-1)/2) ≤ (nonreal (complexPoly (hitPoly family)).roots.toFinset).card := by
  obtain ⟨A,hA⟩ := hf
  have hf : family.Nonempty := ⟨A,hA⟩
  have ha := hsize A hA
  have hc : A.card ≤ m := by simpa using card_le_univ A
  have hrm : r ≤ m := by omega
  let H := hitPoly family - (X + C 1)^m
  apply polynomial_bounds (hitPoly family) H m r hr1 hrm
    (hit_degree family r hr1 hrm hsize) (hit_eval_zero family hf)
  · dsimp [H]; ring
  · rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
    intro N hN
    dsimp [H]
    rw [Polynomial.coeff_sub,hit_coeff_large family r N hsize hN,Polynomial.coeff_X_add_C_pow]
    simp

end
end HittingRoots
