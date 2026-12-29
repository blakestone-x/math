import Join
namespace P4Profile

theorem small_join_readout {g j h k : ℕ → ℕ} {Q u w s q a : ℕ}
    (hq : q ≤ Q) (ha : admiss (min u Q) (min w Q) s a)
    (hinv : ∀ a ≤ min u Q, ∀ d ≤ Q, g d ≤ a ↔ d ≤ h a)
    (kinv : ∀ b ≤ min w Q, ∀ d ≤ Q, j d ≤ b ↔ d ≤ k b) :
    joinFeasible g j u w q a (s-a) ↔ demandFeasible h k Q s a q := by
  have hl := ha.1
  have hh := ha.2
  unfold lo hi at *
  have hau : a ≤ min u Q := by omega
  have hbw : s-a ≤ min w Q := by omega
  have has : a ≤ s := by omega
  have h1 := hinv a hau (q-(s-a)) (by omega)
  have h2 := kinv (s-a) hbw (q-a) (by omega)
  unfold joinFeasible demandFeasible
  omega

theorem small_join_exact {g j h k : ℕ → ℕ} {Q u w s q : ℕ}
    (hq : q ≤ Q)
    (hinv : ∀ a ≤ min u Q, ∀ d ≤ Q, g d ≤ a ↔ d ≤ h a)
    (kinv : ∀ b ≤ min w Q, ∀ d ≤ Q, j d ≤ b ↔ d ≤ k b)
    (hf : Monotone (shortDeficit h)) (hg : Monotone (shortDeficit k)) :
    (∃ a, admiss (min u Q) (min w Q) s a ∧ joinFeasible g j u w q a (s-a)) ↔
    ∃ b, admiss (min u Q) (min w Q) s b ∧
      (b = pivot (min u Q) (min w Q) (shortDeficit h) (shortDeficit k) s ∨
       b+1 = pivot (min u Q) (min w Q) (shortDeficit h) (shortDeficit k) s) ∧
      q ≤ maxDemand h k Q s b := by
  rw [← small_selection_exact hf hg]
  constructor
  · rintro ⟨a,ha,h⟩
    exact ⟨a,ha,(small_join_readout hq ha hinv kinv).mp h⟩
  · rintro ⟨a,ha,h⟩
    exact ⟨a,ha,(small_join_readout hq ha hinv kinv).mpr h⟩

theorem large_join_exact_adjacent {g j : ℕ → ℕ} {u w q l r t a b : ℕ}
    (hj : j 0 = 0) (hab : joinFeasible g j u w q a b)
    (ha : q ≤ a) (hb : b ≤ q) (hl : l ≤ q-b) (hr : q-b ≤ r)
    (hrq : r ≤ q) (hlw : q-w ≤ l)
    (hcap : ∀ e ≤ r, g e ≤ u)
    (hcross : ∀ x, x ≤ r → (g x ≤ q ↔ x ≤ t))
    (hstep : ∀ x y, x ≤ y → y ≤ r → y-x ≤ g y-g x) :
    ∃ e, l ≤ e ∧ e ≤ r ∧ (e = clip l r t ∨ e = clip l r (t+1)) ∧
      joinFeasible g j u w q (max q (g e)) (q-e) ∧
      largeCost g q e ≤ a+b := by
  obtain ⟨e,hel,her,hnear,hcost⟩ :=
    large_selection_adjacent hl hr hrq hcross hstep
  have hq := ha.trans hab.1
  have ho := (large_join_cost_exact hj hab ha hb).2
  exact ⟨e,hel,her,hnear,large_join_capacity hj hq (her.trans hrq) (hlw.trans hel) (hcap e her),
    hcost.trans ho⟩

end P4Profile

#print axioms P4Profile.small_join_readout
#print axioms P4Profile.small_join_exact
#print axioms P4Profile.large_join_exact_adjacent
