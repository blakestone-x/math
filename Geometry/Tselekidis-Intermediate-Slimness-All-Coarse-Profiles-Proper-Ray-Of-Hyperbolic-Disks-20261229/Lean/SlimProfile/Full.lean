import Mathlib.Tactic
import Mathlib.Algebra.Order.Floor.Ring

namespace SlimProfileFormal

def NonnegTail (h : ℝ → ℝ) : Prop := ∀ t, 1 ≤ t → 0 ≤ h t
def MonoTail (h : ℝ → ℝ) : Prop := ∀ t u, 1 ≤ t → t ≤ u → h t ≤ h u
def SubaddTail (h : ℝ → ℝ) : Prop := ∀ t u, 1 ≤ t → 1 ≤ u → h (t+u) ≤ h t+h u
def UnboundedTail (h : ℝ → ℝ) : Prop := ∀ C, ∃ u, 1 ≤ u ∧ C < h u

theorem mult_bound (h : ℝ → ℝ) (ha : SubaddTail h) (t : ℝ) (ht : 1 ≤ t)
    (n : ℕ) (hn : 1 ≤ n) : h ((n:ℝ)*t) ≤ (n:ℝ)*h t := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h1 : n=0
    · subst n; simp
    · have hn1 : 1 ≤ n := by omega
      have hn1' : 1 ≤ (n:ℝ) := by exact_mod_cast hn1
      have hnt : 1 ≤ (n:ℝ)*t := by nlinarith
      have hh := ha ((n:ℝ)*t) t hnt ht
      have he : ((n.succ:ℕ):ℝ)*t = (n:ℝ)*t+t := by push_cast; ring
      rw [he,Nat.cast_succ,add_mul,one_mul]
      linarith [ih hn1]

theorem tail_scaling (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t u : ℝ) (ht : 1 ≤ t) (htu : t ≤ u) :
    h u ≤ (2*(u/t))*h t := by
  have ht0 : 0 < t := by linarith
  have hratio : 1 ≤ u/t := (one_le_div ht0).mpr htu
  let n := ⌈u/t⌉₊
  have hn : 1 ≤ n := Nat.ceil_pos.mpr (by linarith)
  have hu : u ≤ (n:ℝ)*t := (div_le_iff₀ ht0).mp (Nat.le_ceil (u/t))
  have hn2 : (n:ℝ) ≤ 2*(u/t) := by
    have hc := Nat.ceil_lt_add_one (show 0 ≤ u/t by linarith)
    dsimp [n]
    linarith
  exact (hm u ((n:ℝ)*t) (ht.trans htu) hu).trans
    ((mult_bound h ha t ht n hn).trans (mul_le_mul_of_nonneg_right hn2 (h0 t ht)))

theorem ratio_scaling (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t u : ℝ) (ht : 1 ≤ t) (htu : t ≤ u) :
    h u/u ≤ 2*h t/t := by
  have ht0 : 0 < t := by linarith
  have hu0 : 0 < u := by linarith
  have hh := tail_scaling h h0 hm ha t u ht htu
  apply (div_le_iff₀ hu0).mpr
  convert hh using 1
  ring

theorem tail_positive (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (hun : UnboundedTail h) (t : ℝ) (ht : 1 ≤ t) :
    0 < h t := by
  by_contra! hn
  have he : h t=0 := le_antisymm hn (h0 t ht)
  obtain ⟨u,hu,hu'⟩ := hun 1
  by_cases ht' : t ≤ u
  · have hh := tail_scaling h h0 hm ha t u ht ht'
    rw [he,mul_zero] at hh
    linarith
  · linarith [hm u t hu (by linarith)]

noncomputable def ratios (h : ℝ → ℝ) (t : ℝ) : Set ℝ :=
  (fun u => h u/u) '' Set.Ici t

noncomputable def envelope (h : ℝ → ℝ) (t : ℝ) : ℝ :=
  t * sSup (ratios h t)

theorem ratios_nonempty (h : ℝ → ℝ) (t : ℝ) : (ratios h t).Nonempty :=
  ⟨h t/t, ⟨t,Set.mem_Ici.mpr le_rfl,rfl⟩⟩

theorem ratios_bounded (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t : ℝ) (ht : 1 ≤ t) : BddAbove (ratios h t) := by
  refine ⟨2*h t/t,?_⟩
  rintro v ⟨u,hu,rfl⟩
  exact ratio_scaling h h0 hm ha t u ht hu

theorem envelope_bounds (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t : ℝ) (ht : 1 ≤ t) :
    h t ≤ envelope h t ∧ envelope h t ≤ 2*h t := by
  have ht0 : 0 < t := by linarith
  have hl : h t/t ≤ sSup (ratios h t) :=
    le_csSup (ratios_bounded h h0 hm ha t ht) ⟨t,Set.mem_Ici.mpr le_rfl,rfl⟩
  have hu : sSup (ratios h t) ≤ 2*h t/t := by
    apply csSup_le (ratios_nonempty h t)
    rintro v ⟨u,hu,rfl⟩
    exact ratio_scaling h h0 hm ha t u ht hu
  unfold envelope
  constructor
  · have hh := mul_le_mul_of_nonneg_left hl ht0.le
    rwa [mul_div_cancel₀ _ ht0.ne'] at hh
  · have hh := mul_le_mul_of_nonneg_left hu ht0.le
    rwa [mul_div_cancel₀ _ ht0.ne'] at hh

theorem envelope_ratio (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t u : ℝ) (ht : 1 ≤ t) (htu : t ≤ u) :
    envelope h u/u ≤ envelope h t/t := by
  have ht0 : 0 < t := by linarith
  have hu0 : 0 < u := by linarith
  unfold envelope
  rw [mul_div_cancel_left₀ _ hu0.ne',mul_div_cancel_left₀ _ ht0.ne']
  apply csSup_le (ratios_nonempty h u)
  rintro v ⟨z,hz,rfl⟩
  exact le_csSup (ratios_bounded h h0 hm ha t ht) ⟨z,htu.trans hz,rfl⟩

theorem envelope_mono (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (t u : ℝ) (ht : 1 ≤ t) (htu : t ≤ u) :
    envelope h t ≤ envelope h u := by
  have ht0 : 0 < t := by linarith
  have hu0 : 0 < u := by linarith
  have hl : sSup (ratios h t) ≤ envelope h u/t := by
    apply csSup_le (ratios_nonempty h t)
    rintro v ⟨z,hz,rfl⟩
    apply (le_div_iff₀ ht0).mpr
    have he : h z/z * t = t/z * h z := by ring
    rw [he]
    by_cases hzu : u ≤ z
    · have h1 : h z/z ≤ sSup (ratios h u) :=
        le_csSup (ratios_bounded h h0 hm ha u (ht.trans htu)) ⟨z,hzu,rfl⟩
      have h2 := mul_le_mul_of_nonneg_left h1 hu0.le
      have hz0 : 0 < z := lt_of_lt_of_le ht0 hz
      have h3 : t/z ≤ u/z := div_le_div_of_nonneg_right htu hz0.le
      have h4 := mul_le_mul_of_nonneg_right h3 (h0 z (ht.trans hz))
      unfold envelope
      calc
        t/z*h z ≤ u/z*h z := h4
        _ = u*(h z/z) := by ring
        _ ≤ _ := h2
    · have hz0 : 0 < z := lt_of_lt_of_le ht0 hz
      have h1 : t/z ≤ 1 := (div_le_one hz0).mpr hz
      calc
        t/z*h z ≤ 1*h z := mul_le_mul_of_nonneg_right h1 (h0 z (ht.trans hz))
        _ = h z := one_mul _
        _ ≤ h u := hm z u (ht.trans hz) (by linarith)
        _ ≤ _ := (envelope_bounds h h0 hm ha u (ht.trans htu)).1
  have hh := mul_le_mul_of_nonneg_left hl ht0.le
  rw [mul_div_cancel₀ _ ht0.ne'] at hh
  exact hh

theorem profile_classification (h : ℝ → ℝ) (h0 : NonnegTail h) (hm : MonoTail h)
    (ha : SubaddTail h) (hun : UnboundedTail h) :
    (∀ t, 1 ≤ t → 0 < envelope h t ∧ h t ≤ envelope h t ∧ envelope h t ≤ 2*h t) ∧
    MonoTail (envelope h) ∧
    (∀ t u, 1 ≤ t → t ≤ u → envelope h u/u ≤ envelope h t/t) ∧
    UnboundedTail (envelope h) := by
  refine ⟨?_,envelope_mono h h0 hm ha,envelope_ratio h h0 hm ha,?_⟩
  · intro t ht
    have hb := envelope_bounds h h0 hm ha t ht
    exact ⟨lt_of_lt_of_le (tail_positive h h0 hm ha hun t ht) hb.1,hb⟩
  · intro C
    obtain ⟨u,hu,hC⟩ := hun C
    exact ⟨u,hu,lt_of_lt_of_le hC (envelope_bounds h h0 hm ha u hu).1⟩

end SlimProfileFormal

#print axioms SlimProfileFormal.mult_bound
#print axioms SlimProfileFormal.tail_scaling
#print axioms SlimProfileFormal.ratio_scaling
#print axioms SlimProfileFormal.tail_positive
#print axioms SlimProfileFormal.ratios_nonempty
#print axioms SlimProfileFormal.ratios_bounded
#print axioms SlimProfileFormal.envelope_bounds
#print axioms SlimProfileFormal.envelope_ratio
#print axioms SlimProfileFormal.envelope_mono
#print axioms SlimProfileFormal.profile_classification
