import Mathlib.Tactic.Ring
import Mathlib.Data.Int.Interval
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
open scoped BigOperators
namespace Pinwheel

noncomputable def payloadWindow (x : ℤ → ℤ) (s T : ℤ) : Finset ℤ := by
  classical
  exact (Finset.Ioc s (s+T)).filter (fun t=>∃ j,x j=t)

theorem rank_progression (x : ℤ → ℤ) (hx : StrictMono x) (T : ℤ) (w : ℕ)
    (h : ∀ s, w≤(payloadWindow x s T).card) (j : ℤ) (hw : 0<w) : x (j+w)≤x j+T := by
  classical
  by_contra! hh
  have hmem : ∀ t∈payloadWindow x (x j) T, ∃ k∈Finset.Ioo j (j+(w:ℤ)),x k=t := by
    intro t ht
    obtain ⟨ht,⟨k,hk⟩⟩ := Finset.mem_filter.mp ht
    obtain ⟨hlo,hhi⟩ := Finset.mem_Ioc.mp ht
    refine ⟨k,Finset.mem_Ioo.mpr ⟨hx.lt_iff_lt.mp (hk ▸ hlo),?_⟩,hk⟩
    apply hx.lt_iff_lt.mp
    omega
  have hs : payloadWindow x (x j) T ⊆ (Finset.Ioo j (j+(w:ℤ))).image x := by
    intro t ht
    obtain ⟨k,hk,he⟩ := hmem t ht
    exact Finset.mem_image.mpr ⟨k,hk,he⟩
  have hc := (h (x j)).trans ((Finset.card_le_card hs).trans Finset.card_image_le)
  rw [Int.card_Ioo] at hc
  omega

-- Every full T-slot window contains at most T/d occurrences of a job with minimum spacing d | T.
theorem spacing_count (S : Finset ℤ) (s T d : ℤ) (_hT : 0<T) (hd : 0<d) (hdiv : d∣T)
    (hwin : S⊆Finset.Ioc s (s+T)) (hgap : ∀ a∈S,∀ b∈S,a<b→d≤b-a) : S.card≤(T/d).toNat := by
  classical
  let f : ℤ → ℤ := fun t => (t-s-1)/d
  have hmap : Set.MapsTo f (S : Set ℤ) (Finset.Ico 0 (T/d) : Set ℤ) := by
    intro t ht
    have hw := Finset.mem_Ioc.mp (hwin ht)
    obtain ⟨k,hk⟩ := hdiv
    have hq : T/d=k := by rw [hk,Int.mul_ediv_cancel_left _ (ne_of_gt hd)]
    change f t ∈ Finset.Ico 0 (T/d)
    apply Finset.mem_Ico.mpr
    constructor
    · exact Int.ediv_nonneg (by omega) (le_of_lt hd)
    · unfold f
      rw [hq,Int.ediv_lt_iff_lt_mul hd]
      nlinarith
  have hinj : (S : Set ℤ).InjOn f := by
    intro a ha b hb he
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hg := hgap a ha b hb hlt
      have hh : (a-s-1)/d+1≤(b-s-1)/d := by
        have hm : (a-s-1)/d*d ≤ a-s-1 := Int.ediv_mul_le _ (ne_of_gt hd)
        rw [Int.le_ediv_iff_mul_le hd]
        nlinarith
      change (a-s-1)/d=(b-s-1)/d at he
      omega
    · have hg := hgap b hb a ha hgt
      have hh : (b-s-1)/d+1≤(a-s-1)/d := by
        have hm : (b-s-1)/d*d ≤ b-s-1 := Int.ediv_mul_le _ (ne_of_gt hd)
        rw [Int.le_ediv_iff_mul_le hd]
        nlinarith
      change (a-s-1)/d=(b-s-1)/d at he
      omega
  have hc := Finset.card_le_card_of_injOn f hmap hinj
  simpa [Int.card_Ico] using hc

-- Literal rank-offset schedule on consecutive days, indexed in payload order.
theorem rank_nonincreasing (x : ℤ → ℤ) (T w j0 day0 γ : ℤ) (η : ℕ → ℕ → ℤ)
    (hprog : ∀ j,x (j+w)≤x j+T)
    (hidx : ∀ d r : ℕ, (r:ℤ)<w → x (j0+(d:ℤ)*w+r)=γ+(day0+d)*T+η d r)
    (d r : ℕ) (hr : (r:ℤ)<w) : η (d+1) r≤η d r := by
  have h := hprog (j0+(d:ℤ)*w+r)
  have he : j0+(d:ℤ)*w+r+w=j0+((d+1:ℕ):ℤ)*w+r := by push_cast; ring
  rw [he,hidx (d+1) r hr,hidx d r hr] at h
  push_cast at h
  nlinarith

theorem rank_monotone_days (η : ℕ → ℕ → ℤ) (w : ℕ)
    (hη : ∀ d r,r<w→η (d+1) r≤η d r) (d b r : ℕ) (hr : r<w) : η (d+b) r≤η d r := by
  induction b with
  | zero => simp
  | succ b ih => exact (hη (d+b) r hr).trans ih

theorem rank_gap (η : ℕ → ℤ) (w : ℕ) (hs : ∀ i j,i<j→j<w→η i<η j) (r a : ℕ) (ha : a≤r) (hr : r<w) : (a:ℤ)≤η r-η (r-a) := by
  have h : ∀ b, b≤r→(b:ℤ)≤η r-η (r-b) := by
    intro b; induction b with
    | zero => simp
    | succ b ih =>
      intro hb
      have hh := ih (by omega)
      have hlt := hs (r-(b+1)) (r-b) (by omega) (by omega)
      omega
  exact h a ha

theorem descent_bound (η : ℕ → ℕ → ℤ) (w d b r r' : ℕ) (T δ : ℤ)
    (hr : r<w) (hr' : r'<w) (hδ : 0≤δ)
    (hs : ∀ d i j,i<j→j<w→η d i<η d j)
    (hm : ∀ d i,i<w→η (d+1) i≤η d i)
    (hgap : T*(b:ℤ)-δ≤T*(b:ℤ)+η (d+b) r'-η d r) : (r:ℤ)-r'≤δ := by
  by_cases hh : r'≤r
  · have h1 := rank_gap (η d) w (hs d) r (r-r') (by omega) hr
    have h2 := rank_monotone_days η w hm d b r' hr'
    have h3 : r-(r-r')=r' := by omega
    rw [h3] at h1
    omega
  · omega

theorem reflected_ascent (η : ℕ → ℕ → ℤ) (w d b r r' : ℕ) (T δ : ℤ)
    (hr : r<w) (hr' : r'<w) (hδ : 0≤δ)
    (hs : ∀ d i j,i<j→j<w→η d i<η d j)
    (hm : ∀ d i,i<w→η (d+1) i≤η d i)
    (hgap : T*(b:ℤ)-δ≤T*(b:ℤ)+η (d+b) r'-η d r) : (w:ℤ)-r'-((w:ℤ)-r)≤δ := by
  have hh := descent_bound η w d b r r' T δ hr hr' hδ hs hm hgap
  omega
end Pinwheel

#print axioms Pinwheel.payloadWindow
#print axioms Pinwheel.rank_progression
#print axioms Pinwheel.spacing_count
#print axioms Pinwheel.rank_nonincreasing
#print axioms Pinwheel.rank_monotone_days
#print axioms Pinwheel.rank_gap
#print axioms Pinwheel.descent_bound
#print axioms Pinwheel.reflected_ascent
