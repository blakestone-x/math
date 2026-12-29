import FiniteExtension
open scoped BigOperators
namespace PinwheelDaily
open PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w : ℕ} [NeZero w]

noncomputable def dueSet (p : I→ℤ) (b : I→ℕ) (t : ℤ) : Finset I := by classical exact Finset.univ.filter (fun i=>Pinwheel.due (p i) (b i:ℤ) t)

omit [DecidableEq I] in
theorem dueSet_card (p : I→ℤ) (b : I→ℕ) (t : ℤ) : (dueSet p b t).card=Pinwheel.dueCount p (fun i=>(b i:ℤ)) t := by
  classical
  unfold dueSet Pinwheel.dueCount
  exact Finset.card_filter _ _

noncomputable def selected (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R) (t : ℤ) (i : I) : Fin w := by
  classical
  exact if h : Pinwheel.due (p i) (b i:ℤ) t then ((hR.1 t i).mp h).choose else 0

omit [DecidableEq I] in
theorem selected_spec (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R) (t : ℤ) (i : I) (hi : i∈dueSet p b t) : R t i (selected b δ p R hR t i) := by
  classical
  have hh := (Finset.mem_filter.mp hi).2
  unfold selected; rw [dif_pos hh]; exact ((hR.1 t i).mp hh).choose_spec

omit [DecidableEq I] in
theorem due_upper (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R) (t : ℤ) : Pinwheel.dueCount p (fun i=>(b i:ℤ)) t≤w := by
  classical
  rw [←dueSet_card]
  have hh : ((dueSet p b t).image (selected b δ p R hR t)).card=(dueSet p b t).card := by
    apply Finset.card_image_of_injOn
    intro i hi j hj he
    change selected b δ p R hR t i=selected b δ p R hR t j at he
    exact hR.2.2.1 t i j _ (selected_spec b δ p R hR t i hi) (he.symm ▸ selected_spec b δ p R hR t j hj)
  rw [←hh]
  exact (Finset.card_le_univ _).trans_eq (Fintype.card_fin _)

omit [DecidableEq I] in
theorem perpetual_saturated (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R)
    (L : ℕ) (hL : 0<L) (hb : ∀ i,0<b i) (hdiv : ∀ i,b i∣L) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ)) :
    ∀ t,Pinwheel.dueCount p (fun i=>(b i:ℤ)) t=w := by
  classical
  have hbz : ∀ i,0<(b i:ℤ) := fun i=>by exact_mod_cast hb i
  have hdivz : ∀ i,(b i:ℤ)∣(L:ℤ) := fun i=>by exact_mod_cast hdiv i
  have hLz : 0<(L:ℤ) := by exact_mod_cast hL
  have hsatz := sat_integer (fun i=>(b i:ℤ)) L w hLz hbz hdivz hsat
  intro t
  have hsum := Pinwheel.due_count_total p (fun i=>(b i:ℤ)) t L hbz (le_of_lt hLz) hdivz
  rw [hsatz] at hsum
  by_contra hn
  have hlt : Pinwheel.dueCount p (fun i=>(b i:ℤ)) t<w := lt_of_le_of_ne (due_upper b δ p R hR t) hn
  have hh : ∑ u∈Finset.Ico t (t+L),Pinwheel.dueCount p (fun i=>(b i:ℤ)) u < ∑ _u∈Finset.Ico t (t+L),w := Finset.sum_lt_sum (fun u _=>due_upper b δ p R hR u) ⟨t,Finset.mem_Ico.mpr ⟨le_rfl,by omega⟩,hlt⟩
  rw [Finset.sum_const,Int.card_Ico,add_sub_cancel_left,Int.toNat_natCast,nsmul_eq_mul,hsum,Int.toNat_natCast] at hh
  simp [Nat.mul_comm] at hh

omit [DecidableEq I] in
theorem due_rank_surj (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R) (t : ℤ)
    (hs : Pinwheel.dueCount p (fun i=>(b i:ℤ)) t=w) : ∀ r : Fin w,∃ i,R t i r := by
  classical
  let F:=dueSet p b t
  let f:=selected b δ p R hR t
  have hh : F.card=w := (dueSet_card p b t).trans hs
  have hi : (F : Set I).InjOn f := by
    intro i hi j hj he
    change selected b δ p R hR t i=selected b δ p R hR t j at he
    exact hR.2.2.1 t i j _ (selected_spec b δ p R hR t i hi) (he.symm ▸ selected_spec b δ p R hR t j hj)
  have he : F.image f = Finset.univ := by
    apply Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
    rw [Finset.card_image_of_injOn hi,hh,Finset.card_univ,Fintype.card_fin]
  intro r
  have hr : r∈F.image f := by rw [he]; simp
  obtain ⟨i,hi',hr'⟩ := Finset.mem_image.mp hr
  exact ⟨i,hr' ▸ selected_spec b δ p R hR t i hi'⟩

-- Saturated perpetual Daily rank profile corresponds to an actual complete reflected day word.
omit [DecidableEq I] in
theorem perpetual_to_schedule (b δ : I→ℕ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop) (hR : PerpetualProfile b δ p R)
    (L : ℕ) (hL : 0<L) (hb : ∀ i,0<b i) (hdiv : ∀ i,b i∣L) (hsat : ∑ i,(1:ℚ)/(b i:ℚ)=(w:ℚ)) :
    ∃ sched : ℤ→Fin w→I,PinwheelDyadic.Daily sched (fun i=>(b i:ℤ)) (fun i=>(δ i:ℤ)) := by
  classical
  have hsat' := perpetual_saturated b δ p R hR L hL hb hdiv hsat
  have hsur : ∀ t r,∃ i,R t i r := fun t=>due_rank_surj b δ p R hR t (hsat' t)
  let sched : ℤ→Fin w→I := fun t r=>(hsur t r).choose
  have hspec : ∀ t r,R t (sched t r) r := fun t r=>(hsur t r).choose_spec
  refine ⟨sched,?_,?_,?_,?_⟩
  · intro i; exact ⟨by change 0<(b i:ℤ); exact_mod_cast hb i,by positivity⟩
  · intro t r q he
    exact hR.2.1 t _ r q (hspec t r) (by rw [he]; exact hspec t q)
  · intro i t t' r r' hlt hr hr'
    have hd := (hR.1 t i).mpr ⟨r,hr ▸ hspec t r⟩
    have hd' := (hR.1 t' i).mpr ⟨r',hr' ▸ hspec t' r'⟩
    have hmod : (t'-t)%(b i:ℤ)=0 := by
      unfold Pinwheel.due at hd hd'
      rw [show t'-t=(t'-p i)-(t-p i) from by ring,Int.sub_emod,hd,hd',sub_self,Int.zero_emod]
    obtain ⟨q,hq⟩ := Int.dvd_of_emod_eq_zero hmod
    have hbz : 0<(b i:ℤ) := by exact_mod_cast hb i
    have hq0 : 1≤q := by
      by_contra! hq0
      have hh:=mul_nonpos_of_nonneg_of_nonpos (le_of_lt hbz) (show q≤0 by omega)
      omega
    have hh := mul_le_mul_of_nonneg_left hq0 (le_of_lt hbz)
    change (b i:ℤ)≤t'-t
    omega
  · intro i t r r' hr hr'
    have hr1 : R t i r := by simpa only [hr] using hspec t r
    have hr2 : R (t+(b i:ℤ)) i r' := by simpa only [hr'] using hspec (t+(b i:ℤ)) r'
    have hh := hR.2.2.2 t i r r' hr1 hr2
    change (r.val:ℤ)-(r'.val:ℤ)≤(δ i:ℤ)
    omega
end PinwheelDaily

#print axioms PinwheelDaily.dueSet
#print axioms PinwheelDaily.dueSet_card
#print axioms PinwheelDaily.selected
#print axioms PinwheelDaily.selected_spec
#print axioms PinwheelDaily.due_upper
#print axioms PinwheelDaily.perpetual_saturated
#print axioms PinwheelDaily.due_rank_surj
#print axioms PinwheelDaily.perpetual_to_schedule
