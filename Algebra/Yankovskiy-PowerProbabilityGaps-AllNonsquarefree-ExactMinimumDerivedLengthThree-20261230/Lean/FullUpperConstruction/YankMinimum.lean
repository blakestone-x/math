import YankFinal
import YankGap

namespace YankovskiyMinimum

open YankovskiyLift YankovskiyFinal YankovskiyGap

noncomputable def failureFraction (G : Type) [Group G] (n : ℕ) : ℚ :=
  (Nat.card {x : G // x^n≠1}:ℚ)/(Nat.card G:ℚ)

def NoGapAtDerivedBound (n d : ℕ) : Prop :=
  ∀ ε : ℚ,0<ε→∃ (G : Type) (g : Group G),
    letI : Group G := g
    Finite G ∧ derivedSeries G d=⊥ ∧ 0<failureFraction G n ∧ failureFraction G n<ε

theorem positive_failure_witness (G : Type) [Group G] (n : ℕ) (h : 0<failureFraction G n) :
    ∃ x : G,x^n≠1 := by
  by_contra h'
  have he : IsEmpty {x : G // x^n≠1} := ⟨fun x=>h' ⟨x.val,x.property⟩⟩
  have hc : Nat.card {x : G // x^n≠1}=0 := Nat.card_eq_zero.mpr (Or.inl he)
  unfold failureFraction at h
  rw [hc,Nat.cast_zero,zero_div] at h
  exact (lt_irrefl _ h)

theorem noGap_bound_mono (n d e : ℕ) (hde : d≤e)
    (h : NoGapAtDerivedBound n d) : NoGapAtDerivedBound n e := by
  intro ε hε
  obtain ⟨G,g,hG,hd,hpos,hlo⟩ := h ε hε
  letI : Group G := g
  have he : derivedSeries G e=⊥ := le_antisymm (by rw [←hd]; exact derivedSeries_antitone G hde) bot_le
  exact ⟨G,g,hG,he,hpos,hlo⟩

theorem nonsquarefree_noGap_three (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n) :
    NoGapAtDerivedBound n 3 := by
  intro ε hε
  obtain ⟨p,s,r,hp,hG,hpG,hd,hpos,hlo⟩ := nonsquarefree_construction n hn hs ε hε
  letI : Fact p.Prime := ⟨hp⟩
  let G := ActualG (p:=p) ⟨0,hp.pos⟩ (p^s) r (Nat.pow_pos hp.pos)
  exact ⟨G,inferInstance,hG,hd,hpos,hlo⟩

theorem metabelian_noGap_exclusion (n d : ℕ) (hn : 0<n) (hd : d≤2) :
    ¬NoGapAtDerivedBound n d := by
  intro h
  let ε : ℚ := 1/((2^(2*n-1):ℕ):ℚ)
  have hε : 0<ε := by unfold ε; positivity
  obtain ⟨G,g,hG,hder,hpos,hlo⟩ := h ε hε
  letI : Group G := g
  letI : Finite G := hG
  have he : derivedSeries G 2=⊥ := le_antisymm (by rw [←hder]; exact derivedSeries_antitone G hd) bot_le
  have hh := metabelian_power_gap he n hn (positive_failure_witness G n hpos)
  exact not_lt_of_ge hh hlo

theorem exact_minimum_derived_length (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n) (d : ℕ) :
    NoGapAtDerivedBound n d ↔ 3≤d := by
  constructor
  · intro h
    by_contra! hd
    exact metabelian_noGap_exclusion n d (Nat.pos_of_ne_zero hn) (by omega) h
  · intro hd
    exact noGap_bound_mono n 3 d hd (nonsquarefree_noGap_three n hn hs)

theorem exact_three_examples (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n)
    (ε : ℚ) (hε : 0<ε) :
    ∃ (G : Type) (g : Group G),letI : Group G := g
      Finite G ∧ derivedSeries G 3=⊥ ∧ derivedSeries G 2≠⊥ ∧
      0<failureFraction G n ∧ failureFraction G n<ε := by
  let δ : ℚ := 1/((2^(2*n-1):ℕ):ℚ)
  have hδ : 0<δ := by unfold δ; positivity
  obtain ⟨G,g,hG,h3,hpos,hlo⟩ := nonsquarefree_noGap_three n hn hs (min ε δ) (lt_min hε hδ)
  letI : Group G := g
  letI : Finite G := hG
  refine ⟨G,g,hG,h3,?_,hpos,hlo.trans_le (min_le_left _ _)⟩
  intro h2
  have hh := metabelian_power_gap h2 n (Nat.pos_of_ne_zero hn) (positive_failure_witness G n hpos)
  exact not_lt_of_ge hh (hlo.trans_le (min_le_right _ _))

theorem exact_three_pgroup_examples (n : ℕ) (hn : n≠0) (hs : ¬Squarefree n)
    (ε : ℚ) (hε : 0<ε) :
    ∃ p s r : ℕ,∃ hp : p.Prime,
      letI : Fact p.Prime := ⟨hp⟩
      let G := ActualG (p:=p) ⟨0,hp.pos⟩ (p^s) r (Nat.pow_pos hp.pos)
      Finite G ∧ IsPGroup p G ∧ derivedSeries G 3=⊥ ∧ derivedSeries G 2≠⊥ ∧
      0<failureFraction G n ∧ failureFraction G n<ε := by
  let δ : ℚ := 1/((2^(2*n-1):ℕ):ℚ)
  have hδ : 0<δ := by unfold δ; positivity
  obtain ⟨p,s,r,hp,hG,hpG,h3,hpos,hlo⟩ :=
    nonsquarefree_construction n hn hs (min ε δ) (lt_min hε hδ)
  letI : Fact p.Prime := ⟨hp⟩
  let G := ActualG (p:=p) ⟨0,hp.pos⟩ (p^s) r (Nat.pow_pos hp.pos)
  letI : Finite G := hG
  refine ⟨p,s,r,hp,hG,hpG,h3,?_,hpos,hlo.trans_le (min_le_left _ _)⟩
  intro h2
  have hh := metabelian_power_gap h2 n (Nat.pos_of_ne_zero hn) (positive_failure_witness G n hpos)
  exact not_lt_of_ge hh (hlo.trans_le (min_le_right _ _))

end YankovskiyMinimum

#print axioms YankovskiyMinimum.positive_failure_witness
#print axioms YankovskiyMinimum.noGap_bound_mono
#print axioms YankovskiyMinimum.nonsquarefree_noGap_three
#print axioms YankovskiyMinimum.metabelian_noGap_exclusion
#print axioms YankovskiyMinimum.exact_minimum_derived_length
#print axioms YankovskiyMinimum.exact_three_examples
#print axioms YankovskiyMinimum.exact_three_pgroup_examples
