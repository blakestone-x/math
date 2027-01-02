import ForwardPeeling
import Mathlib.Data.Finset.Max

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

def posSupport (U : Finset V) (p : V→ℝ) := U.filter (fun a=>0<p a)
def indicator (S : Finset V) (a : V) : ℝ := if a∈S then 1 else 0
def variation (w : V→V→ℝ) (U : Finset V) (p : V→ℝ) :=
  cut (fun a b=>w a b*|p a-p b|) U U / 2

omit [DecidableEq V] [Fintype V] in
theorem variation_nonneg (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (U : Finset V) (p : V→ℝ) :
    0≤variation w U p :=
  div_nonneg (cut_nonneg _ (fun a b=>mul_nonneg (hw a b) (abs_nonneg _)) U U) (by norm_num)

omit [Fintype V] in
theorem indicator_sum (U S : Finset V) (hs : S⊆U) :
    ∑ a∈U,indicator S a=S.card := by
  unfold indicator
  rw [Finset.sum_boole]
  congr
  ext a
  simp only [Finset.mem_filter]
  exact ⟨fun h=>h.2,fun ha=>⟨hs ha,ha⟩⟩

omit [Fintype V] in
theorem variation_indicator (w : V→V→ℝ) (hsym : ∀ a b,w a b=w b a)
    (U S : Finset V) (hs : S⊆U) :
    variation w U (indicator S)=cut w S (U\S) := by
  let T := U\S
  have hd : Disjoint S T := Finset.disjoint_sdiff
  have hu : S∪T=U := Finset.union_sdiff_of_subset hs
  let e (a b : V) := w a b*|indicator S a-indicator S b|
  have hsym' : ∀ a b,e a b=e b a := by
    intro a b
    unfold e
    rw [hsym a b,abs_sub_comm]
  have hSS : cut e S S=0 := by
    unfold cut e
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    simp [indicator,ha,hb]
  have hTT : cut e T T=0 := by
    unfold cut e
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    have h1 := (Finset.mem_sdiff.mp ha).2
    have h2 := (Finset.mem_sdiff.mp hb).2
    simp [indicator,h1,h2]
  have hST : cut e S T=cut w S T := by
    unfold cut e
    apply Finset.sum_congr rfl
    intro a ha
    apply Finset.sum_congr rfl
    intro b hb
    have h1 := (Finset.mem_sdiff.mp hb).2
    simp [indicator,ha,h1]
  change cut e U U/2=cut w S T
  rw [← hu,cut_union_left e hd,cut_union_right e hd,cut_union_right e hd,hSS,hTT,cut_swap e hsym' T S,hST]
  ring

omit [Fintype V] in
theorem coarea_split (w : V→V→ℝ) (U S : Finset V) (p q : V→ℝ) (m : ℝ)
    (hm : 0≤m) (_hp : ∀ a∈U,0≤p a) (hq : ∀ a∈U,0≤q a)
    (hpq : ∀ a∈U,p a=q a+m*indicator S a)
    (hqzero : ∀ a∈U,a∉S → q a=0) :
    variation w U p=variation w U q+m*variation w U (indicator S) := by
  have hh (a b : V) (ha : a∈U) (hb : b∈U) :
      |p a-p b|=|q a-q b|+m*|indicator S a-indicator S b| := by
    by_cases h1 : a∈S <;> by_cases h2 : b∈S
    · rw [hpq a ha,hpq b hb]
      simp [indicator,h1,h2]
    · rw [hpq a ha,hpq b hb,hqzero b hb h2]
      simp [indicator,h1,h2,abs_of_nonneg (hq a ha),abs_of_nonneg (add_nonneg (hq a ha) hm)]
    · rw [hpq a ha,hpq b hb,hqzero a ha h1]
      simp [indicator,h1,h2,abs_of_nonneg (hq b hb)]
      rw [abs_of_nonpos (by linarith [hq b hb])]
      ring
    · rw [hpq a ha,hpq b hb]
      simp [indicator,h1,h2]
  have hc : cut (fun a b=>w a b*|p a-p b|) U U =
      cut (fun a b=>w a b*|q a-q b|) U U +
        m*cut (fun a b=>w a b*|indicator S a-indicator S b|) U U := by
    unfold cut
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a ha
    rw [Finset.mul_sum,← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro b hb
    change w a b*|p a-p b|=w a b*|q a-q b|+m*(w a b*|indicator S a-indicator S b|)
    rw [hh a b ha hb]
    ring
  unfold variation
  rw [hc]
  ring

omit [Fintype V] in
theorem coarea_bound (w : V→V→ℝ) (hw : ∀ a b,0≤w a b) (hsym : ∀ a b,w a b=w b a)
    (U : Finset V) (h : ℝ) (he : Expands w U h) (p : V→ℝ)
    (hp : ∀ a∈U,0≤p a) (hsmall : 2*(posSupport U p).card≤U.card) :
    h*(∑ a∈U,p a)≤variation w U p := by
  classical
  generalize hk : (posSupport U p).card=k
  induction k using Nat.strong_induction_on generalizing p with
  | h k ih =>
    let S := posSupport U p
    have hS : S⊆U := Finset.filter_subset _ _
    by_cases hn : S.Nonempty
    · obtain ⟨v,hv,hmin⟩ := Finset.exists_min_image S p hn
      let m := p v
      have hm : 0<m := (Finset.mem_filter.mp hv).2
      let q a := if a∈S then p a-m else 0
      have hq (a : V) (ha : a∈U) : 0≤q a := by
        dsimp [q]
        split
        · exact sub_nonneg.mpr (hmin a ‹a∈S›)
        · norm_num
      have hqzero (a : V) (ha : a∈U) (hna : a∉S) : q a=0 := by simp [q,hna]
      have hpq (a : V) (ha : a∈U) : p a=q a+m*indicator S a := by
        by_cases hh:a∈S
        · simp [q,indicator,hh]
        · have hzero : p a=0 := by
            have hh' : ¬0<p a := fun h=>hh (Finset.mem_filter.mpr ⟨ha,h⟩)
            linarith [hp a ha]
          simp [q,indicator,hh,hzero]
      have hsub : posSupport U q⊆S := by
        intro a ha
        by_contra hna
        exact (not_lt_of_ge (le_of_eq (hqzero a (Finset.mem_filter.mp ha).1 hna))) (Finset.mem_filter.mp ha).2
      have hne : posSupport U q≠S := by
        intro hh
        have hvq : v∈posSupport U q := hh ▸ hv
        have hh' := (Finset.mem_filter.mp hvq).2
        simp [q,hv,m] at hh'
      have hlt : (posSupport U q).card<k := by
        rw [← hk]
        exact Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub,hne⟩)
      have hsmall' : 2*(posSupport U q).card≤U.card :=
        (Nat.mul_le_mul_left 2 (Finset.card_le_card hsub)).trans hsmall
      have hi := ih (posSupport U q).card hlt q hq hsmall' rfl
      have hcut := he S hS (Finset.card_pos.mpr hn) hsmall
      have hsum : (∑ a∈U,p a)=(∑ a∈U,q a)+m*(S.card:ℝ) := by
        rw [← indicator_sum U S hS,Finset.mul_sum,← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl hpq
      rw [hsum,coarea_split w U S p q m hm.le hp hq hpq hqzero,variation_indicator w hsym U S hS]
      nlinarith [mul_le_mul_of_nonneg_left hcut hm.le]
    · have hz : ∑ a∈U,p a=0 := by
        apply Finset.sum_eq_zero
        intro a ha
        have hh : ¬0<p a := fun hp'=>hn ⟨a,Finset.mem_filter.mpr ⟨ha,hp'⟩⟩
        linarith [hp a ha]
      rw [hz,mul_zero]
      exact variation_nonneg w hw U p

end AldousLi

#print axioms AldousLi.posSupport
#print axioms AldousLi.indicator
#print axioms AldousLi.variation
#print axioms AldousLi.variation_nonneg
#print axioms AldousLi.indicator_sum
#print axioms AldousLi.variation_indicator
#print axioms AldousLi.coarea_split
#print axioms AldousLi.coarea_bound
