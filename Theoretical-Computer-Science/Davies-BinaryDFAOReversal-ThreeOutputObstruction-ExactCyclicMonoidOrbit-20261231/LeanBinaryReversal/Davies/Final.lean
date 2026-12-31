import Davies.Obstruction
open Equiv Equiv.Perm
namespace Davies
noncomputable section
set_option linter.unusedSectionVars false
variable {Q : Type*} [Fintype Q] [DecidableEq Q]
def liftColor {k : ℕ} (g : Q → ℕ) (h : ∀ x, g x < k) : Q → Fin k := fun x => ⟨g x,h x⟩
theorem not_surj_two {k : ℕ} (hk : 3 ≤ k) (g : Q → ℕ) (h : ∀ x, g x < 2)
    (H : ∀ x, g x < k) : ¬ Function.Surjective (liftColor g H) := by
  intro hs
  obtain ⟨x,hx⟩ := hs ⟨2,by omega⟩
  have he := congrArg Fin.val hx
  have hh := h x
  change g x = 2 at he
  omega
def swap01 (n : ℕ) : ℕ := if n = 0 then 1 else if n = 1 then 0 else n
theorem swap01_involutive : Function.Involutive swap01 := by
  intro x; unfold swap01; split <;> rename_i h
  · simp [h]
  · split <;> rename_i h'
    · simp [h']
    · simp
theorem swap01_lt3 {n : ℕ} (h : n < 3) : swap01 n < 3 := by
  unfold swap01; split <;> try omega
  split <;> omega
theorem mixed_missing {k : ℕ} (hk : 3 ≤ k) (a : Perm Q) (b : Q → Q)
    (p q : Q) (hpq : p ≠ q) (hb : b p = b q) (τ : Q → Fin k)
    (hτ : Function.Surjective τ) : ∃ g, ¬ reachable a b τ g := by
  by_contra h
  push Not at h
  have hproper (g : Q → ℕ) (H : ∀ x, g x < k) (hg : proper a p q g) :
      ∃ i : ℕ, liftColor g H = τ ∘ (a ^ i : Perm Q) := by
    obtain ⟨w,hw⟩ := h (liftColor g H)
    have hp : proper a p q (liftColor g H) := by
      intro i he
      exact hg i (congrArg Fin.val he)
    rw [← hw] at hp
    obtain ⟨i,hi⟩ := proper_word a b p q hb τ w hp
    exact ⟨i,hw.symm.trans hi⟩
  have not_two (g : Q → ℕ) (hg2 : ∀ x, g x < 2) (hg : proper a p q g) : False := by
    have H (x : Q) : g x < k := by have := hg2 x; omega
    obtain ⟨i,hi⟩ := hproper g H hg
    exact not_surj_two hk g hg2 H (hi ▸ hτ.comp (a ^ i).surjective)
  by_cases hc : a.SameCycle p q
  · obtain ⟨d,hd⟩ := hc
    obtain ⟨g,hg3,hg,hcases⟩ := same_cycle_proper a p q hpq d hd
    rcases hcases with ht | ⟨⟨x,hx,hx2⟩,hsucc⟩
    · exact not_two g ht hg
    let g' := swap01 ∘ g
    have H (x : Q) : g x < k := by have := hg3 x; omega
    have H' (x : Q) : g' x < k := by
      have := swap01_lt3 (hg3 x); exact lt_of_lt_of_le this hk
    have hg' : proper a p q g' := by
      intro i
      exact swap01_involutive.injective.ne (hg i)
    obtain ⟨i,hi⟩ := hproper g H hg
    obtain ⟨j,hj⟩ := hproper g' H' hg'
    have he (y : Q) : g' y = g ((a ^ ((j : ℤ) - i)) y) := by
      have hi' := congrArg Fin.val (congrFun hi ((a ^ ((j : ℤ)-i)) y))
      have hj' := congrArg Fin.val (congrFun hj y)
      change g ((a ^ ((j : ℤ)-i)) y) = (τ ((a ^ i) ((a ^ ((j : ℤ)-i)) y))).val at hi'
      change g' y = (τ ((a ^ j) y)).val at hj'
      rw [← zpow_natCast, ← mul_apply, ← zpow_add, show (i : ℤ) + (j-i) = j by ring, zpow_natCast] at hi'
      exact hj'.trans hi'.symm
    have hx' : g' x = 2 := by simp [g', swap01,hx2]
    have hy := he x
    rw [hx'] at hy
    have hcy : a.SameCycle p ((a ^ ((j : ℤ)-i)) x) := hx.trans ⟨_,rfl⟩
    have hs := hsucc _ hcy hy.symm
    have hys := he ((a ^ d) x)
    rw [pow_comm_apply a ((j : ℤ)-i) d,hs] at hys
    have hx0 := hsucc x hx hx2
    simp [g',swap01,hx0] at hys
  · obtain ⟨g,ht,hg⟩ := nat_two_proper_distinct_cycles a p q hc
    exact not_two g ht hg
theorem both_singular_missing {k : ℕ} (hk : 3 ≤ k) (a b : Q → Q)
    (p q r s : Q) (hpq : p ≠ q) (hrs : r ≠ s)
    (ha : a p = a q) (hb : b r = b s) (τ : Q → Fin k) (hτ : Function.Surjective τ) :
    ∃ g, ¬ reachable a b τ g := by
  obtain ⟨g,hg,hp,hr⟩ := two_pair_coloring p q r s hpq hrs
  have H (x : Q) : g x < k := by have := hg x; omega
  refine ⟨liftColor g H, ?_⟩
  rintro ⟨w,hw⟩
  cases w with
  | nil =>
    have hh : τ = liftColor g H := by simpa [act] using hw
    exact not_surj_two hk g hg H (hh ▸ hτ)
  | cons e w =>
    cases e with
    | false =>
      have h1 := congrArg Fin.val (congrFun hw p)
      have h2 := congrArg Fin.val (congrFun hw q)
      simp [act, liftColor,ha] at h1 h2
      exact hp (h1.symm.trans h2)
    | true =>
      have h1 := congrArg Fin.val (congrFun hw r)
      have h2 := congrArg Fin.val (congrFun hw s)
      simp [act,liftColor,hb] at h1 h2
      exact hr (h1.symm.trans h2)
theorem act_swap (a b : Q → Q) (w : List Bool) : act b a (w.map not) = act a b w := by
  induction w with
  | nil => rfl
  | cons e w ih => cases e <;> simp [act,ih]
theorem reachable_swap {D : Type*} (a b : Q → Q) (τ g : Q → D) :
    reachable a b τ g ↔ reachable b a τ g := by
  constructor <;> rintro ⟨w,hw⟩
  · exact ⟨w.map not, by rw [act_swap, hw]⟩
  · exact ⟨w.map not, by rw [act_swap, hw]⟩
theorem binary_missing [Nonempty Q] {k : ℕ} (hk : 3 ≤ k) (a b : Q → Q) (τ : Q → Fin k) :
    ∃ g, ¬ reachable a b τ g := by
  classical
  by_cases hτ : Function.Surjective τ
  · by_cases ha : Function.Injective a <;> by_cases hb : Function.Injective b
    · have ha' := (Finite.injective_iff_surjective).1 ha
      have hb' := (Finite.injective_iff_surjective).1 hb
      refine ⟨fun _ => ⟨0,by omega⟩, ?_⟩
      rintro ⟨w,hw⟩
      obtain ⟨x,hx⟩ := (hτ.comp (act_surjective a b ha' hb' w)) ⟨1,by omega⟩
      rw [hw] at hx
      exact (by decide : (0:ℕ) ≠ 1) (congrArg Fin.val hx)
    · unfold Function.Injective at hb
      push Not at hb
      obtain ⟨p,q,hb,hn⟩ := hb
      exact mixed_missing hk (Equiv.ofBijective a ⟨ha,(Finite.injective_iff_surjective).1 ha⟩) b p q hn hb τ hτ
    · unfold Function.Injective at ha
      push Not at ha
      obtain ⟨p,q,ha,hn⟩ := ha
      obtain ⟨g,hg⟩ := mixed_missing hk (Equiv.ofBijective b ⟨hb,(Finite.injective_iff_surjective).1 hb⟩) a p q hn ha τ hτ
      exact ⟨g,fun h => hg ((reachable_swap a b τ g).1 h)⟩
    · unfold Function.Injective at ha hb
      push Not at ha hb
      obtain ⟨p,q,hpa,hna⟩ := ha
      obtain ⟨r,s,hpb,hnb⟩ := hb
      exact both_singular_missing hk a b p q r s hna hnb hpa hpb τ hτ
  · unfold Function.Surjective at hτ
    push Not at hτ
    obtain ⟨v,hv⟩ := hτ
    refine ⟨fun _ => v, ?_⟩
    rintro ⟨w,hw⟩
    let x : Q := Classical.choice inferInstance
    exact hv _ (congrFun hw x)
end
end Davies

#print axioms Davies.liftColor
#print axioms Davies.not_surj_two
#print axioms Davies.swap01
#print axioms Davies.swap01_involutive
#print axioms Davies.swap01_lt3
#print axioms Davies.mixed_missing
#print axioms Davies.both_singular_missing
#print axioms Davies.act_swap
#print axioms Davies.reachable_swap
#print axioms Davies.binary_missing
