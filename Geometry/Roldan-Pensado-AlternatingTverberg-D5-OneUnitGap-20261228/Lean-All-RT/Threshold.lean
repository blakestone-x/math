import AllColors

namespace TverbergD5
open Finset
open scoped BigOperators

def MomentGood (r t n : ℕ) (hr : 0 < r) :=
  ∀ p : Fin n → ℝ, StrictMono p → ∀ D : Finset (Fin n), D.card ≤ t →
    ∃ x : Fin 5 → ℝ, ∀ j : Fin r, x ∈ convexHull ℝ {v | ∃ i : Fin n,
      i ∉ D ∧ altR hr i=j ∧ v=gamma (p i)}

theorem moment_good_mono {r t n m : ℕ} (hr : 0 < r) (hn : n≤m) :
    MomentGood r t n hr → MomentGood r t m hr := by
  classical
  intro h p hp D hD
  let e : Fin n → Fin m := Fin.castLE hn
  have he : StrictMono e := Fin.strictMono_castLE hn
  let D' := univ.filter (fun i : Fin n => e i ∈ D)
  have hd' : D'.card ≤ D.card := by
    have hs : D'.image e ⊆ D := by
      intro j hj
      obtain ⟨i,hi,rfl⟩ := mem_image.mp hj
      exact (mem_filter.mp hi).2
    have hc := card_le_card hs
    rwa [card_image_of_injective _ he.injective] at hc
  obtain ⟨x,hx⟩ := h (p ∘ e) (hp.comp he) D' (hd'.trans hD)
  refine ⟨x,?_⟩
  intro j
  apply convexHull_mono _ (hx j)
  rintro _ ⟨i,hi,hcol,rfl⟩
  refine ⟨e i,?_,?_,rfl⟩
  · intro hd
    exact hi (mem_filter.mpr ⟨mem_univ _,hd⟩)
  · exact hcol

theorem moment_bad (r t : ℕ) (hr : 6 ≤ r) : ¬ MomentGood r t (largeN r t) (by omega) := by
  intro h
  obtain ⟨p,D,hcard,hp,hor,hno⟩ := all_r_t r t hr
  exact hno (h p hp D (by omega))

theorem moment_threshold_lower (r t n : ℕ) (hr : 6 ≤ r)
    (h : MomentGood r t n (by omega)) : (t+8)*r-3 ≤ n := by
  by_contra hn
  have hnm : n≤largeN r t := by
    unfold largeN
    have hp : 48 ≤ (t+8)*r := by nlinarith
    omega
  exact moment_bad r t hr (moment_good_mono _ hnm h)

#print axioms MomentGood
#print axioms moment_good_mono
#print axioms moment_bad
#print axioms moment_threshold_lower

end TverbergD5
