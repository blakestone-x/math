import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
namespace Comb
set_option maxHeartbeats 0
structure Dir (m : Nat) where
  anchor : ℝ
  height : ℝ
  anchor_nonneg : 0 ≤ anchor
  anchor_le : anchor ≤ m
  height_nonneg : 0 ≤ height
  height_le : height ≤ 1
  spur : height ≠ 0 → ∃ i:Nat,1 ≤ i ∧ i ≤ m ∧ anchor=i
@[ext] theorem Dir.ext {m : Nat} {x y : Dir m} (ha : x.anchor=y.anchor) (hh : x.height=y.height) : x=y := by
  cases x; cases y; cases ha; cases hh; rfl
noncomputable def spine (m i : Nat) (hi : i ≤ m) : Dir m :=
  ⟨i,0,by positivity,by exact_mod_cast hi,le_rfl,by norm_num,fun h=>False.elim (h rfl)⟩
noncomputable def tooth (m i : Nat) (hi : i ≤ m) (hpos : 1 ≤ i) : Dir m :=
  ⟨i,1/2,by positivity,by exact_mod_cast hi,by norm_num,by norm_num,fun _=>⟨i,hpos,hi,rfl⟩⟩
noncomputable def marked (m i : Nat) (hi : i ≤ m) : Dir m :=
  if h:i=0 then spine m i hi else tooth m i hi (by omega)
open Classical in
noncomputable def adist {m : Nat} (x y : Dir m) : ℝ :=
  if x.anchor=y.anchor then |x.height-y.height|
  else x.height+y.height+|x.anchor-y.anchor|
theorem adist_nonneg {m : Nat} (x y : Dir m) : 0 ≤ adist x y := by
  classical
  unfold adist
  split
  · exact abs_nonneg _
  · exact add_nonneg (add_nonneg x.height_nonneg y.height_nonneg) (abs_nonneg _)
theorem adist_self {m : Nat} (x : Dir m) : adist x x=0 := by
  simp [adist]
theorem adist_comm {m : Nat} (x y : Dir m) : adist x y=adist y x := by
  classical
  by_cases h:x.anchor=y.anchor
  · rw [adist,adist,if_pos h,if_pos h.symm,abs_sub_comm]
  · rw [adist,adist,if_neg h,if_neg (Ne.symm h),abs_sub_comm x.anchor y.anchor,add_comm x.height y.height]
theorem adist_eq_zero {m : Nat} (x y : Dir m) (h : adist x y=0) : x=y := by
  classical
  by_cases ha:x.anchor=y.anchor
  · apply Dir.ext ha
    simpa [adist,ha,sub_eq_zero] using h
  · have hp : 0 < |x.anchor-y.anchor| := abs_pos.mpr (sub_ne_zero.mpr ha)
    rw [adist,if_neg ha] at h
    linarith [x.height_nonneg,y.height_nonneg]
theorem adist_triangle {m : Nat} (x y z : Dir m) :
    adist x z ≤ adist x y+adist y z := by
  classical
  by_cases hxz:x.anchor=z.anchor
  · by_cases hxy:x.anchor=y.anchor
    · have hyz := hxy.symm.trans hxz
      simp only [adist,if_pos hxz,if_pos hxy,if_pos hyz]
      exact abs_sub_le _ _ _
    · have hyz : y.anchor ≠ z.anchor := fun h=>hxy (hxz.trans h.symm)
      rw [adist,if_pos hxz,adist,if_neg hxy,adist,if_neg hyz]
      have hh : |x.height-z.height| ≤ x.height+z.height :=
        abs_le.mpr ⟨by linarith [x.height_nonneg],by linarith [z.height_nonneg]⟩
      linarith [y.height_nonneg,abs_nonneg (x.anchor-y.anchor),abs_nonneg (y.anchor-z.anchor)]
  · by_cases hxy:x.anchor=y.anchor
    · have hyz : y.anchor ≠ z.anchor := fun h=>hxz (hxy.trans h)
      rw [adist,if_neg hxz,adist,if_pos hxy,adist,if_neg hyz,hxy]
      linarith [le_abs_self (x.height-y.height)]
    · by_cases hyz:y.anchor=z.anchor
      · rw [adist,if_neg hxz,adist,if_neg hxy,adist,if_pos hyz,←hyz]
        linarith [neg_le_abs (y.height-z.height)]
      · rw [adist,if_neg hxz,adist,if_neg hxy,adist,if_neg hyz]
        linarith [abs_sub_le x.anchor y.anchor z.anchor,y.height_nonneg]
def Between {m : Nat} (x z y : Dir m) : Prop :=
  adist x z+adist z y=adist x y
theorem between_self {m : Nat} (x z : Dir m) (h : Between x z x) : z=x := by
  unfold Between at h
  rw [adist_comm z x,adist_self] at h
  exact (adist_eq_zero x z (by linarith)).symm
theorem between_box {m : Nat} (x y z : Dir m) (h : Between x z y) :
    z.anchor ≤ max x.anchor y.anchor ∧ z.height ≤ max x.height y.height := by
  classical
  unfold Between at h
  by_cases hxy:x.anchor=y.anchor
  · by_cases hzx:z.anchor=x.anchor
    · have hzy := hzx.trans hxy
      rw [adist,if_pos hzx.symm,adist,if_pos hzy,adist,if_pos hxy] at h
      constructor
      · rw [hzx]; exact le_max_left _ _
      · by_contra hh
        push Not at hh
        have h1 : x.height < z.height := lt_of_le_of_lt (le_max_left _ _) hh
        have h2 : y.height < z.height := lt_of_le_of_lt (le_max_right _ _) hh
        rw [abs_of_nonpos (by linarith : x.height-z.height ≤ 0),abs_of_nonneg (by linarith : 0 ≤ z.height-y.height)] at h
        rcases le_total x.height y.height with hle|hle
        · rw [abs_of_nonpos (sub_nonpos.mpr hle)] at h
          linarith
        · rw [abs_of_nonneg (sub_nonneg.mpr hle)] at h
          linarith
    · have hzy : z.anchor ≠ y.anchor := fun he=>hzx (he.trans hxy.symm)
      rw [adist,if_neg (Ne.symm hzx),adist,if_neg hzy,adist,if_pos hxy] at h
      have hp : 0 < |z.anchor-x.anchor| := abs_pos.mpr (sub_ne_zero.mpr hzx)
      have hle : |x.height-y.height| ≤ x.height+y.height :=
        abs_le.mpr ⟨by linarith [x.height_nonneg],by linarith [y.height_nonneg]⟩
      have h1 := abs_nonneg (x.anchor-z.anchor)
      rw [←hxy] at h
      linarith [z.height_nonneg]
  · by_cases hzx:z.anchor=x.anchor
    · have hzy : z.anchor ≠ y.anchor := fun he=>hxy (hzx.symm.trans he)
      rw [adist,if_pos hzx.symm,adist,if_neg hzy,adist,if_neg hxy,hzx] at h
      constructor
      · rw [hzx]; exact le_max_left _ _
      · have hh : z.height ≤ x.height := by linarith [abs_nonneg (x.height-z.height)]
        exact hh.trans (le_max_left _ _)
    · by_cases hzy:z.anchor=y.anchor
      · rw [adist,if_neg (Ne.symm hzx),adist,if_pos hzy,adist,if_neg hxy,hzy] at h
        constructor
        · rw [hzy]; exact le_max_right _ _
        · have hh : z.height ≤ y.height := by linarith [abs_nonneg (z.height-y.height)]
          exact hh.trans (le_max_right _ _)
      · rw [adist,if_neg (Ne.symm hzx),adist,if_neg hzy,adist,if_neg hxy] at h
        have hzero : z.height=0 := by linarith [abs_sub_le x.anchor z.anchor y.anchor,z.height_nonneg]
        constructor
        · by_contra hz
          push Not at hz
          have h1 := lt_of_le_of_lt (le_max_left x.anchor y.anchor) hz
          have h2 := lt_of_le_of_lt (le_max_right x.anchor y.anchor) hz
          rw [abs_of_nonpos (sub_nonpos.mpr h1.le),abs_of_nonneg (sub_nonneg.mpr h2.le)] at h
          rcases le_total x.anchor y.anchor with hle|hle
          · rw [abs_of_nonpos (sub_nonpos.mpr hle)] at h
            linarith [z.height_nonneg]
          · rw [abs_of_nonneg (sub_nonneg.mpr hle)] at h
            linarith [z.height_nonneg]
        · rw [hzero]
          exact x.height_nonneg.trans (le_max_left _ _)
def Barrier {m : Nat} (j : Nat) (d : Dir m) : Prop :=
  (d.anchor ≤ (j:ℝ)-1 ∧ d.height ≤ 1/2) ∨
  ∃ i:Nat,j < i ∧ i ≤ m ∧ d.anchor=i ∧ d.height=1/2
theorem marked_mem_barrier (m j i : Nat) (hi : i ≤ m) (hne : i ≠ j) :
    Barrier j (marked m i hi) := by
  classical
  by_cases h:i < j
  · left
    have hr : (i:ℝ)+1 ≤ j := by exact_mod_cast (show i+1 ≤ j by omega)
    unfold marked
    split  <;> simp [spine,tooth]  <;> linarith
  · have hji : j < i := by omega
    have hi0 : i ≠ 0 := by omega
    refine Or.inr ⟨i,hji,hi,?_⟩
    simp [marked,hi0,tooth]
theorem barrier_closed_between {m : Nat} (j : Nat) (x y z : Dir m)
    (hx : Barrier j x) (hy : Barrier j y) (hshort : adist x y < 2) (hb : Between x z y) :
    Barrier j z := by
  classical
  rcases hx with ⟨hxa,hxh⟩|⟨i,hi,him,hxa,hxh⟩  <;>
    rcases hy with ⟨hya,hyh⟩|⟨k,hk,hkm,hya,hyh⟩
  · obtain ⟨ha,hh⟩ := between_box x y z hb
    exact Or.inl ⟨ha.trans (max_le hxa hya),hh.trans (max_le hxh hyh)⟩
  · have hk' : (j:ℝ)+1 ≤ k := by exact_mod_cast (show j+1 ≤ k by omega)
    have hne : x.anchor ≠ y.anchor := by intro h; rw [h] at hxa; rw [hya] at hxa; linarith
    rw [adist,if_neg hne,hya,hyh,abs_of_nonpos (by linarith)] at hshort
    linarith [x.height_nonneg]
  · have hi' : (j:ℝ)+1 ≤ i := by exact_mod_cast (show j+1 ≤ i by omega)
    have hne : x.anchor ≠ y.anchor := by intro h; rw [←h] at hya; rw [hxa] at hya; linarith
    rw [adist,if_neg hne,hxa,hxh,abs_of_nonneg (by linarith)] at hshort
    linarith [y.height_nonneg]
  · by_cases hik:i=k
    · subst k
      have he : x=y := Dir.ext (hxa.trans hya.symm) (hxh.trans hyh.symm)
      subst y
      have hz := between_self x z hb
      rw [hz]
      exact Or.inr ⟨i,hi,him,hxa,hxh⟩
    · have hne : x.anchor ≠ y.anchor := by
        intro h
        apply hik
        exact_mod_cast (hxa.symm.trans (h.trans hya))
      rw [adist,if_neg hne,hxa,hya,hxh,hyh] at hshort
      rcases lt_or_gt_of_ne hik with hlt|hgt
      · have hk' : (i:ℝ)+1 ≤ k := by exact_mod_cast (show i+1 ≤ k by omega)
        rw [abs_of_nonpos (by linarith)] at hshort
        linarith
      · have hi' : (k:ℝ)+1 ≤ i := by exact_mod_cast (show k+1 ≤ i by omega)
        rw [abs_of_nonneg (by linarith)] at hshort
        linarith
theorem target_barrier_angle (m j : Nat) (hj : j ≤ m) (d : Dir m) (hd : Barrier j d) :
    (1/2:ℝ) ≤ adist (spine m m le_rfl) d := by
  classical
  have hj' : (j:ℝ) ≤ m := by exact_mod_cast hj
  rcases hd with ⟨ha,hh⟩|⟨i,hi,him,ha,hh⟩
  · have hne : (m:ℝ) ≠ d.anchor := by intro h; linarith
    simp only [adist,spine,if_neg hne]
    change (1/2:ℝ) ≤ 0+d.height+|(m:ℝ)-d.anchor|
    rw [abs_of_nonneg (by linarith)]
    linarith [d.height_nonneg]
  · have him' : (i:ℝ) ≤ m := by exact_mod_cast him
    by_cases h : (m:ℝ)=d.anchor
    · simp only [adist,spine,if_pos h]
      change (1/2:ℝ) ≤ |0-d.height|
      rw [hh]
      norm_num
    · simp only [adist,spine,if_neg h]
      change (1/2:ℝ) ≤ 0+d.height+|(m:ℝ)-d.anchor|
      rw [hh]
      linarith [abs_nonneg ((m:ℝ)-d.anchor)]
end Comb
#print axioms Comb.Dir.ext
#print axioms Comb.adist_nonneg
#print axioms Comb.adist_self
#print axioms Comb.adist_comm
#print axioms Comb.adist_eq_zero
#print axioms Comb.adist_triangle
#print axioms Comb.between_self
#print axioms Comb.between_box
#print axioms Comb.marked_mem_barrier
#print axioms Comb.barrier_closed_between
#print axioms Comb.target_barrier_angle
