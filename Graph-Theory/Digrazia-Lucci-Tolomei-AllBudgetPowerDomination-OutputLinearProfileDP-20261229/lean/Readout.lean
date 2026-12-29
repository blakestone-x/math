import Crossing

namespace P4Profile

def shortDeficit (h : ℕ → ℕ) (a : ℕ) := a-h a

theorem deficit_mono_of_step (h : ℕ → ℕ) (hs : ∀ a, h (a+1) ≤ h a+1) :
    Monotone (shortDeficit h) := by
  apply monotone_nat_of_le_succ
  intro a
  unfold shortDeficit
  have := hs a
  omega

theorem deficit_mono_vacuous (Q : ℕ) : Monotone (shortDeficit (fun _ => Q)) := by
  intro a b hab
  change a-Q ≤ b-Q
  omega

def demandFeasible (h k : ℕ → ℕ) (Q s a q : ℕ) : Prop :=
  q ≤ Q ∧ q ≤ s ∧ q ≤ h a+(s-a) ∧ q ≤ k (s-a)+a

def maxDemand (h k : ℕ → ℕ) (Q s a : ℕ) :=
  min Q (s-deficit (shortDeficit h) (shortDeficit k) s a)

theorem demand_readout (h k : ℕ → ℕ) (Q s a q : ℕ) (ha : a ≤ s) :
    demandFeasible h k Q s a q ↔ q ≤ maxDemand h k Q s a := by
  unfold demandFeasible maxDemand deficit shortDeficit
  omega

theorem small_selection_exact {h k : ℕ → ℕ} {Q u w s q : ℕ}
    (hf : Monotone (shortDeficit h)) (hg : Monotone (shortDeficit k)) :
    (∃ a, admiss u w s a ∧ demandFeasible h k Q s a q) ↔
    ∃ b, admiss u w s b ∧
      (b = pivot u w (shortDeficit h) (shortDeficit k) s ∨
       b+1 = pivot u w (shortDeficit h) (shortDeficit k) s) ∧
      q ≤ maxDemand h k Q s b := by
  constructor
  · rintro ⟨a,ha,hq⟩
    obtain ⟨b,hb,hnear,hd⟩ := pivot_adjacent_optimum hf hg ha
    have ha' : a ≤ s := ha.2.trans (min_le_right ..)
    have hb' : b ≤ s := hb.2.trans (min_le_right ..)
    have hr := (demand_readout h k Q s a q ha').mp hq
    refine ⟨b,hb,hnear,?_⟩
    unfold maxDemand at *
    omega
  · rintro ⟨b,hb,_,hq⟩
    exact ⟨b,hb,(demand_readout h k Q s b q (hb.2.trans (min_le_right ..))).mpr hq⟩

def clip (l r x : ℕ) := max l (min r x)

theorem clip_in {l r x : ℕ} (h : l ≤ r) : l ≤ clip l r x ∧ clip l r x ≤ r := by
  unfold clip
  omega

def largeCost (g : ℕ → ℕ) (q d : ℕ) := q-d+max q (g d)

theorem largeCost_left {g : ℕ → ℕ} {q a b : ℕ}
    (hab : a ≤ b) (hbq : b ≤ q) (hga : g a ≤ q) (hgb : g b ≤ q) :
    largeCost g q b ≤ largeCost g q a := by
  unfold largeCost
  omega

theorem largeCost_right {g : ℕ → ℕ} {q a b : ℕ}
    (hab : a ≤ b) (hbq : b ≤ q) (hga : q ≤ g a) (hgb : q ≤ g b)
    (hstep : b-a ≤ g b-g a) :
    largeCost g q a ≤ largeCost g q b := by
  by_cases h : a=b
  · subst b; exact le_rfl
  unfold largeCost
  omega

theorem large_selection_adjacent {g : ℕ → ℕ} {q l r t d : ℕ}
    (hl : l ≤ d) (hr : d ≤ r) (hrq : r ≤ q)
    (hcross : ∀ x, x ≤ r → (g x ≤ q ↔ x ≤ t))
    (hstep : ∀ a b, a ≤ b → b ≤ r → b-a ≤ g b-g a) :
    ∃ e, l ≤ e ∧ e ≤ r ∧ (e = clip l r t ∨ e = clip l r (t+1)) ∧
      largeCost g q e ≤ largeCost g q d := by
  by_cases hdt : d ≤ t
  · let e := clip l r t
    have he := clip_in (x:=t) (hl.trans hr)
    have hde : d ≤ e := by unfold e clip; omega
    have het : e ≤ t := by unfold e clip; omega
    exact ⟨e,he.1,he.2,Or.inl rfl,largeCost_left hde (he.2.trans hrq)
      ((hcross d hr).mpr hdt) ((hcross e he.2).mpr het)⟩
  · let e := clip l r (t+1)
    have he := clip_in (x:=t+1) (hl.trans hr)
    have hed : e ≤ d := by unfold e clip; omega
    have het : t < e := by unfold e clip; omega
    have hge : q ≤ g e := by
      have hnot : ¬ g e ≤ q := fun h => (not_le_of_gt het) ((hcross e he.2).mp h)
      omega
    have hgd : q ≤ g d := by
      have hnot : ¬ g d ≤ q := fun h => hdt ((hcross d hr).mp h)
      omega
    exact ⟨e,he.1,he.2,Or.inr rfl,largeCost_right hed (hr.trans hrq) hge hgd (hstep e d hed hr)⟩

theorem large_selection_vacuous {g : ℕ → ℕ} {q l r d : ℕ}
    (hl : l ≤ d) (hr : d ≤ r) (hrq : r ≤ q) (hv : ∀ a, g a = 0) :
    l ≤ r ∧ largeCost g q r ≤ largeCost g q d := by
  exact ⟨hl.trans hr,largeCost_left hr hrq (by rw [hv]; omega) (by rw [hv]; omega)⟩

end P4Profile

#print axioms P4Profile.deficit_mono_of_step
#print axioms P4Profile.deficit_mono_vacuous
#print axioms P4Profile.demand_readout
#print axioms P4Profile.small_selection_exact
#print axioms P4Profile.clip_in
#print axioms P4Profile.largeCost_left
#print axioms P4Profile.largeCost_right
#print axioms P4Profile.large_selection_adjacent
#print axioms P4Profile.large_selection_vacuous
