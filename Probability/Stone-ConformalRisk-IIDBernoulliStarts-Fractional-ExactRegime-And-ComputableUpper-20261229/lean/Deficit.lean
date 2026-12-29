import Threshold
namespace Conformal
open Set Finset
open scoped BigOperators
variable {I:Type*} [DecidableEq I]

theorem total_erase_add (L:I→LossPath) (s:Finset I) (j:I) (hj:j∈s) (t:ℝ):
    total L s t=total L (s.erase j) t+(L j).loss t:=by
  unfold total
  exact (Finset.sum_erase_add _ _ hj).symm

theorem earliest_bound (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d)
    (j:I) (hj:j∈s) (hmin:∀ i∈s,threshold L (s.erase j) d≤threshold L (s.erase i) d):
    holdout L s d≤d+(L j).loss (threshold L (s.erase j) d):=by
  let t:=threshold L (s.erase j) d
  have h1:holdout L s d≤total L s t:=by
    apply Finset.sum_le_sum
    intro i hi
    exact (L i).mono (threshold_bounds L (s.erase j) d hd)
      (threshold_bounds L (s.erase i) d hd) (hmin i hi)
  rw [total_erase_add L s j hj t] at h1
  have ht:total L (s.erase j) t≤d:=threshold_value L (s.erase j) d hd
  exact h1.trans (add_le_add ht le_rfl)

theorem holdout_upper (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):
    holdout L s d≤1+d:=by
  by_cases h:s.Nonempty
  · obtain ⟨j,hj,hmin⟩:=Finset.exists_min_image s (fun j=>threshold L (s.erase j) d) h
    have hh:=earliest_bound L s d hd j hj hmin
    have h1:=((L j).bounds _ (threshold_bounds L (s.erase j) d hd)).2
    linarith
  · have he:=Finset.not_nonempty_iff_eq_empty.mp h
    simp [holdout,he]
    linarith

theorem deficit_nonneg (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):0≤deficit L s d:=by
  unfold deficit
  linarith [holdout_upper L s d hd]

omit [DecidableEq I] in theorem singleton_loss (L:I→LossPath) (i:I) (t:ℝ):total L {i} t=(L i).loss t:=by simp [total]

theorem pair_holdout (L:I→LossPath) (i j:I) (hij:i≠j) (d:ℝ):
    holdout L {i,j} d=(L i).loss (threshold L {j} d)+(L j).loss (threshold L {i} d):=by
  have he:({i,j}:Finset I).erase j={i}:=by
    ext a; simp; aesop
  simp [holdout,hij,he]

theorem earliest_other_small (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d)
    (i j:I) (hi:i∈s) (hij:i≠j):
    (L i).loss (threshold L (s.erase j) d)≤d:=by
  have hm:i∈s.erase j:=mem_erase.mpr ⟨hij,hi⟩
  have htotal:=Finset.single_le_sum
    (s:=s.erase j) (f:=fun i=>(L i).loss (threshold L (s.erase j) d))
    (fun i hi=>((L i).bounds _ (threshold_bounds L (s.erase j) d hd)).1) hm
  exact htotal.trans (threshold_value L (s.erase j) d hd)

omit [DecidableEq I] in theorem late_singleton_threshold (L:I→LossPath) (j:I) (t d:ℝ) (hd:0≤d)
    (ht:t∈Icc (0:ℝ) 1) (h:(L j).loss t>d):
    t<threshold L {j} d:=by
  by_contra hn
  have hle:threshold L {j} d≤t:=le_of_not_gt hn
  have hh:=(L j).mono (threshold_bounds L {j} d hd) ht hle
  have hv:=threshold_value L {j} d hd
  rw [singleton_loss] at hv
  linarith

theorem star_pair_deficit (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d)
    (j:I) (_hj:j∈s) (hbig:(L j).loss (threshold L (s.erase j) d)>d):
    ∀ i∈s.erase j,d-(L i).loss (threshold L (s.erase j) d)≤deficit L {i,j} d:=by
  intro i hi
  have hij: i≠j:=(mem_erase.mp hi).1
  have ht:=threshold_bounds L (s.erase j) d hd
  have hlate:=late_singleton_threshold L j (threshold L (s.erase j) d) d hd ht hbig
  have hmono:=(L i).mono ht (threshold_bounds L {j} d hd) hlate.le
  have h1:=((L j).bounds _ (threshold_bounds L {i} d hd)).2
  unfold deficit
  rw [pair_holdout L i j hij d]
  linarith

noncomputable def pairDeficits (L:I→LossPath) (s:Finset I) (d:ℝ):ℝ:=
  ∑ T∈s.powersetCard 2,deficit L T d

theorem pair_nonneg (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d):
    0≤pairDeficits L s d:=Finset.sum_nonneg (fun t _ht=>deficit_nonneg L t d hd)

theorem star_subset_pairs (s:Finset I) (j:I) (hj:j∈s):
    (s.erase j).image (fun i=>({i,j}:Finset I))⊆s.powersetCard 2:=by
  intro T hT
  obtain ⟨i,hi,rfl⟩:=mem_image.mp hT
  have hi':=mem_erase.mp hi
  apply mem_powersetCard.mpr
  constructor
  · intro a ha
    simp at ha
    rcases ha with ha|ha
    · subst a; exact hi'.2
    · subst a; exact hj
  · simp [hi'.1]

theorem star_image_injective (s:Finset I) (j:I):
    Set.InjOn (fun i=>({i,j}:Finset I)) (↑(s.erase j):Set I):=by
  intro i hi k hk he
  have hi':i≠j:=(mem_erase.mp hi).1
  change ({i,j}:Finset I)={k,j} at he
  have hh:i∈({k,j}:Finset I):=by rw [←he]; simp
  simp at hh
  exact hh.resolve_right hi'

theorem star_sum_lower (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0≤d)
    (j:I) (hj:j∈s) (hbig:(L j).loss (threshold L (s.erase j) d)>d):
    ((s.card:ℝ)-2)*d≤pairDeficits L s d:=by
  have h1:pairDeficits L s d≥∑ i∈s.erase j,deficit L {i,j} d:=by
    unfold pairDeficits
    have hh:=Finset.sum_le_sum_of_subset_of_nonneg (f:=fun T=>deficit L T d)
      (star_subset_pairs s j hj) (fun T hT hn=>deficit_nonneg L T d hd)
    rw [Finset.sum_image (star_image_injective s j)] at hh
    exact hh
  have h2:=Finset.sum_le_sum (star_pair_deficit L s d hd j hj hbig)
  have h3: (∑ i∈s.erase j,(d-(L i).loss (threshold L (s.erase j) d)))=
      ((s.erase j).card:ℝ)*d-total L (s.erase j) (threshold L (s.erase j) d):=by simp [Finset.sum_sub_distrib,total]
  rw [h3] at h2
  have hc:((s.erase j).card:ℝ)=(s.card:ℝ)-1:=by
    rw [card_erase_of_mem hj,Nat.cast_sub (by exact Finset.card_pos.mpr ⟨j,hj⟩)]
    norm_num
  rw [hc] at h2
  have ht:=threshold_value L (s.erase j) d hd
  nlinarith

theorem deterministic_subset_deficit (L:I→LossPath) (s:Finset I) (d:ℝ) (hd:0<d) (hd1:d<1)
    (hK:3≤s.card):
    deficit L s d/(1-d)+pairDeficits L s d/(((s.card:ℝ)-2)*d)≥1:=by
  have hs:s.Nonempty:=Finset.card_pos.mp (by omega)
  obtain ⟨j,hj,hmin⟩:=Finset.exists_min_image s (fun j=>threshold L (s.erase j) d) hs
  have hK':(2:ℝ)<s.card:=by exact_mod_cast (show 2<s.card by omega)
  have hd1':0<1-d:=by linarith
  have hden:0<((s.card:ℝ)-2)*d:=mul_pos (sub_pos.mpr hK') hd
  by_cases hbig:(L j).loss (threshold L (s.erase j) d)>d
  · have hstar:=star_sum_lower L s d hd.le j hj hbig
    have hdiv:1≤pairDeficits L s d/(((s.card:ℝ)-2)*d):=by
      apply (le_div_iff₀ hden).2; simpa using hstar
    have hnon:=div_nonneg (deficit_nonneg L s d hd.le) hd1'.le
    linarith
  · have hbound:=earliest_bound L s d hd.le j hj hmin
    have hh:(1-d)≤deficit L s d:=by unfold deficit; linarith
    have hdiv:1≤deficit L s d/(1-d):=by
      apply (le_div_iff₀ hd1').2; simpa using hh
    have hnon:=div_nonneg (pair_nonneg L s d hd.le) hden.le
    linarith

end Conformal

#print axioms Conformal.total_erase_add
#print axioms Conformal.earliest_bound
#print axioms Conformal.holdout_upper
#print axioms Conformal.deficit_nonneg
#print axioms Conformal.singleton_loss
#print axioms Conformal.pair_holdout
#print axioms Conformal.earliest_other_small
#print axioms Conformal.late_singleton_threshold
#print axioms Conformal.star_pair_deficit
#print axioms Conformal.pair_nonneg
#print axioms Conformal.star_subset_pairs
#print axioms Conformal.star_image_injective
#print axioms Conformal.star_sum_lower
#print axioms Conformal.deterministic_subset_deficit
