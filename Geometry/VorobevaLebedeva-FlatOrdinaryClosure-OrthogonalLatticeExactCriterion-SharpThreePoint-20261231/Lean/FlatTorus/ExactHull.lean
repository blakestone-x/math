import FlatTorus.Counterexample
namespace FlatTorus
noncomputable section
open Filter Topology
def lower (n : ℕ) : ℝ := (3/16:ℝ)*(1/2)^n

theorem lower_bounds (n : ℕ) : 0 < lower n ∧ lower n ≤ 3/16 := by
  have h1 : (1/2:ℝ)^n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have h2 : 0 < (1/2:ℝ)^n := pow_pos (by norm_num) _
  unfold lower
  constructor <;> linarith

theorem lower_circle (n : ℕ) : ∀ x : ℝ, pi (x,lower n) ∈ H := by
  induction n with
  | zero => simpa [lower] using middle_circle
  | succ n ih =>
    have he : lower (n+1) = (0+lower n)/2 := by simp [lower,pow_succ]; ring
    rw [he]
    have hn := lower_bounds n
    exact rise_circle 0 0 (lower n) mem_a
      (abs_le.mpr ⟨by linarith [hn.1],by linarith [hn.2]⟩) ih

theorem lower_lim : Tendsto lower atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => (1/2:ℝ)^n) atTop (𝓝 0) :=
    tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
  simpa only [mul_zero] using (tendsto_const_nhds.mul h :
      Tendsto lower atTop (𝓝 ((3/16:ℝ)*0)))

theorem vertical_between (x y l u : ℝ) (hl : pi (x,l) ∈ H) (hu : pi (x,u) ∈ H)
    (hlu : l < u) (hy : l ≤ y) (hy' : y ≤ u) (hgap : u-l ≤ 3/8) :
    pi (x,y) ∈ H := by
  have hpos : 0 < u-l := sub_pos.mpr hlu
  have hnear : Nearest (x,l) (x,u) := nearest_normal _ _ (by norm_num)
    (by change |u-l| ≤ 3/8; rw [abs_of_pos hpos]; exact hgap)
  let t := (y-l)/(u-l)
  have ht : 0 ≤ t := div_nonneg (by linarith) hpos.le
  have ht1 : t ≤ 1 := (div_le_one hpos).mpr (by linarith)
  have hh := H_strong _ _ hl hu hnear t ht ht1
  have he : interp (x,l) (x,u) t = (x,y) := by
    apply Prod.ext
    · simp [interp]; ring
    · simp [interp,t]; field_simp [hpos.ne']; ring
  rw [he] at hh; exact hh

theorem interior_circle (x y : ℝ) (hy : 0 < y) (hy' : y < 3/8) : pi (x,y) ∈ H := by
  obtain ⟨n,hn⟩ := exists_pow_lt_of_lt_one (show 0 < y*16/3 by positivity) (show (1/2:ℝ)<1 by norm_num)
  obtain ⟨m,hm⟩ := exists_pow_lt_of_lt_one (show 0 < (3/8-y)*16/3 by linarith) (show (1/2:ℝ)<1 by norm_num)
  have hl : lower n < y := by unfold lower; linarith
  have hu : y < upper m := by unfold upper; linarith
  exact vertical_between x y (lower n) (upper m) (lower_circle n x) (upper_circle m x)
    (hl.trans hu) hl.le hu.le (by linarith [(lower_bounds n).1,(upper_bounds m).2])

theorem H_eq_U : H = U := by
  apply Set.Subset.antisymm (hull_subset B_sources U_strong)
  rintro z ⟨p,hp,rfl⟩
  rcases hp with h|h|h
  · exact interior_circle p.1 p.2 h.1 h.2
  · obtain ⟨m,hm⟩ := h.2
    have he : p = shift a m 0 := by apply Prod.ext <;> simp [a,shift,deck,hm,h.1]
    rw [he,pi_shift]; exact mem_a
  · obtain ⟨m,hm⟩ := h.2
    have he : p = shift b m 0 := by apply Prod.ext <;> simp [b,shift,deck,hm,h.1]
    rw [he,pi_shift]; exact mem_b

def closedStrip : Set Torus := pi '' {p : E | 0 ≤ p.2 ∧ p.2 ≤ 3/8}

theorem strip_iff (p : E) : pi p ∈ closedStrip ↔ ∃ n : ℤ, (n:ℝ) ≤ p.2 ∧ p.2 ≤ (n:ℝ)+3/8 := by
  constructor
  · rintro ⟨q,hq,he⟩
    rcases pi_eq_iff.mp he with ⟨m,n,rfl⟩
    exact ⟨n,by simp [shift,deck]; linarith [hq.1],by simp [shift,deck]; linarith [hq.2]⟩
  · rintro ⟨n,h1,h2⟩
    refine ⟨shift p 0 (-n),⟨?_,?_⟩,pi_shift p 0 (-n)⟩ <;>
      simp [shift,deck] <;> linarith

theorem closedStrip_closed : IsClosed closedStrip := by
  let Q : Set E := ⋃ n : ℤ, {p : E | (n:ℝ)+3/8 < p.2 ∧ p.2 < (n:ℝ)+1}
  have hQ : IsOpen Q := by
    apply isOpen_iUnion
    intro n
    exact (isOpen_lt continuous_const continuous_snd).inter (isOpen_lt continuous_snd continuous_const)
  have he : (pi ⁻¹' closedStrip)ᶜ = Q := by
    ext p
    change (¬ pi p ∈ closedStrip) ↔ p ∈ Q
    rw [strip_iff]
    simp only [Q,Set.mem_iUnion,Set.mem_setOf_eq]
    constructor
    · intro h
      let n := ⌊p.2⌋
      have h1 := Int.floor_le p.2
      have h2 := Int.lt_floor_add_one p.2
      exact ⟨n,lt_of_not_ge (fun h3 => h ⟨n,h1,h3⟩),h2⟩
    · rintro ⟨n,h1,h2⟩ ⟨m,h3,h4⟩
      rcases le_or_gt m n with h|h
      · have hr : (m:ℝ) ≤ (n:ℝ) := by exact_mod_cast h
        linarith
      · have hr : (n:ℝ)+1 ≤ (m:ℝ) := by exact_mod_cast (show n+1 ≤ m by omega)
        linarith
  have hc : IsClosed (pi ⁻¹' closedStrip) := ⟨by rw [he]; exact hQ⟩
  exact (isQuotientMap_quotient_mk'.isClosed_preimage).mp hc

theorem closure_H_eq_strip : closure H = closedStrip := by
  apply Set.Subset.antisymm
  · apply closure_minimal _ closedStrip_closed
    rw [H_eq_U]
    rintro z ⟨p,hp,rfl⟩
    exact ⟨p,B_bounds hp,rfl⟩
  · rintro z ⟨p,hp,rfl⟩
    rcases eq_or_lt_of_le hp.1 with h0|h0
    · have hp0 : p=(p.1,0) := by apply Prod.ext <;> simp [← h0]
      rw [hp0]
      have h : Tendsto (fun n : ℕ => pi (p.1,lower n)) atTop (𝓝 (pi (p.1,0))) :=
        continuous_pi.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds lower_lim)
      exact mem_closure_of_tendsto h (Eventually.of_forall (fun n => lower_circle n p.1))
    · rcases eq_or_lt_of_le hp.2 with h1|h1
      · have hp1 : p=(p.1,3/8) := by apply Prod.ext <;> simp [h1]
        rw [hp1]
        have h : Tendsto (fun n : ℕ => pi (p.1,upper n)) atTop (𝓝 (pi (p.1,3/8))) :=
          continuous_pi.continuousAt.tendsto.comp (tendsto_const_nhds.prodMk_nhds upper_lim)
        exact mem_closure_of_tendsto h (Eventually.of_forall (fun n => upper_circle n p.1))
      · exact subset_closure (interior_circle p.1 p.2 h0 h1)

end
end FlatTorus

#print axioms FlatTorus.lower_bounds
#print axioms FlatTorus.lower_circle
#print axioms FlatTorus.lower_lim
#print axioms FlatTorus.vertical_between
#print axioms FlatTorus.interior_circle
#print axioms FlatTorus.H_eq_U
#print axioms FlatTorus.strip_iff
#print axioms FlatTorus.closedStrip_closed
#print axioms FlatTorus.closure_H_eq_strip
