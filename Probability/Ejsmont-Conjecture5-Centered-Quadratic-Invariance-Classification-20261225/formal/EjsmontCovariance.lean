import Mathlib.Analysis.MeanInequalities
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace Ejsmont
noncomputable section
open scoped BigOperators

def bilinear {ι : Type*} [Fintype ι] (D : ι→ι→ℝ) (u v : ι→ℝ) : ℝ :=
  ∑ i, ∑ j, u i*D i j*v j

def quadratic {ι : Type*} [Fintype ι] (D : ι→ι→ℝ) (u : ι→ℝ) : ℝ :=
  bilinear D u u

def basis {ι : Type*} [DecidableEq ι] (i : ι) : ι→ℝ :=
  fun j => if j=i then 1 else 0

def identity {ι : Type*} [DecidableEq ι] (i j : ι) : ℝ := if i=j then 1 else 0

theorem basis_sum {ι : Type*} [Fintype ι] [DecidableEq ι] (i : ι) :
    (∑ j, basis i j)=1 := by simp [basis]

theorem bilinear_basis {ι : Type*} [Fintype ι] [DecidableEq ι]
    (D : ι→ι→ℝ) (i j : ι) : bilinear D (basis i) (basis j)=D i j := by
  unfold bilinear basis
  simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
  simp only [ite_mul,one_mul,zero_mul,Finset.sum_ite_eq',Finset.mem_univ,if_true]

theorem bilinear_sub_left {ι : Type*} [Fintype ι]
    (D : ι→ι→ℝ) (u v w : ι→ℝ) :
    bilinear D (fun i => u i-v i) w = bilinear D u w-bilinear D v w := by
  simp [bilinear,sub_mul,Finset.sum_sub_distrib]

theorem bilinear_sub_right {ι : Type*} [Fintype ι]
    (D : ι→ι→ℝ) (u v w : ι→ℝ) :
    bilinear D u (fun i => v i-w i) = bilinear D u v-bilinear D u w := by
  simp [bilinear,mul_sub,Finset.sum_sub_distrib]

theorem contrast_basis {ι : Type*} [Fintype ι] [DecidableEq ι] (i j : ι) :
    (∑ k : ι, (basis i k-basis j k))=0 := by rw [Finset.sum_sub_distrib,basis_sum,basis_sum,sub_self]

/-- A symmetric form vanishing on all contrasts has a pure common-direction
kernel, with entries equal to the mean of the diagonal entries. -/
theorem contrast_null_entries {ι : Type*} [Fintype ι] [DecidableEq ι] (D : ι→ι→ℝ)
    (hsym : ∀ i j, D i j=D j i)
    (hnull : ∀ u : ι→ℝ, (∑ i : ι, u i)=0 → quadratic D u=0) (i j : ι) :
    D i j=(D i i+D j j)/2 := by
  have h := hnull (fun k => basis i k-basis j k) (contrast_basis i j)
  unfold quadratic at h
  rw [bilinear_sub_left,bilinear_sub_right,bilinear_sub_right,
    bilinear_basis,bilinear_basis,bilinear_basis,bilinear_basis,hsym j i] at h
  linarith

theorem quadratic_identity {ι : Type*} [Fintype ι] [DecidableEq ι]
    (u : ι→ℝ) : quadratic (fun i j => identity i j) u=∑ i,u i^2 := by
  unfold quadratic bilinear identity
  apply Finset.sum_congr rfl
  intro i hi
  simp only [mul_ite,ite_mul,mul_one,mul_zero,zero_mul,Finset.sum_ite_eq,Finset.mem_univ,if_true]
  ring

theorem quadratic_sub_scaled_identity {ι : Type*} [Fintype ι] [DecidableEq ι]
    (sigma : ι→ι→ℝ) (ell : ℝ) (u : ι→ℝ) :
    quadratic (fun i j => sigma i j-ell*identity i j) u =
      quadratic sigma u-ell*(∑ i,u i^2) := by
  unfold quadratic bilinear
  have he : (∑ i : ι, ∑ j : ι, u i*(sigma i j-ell*identity i j)*u j) =
    (∑ i : ι, ∑ j : ι, u i*sigma i j*u j) -
      ∑ i : ι, ∑ j : ι, ell*(u i*identity i j*u j) := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [he]
  simp_rw [← Finset.mul_sum]
  rw [← quadratic_identity u]
  rfl

def twoBlock {m k : ℕ} (ell c : ℝ) : Sum (Fin m) (Fin k)→Sum (Fin m) (Fin k)→ℝ
  | .inl i,.inl j => ell*identity i j+2*c
  | .inr i,.inr j => ell*identity i j-2*c
  | _,_ => 0

/-- Full deterministic necessary block covariance classification,
derived directly from pairwise contrasts. -/
theorem block_classification {m k : ℕ} (hm : 0<m) (hk : 0<k)
    (sigma : Sum (Fin m) (Fin k)→Sum (Fin m) (Fin k)→ℝ) (ell : ℝ)
    (hsym : ∀ i j, sigma i j=sigma j i)
    (hcross : ∀ i j, sigma (.inl i) (.inr j)=0)
    (hiso : ∀ u : Sum (Fin m) (Fin k)→ℝ, (∑ i,u i)=0 →
      quadratic sigma u=ell*(∑ i,u i^2)) :
    ∃ c : ℝ, sigma=twoBlock ell c := by
  let D : Sum (Fin m) (Fin k)→Sum (Fin m) (Fin k)→ℝ :=
    fun i j => sigma i j-ell*identity i j
  have hDsym : ∀ i j, D i j=D j i := by
    intro i j
    unfold D identity
    rw [hsym i j]
    simp [eq_comm]
  have hDnull : ∀ u : Sum (Fin m) (Fin k)→ℝ, (∑ i,u i)=0 → quadratic D u=0 := by
    intro u hu
    unfold D
    rw [quadratic_sub_scaled_identity,hiso u hu,sub_self]
  have hD := contrast_null_entries D hDsym hDnull
  let i0 : Fin m := ⟨0,hm⟩
  let j0 : Fin k := ⟨0,hk⟩
  let c := D (.inl i0) (.inl i0)/2
  have hCrossD : ∀ (i : Fin m) (j : Fin k), D (.inl i) (.inr j)=0 := by
    intro i j
    simp [D,identity,hcross i j]
  have hdiagL : ∀ (i : Fin m), D (.inl i) (.inl i)=2*c := by
    intro i
    have h1 := hD (.inl i) (.inr j0)
    have h2 := hD (.inl i0) (.inr j0)
    rw [hCrossD i j0] at h1
    rw [hCrossD i0 j0] at h2
    unfold c
    linarith
  have hdiagR : ∀ (j : Fin k), D (.inr j) (.inr j)= -2*c := by
    intro j
    have hh := hD (.inl i0) (.inr j)
    rw [hCrossD i0 j,hdiagL i0] at hh
    linear_combination -2*hh
  refine ⟨c,?_⟩
  funext i j
  rcases i with i|i <;> rcases j with j|j
  · have hh := hD (.inl i) (.inl j)
    rw [hdiagL i,hdiagL j] at hh
    unfold D identity at hh
    simp [twoBlock,identity] at *
    linarith
  · exact hcross i j
  · exact (hsym (.inr i) (.inl j)).trans (hcross j i)
  · have hh := hD (.inr i) (.inr j)
    rw [hdiagR i,hdiagR j] at hh
    unfold D identity at hh
    simp [twoBlock,identity] at *
    linarith


theorem quadratic_constant_identity {ι : Type*} [Fintype ι] [DecidableEq ι]
    (ell d : ℝ) (u : ι→ℝ) :
    quadratic (fun i j => ell*identity i j+d) u =
      ell*(∑ i,u i^2)+d*(∑ i,u i)^2 := by
  have he : (∑ i : ι, ∑ j : ι, u i*(ell*identity i j+d)*u j) =
      (∑ i : ι, ∑ j : ι, ell*(u i*identity i j*u j)) +
      ∑ i : ι, ∑ j : ι, d*(u i*u j) := by
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i hi
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  unfold quadratic bilinear
  rw [he]
  simp_rw [← Finset.mul_sum]
  have hh : (∑ i : ι, u i*(∑ j : ι,u j))=(∑ i, u i)^2 := by
    rw [← Finset.sum_mul,pow_two]
  rw [hh,← quadratic_identity u]
  rfl

theorem twoBlock_form {m k : ℕ} (ell c : ℝ) (u : Sum (Fin m) (Fin k)→ℝ) :
    quadratic (twoBlock ell c) u =
      ell*((∑ i : Fin m, (u (.inl i))^2)+(∑ j : Fin k, (u (.inr j))^2))+
      2*c*((∑ i : Fin m, u (.inl i))^2-(∑ j : Fin k, u (.inr j))^2) := by
  have he : quadratic (twoBlock ell c) u =
      quadratic (fun i j : Fin m => ell*identity i j+2*c) (fun i => u (.inl i))+
      quadratic (fun i j : Fin k => ell*identity i j-2*c) (fun i => u (.inr i)) := by
    unfold quadratic bilinear
    rw [Fintype.sum_sum_type]
    simp_rw [Fintype.sum_sum_type]
    simp [twoBlock]
  rw [he,quadratic_constant_identity]
  have hh : (fun i j : Fin k => ell*identity i j-2*c) =
      (fun i j => ell*identity i j+(-2*c)) := by funext i j; ring
  rw [hh,quadratic_constant_identity]
  ring

theorem twoBlock_contrast {m k : ℕ} (ell c : ℝ) (u : Sum (Fin m) (Fin k)→ℝ)
    (hu : (∑ i,u i)=0) :
    quadratic (twoBlock ell c) u=ell*(∑ i,u i^2) := by
  rw [Fintype.sum_sum_type] at hu
  rw [twoBlock_form,Fintype.sum_sum_type]
  have hsq : (∑ i : Fin m,u (.inl i))^2=(∑ j : Fin k,u (.inr j))^2 := by
    have h : (∑ i : Fin m,u (.inl i))=-(∑ j : Fin k,u (.inr j)) := by linarith
    rw [h,neg_sq]
  rw [hsq,sub_self,mul_zero,add_zero]

theorem twoBlock_symmetric {m k : ℕ} (ell c : ℝ) (i j : Sum (Fin m) (Fin k)) :
    twoBlock ell c i j=twoBlock ell c j i := by
  rcases i with i|i <;> rcases j with j|j <;> simp [twoBlock,identity,eq_comm]

def psd {ι : Type*} [Fintype ι] (D : ι→ι→ℝ) : Prop :=
  ∀ u : ι→ℝ, 0≤quadratic D u

theorem sum_squared_bound {n : ℕ} (x : Fin n→ℝ) :
    (∑ i,x i)^2≤(n:ℝ)*(∑ i,x i^2) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (fun _ : Fin n => (1:ℝ)) x
  simpa [Finset.sum_const] using h

theorem psd_twoBlock {m k : ℕ} (hm : 0<m) (hk : 0<k) {ell c : ℝ} (hell : 0<ell) :
    psd (twoBlock (m:=m) (k:=k) ell c) ↔ -(ell/(2*(m:ℝ)))≤c ∧ c≤ell/(2*(k:ℝ)) := by
  have hmR : 0<(m:ℝ) := by exact_mod_cast hm
  have hkR : 0<(k:ℝ) := by exact_mod_cast hk
  constructor
  · intro h
    let l : Sum (Fin m) (Fin k)→ℝ := Sum.elim (fun _ => 1) (fun _ => 0)
    let r : Sum (Fin m) (Fin k)→ℝ := Sum.elim (fun _ => 0) (fun _ => 1)
    have hl := h l
    have hr := h r
    rw [twoBlock_form] at hl hr
    simp [l,r,Finset.sum_const] at hl hr
    have hl' : 0≤(m:ℝ)*(ell+2*(m:ℝ)*c) := by nlinarith
    have hr' : 0≤(k:ℝ)*(ell-2*(k:ℝ)*c) := by nlinarith
    have hL := nonneg_of_mul_nonneg_right hl' hmR
    have hR := nonneg_of_mul_nonneg_right hr' hkR
    constructor
    · rw [← neg_div]
      apply (div_le_iff₀ (by positivity : 0<2*(m:ℝ))).2
      linarith
    · apply (le_div_iff₀ (by positivity : 0<2*(k:ℝ))).2
      linarith
  · rintro ⟨hcL,hcR⟩ u
    rw [twoBlock_form]
    have hsumL := sum_squared_bound (fun i : Fin m => u (.inl i))
    have hsumR := sum_squared_bound (fun i : Fin k => u (.inr i))
    have hL0 : 0≤(∑ i : Fin m,(u (.inl i))^2) := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
    have hR0 : 0≤(∑ i : Fin k,(u (.inr i))^2) := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
    have hL : 0≤ell+2*(m:ℝ)*c := by
      rw [← neg_div] at hcL
      have h := (div_le_iff₀ (by positivity : 0<2*(m:ℝ))).1 hcL
      linarith
    have hR : 0≤ell-2*(k:ℝ)*c := by
      have h := (le_div_iff₀ (by positivity : 0<2*(k:ℝ))).1 hcR
      linarith
    by_cases hc : 0≤c
    · have ha : 0≤ell*(∑ i : Fin m,(u (.inl i))^2) := mul_nonneg hell.le hL0
      have hb : 0≤2*c*(∑ i : Fin m,u (.inl i))^2 := by positivity
      have hmul := mul_le_mul_of_nonneg_left hsumR (show 0≤2*c by positivity)
      have hprod := mul_nonneg hR hR0
      nlinarith
    · have hc0 : c≤0 := le_of_not_ge hc
      have ha : 0≤ell*(∑ i : Fin k,(u (.inr i))^2) := mul_nonneg hell.le hR0
      have hb : 0≤(-2*c)*(∑ i : Fin k,u (.inr i))^2 := mul_nonneg (by linarith) (sq_nonneg _)
      have hmul := mul_le_mul_of_nonneg_left hsumL (show 0≤-2*c by linarith)
      have hprod := mul_nonneg hL hL0
      nlinarith


def pd {ι : Type*} [Fintype ι] (D : ι→ι→ℝ) : Prop :=
  ∀ u : ι→ℝ, (∃ i, u i≠0) → 0<quadratic D u

theorem sum_squared_pos {n : ℕ} (x : Fin n→ℝ) (h : ∃ i,x i≠0) :
    0<∑ i,x i^2 := by
  obtain ⟨i,hi⟩ := h
  exact lt_of_lt_of_le (sq_pos_of_ne_zero hi)
    (Finset.single_le_sum (fun j _ => sq_nonneg (x j)) (Finset.mem_univ i))

theorem pd_twoBlock {m k : ℕ} (hm : 0<m) (hk : 0<k) {ell c : ℝ} (hell : 0<ell) :
    pd (twoBlock (m:=m) (k:=k) ell c) ↔ -(ell/(2*(m:ℝ)))<c ∧ c<ell/(2*(k:ℝ)) := by
  have hmR : 0<(m:ℝ) := by exact_mod_cast hm
  have hkR : 0<(k:ℝ) := by exact_mod_cast hk
  constructor
  · intro h
    let l : Sum (Fin m) (Fin k)→ℝ := Sum.elim (fun _ => 1) (fun _ => 0)
    let r : Sum (Fin m) (Fin k)→ℝ := Sum.elim (fun _ => 0) (fun _ => 1)
    have hl := h l ⟨.inl ⟨0,hm⟩,by norm_num [l]⟩
    have hr := h r ⟨.inr ⟨0,hk⟩,by norm_num [r]⟩
    rw [twoBlock_form] at hl hr
    simp [l,r,Finset.sum_const] at hl hr
    have hl' : 0<(m:ℝ)*(ell+2*(m:ℝ)*c) := by nlinarith
    have hr' : 0<(k:ℝ)*(ell-2*(k:ℝ)*c) := by nlinarith
    have hL := pos_of_mul_pos_right hl' hmR.le
    have hR := pos_of_mul_pos_right hr' hkR.le
    constructor
    · rw [← neg_div]
      apply (div_lt_iff₀ (by positivity : 0<2*(m:ℝ))).2
      linarith
    · apply (lt_div_iff₀ (by positivity : 0<2*(k:ℝ))).2
      linarith
  · rintro ⟨hcL,hcR⟩ u hu
    rw [twoBlock_form]
    have hsumL := sum_squared_bound (fun i : Fin m => u (.inl i))
    have hsumR := sum_squared_bound (fun i : Fin k => u (.inr i))
    have hL0 : 0≤(∑ i : Fin m,(u (.inl i))^2) := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
    have hR0 : 0≤(∑ i : Fin k,(u (.inr i))^2) := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
    have hL : 0<ell+2*(m:ℝ)*c := by
      rw [← neg_div] at hcL
      have h := (div_lt_iff₀ (by positivity : 0<2*(m:ℝ))).1 hcL
      linarith
    have hR : 0<ell-2*(k:ℝ)*c := by
      have h := (lt_div_iff₀ (by positivity : 0<2*(k:ℝ))).1 hcR
      linarith
    have hu' : (0<∑ i : Fin m,(u (.inl i))^2) ∨ (0<∑ i : Fin k,(u (.inr i))^2) := by
      obtain ⟨i,hi⟩ := hu
      rcases i with i|i
      · left; exact sum_squared_pos (fun i => u (.inl i)) ⟨i,hi⟩
      · right; exact sum_squared_pos (fun i => u (.inr i)) ⟨i,hi⟩
    by_cases hc : 0≤c
    · have ha : 0≤ell*(∑ i : Fin m,(u (.inl i))^2) := mul_nonneg hell.le hL0
      have hb : 0≤2*c*(∑ i : Fin m,u (.inl i))^2 := by positivity
      have hmul := mul_le_mul_of_nonneg_left hsumR (show 0≤2*c by positivity)
      have hprod := mul_nonneg hR.le hR0
      rcases hu' with hh|hh
      · have hpos := mul_pos hell hh
        nlinarith
      · have hpos := mul_pos hR hh
        nlinarith
    · have hc0 : c≤0 := le_of_not_ge hc
      have ha : 0≤ell*(∑ i : Fin k,(u (.inr i))^2) := mul_nonneg hell.le hR0
      have hb : 0≤(-2*c)*(∑ i : Fin k,u (.inr i))^2 := mul_nonneg (by linarith) (sq_nonneg _)
      have hmul := mul_le_mul_of_nonneg_left hsumL (show 0≤-2*c by linarith)
      have hprod := mul_nonneg hL.le hL0
      rcases hu' with hh|hh
      · have hpos := mul_pos hL hh
        nlinarith
      · have hpos := mul_pos hell hh
        nlinarith

theorem diagonal_positive {m k : ℕ} (hm : 2≤m) (hk : 2≤k) {ell c : ℝ} (hell : 0<ell)
    (hpsd : psd (twoBlock (m:=m) (k:=k) ell c)) (i : Sum (Fin m) (Fin k)) :
    0<twoBlock ell c i i := by
  have ⟨hcL,hcR⟩ := (psd_twoBlock (show 0<m by omega) (show 0<k by omega) hell).1 hpsd
  have hmR : (2:ℝ)≤m := by exact_mod_cast hm
  have hkR : (2:ℝ)≤k := by exact_mod_cast hk
  have hL : -(ell/(2*(m:ℝ)))≥-(ell/4) := by
    have hdiv : ell/(2*(m:ℝ))≤ell/4 := by
      apply (div_le_div_iff₀ (by positivity) (by norm_num : (0:ℝ)<4)).2
      nlinarith [mul_nonneg hell.le (by linarith : 0≤(m:ℝ)-2)]
    linarith
  have hR : ell/(2*(k:ℝ))≤ell/4 := by
    apply (div_le_div_iff₀ (by positivity) (by norm_num : (0:ℝ)<4)).2
    nlinarith [mul_nonneg hell.le (by linarith : 0≤(k:ℝ)-2)]
  rcases i with i|i
  · simp [twoBlock,identity]
    linarith
  · simp [twoBlock,identity]
    linarith

theorem offdiagonal_zero_iff {m k : ℕ} (hm : 2≤m) (ell c : ℝ) :
    (∀ i j : Sum (Fin m) (Fin k), i≠j → twoBlock ell c i j=0) ↔ c=0 := by
  constructor
  · intro h
    let i : Fin m := ⟨0,by omega⟩
    let j : Fin m := ⟨1,by omega⟩
    have hij : i≠j := by intro h; have hh:=congrArg Fin.val h; norm_num [i,j] at hh
    have h' := h (.inl i) (.inl j) (by simpa using hij)
    simp [twoBlock,identity,hij] at h'
    linarith
  · rintro rfl i j hij
    rcases i with i|i <;> rcases j with j|j <;> simp [twoBlock,identity] at * <;> simp [hij]

/-- Exact covariance classification on the two blocks, including the PSD
parameter interval. No probability laws are claimed by this theorem. -/
theorem deterministic_classification {m k : ℕ} (hm : 0<m) (hk : 0<k)
    (sigma : Sum (Fin m) (Fin k)→Sum (Fin m) (Fin k)→ℝ) (ell : ℝ) (hell : 0<ell) :
    ((∀ i j, sigma i j=sigma j i) ∧
      (∀ i j, sigma (.inl i) (.inr j)=0) ∧ psd sigma ∧
      (∀ u : Sum (Fin m) (Fin k)→ℝ, (∑ i,u i)=0 → quadratic sigma u=ell*(∑ i,u i^2))) ↔
      ∃ c : ℝ, sigma=twoBlock ell c ∧ -(ell/(2*(m:ℝ)))≤c ∧ c≤ell/(2*(k:ℝ)) := by
  constructor
  · rintro ⟨hsym,hcross,hpsd,hiso⟩
    obtain ⟨c,hc⟩ := block_classification hm hk sigma ell hsym hcross hiso
    rw [hc] at hpsd
    exact ⟨c,hc,(psd_twoBlock hm hk hell).1 hpsd⟩
  · rintro ⟨c,rfl,hlo,hhi⟩
    exact ⟨twoBlock_symmetric ell c,fun i j => rfl,(psd_twoBlock hm hk hell).2 ⟨hlo,hhi⟩,
      fun u hu => twoBlock_contrast ell c u hu⟩

def exampleSigma : Sum (Fin 2) (Fin 2)→Sum (Fin 2) (Fin 2)→ℝ := twoBlock 1 (1/8)

theorem example_positive_definite : pd exampleSigma := by
  unfold exampleSigma
  apply (pd_twoBlock (by norm_num : 0<2) (by norm_num : 0<2) (by norm_num : (0:ℝ)<1)).2
  norm_num

theorem example_entries :
    exampleSigma (.inl 0) (.inl 0)=5/4 ∧
    exampleSigma (.inl 0) (.inl 1)=1/4 ∧
    exampleSigma (.inr 0) (.inr 0)=3/4 ∧
    exampleSigma (.inr 0) (.inr 1)= -1/4 ∧
    exampleSigma (.inl 0) (.inr 0)=0 := by
  norm_num [exampleSigma,twoBlock,identity]

theorem example_contrast (u : Sum (Fin 2) (Fin 2)→ℝ) (hu : (∑ i,u i)=0) :
    quadratic exampleSigma u=∑ i,u i^2 := by
  simpa [exampleSigma] using twoBlock_contrast 1 (1/8) u hu

/-- Actual centering projection on any nonempty finite coordinate set. -/
def center {ι : Type*} [Fintype ι] (u : ι→ℝ) (i : ι) : ℝ :=
  u i-(∑ j,u j)/(Fintype.card ι:ℝ)

theorem center_sum_zero {ι : Type*} [Fintype ι] [Nonempty ι] (u : ι→ℝ) :
    (∑ i,center u i)=0 := by
  unfold center
  rw [Finset.sum_sub_distrib,Finset.sum_const,Finset.card_univ,nsmul_eq_mul]
  have h : (Fintype.card ι:ℝ)≠0 := by exact_mod_cast (Fintype.card_ne_zero : Fintype.card ι≠0)
  field_simp

theorem center_fixed {ι : Type*} [Fintype ι] {u : ι→ℝ} (hu : (∑ i,u i)=0) :
    center u=u := by funext i; simp [center,hu]

theorem center_add {ι : Type*} [Fintype ι] (u v : ι→ℝ) (i : ι) :
    center (fun j => u j+v j) i=center u i+center v i := by
  unfold center
  rw [Finset.sum_add_distrib]
  ring

theorem quadratic_add {ι : Type*} [Fintype ι] (D : ι→ι→ℝ) (u v : ι→ℝ) :
    quadratic D (fun i => u i+v i)=quadratic D u+quadratic D v+bilinear D u v+bilinear D v u := by
  unfold quadratic bilinear
  simp_rw [add_mul,mul_add,Finset.sum_add_distrib]
  ring

theorem bilinear_symmetric {ι : Type*} [Fintype ι] (D : ι→ι→ℝ)
    (hs : ∀ i j, D i j=D j i) (u v : ι→ℝ) : bilinear D u v=bilinear D v u := by
  unfold bilinear
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i hi
  apply Finset.sum_congr rfl
  intro j hj
  rw [hs j i]
  ring

/-- Full bilinear projected covariance identity, formulated using the
actual center map rather than a matrix basis convention. -/
theorem projected_bilinear {ι : Type*} [Fintype ι] [Nonempty ι]
    (D : ι→ι→ℝ) (ell : ℝ) (hs : ∀ i j,D i j=D j i)
    (hiso : ∀ u : ι→ℝ, (∑ i,u i)=0 → quadratic D u=ell*(∑ i,u i^2))
    (u v : ι→ℝ) :
    bilinear D (center u) (center v)=ell*(∑ i,center u i*center v i) := by
  have hu := hiso (center u) (center_sum_zero u)
  have hv := hiso (center v) (center_sum_zero v)
  have huv := hiso (fun i => center u i+center v i) (by rw [Finset.sum_add_distrib,center_sum_zero,center_sum_zero,zero_add])
  rw [quadratic_add,bilinear_symmetric D hs (center v) (center u),hu,hv] at huv
  have he : (∑ i,(center u i+center v i)^2)=
      (∑ i,center u i^2)+(∑ i,center v i^2)+2*(∑ i,center u i*center v i) := by
    have hh : (∑ i,(center u i+center v i)^2)=
      ∑ i, (center u i^2+center v i^2+2*(center u i*center v i)) := by
      apply Finset.sum_congr rfl
      intro i hi; ring
    rw [hh,Finset.sum_add_distrib,Finset.sum_add_distrib,← Finset.mul_sum]
  rw [he] at huv
  nlinarith

theorem example_projected (u v : Sum (Fin 2) (Fin 2)→ℝ) :
    bilinear exampleSigma (center u) (center v)=∑ i,center u i*center v i := by
  have h := projected_bilinear exampleSigma 1 (twoBlock_symmetric 1 (1/8))
    (fun x hx => by rw [example_contrast x hx,one_mul]) u v
  simpa only [one_mul] using h

/-- The affine map from the nonsingleton coordinates to the contrast
subspace, with singleton coordinate zero, is injective. -/
theorem singleton_center_injective {k : ℕ} :
    Function.Injective (fun y : Fin k→ℝ => center (Sum.elim (fun _ : Unit => 0) y)) := by
  intro y z h
  have h0 := congrFun h (Sum.inl ())
  unfold center at h0
  have he : (∑ i : Unit ⊕ Fin k, Sum.elim (fun _ : Unit => 0) y i)/(Fintype.card (Unit ⊕ Fin k):ℝ) =
    (∑ i : Unit ⊕ Fin k, Sum.elim (fun _ : Unit => 0) z i)/(Fintype.card (Unit ⊕ Fin k):ℝ) := by
      change 0-_ = 0-_ at h0
      linarith
  funext i
  have hi := congrFun h (Sum.inr i)
  unfold center at hi
  change y i-_ = z i-_ at hi
  rw [he] at hi
  linarith

/-- Singleton mixture covariance algebra, with arbitrary real k>0.
a is singleton variance, L the mixture scale. -/
theorem singleton_variance_algebra {k a L : ℝ} (hk0 : 1≤k) (ha : 0<a) (hL : a*k/(k+1)<L) :
    0<(k+1)*L/k-a ∧
    (k/(k+1))*(a+((k+1)*L/k-a))=L ∧
    ((k+1)*L/k-a)+L*(1-1/k)=2*L-a ∧ 0<2*L-a := by
  have hk : 0<k := by linarith
  have hk1 : 0<k+1 := by linarith
  have h := (div_lt_iff₀ hk1).1 hL
  have hM : 0<(k+1)*L/k-a := by
    apply sub_pos.mpr
    exact (lt_div_iff₀ hk).2 (by linarith)
  refine ⟨hM,?_,?_,?_⟩
  · field_simp; ring
  · field_simp; ring
  · have hpos : 0<L := lt_of_le_of_lt (by positivity : 0≤a*k/(k+1)) hL
    have he : a≤2*a*k/(k+1) := by
      apply (le_div_iff₀ hk1).2
      nlinarith [mul_nonneg ha.le (show 0≤k-1 by linarith)]
    have hf : 2*a*k/(k+1)=2*(a*k/(k+1)) := by ring
    rw [hf] at he
    linarith

/-- Strict fourth-moment excess for a genuine two-point variance mixture. -/
theorem two_variance_fourth {p v₁ v₂ : ℝ} (hp : 0<p) (hp1 : p<1) (hne : v₁≠v₂) :
    3*(p*v₁^2+(1-p)*v₂^2)>3*(p*v₁+(1-p)*v₂)^2 := by
  have h : 3*(p*v₁^2+(1-p)*v₂^2)-3*(p*v₁+(1-p)*v₂)^2 =
      3*p*(1-p)*(v₁-v₂)^2 := by ring
  have hpos : 0<3*p*(1-p)*(v₁-v₂)^2 :=
    mul_pos (mul_pos (mul_pos (by norm_num) hp) (sub_pos.mpr hp1)) (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))
  linarith

#print axioms singleton_variance_algebra
#print axioms two_variance_fourth
#print axioms singleton_center_injective
#print axioms example_projected
#print axioms deterministic_classification
#print axioms pd_twoBlock
#print axioms psd_twoBlock
#print axioms diagonal_positive
#print axioms offdiagonal_zero_iff
#print axioms example_positive_definite
#print axioms example_entries
#print axioms example_contrast
#print axioms twoBlock_contrast
#print axioms contrast_null_entries
#print axioms block_classification
end
end Ejsmont
