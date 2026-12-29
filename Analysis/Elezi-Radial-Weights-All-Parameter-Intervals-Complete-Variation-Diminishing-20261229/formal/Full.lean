import Mathlib.Tactic

namespace EndpointMixtureFormal

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def shifted (D : V →ₗ[ℝ] V) (a : ℝ) : V →ₗ[ℝ] V :=
  D - a • LinearMap.id

theorem shift_apply (D : V →ₗ[ℝ] V) (a : ℝ) (v : V) :
    shifted D a v = D v - a • v := by
  simp [shifted]

theorem shift_difference (D : V →ₗ[ℝ] V) (a b : ℝ) (v : V) :
    shifted D a v - shifted D b v = (b-a) • v := by
  rw [shift_apply, shift_apply, sub_smul]
  abel

theorem shift_mixture (D : V →ₗ[ℝ] V) {a b t : ℝ} (hab : a < b) (v : V) :
    shifted D t v =
      ((b-t)/(b-a)) • shifted D a v + ((t-a)/(b-a)) • shifted D b v := by
  rw [shift_apply, shift_apply, shift_apply]
  simp only [smul_sub, smul_smul]
  have hne : b-a ≠ 0 := sub_ne_zero.mpr (ne_of_gt hab)
  have h1 : (b-t)/(b-a)+(t-a)/(b-a) = 1 := by field_simp; ring
  have h2 : (b-t)/(b-a)*a+(t-a)/(b-a)*b = t := by field_simp; ring
  calc
    D v - t • v = ((b-t)/(b-a)+(t-a)/(b-a)) • D v -
        ((b-t)/(b-a)*a+(t-a)/(b-a)*b) • v := by rw [h1,h2,one_smul]
    _ = _ := by rw [add_smul,add_smul]; abel

def product (D : V →ₗ[ℝ] V) : List ℝ → V → V
  | [], v => v
  | t::ts, v => shifted D t (product D ts v)

def treeNonnegative (D : V →ₗ[ℝ] V) (a b : ℝ) :
    ℕ → (V →ₗ[ℝ] ℝ) → V → Prop
  | 0, f, v => 0 ≤ f v
  | n+1, f, v =>
      treeNonnegative D a b n (f.comp (shifted D a)) v ∧
      treeNonnegative D a b n (f.comp (shifted D b)) v

theorem all_mixed_nonnegative (D : V →ₗ[ℝ] V) {a b : ℝ} (hab : a < b)
    (ts : List ℝ) (hts : ∀ t ∈ ts, a ≤ t ∧ t ≤ b)
    (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : treeNonnegative D a b ts.length f v) :
    0 ≤ f (product D ts v) := by
  induction ts generalizing f with
  | nil => exact h
  | cons t ts ih =>
    have htail : ∀ u ∈ ts, a ≤ u ∧ u ≤ b :=
      fun u hu => hts u (List.mem_cons_of_mem _ hu)
    have ht := hts t (by simp)
    have ha := ih htail (f.comp (shifted D a)) h.1
    have hb := ih htail (f.comp (shifted D b)) h.2
    change 0 ≤ f (shifted D a (product D ts v)) at ha
    change 0 ≤ f (shifted D b (product D ts v)) at hb
    rw [product, shift_mixture D hab, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    exact add_nonneg (mul_nonneg (div_nonneg (sub_nonneg.mpr ht.2) (sub_nonneg.mpr hab.le)) ha)
      (mul_nonneg (div_nonneg (sub_nonneg.mpr ht.1) (sub_nonneg.mpr hab.le)) hb)

theorem interior_zero_forces_retained_zero (D : V →ₗ[ℝ] V) {a b : ℝ} (hab : a < b)
    (ts : List ℝ) (hts : ∀ t ∈ ts, a < t ∧ t < b)
    (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : treeNonnegative D a b ts.length f v)
    (hz : f (product D ts v) = 0) : f v = 0 := by
  induction ts generalizing f with
  | nil => exact hz
  | cons t ts ih =>
    have htail : ∀ u ∈ ts, a < u ∧ u < b :=
      fun u hu => hts u (List.mem_cons_of_mem _ hu)
    have ht := hts t (by simp)
    have htail' : ∀ u ∈ ts, a ≤ u ∧ u ≤ b :=
      fun u hu => ⟨(htail u hu).1.le,(htail u hu).2.le⟩
    have ha := all_mixed_nonnegative D hab ts htail' (f.comp (shifted D a)) v h.1
    have hb := all_mixed_nonnegative D hab ts htail' (f.comp (shifted D b)) v h.2
    change 0 ≤ f (shifted D a (product D ts v)) at ha
    change 0 ≤ f (shifted D b (product D ts v)) at hb
    rw [product, shift_mixture D hab, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at hz
    have hpa : 0 < (b-t)/(b-a) := div_pos (sub_pos.mpr ht.2) (sub_pos.mpr hab)
    have hpb : 0 < (t-a)/(b-a) := div_pos (sub_pos.mpr ht.1) (sub_pos.mpr hab)
    have za : f (shifted D a (product D ts v)) = 0 := by
      by_contra hn
      have hp := mul_pos hpa (lt_of_le_of_ne ha (Ne.symm hn))
      have hq := mul_nonneg hpb.le hb
      linarith
    have zb : f (shifted D b (product D ts v)) = 0 := by
      by_contra hn
      have hp := mul_nonneg hpa.le ha
      have hq := mul_pos hpb (lt_of_le_of_ne hb (Ne.symm hn))
      linarith
    have fa := ih htail (f.comp (shifted D a)) h.1 za
    have fb := ih htail (f.comp (shifted D b)) h.2 zb
    change f (shifted D a v) = 0 at fa
    change f (shifted D b v) = 0 at fb
    have hd := congrArg f (shift_difference D a b v)
    rw [map_sub, fa,fb,map_smul,smul_eq_mul,sub_self] at hd
    exact (mul_eq_zero.mp hd.symm).resolve_left (sub_ne_zero.mpr (ne_of_gt hab))

theorem interior_strict_of_retained (D : V →ₗ[ℝ] V) {a b : ℝ} (hab : a < b)
    (ts : List ℝ) (hts : ∀ t ∈ ts, a < t ∧ t < b)
    (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : treeNonnegative D a b ts.length f v) (hv : f v ≠ 0) :
    0 < f (product D ts v) :=
  lt_of_le_of_ne
    (all_mixed_nonnegative D hab ts (fun t ht => ⟨(hts t ht).1.le,(hts t ht).2.le⟩) f v h)
    (fun hz => hv (interior_zero_forces_retained_zero D hab ts hts f v h hz.symm))


open Function

theorem shift_commute (D : V →ₗ[ℝ] V) (a b : ℝ) :
    Function.Commute (⇑(shifted D a)) (⇑(shifted D b)) := by
  intro v
  simp only [shift_apply, map_sub, map_smul, smul_sub, smul_smul]
  rw [mul_comm b a]
  abel

theorem tree_of_endpoint_counts (D : V →ₗ[ℝ] V) (a b : ℝ)
    (n : ℕ) (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : ∀ r s : ℕ, r+s=n →
      0 ≤ f ((⇑(shifted D a))^[r] ((⇑(shifted D b))^[s] v))) :
    treeNonnegative D a b n f v := by
  induction n generalizing f with
  | zero => simpa [treeNonnegative] using h 0 0 rfl
  | succ n ih =>
    constructor
    · apply ih
      intro r s hrs
      change 0 ≤ f (shifted D a ((⇑(shifted D a))^[r] ((⇑(shifted D b))^[s] v)))
      have hh := h (r+1) s (by omega)
      rw [Function.iterate_succ_apply'] at hh
      exact hh
    · apply ih
      intro r s hrs
      change 0 ≤ f (shifted D b ((⇑(shifted D a))^[r] ((⇑(shifted D b))^[s] v)))
      have hh := h r (s+1) (by omega)
      rw [Function.iterate_succ_apply'] at hh
      rw [(shift_commute D b a).iterate_right r ( (⇑(shifted D b))^[s] v)]
      exact hh

theorem mixed_from_endpoint_counts (D : V →ₗ[ℝ] V) {a b : ℝ} (hab : a < b)
    (ts : List ℝ) (hts : ∀ t ∈ ts, a ≤ t ∧ t ≤ b)
    (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : ∀ r s : ℕ, r+s=ts.length →
      0 ≤ f ((⇑(shifted D a))^[r] ((⇑(shifted D b))^[s] v))) :
    0 ≤ f (product D ts v) :=
  all_mixed_nonnegative D hab ts hts f v (tree_of_endpoint_counts D a b ts.length f v h)

theorem interior_strict_from_endpoint_counts (D : V →ₗ[ℝ] V) {a b : ℝ} (hab : a < b)
    (ts : List ℝ) (hts : ∀ t ∈ ts, a < t ∧ t < b)
    (f : V →ₗ[ℝ] ℝ) (v : V)
    (h : ∀ r s : ℕ, r+s=ts.length →
      0 ≤ f ((⇑(shifted D a))^[r] ((⇑(shifted D b))^[s] v)))
    (hv : f v ≠ 0) : 0 < f (product D ts v) :=
  interior_strict_of_retained D hab ts hts f v
    (tree_of_endpoint_counts D a b ts.length f v h) hv

#print axioms shift_commute
#print axioms tree_of_endpoint_counts
#print axioms mixed_from_endpoint_counts
#print axioms interior_strict_from_endpoint_counts
#print axioms shift_apply
#print axioms shift_difference
#print axioms shift_mixture
#print axioms all_mixed_nonnegative
#print axioms interior_zero_forces_retained_zero
#print axioms interior_strict_of_retained
end EndpointMixtureFormal
