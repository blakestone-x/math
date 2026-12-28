import Cert
import Mathlib.Topology.Instances.Real.Lemmas

namespace TverbergD5
open Finset
open scoped BigOperators

def midQ : ℚ := 2604007/2000000

theorem mid_pos : ∀ j : Fin 5, 0 < qeval j.castSucc midQ := by
  intro j; fin_cases j <;> norm_num [qeval,coeff,midQ]

theorem mid_gap : qparam 33 < midQ ∧ midQ < qparam 34 := by
  unfold qparam midQ
  rw [show num 33 = 1302003 by decide,show num 34 = 1302004 by decide]
  norm_num

theorem continuous_affine_gamma (j : Fin 6) : Continuous (fun u : ℝ => affineF j (gamma u)) := by
  unfold affineF gamma
  fun_prop

theorem safe_gap : ∃ a b : ℝ, (qparam 33 : ℝ) < a ∧ a < b ∧ b < (qparam 34 : ℝ) ∧
    ∀ u : ℝ, a ≤ u → u ≤ b → ∀ j : Fin 5, 0 < affineF j.castSucc (gamma u) := by
  let G := Set.Ioo (qparam 33 : ℝ) (qparam 34 : ℝ) ∩
    ⋂ j : Fin 5, {u : ℝ | 0 < affineF j.castSucc (gamma u)}
  have hg : IsOpen G := isOpen_Ioo.inter (isOpen_iInter_of_finite (fun j =>
    isOpen_lt continuous_const (continuous_affine_gamma j.castSucc)))
  have hm : (midQ : ℝ) ∈ G := by
    refine ⟨?_,?_⟩
    · exact ⟨by exact_mod_cast mid_gap.1,by exact_mod_cast mid_gap.2⟩
    · apply Set.mem_iInter.mpr
      intro j
      change 0 < affineF j.castSucc (gamma (midQ : ℝ))
      rw [affine_eval]
      exact_mod_cast mid_pos j
  obtain ⟨ε,hε,hball⟩ := Metric.isOpen_iff.mp hg _ hm
  let a := (midQ : ℝ)-ε/2
  let b := (midQ : ℝ)+ε/2
  have hmem (u : ℝ) (ha : a ≤ u) (hb : u ≤ b) : u ∈ G := by
    apply hball
    rw [Metric.mem_ball,Real.dist_eq]
    apply abs_lt.mpr
    dsimp [a,b] at ha hb
    constructor <;> linarith
  have hab : a < b := by dsimp [a,b]; linarith
  refine ⟨a,b,(hmem a le_rfl hab.le).1.1,hab,(hmem b hab.le le_rfl).1.2,?_⟩
  intro u ha hb j
  exact Set.mem_iInter.mp (hmem u ha hb).2 j

def altColor {n : ℕ} (i : Fin n) : Fin 6 := ⟨i.val%6,by omega⟩

noncomputable def insParam (t : ℕ) (a b : ℝ) (i : Fin (44+6*t)) : ℝ :=
  if h : i.val < 34 then qparam ⟨i.val,by omega⟩
  else if h' : i.val < 34+6*t then a+(b-a)*((i.val-34+1 : ℕ):ℝ)/(6*t+1)
  else qparam ⟨i.val-6*t,by omega⟩

theorem inserted_between {t : ℕ} {a b : ℝ} (hab : a<b) (v : ℕ)
    (h : 34 ≤ v) (h' : v < 34+6*t) :
    a < a+(b-a)*((v-34+1 : ℕ):ℝ)/(6*t+1) ∧
    a+(b-a)*((v-34+1 : ℕ):ℝ)/(6*t+1) < b := by
  have hd : 0 < (6*t+1:ℝ) := by positivity
  constructor
  · have hp : 0 < ((v-34+1:ℕ):ℝ) := by positivity
    have hh := div_pos (mul_pos (sub_pos.mpr hab) hp) hd
    linarith
  · have hn : ((v-34+1:ℕ):ℝ) < (6*t+1:ℝ) := by exact_mod_cast (show v-34+1 < 6*t+1 by omega)
    have hh : (b-a)*((v-34+1:ℕ):ℝ)/(6*t+1) < b-a := by
      apply (div_lt_iff₀ hd).mpr
      exact mul_lt_mul_of_pos_left hn (sub_pos.mpr hab)
    linarith

theorem insParam_ordered (t : ℕ) (a b : ℝ)
    (ha : (qparam 33 : ℝ) < a) (hab : a<b) (hb : b < (qparam 34 : ℝ)) :
    StrictMono (insParam t a b) := by
  intro i j hij
  unfold insParam
  have hval : i.val<j.val := hij
  split_ifs with hi hj hi' hj'
  all_goals try omega
  · have hh : (⟨i.val,by omega⟩ : Fin 44) < (⟨j.val,by omega⟩ : Fin 44) := hij
    exact_mod_cast qparam_ordered hh
  · have hleft : (qparam ⟨i.val,by omega⟩ : ℝ) ≤ qparam 33 := by
      exact_mod_cast qparam_ordered.monotone (show (⟨i.val,by omega⟩ : Fin 44) ≤ 33 by change i.val ≤ 33; omega)
    have hh := (inserted_between hab j.val (by omega) (by omega)).1
    linarith
  · have hh : (⟨i.val,by omega⟩ : Fin 44) < (⟨j.val-6*t,by omega⟩ : Fin 44) := by change i.val<j.val-6*t; omega
    exact_mod_cast qparam_ordered hh
  · have hd : 0 < (6*t+1:ℝ) := by positivity
    have hh : ((i.val-34+1:ℕ):ℝ) < ((j.val-34+1:ℕ):ℝ) := by exact_mod_cast (show i.val-34+1 < j.val-34+1 by omega)
    have hv := div_lt_div_of_pos_right (mul_lt_mul_of_pos_left hh (sub_pos.mpr hab)) hd
    linarith
  · have hh := (inserted_between hab i.val (by omega) (by omega)).2
    have hright : (qparam 34 : ℝ) ≤ qparam ⟨j.val-6*t,by omega⟩ := by
      have hh : (34 : Fin 44) ≤ (⟨j.val-6*t,by omega⟩ : Fin 44) := by change 34 ≤ j.val-6*t; omega
      exact_mod_cast qparam_ordered.monotone hh
    linarith
  · have hh : (⟨i.val-6*t,by omega⟩ : Fin 44) < (⟨j.val-6*t,by omega⟩ : Fin 44) := by change i.val-6*t<j.val-6*t; omega
    exact_mod_cast qparam_ordered hh

def delIndex (t : ℕ) (k : Fin t) : Fin (44+6*t) := ⟨35+6*k.val,by have := k.isLt; omega⟩

def deleted (t : ℕ) : Finset (Fin (44+6*t)) := univ.image (delIndex t)

theorem deleted_card (t : ℕ) : (deleted t).card = t := by
  unfold deleted
  rw [card_image_of_injective]
  · simp
  · intro x y h
    apply Fin.ext
    have he := congrArg Fin.val h
    simp [delIndex] at he
    exact he

theorem inserted_color_kept (t : ℕ) (i : Fin (44+6*t)) (h : 34 ≤ i.val)
    (h' : i.val<34+6*t) (hd : i ∉ deleted t) : (altColor i).val < 5 := by
  by_contra hn
  have he : i.val % 6 = 5 := by change ¬ i.val % 6 < 5 at hn; omega
  have he' : 35 ≤ i.val := by omega
  let k : Fin t := ⟨(i.val-35)/6,by omega⟩
  have hik : delIndex t k = i := by apply Fin.ext; simp [delIndex,k]; omega
  exact hd (mem_image.mpr ⟨k,mem_univ _,hik⟩)

theorem ins_positive (t : ℕ) (a b : ℝ) (hab : a<b)
    (hgood : ∀ u : ℝ, a ≤ u → u ≤ b → ∀ j : Fin 5, 0 < affineF j.castSucc (gamma u))
    (i : Fin (44+6*t)) (hd : i ∉ deleted t) :
    0 < affineF (altColor i) (gamma (insParam t a b i)) := by
  unfold insParam
  split_ifs with hi hi'
  · have hp := assigned_pos (⟨i.val,by omega⟩ : Fin 44)
    have hc : color ⟨i.val,by omega⟩ = altColor i := rfl
    rw [hc] at hp
    rw [affine_eval]
    exact_mod_cast hp
  · have hh := inserted_between hab i.val (by omega) (by omega)
    let j : Fin 5 := ⟨(altColor i).val, inserted_color_kept t i (by omega) (by omega) hd⟩
    exact hgood _ hh.1.le hh.2.le j
  · have hp := assigned_pos (⟨i.val-6*t,by omega⟩ : Fin 44)
    have hc : color ⟨i.val-6*t,by omega⟩ = altColor i := by apply Fin.ext; simp [color,altColor]; omega
    rw [hc] at hp
    rw [affine_eval]
    exact_mod_cast hp

theorem generic_separation {n : ℕ} (p : Fin n → ℝ) (D : Finset (Fin n))
    (hp : ∀ i, i ∉ D → 0 < affineF (altColor i) (gamma (p i))) :
    ¬ ∃ x : Fin 5 → ℝ, ∀ j : Fin 6, x ∈ convexHull ℝ {v | ∃ i : Fin n, i ∉ D ∧ altColor i=j ∧ v=gamma (p i)} := by
  rintro ⟨x,hx⟩
  have hpos (j : Fin 6) : 0 < affineF j x := by
    apply convexHull_min (t := {v | 0 < affineF j v}) _ (positive_halfspace j) (hx j)
    rintro _ ⟨i,hi,rfl,rfl⟩
    exact hp i hi
  have hh : 0 < ∑ j : Fin 6, affineF j x := sum_pos (fun j _ => hpos j) univ_nonempty
  rw [affine_sum_zero] at hh
  exact lt_irrefl 0 hh

theorem all_tolerance_six (t : ℕ) : ∃ p : Fin (44+6*t) → ℝ, ∃ D : Finset (Fin (44+6*t)),
    D.card = t ∧ StrictMono p ∧
    ¬ ∃ x : Fin 5 → ℝ, ∀ j : Fin 6, x ∈ convexHull ℝ {v | ∃ i : Fin (44+6*t), i ∉ D ∧ altColor i=j ∧ v=gamma (p i)} := by
  obtain ⟨a,b,ha,hab,hb,hgood⟩ := safe_gap
  exact ⟨insParam t a b,deleted t,deleted_card t,insParam_ordered t a b ha hab hb,
    generic_separation _ _ (ins_positive t a b hab hgood)⟩

#print axioms midQ
#print axioms mid_pos
#print axioms mid_gap
#print axioms continuous_affine_gamma
#print axioms safe_gap
#print axioms altColor
#print axioms insParam
#print axioms inserted_between
#print axioms insParam_ordered
#print axioms delIndex
#print axioms deleted
#print axioms deleted_card
#print axioms inserted_color_kept
#print axioms ins_positive
#print axioms generic_separation
#print axioms all_tolerance_six

end TverbergD5
