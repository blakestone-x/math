import Davies.Cycles
open Equiv Equiv.Perm
namespace Davies
noncomputable section
set_option linter.unusedSectionVars false
variable {Q : Type*} [Fintype Q] [DecidableEq Q]
def act (a b : Q → Q) : List Bool → Q → Q
  | [] => id
  | e :: w => act a b w ∘ (if e then b else a)
def reachable {D : Type*} (a b : Q → Q) (τ g : Q → D) : Prop :=
  ∃ w, τ ∘ act a b w = g
theorem act_surjective (a b : Q → Q) (ha : Function.Surjective a)
    (hb : Function.Surjective b) (w : List Bool) : Function.Surjective (act a b w) := by
  induction w with
  | nil => exact Function.surjective_id
  | cons e w ih =>
    cases e
    · simpa [act] using ih.comp ha
    · simpa [act] using ih.comp hb
def proper {D : Type*} (a : Perm Q) (p q : Q) (g : Q → D) : Prop :=
  ∀ i : ℤ, g ((a ^ i) p) ≠ g ((a ^ i) q)
theorem proper_pull {D : Type*} (a : Perm Q) (p q : Q) (g : Q → D)
    (h : proper a p q (g ∘ a)) : proper a p q g := by
  intro i
  have ht := h (i-1)
  have he : a * a ^ (i-1) = a ^ i := by rw [← zpow_one_add]; congr 1; omega
  simpa [Function.comp_def, ← mul_apply, he] using ht
theorem proper_word {D : Type*} (a : Perm Q) (b : Q → Q) (p q : Q)
    (hb : b p = b q) (τ : Q → D) (w : List Bool) (h : proper a p q (τ ∘ act a b w)) :
    ∃ i : ℕ, τ ∘ act a b w = τ ∘ (a ^ i : Perm Q) := by
  induction w with
  | nil => exact ⟨0, rfl⟩
  | cons e w ih =>
    cases e with
    | true =>
      exfalso
      simpa [act, Function.comp_def, hb] using h 0
    | false =>
      have h' : proper a p q ((τ ∘ act a b w) ∘ a) := by simpa [act, Function.comp_assoc] using h
      obtain ⟨i, hi⟩ := ih (proper_pull a p q _ h')
      refine ⟨i+1, ?_⟩
      rw [act, if_neg (by decide : false ≠ true), ← Function.comp_assoc, hi,pow_succ]
      rfl
theorem two_pair_coloring (p q r s : Q) (hp : p ≠ q) (hr : r ≠ s) :
    ∃ g : Q → ℕ, (∀ x, g x < 2) ∧ g p ≠ g q ∧ g r ≠ g s := by
  by_cases h : r = p ∨ s = p
  · refine ⟨fun x => if x = p then 0 else 1, by intro; dsimp; split <;> omega, ?_, ?_⟩
    · simp [Ne.symm hp]
    · rcases h with rfl | rfl <;> simp [hr, Ne.symm hr]
  · by_cases hq : r = q ∨ s = q
    · refine ⟨fun x => if x = q then 0 else 1, by intro; dsimp; split <;> omega, ?_, ?_⟩
      · simp [hp]
      · rcases hq with rfl | rfl <;> simp [hr, Ne.symm hr]
    · push Not at h hq
      refine ⟨fun x => if x = p ∨ x = r then 0 else 1, by intro; dsimp; split <;> omega, ?_, ?_⟩
      · simp [Ne.symm hp, Ne.symm hq.1]
      · simp [h.2, Ne.symm hr]
theorem nat_two_proper_distinct_cycles (a : Perm Q) (p q : Q)
    (h : ¬ a.SameCycle p q) :
    ∃ g : Q → ℕ, (∀ x, g x < 2) ∧ proper a p q g := by
  let g : Q → ℕ := fun x => if a.SameCycle p x then 0 else 1
  refine ⟨g, by intro x; dsimp [g]; split <;> omega, ?_⟩
  intro i
  simp [g, h, sameCycle_zpow_right, SameCycle.refl]
theorem pow_comm_apply (a : Perm Q) (d i : ℤ) (x : Q) :
    (a ^ d) ((a ^ i) x) = (a ^ i) ((a ^ d) x) := by
  rw [← mul_apply, ← mul_apply, ← zpow_add, ← zpow_add, add_comm]
theorem same_cycle_proper (a : Perm Q) (p q : Q) (hpq : p ≠ q)
    (d : ℤ) (hd : (a ^ d) p = q) :
    ∃ g : Q → ℕ, (∀ x, g x < 3) ∧ proper a p q g ∧
      ((∀ x, g x < 2) ∨
        (∃ x, a.SameCycle p x ∧ g x = 2) ∧
        (∀ x, a.SameCycle p x → g x = 2 → g ((a ^ d) x) = 0)) := by
  let b := a ^ d
  let g : Q → ℕ := fun x => if a.SameCycle p x then color b x else 0
  have hn (x : Q) (hx : a.SameCycle p x) : b x ≠ x := by
    obtain ⟨i, rfl⟩ := hx
    dsimp [b]
    rw [pow_comm_apply,hd]
    exact (a ^ i).injective.ne hpq.symm
  have hcp (i : ℤ) : a.SameCycle p ((a ^ i) p) := ⟨i,rfl⟩
  have hcq (i : ℤ) : a.SameCycle p ((a ^ i) q) := by rw [← hd, ← mul_apply, ← zpow_add]; exact ⟨_,rfl⟩
  refine ⟨g, ?_, ?_, ?_⟩
  · intro x
    dsimp [g]
    split
    · exact color_lt b x
    · omega
  · intro i
    simp only [g, if_pos (hcp i),if_pos (hcq i)]
    have he : b ((a ^ i) p) = (a ^ i) q := by dsimp [b]; rw [pow_comm_apply,hd]
    rw [← he]
    exact color_proper b _ (hn _ (hcp i))
  · by_cases hc : ∃ x, g x = 2
    · right
      obtain ⟨x,hx⟩ := hc
      have hxp : a.SameCycle p x := by
        by_contra h; simp [g,h] at hx
      refine ⟨⟨x,hxp,hx⟩, ?_⟩
      intro x hx h2
      have hcb : a.SameCycle p (b x) := by
        exact hx.trans ⟨d,rfl⟩
      simp only [g, if_pos hx] at h2
      change (if a.SameCycle p (b x) then color b (b x) else 0) = 0
      rw [if_pos hcb]
      exact color_two_successor b x (hn x hx) h2
    · left
      intro x
      have h3 : g x < 3 := by dsimp [g]; split; exact color_lt b x; omega
      have h2 : g x ≠ 2 := fun h => hc ⟨x,h⟩
      omega
end
end Davies

#print axioms Davies.act
#print axioms Davies.reachable
#print axioms Davies.act_surjective
#print axioms Davies.proper
#print axioms Davies.proper_pull
#print axioms Davies.proper_word
#print axioms Davies.two_pair_coloring
#print axioms Davies.nat_two_proper_distinct_cycles
#print axioms Davies.pow_comm_apply
#print axioms Davies.same_cycle_proper
