import TwoLayer
namespace Conformal
open Set Finset
open scoped BigOperators
variable {I:Type*} [DecidableEq I]

theorem two_terms_lower (L:I→LossPath) (s:Finset I) (i j:I) (hij:i≠j)
    (hi:i∈s) (hj:j∈s) (t d:ℝ) (ht:t∈Set.Icc (0:ℝ) 1)
    (h1:d≤(L i).loss t) (h2:d≤(L j).loss t):2*d≤total L s t:=by
  have hs:({i,j}:Finset I)⊆s:=by intro k hk; simp at hk; rcases hk with h|h <;> subst k <;> assumption
  have hsum:=Finset.sum_le_sum_of_subset_of_nonneg (f:=fun i=>(L i).loss t) hs
    (fun a ha _=>((L a).bounds t ht).1)
  simp [hij] at hsum
  unfold total
  linarith

theorem two_layer_pair (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (i j:I) (hij:i≠j) (hA:a i≠a j)
    (hsep1:a i<b j) (hsep2:a j<b i):
    holdout (sampleTwo d a b hd hd1 ha hab hb) {i,j} d=1+d:=by
  rw [pair_holdout _ i j hij]
  rw [single_two_threshold d a b hd hd1 ha hab hb j,single_two_threshold d a b hd hd1 ha hab hb i]
  unfold sampleTwo
  rcases lt_or_gt_of_ne hA with h|h
  · rw [two_middle d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ h.le hsep2,
      two_before_first d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ h]
    ring
  · rw [two_before_first d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ h,
      two_middle d (a j) (b j) hd hd1 (ha j) (hab j) (hb j) _ h.le hsep1]

theorem two_layer_top_three (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (s:Finset I) (hsep:∀ i∈s,∀ j∈s,a i<b j)
    (p q r:I) (hp:p∈s) (hq:q∈s) (hr:r∈s) (hpq:p≠q) (hpr:p≠r) (hqr:q≠r)
    (hbrp:b r<b p) (hbrq:b r<b q)
    (hrest:∀ i∈s,i≠p→i≠q→b i≤b r):
    holdout (sampleTwo d a b hd hd1 ha hab hb) s d=2*d:=by
  let L:=sampleTwo d a b hd hd1 ha hab hb
  let t:=b r
  have ht:t∈Set.Icc (0:ℝ) 1:=⟨by dsimp [t]; linarith [ha r,hab r],(hb r).le⟩
  have hpv:(L p).loss t=d:=two_middle d (a p) (b p) hd hd1 (ha p) (hab p) (hb p) _ (hsep p hp r hr).le hbrp
  have hqv:(L q).loss t=d:=two_middle d (a q) (b q) hd hd1 (ha q) (hab q) (hb q) _ (hsep q hq r hr).le hbrq
  have hz (i:I) (hi:i∈s) (hip:i≠p) (hiq:i≠q):(L i).loss t=0:=
    two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) t (hrest i hi hip hiq)
  have htotp:total L (s.erase p) t=d:=by
    unfold total
    rw [Finset.sum_eq_single q]
    · exact hqv
    · intro i hi hiq
      exact hz i (mem_erase.mp hi).2 (mem_erase.mp hi).1 hiq
    · intro hn; exact False.elim (hn (mem_erase.mpr ⟨Ne.symm hpq,hq⟩))
  have htotq:total L (s.erase q) t=d:=by
    unfold total
    rw [Finset.sum_eq_single p]
    · exact hpv
    · intro i hi hip
      exact hz i (mem_erase.mp hi).2 hip (mem_erase.mp hi).1
    · intro hn; exact False.elim (hn (mem_erase.mpr ⟨hpq,hp⟩))
  have low (i uIndex:I) (u:ℝ) (hu:u<t) (hB:t≤b uIndex):
      d≤(L uIndex).loss u:=two_before_second_lower d (a uIndex) (b uIndex) hd hd1 (ha uIndex) (hab uIndex) (hb uIndex) u (hu.trans_le hB)
  have htp:threshold L (s.erase p) d=t:=by
    apply le_antisymm (threshold_le L (s.erase p) d t ht htotp.le)
    by_contra hn
    have hlt:threshold L (s.erase p) d<t:=by linarith
    have hbound:=threshold_bounds L (s.erase p) d hd.le
    have h1:=two_terms_lower L (s.erase p) q r hqr (mem_erase.mpr ⟨Ne.symm hpq,hq⟩)
      (mem_erase.mpr ⟨Ne.symm hpr,hr⟩) _ d hbound
      (low p q _ hlt hbrq.le) (low p r _ hlt le_rfl)
    linarith [threshold_value L (s.erase p) d hd.le]
  have htq:threshold L (s.erase q) d=t:=by
    apply le_antisymm (threshold_le L (s.erase q) d t ht htotq.le)
    by_contra hn
    have hlt:threshold L (s.erase q) d<t:=by linarith
    have hbound:=threshold_bounds L (s.erase q) d hd.le
    have h1:=two_terms_lower L (s.erase q) p r hpr (mem_erase.mpr ⟨hpq,hp⟩)
      (mem_erase.mpr ⟨Ne.symm hqr,hr⟩) _ d hbound
      (low q p _ hlt hbrp.le) (low q r _ hlt le_rfl)
    linarith [threshold_value L (s.erase q) d hd.le]
  have hzero (i:I) (hi:i∈s) (hip:i≠p) (hiq:i≠q):
      (L i).loss (threshold L (s.erase i) d)=0:=by
    have hti:t≤threshold L (s.erase i) d:=by
      by_contra hn
      have hlt:threshold L (s.erase i) d<t:=by linarith
      have hbound:=threshold_bounds L (s.erase i) d hd.le
      have h1:=two_terms_lower L (s.erase i) p q hpq (mem_erase.mpr ⟨Ne.symm hip,hp⟩)
        (mem_erase.mpr ⟨Ne.symm hiq,hq⟩) _ d hbound (low i p _ hlt hbrp.le) (low i q _ hlt hbrq.le)
      linarith [threshold_value L (s.erase i) d hd.le]
    exact two_after_second d (a i) (b i) hd hd1 (ha i) (hab i) (hb i) _ ((hrest i hi hip hiq).trans hti)
  change holdout L s d=_
  unfold holdout
  rw [←Finset.sum_erase_add s (fun i=>(L i).loss (threshold L (s.erase i) d)) hp]
  rw [Finset.sum_eq_single q]
  · rw [htp,htq,hpv,hqv]; ring
  · intro i hi hiq
    exact hzero i (mem_erase.mp hi).2 (mem_erase.mp hi).1 hiq
  · intro hn
    exact False.elim (hn (mem_erase.mpr ⟨Ne.symm hpq,hq⟩))

theorem two_layer_many (d:ℝ) (a b:I→ℝ) (hd:0<d) (hd1:d<1)
    (ha:∀ i,0<a i) (hab:∀ i,a i<b i) (hb:∀ i,b i<1)
    (s:Finset I) (hK:3≤s.card) (hsep:∀ i∈s,∀ j∈s,a i<b j)
    (hDistinct:Set.InjOn b (↑s:Set I)):
    holdout (sampleTwo d a b hd hd1 ha hab hb) s d=2*d:=by
  have hs:s.Nonempty:=card_pos.mp (by omega)
  obtain ⟨p,hp,hpmax⟩:=exists_max_image s b hs
  have hc1:(s.erase p).card=s.card-1:=card_erase_of_mem hp
  have hs1:(s.erase p).Nonempty:=card_pos.mp (by omega)
  obtain ⟨q,hq,hqmax⟩:=exists_max_image (s.erase p) b hs1
  have hc2:((s.erase p).erase q).card=(s.erase p).card-1:=card_erase_of_mem hq
  have hs2:((s.erase p).erase q).Nonempty:=card_pos.mp (by omega)
  obtain ⟨r,hr,hrmax⟩:=exists_max_image ((s.erase p).erase q) b hs2
  have hq':=mem_erase.mp hq
  have hr':=mem_erase.mp hr
  have hr'':=mem_erase.mp hr'.2
  have hbrp:b r<b p:=lt_of_le_of_ne (hpmax r hr''.2) (fun he=>hr''.1 (hDistinct hr''.2 hp he))
  have hbrq:b r<b q:=lt_of_le_of_ne (hqmax r hr'.2) (fun he=>hr'.1 (hDistinct hr''.2 hq'.2 he))
  exact two_layer_top_three d a b hd hd1 ha hab hb s hsep p q r hp hq'.2 hr''.2
    (Ne.symm hq'.1) (Ne.symm hr''.1) (Ne.symm hr'.1) hbrp hbrq
    (fun i hi hip hiq=>hrmax i (mem_erase.mpr ⟨hiq,mem_erase.mpr ⟨hip,hi⟩⟩))

end Conformal

#print axioms Conformal.two_terms_lower
#print axioms Conformal.two_layer_pair
#print axioms Conformal.two_layer_top_three
#print axioms Conformal.two_layer_many
