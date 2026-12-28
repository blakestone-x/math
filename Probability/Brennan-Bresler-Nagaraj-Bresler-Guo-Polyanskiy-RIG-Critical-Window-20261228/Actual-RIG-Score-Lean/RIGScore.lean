import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
open Finset Classical
open scoped BigOperators
noncomputable section
namespace RIGScore
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSectionVars false
variable {E : Type*} [Fintype E] [DecidableEq E]
def weightBit (q : ℝ) (b : Bool) : ℝ := if b then q else 1-q
def y (q : ℝ) (b : Bool) : ℝ := ((if b then 1 else 0)-q)/q
def r (q : ℝ) : ℝ := (1-q)/q
def weight (q : ℝ) (a : E → Bool) : ℝ := ∏ e, weightBit q (a e)
def expect (q : ℝ) (f : (E → Bool) → ℝ) : ℝ := ∑ a, weight q a * f a
def mono (q : ℝ) (H : Finset E) (a : E → Bool) : ℝ :=
  ∏ e : E, if e ∈ H then y q (a e) else 1
theorem mono_prod (q : ℝ) (H : Finset E) (a : E → Bool) :
    mono q H a = ∏ e ∈ H, y q (a e) := by
  unfold mono
  rw [← Finset.prod_filter]
  simp
theorem bit_weight_sum (q : ℝ) : ∑ b : Bool, weightBit q b = 1 := by
  rw [Fintype.sum_bool]
  simp [weightBit]
theorem bit_center (q : ℝ) (hq : q ≠ 0) :
    ∑ b : Bool, weightBit q b * y q b = 0 := by
  rw [Fintype.sum_bool]
  simp [weightBit,y]
  field_simp
  ring
theorem bit_second (q : ℝ) (hq : q ≠ 0) :
    ∑ b : Bool, weightBit q b * (y q b)^2 = r q := by
  rw [Fintype.sum_bool]
  simp [weightBit,y,r]
  field_simp
  ring
theorem y_true (q : ℝ) : y q true = r q := by simp [y,r]
theorem one_add_y (q : ℝ) (hq : q ≠ 0) (b : Bool) :
    1+y q b = if b then 1/q else 0 := by
  cases b <;> simp [y,hq] <;> field_simp <;> ring
theorem expect_factor (q : ℝ) (g : E → Bool → ℝ) :
    expect q (fun a => ∏ e, g e (a e)) =
      ∏ e, ∑ b : Bool, weightBit q b * g e b := by
  unfold expect weight
  simp_rw [← Finset.prod_mul_distrib]
  exact (Fintype.prod_sum (fun e b => weightBit q b * g e b)).symm
theorem expect_one (q : ℝ) : expect (E:=E) q (fun _ => 1) = 1 := by
  calc
    _ = expect q (fun a : E → Bool => ∏ _ : E, (1:ℝ)) := by simp
    _ = ∏ _ : E, ∑ b : Bool, weightBit q b * 1 := expect_factor q (fun _ _ => 1)
    _ = 1 := by simp only [mul_one,bit_weight_sum,Finset.prod_const_one]
theorem expect_add (q : ℝ) (f g : (E → Bool) → ℝ) :
    expect q (fun a => f a+g a) = expect q f + expect q g := by
  simp [expect,mul_add,Finset.sum_add_distrib]
theorem expect_mul_const (q c : ℝ) (f : (E → Bool) → ℝ) :
    expect q (fun a => c*f a) = c*expect q f := by
  unfold expect
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro a _
  ring
theorem expect_sum {I : Type*} (q : ℝ) (S : Finset I) (f : I → (E → Bool) → ℝ) :
    expect q (fun a => ∑ i ∈ S, f i a) = ∑ i ∈ S, expect q (f i) := by
  unfold expect
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
theorem mono_empty (q : ℝ) (a : E → Bool) : mono q ∅ a = 1 := by simp [mono]
theorem expect_mono_pair (q : ℝ) (hq : q ≠ 0) (H K : Finset E) :
    expect q (fun a => mono q H a * mono q K a) =
      if H = K then (r q)^H.card else 0 := by
  unfold mono
  simp_rw [← Finset.prod_mul_distrib]
  rw [expect_factor q (fun e b => (if e ∈ H then y q b else 1) * (if e ∈ K then y q b else 1))]
  by_cases h : H = K
  · subst K
    rw [if_pos rfl]
    have hfac (e : E) :
        (∑ b : Bool, weightBit q b *
          ((if e ∈ H then y q b else 1) * (if e ∈ H then y q b else 1))) =
          if e ∈ H then r q else 1 := by
      by_cases he : e ∈ H
      · simp only [he,if_true,← pow_two,bit_second q hq]
      · simp only [he, if_false,mul_one,bit_weight_sum]
    simp_rw [hfac]
    rw [← Finset.prod_filter]
    simp
  · rw [if_neg h]
    have he : ∃ e : E, (e ∈ H ∧ e ∉ K) ∨ (e ∈ K ∧ e ∉ H) := by
      by_contra hh
      push Not at hh
      apply h
      ext e
      exact ⟨(hh e).1,(hh e).2⟩
    obtain ⟨e,he⟩ := he
    apply Finset.prod_eq_zero (Finset.mem_univ e)
    rcases he with ⟨hH,hK⟩ | ⟨hK,hH⟩ <;>
      simp only [hH,hK,if_true,if_false,mul_one,one_mul,bit_center q hq]
theorem expect_mono (q : ℝ) (hq : q ≠ 0) {H : Finset E} (hH : H.Nonempty) :
    expect q (mono q H) = 0 := by
  have h := expect_mono_pair q hq H ∅
  simpa [mono_empty,hH.ne_empty] using h
def score (q ε : ℝ) (S : Finset (Finset E)) (a : E → Bool) : ℝ :=
  ε * ∑ H ∈ S, mono q H a
theorem score_mean (q ε : ℝ) (hq : q ≠ 0) (S : Finset (Finset E))
    (hS : ∀ H ∈ S, H.Nonempty) :
    expect q (score q ε S) = 0 := by
  unfold score
  rw [expect_mul_const,expect_sum]
  rw [Finset.sum_eq_zero (fun H hH => expect_mono q hq (hS H hH)),mul_zero]
theorem score_second (q ε : ℝ) (hq : q ≠ 0) (S : Finset (Finset E)) :
    expect q (fun a => score q ε S a ^2) =
      ε^2 * ∑ H ∈ S, (r q)^H.card := by
  simp only [score,mul_pow]
  rw [expect_mul_const]
  simp only [pow_two]
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [expect_sum,← Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro H hH
  rw [expect_sum]
  simp_rw [expect_mono_pair q hq]
  rw [Finset.sum_eq_single H]
  · simp
  · intro K _ hK
    simp [Ne.symm hK]
  · exact fun h => (h hH).elim

abbrev Inside (T : Finset E) := {e : E // e ∈ T}
abbrev Outside (T : Finset E) := {e : E // e ∉ T}
def splice (T : Finset E) (u : Inside T → Bool) (v : Outside T → Bool) (e : E) : Bool :=
  if h : e ∈ T then u ⟨e,h⟩ else v ⟨e,h⟩
def bitSplit (T : Finset E) : (E → Bool) ≃ (Inside T → Bool) × (Outside T → Bool) where
  toFun a := (fun e => a e.val,fun e => a e.val)
  invFun p := splice T p.1 p.2
  left_inv a := by
    funext e
    change (if h : e ∈ T then a (⟨e,h⟩ : Inside T).val else a (⟨e,h⟩ : Outside T).val) = a e
    split <;> rfl
  right_inv p := by
    apply Prod.ext
    · funext e; simp [splice,e.property]
    · funext e; simp [splice,e.property]
@[simp] theorem splice_inside (T : Finset E) (u : Inside T → Bool) (v : Outside T → Bool) (e : Inside T) :
    splice T u v e.val = u e := by simp [splice,e.property]
@[simp] theorem splice_outside (T : Finset E) (u : Inside T → Bool) (v : Outside T → Bool) (e : Outside T) :
    splice T u v e.val = v e := by simp [splice,e.property]
theorem weight_splice (q : ℝ) (T : Finset E) (u : Inside T → Bool) (v : Outside T → Bool) :
    weight q (splice T u v) = weight q u * weight q v := by
  unfold weight
  rw [← Fintype.prod_subtype_mul_prod_subtype (fun e => e ∈ T)
    (fun e => weightBit q (splice T u v e))]
  simp only [splice_inside,splice_outside]
  congr 2
  ext x
  simp
def force (T : Finset E) (a : E → Bool) : E → Bool :=
  splice T (fun _ => true) (fun e => a e.val)
def average (q : ℝ) (T : Finset E) (f : (E → Bool) → ℝ) (a : E → Bool) : ℝ :=
  ∑ u : Inside T → Bool, weight q u * f (splice T u (fun e => a e.val))
def hfactor (q : ℝ) (T : Finset E) (a : E → Bool) : ℝ :=
  ∏ e ∈ T, (1+y q (a e))
def pushedMass (q : ℝ) (T : Finset E) (f : (E → Bool) → ℝ) (a : E → Bool) : ℝ :=
  ∑ b : E → Bool, if force T b = a then weight q b * f b else 0
theorem force_condition (T : Finset E) (u : Inside T → Bool) (v : Outside T → Bool) (a : E → Bool) :
    force T (splice T u v) = a ↔
      (∀ e : Inside T, a e.val = true) ∧ v = fun e : Outside T => a e.val := by
  constructor
  · intro h
    refine ⟨fun e => ?_,funext fun e => ?_⟩
    · have he := congrFun h e.val
      simpa [force] using he.symm
    · have he := congrFun h e.val
      simpa [force] using he
  · rintro ⟨hT,hv⟩
    funext e
    by_cases he : e ∈ T
    · have h := hT ⟨e,he⟩
      simpa only [force,splice,he,dif_pos] using h.symm
    · have h := congrFun hv (⟨e,he⟩ : Outside T)
      simpa only [force,splice,he,dif_neg] using h
theorem forced_mass_split (q : ℝ) (T : Finset E) (f : (E → Bool) → ℝ) (a : E → Bool) :
    pushedMass q T f a =
      if ∀ e : Inside T, a e.val = true then weight q (fun e : Outside T => a e.val) * average q T f a else 0 := by
  unfold pushedMass
  rw [← (bitSplit T).symm.sum_comp (fun b : E → Bool =>
    if force T b = a then weight q b * f b else 0)]
  rw [Fintype.sum_prod_type]
  simp only [bitSplit,Equiv.coe_fn_symm_mk,force_condition,weight_splice]
  simp only [Subtype.forall]
  by_cases h : ∀ e ∈ T, a e = true
  · have hh : (∀ e ∈ T, a e = true) ↔ True := iff_true_intro h
    simp only [hh,true_and,if_true]
    have hs (u : Inside T → Bool) :
        (∑ v : Outside T → Bool,
          if v = (fun e : Outside T => a e.val) then weight q u * weight q v *
            f (splice T u v) else 0) =
          weight q u * weight q (fun e : Outside T => a e.val) *
            f (splice T u (fun e => a e.val)) := by
      rw [Finset.sum_eq_single (fun e : Outside T => a e.val)]
      · simp
      · intro v _ hv
        simp [hv]
      · simp
    simp_rw [hs]
    unfold average
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro u _
    ring
  · have hh : (∀ e ∈ T, a e = true) ↔ False := iff_false_intro h
    simp only [hh,false_and,if_false,Finset.sum_const_zero]
theorem hfactor_weight (q : ℝ) (hq : q ≠ 0) (T : Finset E) (a : E → Bool) :
    weight q a * hfactor q T a =
      if ∀ e : Inside T, a e.val = true then weight q (fun e : Outside T => a e.val) else 0 := by
  have hsplit := weight_splice q T (fun e : Inside T => a e.val) (fun e : Outside T => a e.val)
  have ha : splice T (fun e : Inside T => a e.val) (fun e : Outside T => a e.val) = a :=
    (bitSplit T).left_inv a
  rw [ha] at hsplit
  rw [hsplit]
  unfold hfactor
  have hprod : (∏ e ∈ T, (1+y q (a e))) = ∏ e : Inside T, (1+y q (a e.val)) :=
    Finset.prod_subtype _ (fun e => Iff.rfl) _
  rw [hprod]
  unfold weight
  rw [mul_comm (∏ e : Inside T, weightBit q (a e.val)),mul_assoc,← Finset.prod_mul_distrib]
  have hbit (b : Bool) : weightBit q b*(1+y q b) = if b then 1 else 0 := by
    rw [one_add_y q hq]
    cases b <;> simp [weightBit,hq]
  simp_rw [hbit]
  by_cases h : ∀ e : Inside T, a e.val = true
  · rw [if_pos h]
    simp [h]
  · rw [if_neg h]
    push Not at h
    obtain ⟨e,he⟩ := h
    rw [Finset.prod_eq_zero (Finset.mem_univ e) (by simp [he]),mul_zero]
theorem forced_density_exact (q : ℝ) (hq : q ≠ 0) (T : Finset E)
    (f : (E → Bool) → ℝ) (a : E → Bool) :
    pushedMass q T f a = weight q a * (hfactor q T a * average q T f a) := by
  rw [← mul_assoc,hfactor_weight q hq,forced_mass_split]
  split <;> simp_all

def higher (T : Finset E) : Finset (Finset E) :=
  T.powerset.filter (fun H => 2 ≤ H.card)
theorem hfactor_expansion (q : ℝ) (T : Finset E) (a : E → Bool) :
    hfactor q T a = 1 + ∑ e ∈ T, y q (a e) + ∑ H ∈ higher T, mono q H a := by
  classical
  unfold hfactor
  rw [Finset.prod_one_add]
  simp_rw [← mono_prod]
  have h0 : T.powerset.filter (fun H => H.card = 0) = ({∅} : Finset (Finset E)) := by
    ext H
    simp only [Finset.mem_filter,Finset.mem_powerset,Finset.card_eq_zero,Finset.mem_singleton]
    constructor
    · exact fun h => h.2
    · rintro rfl; exact ⟨Finset.empty_subset _,rfl⟩
  have h1 : T.powerset.filter (fun H => H.card = 1) = T.image (fun e => {e}) := by
    ext H
    simp only [Finset.mem_filter,Finset.mem_powerset,Finset.mem_image]
    constructor
    · rintro ⟨hsub,hcard⟩
      obtain ⟨e,rfl⟩ := Finset.card_eq_one.mp hcard
      exact ⟨e,hsub (Finset.mem_singleton_self _),rfl⟩
    · rintro ⟨e,he,rfl⟩
      simp [he]
  have hpart0 := Finset.sum_filter_add_sum_filter_not T.powerset
    (fun H : Finset E => H.card = 0) (fun H => mono q H a)
  have hpart1 := Finset.sum_filter_add_sum_filter_not
    (T.powerset.filter (fun H : Finset E => H.card ≠ 0))
    (fun H : Finset E => H.card = 1) (fun H => mono q H a)
  have hh1 : (T.powerset.filter (fun H : Finset E => H.card ≠ 0)).filter
      (fun H => H.card = 1) = T.powerset.filter (fun H => H.card = 1) := by
    ext H
    simp only [Finset.mem_filter]
    constructor
    · exact fun h => ⟨h.1.1,h.2⟩
    · exact fun h => ⟨⟨h.1,by omega⟩,h.2⟩
  have hh2 : (T.powerset.filter (fun H : Finset E => H.card ≠ 0)).filter
      (fun H => H.card ≠ 1) = higher T := by
    ext H
    simp only [higher,Finset.mem_filter]
    constructor
    · intro h
      exact ⟨h.1.1,by have := h.1.2; have := h.2; omega⟩
    · intro h
      exact ⟨⟨h.1,by have := h.2; omega⟩,by have := h.2; omega⟩
  rw [h0] at hpart0
  rw [hh1,hh2,h1] at hpart1
  simp only [Finset.sum_singleton,mono_empty] at hpart0
  rw [Finset.sum_image (f := fun H => mono q H a) (fun x _ y _ he => Finset.singleton_injective he)] at hpart1
  have hm (e : E) : mono q {e} a = y q (a e) := by rw [mono_prod,Finset.prod_singleton]
  simp only [hm] at hpart1
  linarith
def triangleScore (q ε : ℝ) (F : Finset (Finset E)) (a : E → Bool) : ℝ :=
  ε * ∑ T ∈ F, ∑ H ∈ higher T, mono q H a
theorem incidence_linear_sum (q : ℝ) (F : Finset (Finset E)) (k : ℕ)
    (hcount : ∀ e : E, (F.filter (fun T => e ∈ T)).card = k) (a : E → Bool) :
    (∑ T ∈ F, ∑ e ∈ T, y q (a e)) = (k:ℝ) * ∑ e : E, y q (a e) := by
  have he (T : Finset E) : (∑ e ∈ T, y q (a e)) =
      ∑ e : E, if e ∈ T then y q (a e) else 0 := by
    rw [← Finset.sum_filter]
    simp
  simp_rw [he]
  rw [Finset.sum_comm,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  rw [← Finset.sum_filter,Finset.sum_const,hcount]
  simp [nsmul_eq_mul]
theorem generator_score_cancellation (q ε : ℝ) (F : Finset (Finset E)) (k : ℕ)
    (hcount : ∀ e : E, (F.filter (fun T => e ∈ T)).card = k) (a : E → Bool) :
    ε * (∑ T ∈ F, (hfactor q T a-1)) - ε*(k:ℝ)*(∑ e : E, y q (a e)) =
      triangleScore q ε F a := by
  have hh (T : Finset E) : hfactor q T a - 1 =
      (∑ e ∈ T, y q (a e)) + ∑ H ∈ higher T, mono q H a := by
    rw [hfactor_expansion]
    ring
  simp_rw [hh,Finset.sum_add_distrib,incidence_linear_sum q F k hcount]
  unfold triangleScore
  ring
def algebraOperator (q ε : ℝ) (F : Finset (Finset E)) (f : (E → Bool) → ℝ)
    (a : E → Bool) : ℝ := ε*∑ T ∈ F, hfactor q T a * (average q T f a - f a)
def physicalForward (q ε : ℝ) (F : Finset (Finset E)) (f : (E → Bool) → ℝ)
    (a : E → Bool) : ℝ := ε*∑ T ∈ F, (pushedMass q T f a - weight q a * f a)
theorem exact_moving_generator (q ε : ℝ) (hq : q ≠ 0) (F : Finset (Finset E)) (k : ℕ)
    (hcount : ∀ e : E, (F.filter (fun T => e ∈ T)).card = k)
    (f : (E → Bool) → ℝ) (a : E → Bool) :
    physicalForward q ε F f a - weight q a * (ε*(k:ℝ)*∑ e : E, y q (a e)) * f a =
      weight q a * (triangleScore q ε F a * f a + algebraOperator q ε F f a) := by
  unfold physicalForward algebraOperator
  simp_rw [forced_density_exact q hq]
  have hh (T : Finset E) : weight q a * (hfactor q T a * average q T f a) -
      weight q a * f a =
      weight q a * ((hfactor q T a-1)*f a + hfactor q T a*(average q T f a-f a)) := by ring
  simp_rw [hh,← Finset.mul_sum,Finset.sum_add_distrib,← Finset.sum_mul]
  have h := generator_score_cancellation q ε F k hcount a
  nlinarith [congrArg (fun t : ℝ => weight q a * t * f a) h]

theorem higher_triangle {T : Finset E} (hT : T.card = 3) :
    higher T = T.powersetCard 2 ∪ {T} := by
  ext H
  simp only [higher,Finset.mem_filter,Finset.mem_powerset,Finset.mem_union,
    Finset.mem_powersetCard,Finset.mem_singleton]
  constructor
  · rintro ⟨hsub,hc⟩
    have hle := Finset.card_le_card hsub
    by_cases hh : H.card = 2
    · exact Or.inl ⟨hsub,hh⟩
    · exact Or.inr (Finset.eq_of_subset_of_card_le hsub (by omega))
  · rintro (⟨hsub,hc⟩ | rfl)
    · exact ⟨hsub,by omega⟩
    · exact ⟨Finset.Subset.refl _,by omega⟩
theorem higher_disjoint {T U : Finset E} (h : (T ∩ U).card ≤ 1) :
    Disjoint (higher T) (higher U) := by
  rw [Finset.disjoint_left]
  intro H hT hU
  have hT' := Finset.mem_filter.mp hT
  have hU' := Finset.mem_filter.mp hU
  have hsub : H ⊆ T ∩ U := fun e he => Finset.mem_inter.mpr
    ⟨Finset.mem_powerset.mp hT'.1 he,Finset.mem_powerset.mp hU'.1 he⟩
  have hcard := Finset.card_le_card hsub
  omega
theorem higher_sum_variance (q : ℝ) {T : Finset E} (hT : T.card = 3) :
    (∑ H ∈ higher T, (r q)^H.card) = 3*(r q)^2+(r q)^3 := by
  rw [higher_triangle hT,Finset.sum_union]
  · rw [Finset.sum_singleton,hT]
    have he : (∑ H ∈ T.powersetCard 2, (r q)^H.card) =
        ∑ _ ∈ T.powersetCard 2, (r q)^2 := by
      apply Finset.sum_congr rfl
      intro H hH
      rw [(Finset.mem_powersetCard.mp hH).2]
    rw [he,Finset.sum_const,Finset.card_powersetCard,hT]
    norm_num [nsmul_eq_mul]
  · rw [Finset.disjoint_singleton_right]
    intro h
    have hh := (Finset.mem_powersetCard.mp h).2
    omega
theorem triangleScore_as_score (q ε : ℝ) (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1)
    (a : E → Bool) :
    triangleScore q ε F a = score q ε (F.biUnion higher) a := by
  unfold triangleScore score
  rw [Finset.sum_biUnion]
  intro T hT U hU hne
  exact higher_disjoint (hI T hT U hU hne)
theorem triangleScore_mean_zero (q ε : ℝ) (hq : q ≠ 0) (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1) :
    expect q (triangleScore q ε F) = 0 := by
  have he : triangleScore q ε F = score q ε (F.biUnion higher) := funext (triangleScore_as_score q ε F hI)
  rw [he]
  apply score_mean q ε hq
  intro H hH
  obtain ⟨T,_,hT⟩ := Finset.mem_biUnion.mp hH
  have hc := (Finset.mem_filter.mp hT).2
  exact Finset.card_pos.mp (by omega)
theorem triangleScore_variance (q ε : ℝ) (hq : q ≠ 0) (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1)
    (h3 : ∀ T ∈ F, T.card = 3) :
    expect q (fun a => triangleScore q ε F a ^2) =
      ε^2 * F.card * (3*(r q)^2+(r q)^3) := by
  simp_rw [triangleScore_as_score q ε F hI]
  rw [score_second q ε hq,Finset.sum_biUnion]
  · have he : (∑ T ∈ F, ∑ H ∈ higher T, (r q)^H.card) =
        ∑ _ ∈ F, (3*(r q)^2+(r q)^3) := by
      apply Finset.sum_congr rfl
      intro T hT
      exact higher_sum_variance q (h3 T hT)
    rw [he,Finset.sum_const,nsmul_eq_mul]
    ring
  · intro T hT U hU hne
    exact higher_disjoint (hI T hT U hU hne)



theorem disjoint_scores_orthogonal (q ε δ : ℝ) (hq : q ≠ 0)
    (S T : Finset (Finset E)) (hd : Disjoint S T) :
    expect q (fun a => score q ε S a * score q δ T a) = 0 := by
  have he : (fun a => score q ε S a * score q δ T a) =
    fun a => (ε*δ)*((∑ H ∈ S,mono q H a)*(∑ K ∈ T,mono q K a)) := by
      funext a
      unfold score
      ring
  rw [he,expect_mul_const]
  simp_rw [Finset.sum_mul,Finset.mul_sum]
  rw [expect_sum]
  have hz : (∑ H ∈ S, expect q (fun a => ∑ K ∈ T, mono q H a * mono q K a)) = 0 := by
    apply Finset.sum_eq_zero
    intro H hH
    rw [expect_sum]
    apply Finset.sum_eq_zero
    intro K hK
    rw [expect_mono_pair q hq,if_neg]
    intro he
    exact (Finset.disjoint_left.mp hd hH) (he ▸ hK : H ∈ T)
  rw [hz,mul_zero]
def wedgeSets (F : Finset (Finset E)) : Finset (Finset E) :=
  F.biUnion (fun T => T.powersetCard 2)
theorem wedgeSets_card (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1)
    (h3 : ∀ T ∈ F, T.card = 3) :
    (wedgeSets F).card = F.card*3 := by
  unfold wedgeSets
  rw [Finset.card_biUnion]
  · have he : (∑ T ∈ F, (T.powersetCard 2).card) = ∑ _ ∈ F, 3 := by
      apply Finset.sum_congr rfl
      intro T hT
      rw [Finset.card_powersetCard,h3 T hT]
      decide
    rw [he,Finset.sum_const,nsmul_eq_mul]
    norm_num
  · intro T hT U hU hne
    apply (higher_disjoint (hI T hT U hU hne)).mono
    · rw [higher_triangle (h3 T hT)]
      exact Finset.subset_union_left
    · rw [higher_triangle (h3 U hU)]
      exact Finset.subset_union_left
theorem wedgeSets_size (F : Finset (Finset E)) {H : Finset E} (hH : H ∈ wedgeSets F) :
    H.card = 2 := by
  obtain ⟨T,_,hT⟩ := Finset.mem_biUnion.mp hH
  exact (Finset.mem_powersetCard.mp hT).2
theorem wedge_triangle_disjoint (F : Finset (Finset E)) (h3 : ∀ T ∈ F, T.card = 3) :
    Disjoint (wedgeSets F) F := by
  rw [Finset.disjoint_left]
  intro H hH hF
  have h2 := wedgeSets_size F hH
  have h3' := h3 H hF
  omega
theorem triangleScore_split (q ε : ℝ) (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1)
    (h3 : ∀ T ∈ F, T.card = 3) (a : E → Bool) :
    triangleScore q ε F a = score q ε (wedgeSets F) a + score q ε F a := by
  unfold triangleScore score wedgeSets
  rw [Finset.sum_biUnion]
  · have he (T : Finset E) (hT : T ∈ F) :
        ∑ H ∈ higher T, mono q H a = (∑ H ∈ T.powersetCard 2, mono q H a)+mono q T a := by
      rw [higher_triangle (h3 T hT),Finset.sum_union,Finset.sum_singleton]
      rw [Finset.disjoint_singleton_right]
      intro hh
      have := (Finset.mem_powersetCard.mp hh).2
      have := h3 T hT
      omega
    rw [Finset.sum_congr rfl he,Finset.sum_add_distrib,mul_add]
  · intro T hT U hU hne
    apply (higher_disjoint (hI T hT U hU hne)).mono
    · rw [higher_triangle (h3 T hT)]
      exact Finset.subset_union_left
    · rw [higher_triangle (h3 U hU)]
      exact Finset.subset_union_left
theorem wedge_variance (q ε : ℝ) (hq : q ≠ 0) (F : Finset (Finset E))
    (hI : ∀ T ∈ F, ∀ U ∈ F, T ≠ U → (T ∩ U).card ≤ 1)
    (h3 : ∀ T ∈ F, T.card = 3) :
    expect q (fun a => score q ε (wedgeSets F) a ^2) =
      ε^2 * F.card * 3 * (r q)^2 := by
  rw [score_second q ε hq]
  have he : (∑ H ∈ wedgeSets F, (r q)^H.card) = ∑ _ ∈ wedgeSets F, (r q)^2 := by
    apply Finset.sum_congr rfl
    intro H hH
    rw [wedgeSets_size F hH]
  rw [he,Finset.sum_const,wedgeSets_card F hI h3,nsmul_eq_mul]
  push_cast
  ring
theorem triangle_only_variance (q ε : ℝ) (hq : q ≠ 0) (F : Finset (Finset E))
    (h3 : ∀ T ∈ F, T.card = 3) :
    expect q (fun a => score q ε F a ^2) = ε^2 * F.card * (r q)^3 := by
  rw [score_second q ε hq]
  have he : (∑ H ∈ F, (r q)^H.card) = ∑ _ ∈ F, (r q)^3 := by
    apply Finset.sum_congr rfl
    intro H hH
    rw [h3 H hH]
  rw [he,Finset.sum_const,nsmul_eq_mul]
  ring
section Derivative
def bitDerivative (b : Bool) : ℝ := if b then 1 else -1
theorem weightBit_deriv (q : ℝ) (b : Bool) :
    HasDerivAt (fun s => weightBit s b) (bitDerivative b) q := by
  cases b
  · simpa [weightBit,bitDerivative] using (hasDerivAt_const q (1:ℝ)).sub (hasDerivAt_id q)
  · simpa [weightBit,bitDerivative] using hasDerivAt_id q
theorem bit_moving_identity (q : ℝ) (hq : q ≠ 0) (b : Bool) :
    (1-q)*bitDerivative b = weightBit q b * y q b := by
  cases b <;> simp [bitDerivative,weightBit,y,hq] <;> field_simp
def weightDerivative (q : ℝ) (a : E → Bool) : ℝ :=
  ∑ e : E, (∏ j ∈ (Finset.univ : Finset E).erase e, weightBit q (a j)) * bitDerivative (a e)
theorem weight_deriv (q : ℝ) (a : E → Bool) :
    HasDerivAt (fun s => weight s a) (weightDerivative q a) q := by
  unfold weight weightDerivative
  simpa only [smul_eq_mul] using
    HasDerivAt.fun_finset_prod (u := (Finset.univ : Finset E)) (fun e _ => weightBit_deriv q (a e))
theorem weight_derivative_times (q : ℝ) (hq : q ≠ 0) (a : E → Bool) :
    (1-q)*weightDerivative q a = weight q a*(∑ e : E, y q (a e)) := by
  unfold weightDerivative
  rw [Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro e _
  rw [show (1-q)*((∏ j ∈ (Finset.univ : Finset E).erase e, weightBit q (a j)) *
        bitDerivative (a e)) = (∏ j ∈ (Finset.univ : Finset E).erase e, weightBit q (a j)) *
          ((1-q)*bitDerivative (a e)) by ring,bit_moving_identity q hq,← mul_assoc]
  congr 1
  unfold weight
  exact Finset.prod_erase_mul _ _ (Finset.mem_univ e)
def movingQ (p ε : ℝ) (k : ℕ) (u : ℝ) : ℝ :=
  1-(1-p)*Real.exp (-(ε*(k:ℝ))*u)
theorem movingQ_deriv (p ε : ℝ) (k : ℕ) (u : ℝ) :
    HasDerivAt (movingQ p ε k) (ε*(k:ℝ)*(1-movingQ p ε k u)) u := by
  have h := (hasDerivAt_id u).const_mul (-(ε*(k:ℝ)))
  have he := h.exp.const_mul (1-p)
  have hh := (hasDerivAt_const u (1:ℝ)).sub he
  convert hh using 1 <;> simp [movingQ] <;> ring
theorem moving_weight_deriv (p ε : ℝ) (k : ℕ) (u : ℝ) (a : E → Bool)
    (hq : movingQ p ε k u ≠ 0) :
    HasDerivAt (fun v => weight (movingQ p ε k v) a)
      (weight (movingQ p ε k u) a * (ε*(k:ℝ) *
        ∑ e : E, y (movingQ p ε k u) (a e))) u := by
  have h := (weight_deriv (movingQ p ε k u) a).comp u (movingQ_deriv p ε k u)
  have hh := weight_derivative_times (movingQ p ε k u) hq a
  convert h using 1
  linear_combination -(ε*(k:ℝ))*hh
end Derivative
section Graph
variable {V : Type*} [Fintype V] [DecidableEq V]
abbrev Edge := {e : Finset V // e.card = 2}
def edgeSet (T : Finset V) : Finset (Edge (V:=V)) :=
  Finset.univ.filter (fun e => e.val ⊆ T)
def allTriangles : Finset (Finset V) := (Finset.univ : Finset V).powersetCard 3
def cliqueTriples : Finset (Finset (Edge (V:=V))) :=
  (allTriangles (V:=V)).image edgeSet
theorem mem_edgeSet (T : Finset V) (e : Edge (V:=V)) :
    e ∈ edgeSet T ↔ e.val ⊆ T := by simp [edgeSet]
theorem card_edgeSet (T : Finset V) : (edgeSet T).card = T.card.choose 2 := by
  rw [← Finset.card_powersetCard]
  apply Finset.card_bij (fun e _ => e.val)
  · intro e he
    exact Finset.mem_powersetCard.mpr ⟨(mem_edgeSet T e).mp he,e.property⟩
  · intro e _ f _ h
    exact Subtype.ext h
  · intro H hH
    obtain ⟨hsub,hcard⟩ := Finset.mem_powersetCard.mp hH
    exact ⟨⟨H,hcard⟩,(mem_edgeSet T _).mpr hsub,rfl⟩
theorem vertex_on_edge {T : Finset V} (hT : 2 ≤ T.card) {v : V} (hv : v ∈ T) :
    ∃ e : Edge (V:=V), e ∈ edgeSet T ∧ v ∈ e.val := by
  have hcard := Finset.card_erase_of_mem hv
  have he : (T.erase v).Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨w,hw⟩ := he
  obtain ⟨hn,hwT⟩ := Finset.mem_erase.mp hw
  let e : Edge (V:=V) := ⟨{v,w},by simp [Ne.symm hn]⟩
  refine ⟨e,?_ ,by simp [e]⟩
  rw [mem_edgeSet]
  intro z hz
  change z ∈ ({v,w} : Finset V) at hz
  simp only [Finset.mem_insert,Finset.mem_singleton] at hz
  rcases hz with rfl | rfl
  · exact hv
  · exact hwT
theorem triangle_edge_inj {T U : Finset V} (hT : T.card = 3) (hU : U.card = 3)
    (he : edgeSet T = edgeSet U) : T = U := by
  apply Finset.Subset.antisymm
  · intro v hv
    obtain ⟨e,hE,hvE⟩ := vertex_on_edge (by omega : 2 ≤ T.card) hv
    rw [he] at hE
    exact (mem_edgeSet U e).mp hE hvE
  · intro v hv
    obtain ⟨e,hE,hvE⟩ := vertex_on_edge (by omega : 2 ≤ U.card) hv
    rw [← he] at hE
    exact (mem_edgeSet T e).mp hE hvE
theorem cliqueTriples_card :
    (cliqueTriples (V:=V)).card = (Fintype.card V).choose 3 := by
  unfold cliqueTriples allTriangles
  rw [Finset.card_image_of_injOn]
  · simp [Finset.card_powersetCard]
  · intro T hT U hU he
    exact triangle_edge_inj (Finset.mem_powersetCard.mp hT).2
      (Finset.mem_powersetCard.mp hU).2 he
theorem cliqueTriples_size (T : Finset (Edge (V:=V))) (hT : T ∈ cliqueTriples (V:=V)) :
    T.card = 3 := by
  obtain ⟨S,hS,rfl⟩ := Finset.mem_image.mp hT
  rw [card_edgeSet,(Finset.mem_powersetCard.mp hS).2]
  decide
theorem edgeSet_intersection_small {T U : Finset V} (hT : T.card = 3) (hU : U.card = 3)
    (hne : T ≠ U) : (edgeSet T ∩ edgeSet U).card ≤ 1 := by
  by_contra h
  have hbig : 1 < (edgeSet T ∩ edgeSet U).card := by omega
  obtain ⟨e,he,f,hf,hef⟩ := Finset.one_lt_card.mp hbig
  have hsubT : e.val ∪ f.val ⊆ T := Finset.union_subset
    ((mem_edgeSet T e).mp (Finset.mem_inter.mp he).1)
    ((mem_edgeSet T f).mp (Finset.mem_inter.mp hf).1)
  have hsubU : e.val ∪ f.val ⊆ U := Finset.union_subset
    ((mem_edgeSet U e).mp (Finset.mem_inter.mp he).2)
    ((mem_edgeSet U f).mp (Finset.mem_inter.mp hf).2)
  have hcard : 3 ≤ (e.val ∪ f.val).card := by
    by_contra hh
    have hle : (e.val ∪ f.val).card ≤ 2 := by omega
    have heq := Finset.eq_of_subset_of_card_le (Finset.subset_union_left : e.val ⊆ e.val ∪ f.val)
      (by rw [e.property]; exact hle)
    have hfq := Finset.eq_of_subset_of_card_le (Finset.subset_union_right : f.val ⊆ e.val ∪ f.val)
      (by rw [f.property]; exact hle)
    exact hef (Subtype.ext (heq.trans hfq.symm))
  have hEqT := Finset.eq_of_subset_of_card_le hsubT (by omega)
  have hEqU := Finset.eq_of_subset_of_card_le hsubU (by omega)
  exact hne (hEqT.symm.trans hEqU)
theorem cliqueTriples_intersection (T : Finset (Edge (V:=V))) (hT : T ∈ cliqueTriples (V:=V))
    (U : Finset (Edge (V:=V))) (hU : U ∈ cliqueTriples (V:=V)) (hne : T ≠ U) :
    (T ∩ U).card ≤ 1 := by
  obtain ⟨S,hS,rfl⟩ := Finset.mem_image.mp hT
  obtain ⟨R,hR,rfl⟩ := Finset.mem_image.mp hU
  exact edgeSet_intersection_small (Finset.mem_powersetCard.mp hS).2
    (Finset.mem_powersetCard.mp hR).2 (fun he => hne (congrArg edgeSet he))
theorem cliqueTriples_score_variance (q ε : ℝ) (hq : q ≠ 0) :
    expect q (fun a : Edge (V:=V) → Bool =>
      triangleScore q ε (cliqueTriples (V:=V)) a ^2) =
      ε^2 * ((Fintype.card V).choose 3 : ℝ) * (3*(r q)^2+(r q)^3) := by
  rw [triangleScore_variance q ε hq _ cliqueTriples_intersection cliqueTriples_size,cliqueTriples_card]
theorem cliqueTriples_score_mean (q ε : ℝ) (hq : q ≠ 0) :
    expect q (triangleScore q ε (cliqueTriples (V:=V))) = 0 :=
  triangleScore_mean_zero q ε hq _ cliqueTriples_intersection

theorem triangle_edge_incidence_count (e : Edge (V:=V)) :
    ((allTriangles (V:=V)).filter (fun T => e.val ⊆ T)).card = Fintype.card V - 2 := by
  let W := (Finset.univ : Finset V) \ e.val
  have hW : W.card = Fintype.card V - 2 := by
    unfold W
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _),Finset.card_univ,e.property]
  have heq : (allTriangles (V:=V)).filter (fun T => e.val ⊆ T) =
      W.image (fun v => insert v e.val) := by
    ext T
    constructor
    · intro hT
      obtain ⟨hT3,hsub⟩ := Finset.mem_filter.mp hT
      have hc := (Finset.mem_powersetCard.mp hT3).2
      have hdiff := Finset.card_sdiff_of_subset hsub
      rw [hc,e.property] at hdiff
      have hn : (T \ e.val).Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨v,hv⟩ := hn
      have hvT := (Finset.mem_sdiff.mp hv).1
      have hve := (Finset.mem_sdiff.mp hv).2
      have hsub' : insert v e.val ⊆ T := Finset.insert_subset hvT hsub
      have hcard := Finset.card_insert_of_notMem hve
      rw [e.property] at hcard
      have he' := Finset.eq_of_subset_of_card_le hsub' (by omega)
      exact Finset.mem_image.mpr ⟨v,by simp [W,hve],he'⟩
    · intro hT
      obtain ⟨v,hv,rfl⟩ := Finset.mem_image.mp hT
      have hve := (Finset.mem_sdiff.mp hv).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _,?_⟩,
        Finset.subset_insert _ _⟩
      rw [Finset.card_insert_of_notMem hve,e.property]
  rw [heq,Finset.card_image_of_injOn,hW]
  intro v hv w hw h
  have hwe := (Finset.mem_sdiff.mp hw).2
  have hve := (Finset.mem_sdiff.mp hv).2
  have hv' : v ∈ insert w e.val := by
    rw [← show insert v e.val = insert w e.val from h]
    exact Finset.mem_insert_self _ _
  exact (Finset.mem_insert.mp hv').resolve_right hve
theorem cliqueTriples_incidence_count (e : Edge (V:=V)) :
    ((cliqueTriples (V:=V)).filter (fun T => e ∈ T)).card = Fintype.card V - 2 := by
  have heq : (cliqueTriples (V:=V)).filter (fun T => e ∈ T) =
      ((allTriangles (V:=V)).filter (fun T => e.val ⊆ T)).image edgeSet := by
    ext T
    constructor
    · rintro hT
      obtain ⟨hT,he⟩ := Finset.mem_filter.mp hT
      obtain ⟨S,hS,rfl⟩ := Finset.mem_image.mp hT
      exact Finset.mem_image.mpr ⟨S,Finset.mem_filter.mpr ⟨hS,(mem_edgeSet S e).mp he⟩,rfl⟩
    · rintro hT
      obtain ⟨S,hS,rfl⟩ := Finset.mem_image.mp hT
      obtain ⟨hS,he⟩ := Finset.mem_filter.mp hS
      exact Finset.mem_filter.mpr ⟨Finset.mem_image.mpr ⟨S,hS,rfl⟩,(mem_edgeSet S e).mpr he⟩
  rw [heq,Finset.card_image_of_injOn,triangle_edge_incidence_count]
  intro T hT U hU he
  exact triangle_edge_inj (Finset.mem_powersetCard.mp (Finset.mem_filter.mp hT).1).2
    (Finset.mem_powersetCard.mp (Finset.mem_filter.mp hU).1).2 he
theorem actual_graph_moving_generator (q ε : ℝ) (hq : q ≠ 0)
    (f : (Edge (V:=V) → Bool) → ℝ) (a : Edge (V:=V) → Bool) :
    physicalForward q ε (cliqueTriples (V:=V)) f a -
      weight q a * (ε*((Fintype.card V-2 : ℕ):ℝ)*∑ e : Edge (V:=V), y q (a e)) * f a =
      weight q a * (triangleScore q ε (cliqueTriples (V:=V)) a * f a +
        algebraOperator q ε (cliqueTriples (V:=V)) f a) :=
  exact_moving_generator q ε hq _ _ cliqueTriples_incidence_count f a

theorem actual_wedge_triangle_orthogonal (q ε δ : ℝ) (hq : q ≠ 0) :
    expect q (fun a : Edge (V:=V) → Bool =>
      score q ε (wedgeSets cliqueTriples) a * score q δ cliqueTriples a) = 0 :=
  disjoint_scores_orthogonal q ε δ hq _ _ (wedge_triangle_disjoint _ cliqueTriples_size)
theorem actual_wedge_variance (q ε : ℝ) (hq : q ≠ 0) :
    expect q (fun a : Edge (V:=V) → Bool => score q ε (wedgeSets cliqueTriples) a ^2) =
      ε^2 * ((Fintype.card V).choose 3 : ℝ) * 3 * (r q)^2 := by
  rw [wedge_variance q ε hq _ cliqueTriples_intersection cliqueTriples_size,cliqueTriples_card]
theorem actual_triangle_only_variance (q ε : ℝ) (hq : q ≠ 0) :
    expect q (fun a : Edge (V:=V) → Bool => score q ε cliqueTriples a ^2) =
      ε^2 * ((Fintype.card V).choose 3 : ℝ) * (r q)^3 := by
  rw [triangle_only_variance q ε hq _ cliqueTriples_size,cliqueTriples_card]
theorem positive_weight {q : ℝ} (hq : 0 < q) (h1 : q < 1) (a : E → Bool) :
    0 < weight q a := by
  unfold weight
  apply Finset.prod_pos
  intro e _
  cases a e <;> simp [weightBit,hq,sub_pos.mpr h1]
theorem actual_density_equation (p ε u D : ℝ) (f : ℝ → (Edge (V:=V) → Bool) → ℝ)
    (a : Edge (V:=V) → Bool)
    (hq : 0 < movingQ p ε (Fintype.card V-2) u)
    (h1 : movingQ p ε (Fintype.card V-2) u < 1)
    (hf : HasDerivAt (fun v => f v a) D u)
    (hmass : HasDerivAt (fun v => weight (movingQ p ε (Fintype.card V-2) v) a * f v a)
      (physicalForward (movingQ p ε (Fintype.card V-2) u) ε cliqueTriples (f u) a) u) :
    D = triangleScore (movingQ p ε (Fintype.card V-2) u) ε cliqueTriples a * f u a +
      algebraOperator (movingQ p ε (Fintype.card V-2) u) ε cliqueTriples (f u) a := by
  have hw := moving_weight_deriv p ε (Fintype.card V-2) u a hq.ne'
  have hprod := hw.mul hf
  have hEq := hmass.unique hprod
  have hger := actual_graph_moving_generator (movingQ p ε (Fintype.card V-2) u)
    ε hq.ne' (f u) a
  have hp := positive_weight hq h1 a
  apply mul_left_cancel₀ hp.ne'
  linear_combination -hEq + hger
end Graph
end RIGScore

#print axioms RIGScore.mono_prod
#print axioms RIGScore.bit_weight_sum
#print axioms RIGScore.bit_center
#print axioms RIGScore.bit_second
#print axioms RIGScore.y_true
#print axioms RIGScore.one_add_y
#print axioms RIGScore.expect_factor
#print axioms RIGScore.expect_one
#print axioms RIGScore.expect_add
#print axioms RIGScore.expect_mul_const
#print axioms RIGScore.expect_sum
#print axioms RIGScore.mono_empty
#print axioms RIGScore.expect_mono_pair
#print axioms RIGScore.expect_mono
#print axioms RIGScore.score_mean
#print axioms RIGScore.score_second
#print axioms RIGScore.splice_inside
#print axioms RIGScore.splice_outside
#print axioms RIGScore.weight_splice
#print axioms RIGScore.force_condition
#print axioms RIGScore.forced_mass_split
#print axioms RIGScore.hfactor_weight
#print axioms RIGScore.forced_density_exact
#print axioms RIGScore.hfactor_expansion
#print axioms RIGScore.incidence_linear_sum
#print axioms RIGScore.generator_score_cancellation
#print axioms RIGScore.exact_moving_generator
#print axioms RIGScore.higher_triangle
#print axioms RIGScore.higher_disjoint
#print axioms RIGScore.higher_sum_variance
#print axioms RIGScore.triangleScore_as_score
#print axioms RIGScore.triangleScore_mean_zero
#print axioms RIGScore.triangleScore_variance
#print axioms RIGScore.disjoint_scores_orthogonal
#print axioms RIGScore.wedgeSets_card
#print axioms RIGScore.wedgeSets_size
#print axioms RIGScore.wedge_triangle_disjoint
#print axioms RIGScore.triangleScore_split
#print axioms RIGScore.wedge_variance
#print axioms RIGScore.triangle_only_variance
#print axioms RIGScore.weightBit_deriv
#print axioms RIGScore.bit_moving_identity
#print axioms RIGScore.weight_deriv
#print axioms RIGScore.weight_derivative_times
#print axioms RIGScore.movingQ_deriv
#print axioms RIGScore.moving_weight_deriv
#print axioms RIGScore.mem_edgeSet
#print axioms RIGScore.card_edgeSet
#print axioms RIGScore.vertex_on_edge
#print axioms RIGScore.triangle_edge_inj
#print axioms RIGScore.cliqueTriples_card
#print axioms RIGScore.cliqueTriples_size
#print axioms RIGScore.edgeSet_intersection_small
#print axioms RIGScore.cliqueTriples_intersection
#print axioms RIGScore.cliqueTriples_score_variance
#print axioms RIGScore.cliqueTriples_score_mean
#print axioms RIGScore.triangle_edge_incidence_count
#print axioms RIGScore.cliqueTriples_incidence_count
#print axioms RIGScore.actual_graph_moving_generator
#print axioms RIGScore.actual_wedge_triangle_orthogonal
#print axioms RIGScore.actual_wedge_variance
#print axioms RIGScore.actual_triangle_only_variance
#print axioms RIGScore.positive_weight
#print axioms RIGScore.actual_density_equation
