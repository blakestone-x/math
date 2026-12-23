import Lift
import Pad
import Mathlib.Tactic.Positivity

/-! A lower bound on CC(d,3), with the degree and diameter exact.
The connection set T defines edges x ~ x+s on the cyclic group.
Membership of a,b,c in insert 0 T permits walks of length at most three.
The last conjunct rules out diameter at most two. -/
namespace Cubic

def Exact (n D : ℕ) : Prop :=
  ∃ T : Finset (ZMod n), 0 ∉ T ∧ (∀ x ∈ T, -x ∈ T) ∧ T.card = D ∧
    (∀ x : ZMod n, ∃ a ∈ insert 0 T, ∃ b ∈ insert 0 T, ∃ c ∈ insert 0 T, a+b+c = x) ∧
    (∃ x : ZMod n, ∀ a ∈ insert 0 T, ∀ b ∈ insert 0 T, a+b ≠ x)

theorem exact_of_good (n D b : ℕ) (hn : (D+1)^2 < n)
    (hp : n % 2 = 0 ↔ D % 2 = 1) (hb : b < D) (h : Good n b) : Exact n D := by
  have hd : D < n := by nlinarith
  let : NeZero n := ⟨by omega⟩
  obtain ⟨S,hs,hs',hc,hall⟩ := h
  obtain ⟨T,sub,ht,ht',htc⟩ := pad n D hd hp S hs hs' (hc.trans_lt hb)
  refine ⟨T,ht,ht',htc,?_,?_⟩
  · intro x
    obtain ⟨a,ha,b',hb',c,hc',e⟩ := hall x
    have inc : insert 0 S ⊆ insert 0 T := Finset.insert_subset_insert 0 sub
    exact ⟨a,inc ha,b',inc hb',c,inc hc',e⟩
  · let U := insert 0 T
    let V := (U ×ˢ U).image (fun p => p.1 + p.2)
    have sz : V.card < n := by
      apply Finset.card_image_le.trans_lt
      rw [Finset.card_product, show U.card = D+1 by
        rw [show U = insert 0 T from rfl, Finset.card_insert_of_notMem ht, htc], ← sq]
      exact hn
    have hole : ∃ x : ZMod n, x ∉ V := by
      by_contra! he
      have hh : Finset.univ ⊆ V := fun x _ => he x
      have h' := Finset.card_le_card hh
      rw [Finset.card_univ, ZMod.card] at h'
      omega
    obtain ⟨x,hx⟩ := hole
    exact ⟨x, fun a ha c hc' e =>
      hx (Finset.mem_image.mpr ⟨(a,c), Finset.mem_product.mpr ⟨ha,hc'⟩,e⟩)⟩

theorem parameter (D w : ℕ) (hD : 27000000000000 ≤ D) (hw : 168 ≤ w)
    (par : w % 2 = 0 ↔ D % 2 = 1)
    (fam : ∀ t : ℕ, Good (w*(360*t+1)^3) (14*(360*t+933120000001))) :
    ∃ n : ℕ, w*(D-13063680005040)^3 ≤ 2744*n ∧ Exact n D := by
  let t := (D - 13063680000015) / 5040
  let q := 360*t+1
  have hq : 6 ≤ q := by unfold q t; omega
  have hu : D+1 ≤ 28*q := by unfold q t; omega
  have hl : D-13063680005040 ≤ 14*q := by unfold q t; omega
  refine ⟨w*q^3,?_,?_⟩
  · calc
      _ ≤ w*(14*q)^3 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hl _)
      _ = _ := by ring
  · have hn : (D+1)^2 < w*q^3 := by
      calc
        _ ≤ (28*q)^2 := Nat.pow_le_pow_left hu _
        _ = 784*q^2 := by ring
        _ < (168*q)*q^2 := Nat.mul_lt_mul_of_pos_right (by omega) (by positivity)
        _ = 168*q^3 := by ring
        _ ≤ _ := Nat.mul_le_mul_right _ hw
    have hp : w*q^3 % 2 = 0 ↔ D % 2 = 1 := by
      have eq : q%2 = 1 := by unfold q; omega
      rw [Nat.mul_mod, Nat.pow_mod, eq]
      simpa using par
    exact exact_of_good _ _ _ hn hp (by unfold t; omega) (fam t)

theorem diameter_three (D : ℕ) (hD : 27000000000000 ≤ D) :
    ∃ n : ℕ, (if D % 2 = 0 then 171 else 168)*(D-13063680005040)^3 ≤ 2744*n ∧ Exact n D := by
  by_cases e : D%2 = 0
  · rw [ite_eq_left e]
    exact parameter D 171 hD (by decide) (by omega) oddFamily
  · rw [ite_eq_right e]
    exact parameter D 168 hD (by decide) (by omega) evenFamily

#print axioms diameter_three
end Cubic
