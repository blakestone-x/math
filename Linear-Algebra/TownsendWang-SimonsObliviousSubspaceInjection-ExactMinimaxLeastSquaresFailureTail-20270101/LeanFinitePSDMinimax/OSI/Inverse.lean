import OSI.Budget
namespace OSI

theorem D_mono {α β d p r : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d)
    (hp : 0<p) (hpr : p<r) : D α β d r<D α β d p := by
  have hr := hp.trans hpr
  let c := d*β/α
  have hc : 0<c := by dsimp [c]; positivity
  have hsmall : ∀ x y : ℝ, 0<x → x<y → y ≤ c → D α β d y<D α β d x := by
    intro x y hx hxy hy
    rw [D_small ha hb hd (hx.trans hxy) hy,D_small ha hb hd hx (hxy.le.trans hy)]
    apply div_lt_div_of_pos_left hb (by positivity)
    nlinarith
  have hlarge : ∀ x y : ℝ, c ≤ x → x<y → D α β d y<D α β d x := by
    intro x y hx hxy
    have hx' := hc.trans_le hx
    have hy := hx'.trans hxy
    rw [D_large ha hb hd hy (hx.trans hxy.le),D_large ha hb hd hx' hx]
    apply div_lt_div_of_pos_left (by positivity) (by positivity)
    have H : α*x+d*β < α*y+d*β := by nlinarith
    nlinarith [sq_nonneg (α*y+d*β), mul_pos (sub_pos.mpr H) (show 0<α*x+d*β by positivity)]
  by_cases hrc : r ≤ c
  · exact hsmall p r hp hpr hrc
  by_cases hpc : c ≤ p
  · exact hlarge p r hpc hpr
  exact (hlarge c r le_rfl (lt_of_not_ge hrc)).trans (hsmall p c hp (lt_of_not_ge hpc) le_rfl)

theorem sqrt_bound {d t : ℝ} (hd : 0<d) (ht : 0<t)
    (h : t ≤ 1/(4*d)) : 2*d ≤ Real.sqrt (d/t) := by
  have hs := Real.sq_sqrt (show 0 ≤ d/t by positivity)
  have ht' := (le_div_iff₀ (show 0<4*d by positivity)).1 h
  have h1 : (2*d)^2 ≤ d/t := by
    apply (le_div_iff₀ ht).2
    nlinarith [mul_le_mul_of_nonneg_right ht' hd.le]
  have h2 := Real.sqrt_nonneg (d/t)
  nlinarith

theorem F_positive {α β d t : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (ht : 0<t) :
    0<F α β d t := by
  unfold F
  split
  · rename_i h
    have h1 := sqrt_bound hd ht h
    exact mul_pos (by positivity) (by linarith)
  · positivity

theorem D_F {α β d t : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d) (ht : 0<t) :
    D α β d (F α β d t)=t := by
  have hpos := F_positive ha hb hd ht
  by_cases h : t ≤ 1/(4*d)
  · have hs := sqrt_bound hd ht h
    have hcut : d*β/α ≤  F α β d t := by
      unfold F; rw [if_pos h]
      calc
        _ = β/α*d := by ring
        _  ≤  _ := mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    rw [D_large ha hb hd hpos hcut]
    unfold F; rw [if_pos h]
    have E : α*(β/α*(Real.sqrt (d/t)-d))+d*β=β*Real.sqrt (d/t) := by
      field_simp
      ring
    rw [E,mul_pow,Real.sq_sqrt (show 0 ≤ d/t by positivity)]
    field_simp
  · have hbnd : 1/(4*t) ≤ d := by
      apply (div_le_iff₀ (show 0<4*t by positivity)).2
      have hh := (div_lt_iff₀ (show 0<4*d by positivity)).1 (lt_of_not_ge h)
      nlinarith
    have hcut : F α β d t ≤ d*β/α := by
      unfold F; rw [if_neg h]
      calc
        _  ≤  β/α*d := mul_le_mul_of_nonneg_left hbnd (by positivity)
        _ = _ := by ring
    rw [D_small ha hb hd hpos hcut]
    unfold F; rw [if_neg h]
    field_simp

theorem exact_inversion {α β d p t : ℝ} (ha : 0<α) (hb : 0<β) (hd : 0<d)
    (hp : 0<p) (ht : 0<t) : t ≤ D α β d p ↔ p ≤ F α β d t := by
  have hpos := F_positive ha hb hd ht
  have he := D_F ha hb hd ht
  constructor
  · intro h
    by_contra! hn
    have h' := D_mono ha hb hd hpos hn
    linarith
  · intro h
    rcases h.lt_or_eq with h|h
    · exact he ▸ (D_mono ha hb hd hp h).le
    · rw [h,he]

end OSI

#print axioms OSI.D_mono
#print axioms OSI.sqrt_bound
#print axioms OSI.F_positive
#print axioms OSI.D_F
#print axioms OSI.exact_inversion
