import Clock
namespace Pinwheel
variable {I J : Type*} [DecidableEq I] [DecidableEq J]

def fullDay (word : ℤ→I⊕J) (T γ : ℤ) (t : ℤ) (w : ℕ) (η : Fin w→ℤ) : Prop :=
  StrictMono η ∧ (∀ r,0≤η r ∧ η r<T) ∧ ∀ u,γ+t*T≤u→u<γ+(t+1)*T→((word u).isLeft ↔ ∃ r,u=γ+t*T+η r)

-- Actual neighboring saturated payload days give decreasing offsets using the slot-window count.
omit [DecidableEq I] [DecidableEq J] in
theorem full_days_rank (word : ℤ→I⊕J) (T γ t : ℤ) (_hT : 0<T) (w : ℕ) (η θ : Fin w→ℤ)
    (hη : fullDay word T γ t w η) (hθ : fullDay word T γ (t+1) w θ)
    (hwindow : ∀ s,w≤(payloadSlots word s T).card) (r : Fin w) : θ r≤η r := by
  classical
  by_contra! hlt
  let s := γ+t*T+η r
  let f : Fin w→ℤ := fun q=>if r<q then γ+t*T+η q else γ+(t+1)*T+θ q
  have hsub : payloadSlots word s T ⊆ ((Finset.univ : Finset (Fin w)).erase r).image f := by
    intro u hu
    obtain ⟨hwin,hpl⟩ := Finset.mem_filter.mp hu
    obtain ⟨hlo,hhi⟩ := Finset.mem_Ioc.mp hwin
    have hηr := hη.2.1 r
    by_cases h : u<γ+(t+1)*T
    · have h0 : γ+t*T≤u := by dsimp [s] at hlo; linarith
      obtain ⟨q,hq⟩ := (hη.2.2 u h0 h).mp hpl
      have hlt' : η r<η q := by dsimp [s] at hlo; linarith
      have hqr := hη.1.lt_iff_lt.mp hlt'
      refine Finset.mem_image.mpr ⟨q,by simp [ne_of_gt hqr],?_⟩
      simp [f,hqr,hq]
    · have h0 : γ+(t+1)*T≤u := le_of_not_gt h
      have h1 : u<γ+(t+1+1)*T := by dsimp [s] at hhi; nlinarith
      obtain ⟨q,hq⟩ := (hθ.2.2 u h0 h1).mp hpl
      have hlt' : θ q<θ r := by dsimp [s] at hhi; nlinarith
      have hqr := hθ.1.lt_iff_lt.mp hlt'
      refine Finset.mem_image.mpr ⟨q,by simp [ne_of_lt hqr],?_⟩
      simp [f,not_lt_of_gt hqr,hq]
  have hc := (hwindow s).trans ((Finset.card_le_card hsub).trans Finset.card_image_le)
  rw [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,Fintype.card_fin] at hc
  have hw := r.isLt
  omega

omit [DecidableEq I] [DecidableEq J] in
theorem day_rank_monotone (word : ℤ→I⊕J) (T γ t : ℤ) (hT : 0<T) (w D : ℕ) (η : ℕ→Fin w→ℤ)
    (hfull : ∀ d≤D,fullDay word T γ (t+d) w (η d))
    (hwindow : ∀ s,w≤(payloadSlots word s T).card) (d b : ℕ) (hdb : d+b≤D) (r : Fin w) : η (d+b) r≤η d r := by
  induction b with
  | zero => simp
  | succ b ih =>
    have h0 := hfull (d+b) (by omega)
    have h1 := hfull (d+b+1) (by omega)
    have h1' : fullDay word T γ (t+(d+b:ℕ)+1) w (η (d+b+1)) := by
      convert h1 using 1; push_cast; ring
    exact (full_days_rank word T γ (t+(d+b:ℕ)) hT w _ _ h0 h1' hwindow r).trans (ih (by omega))

-- Finite rank gap from strict integer increase, with exact rank ordinal difference.
theorem fin_rank_gap {w : ℕ} (η : Fin w→ℤ) (hs : StrictMono η) (r q : Fin w) (hqr : q≤r) : (r.val:ℤ)-q.val≤η r-η q := by
  let f : ℕ→ℤ := fun j=>if h:j<w then η ⟨j,h⟩ else 0
  have hf : ∀ i j,i<j→j<w→f i<f j := by
    intro i j hij hj
    have hi : i<w := hij.trans hj
    simp [f,hi,hj]; exact hs hij
  have hh := rank_gap f w hf r.val (r.val-q.val) (by omega) r.isLt
  have he : r.val-(r.val-q.val)=q.val := by omega
  rw [he] at hh
  simp [f,r.isLt,q.isLt] at hh
  omega

-- Full reverse rank argument with actual slot windows and a minimum-gap job visit.
omit [DecidableEq I] [DecidableEq J] in
theorem full_day_descent (word : ℤ→I⊕J) (T γ t : ℤ) (hT : 0<T) (w D : ℕ) (η : ℕ→Fin w→ℤ)
    (hfull : ∀ d≤D,fullDay word T γ (t+d) w (η d))
    (hwindow : ∀ s,w≤(payloadSlots word s T).card) (d b : ℕ) (hdb : d+b≤D) (r q : Fin w) (δ : ℤ) (hδ : 0≤δ)
    (hgap : T*(b:ℤ)-δ≤(γ+(t+(d+b:ℕ))*T+η (d+b) q)-(γ+(t+d)*T+η d r)) : (r.val:ℤ)-q.val≤δ := by
  by_cases hqr : q≤r
  · have hm := day_rank_monotone word T γ t hT w D η hfull hwindow d b hdb q
    have hs := fin_rank_gap (η d) (hfull d (by omega)).1 r q hqr
    push_cast at hgap
    nlinarith
  · omega
end Pinwheel

#print axioms Pinwheel.fullDay
#print axioms Pinwheel.full_days_rank
#print axioms Pinwheel.day_rank_monotone
#print axioms Pinwheel.fin_rank_gap
#print axioms Pinwheel.full_day_descent
