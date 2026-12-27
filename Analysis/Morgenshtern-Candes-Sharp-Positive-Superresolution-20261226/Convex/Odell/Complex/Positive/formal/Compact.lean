import Mathlib.Topology.ContinuousMap.Compact

/-!
Two consequences of compactness used in the ordered dual ball argument.
The partitions need not be continuous or measurable.
-/

open scoped Topology
namespace OrderedBalls

variable {K : Type} [TopologicalSpace K] [CompactSpace K]

/-- A single finite partition works for the entire family of first two
arguments and every one of the finitely many choices of the integer index. -/
theorem partition [T2Space K] (N : ℕ) (p : ℕ → K → K → K → K)
    (hp : ∀ t, Continuous (fun x : K × K × K => p t x.1 x.2.1 x.2.2))
    (f : C(K, ℝ)) (ε : ℝ) (he : 0 < ε) :
    ∃ m : ℕ, ∃ g : K → Fin m, ∀ (t : ℕ), t < N → ∀ a b c d : K, g c = g d →
      |f (p t a b c) - f (p t a b d)| < ε := by
  classical
  let F (t : Fin N) : C(K × K × K, ℝ) :=
    ⟨fun x => f (p t x.2.1 x.2.2 x.1),
      f.continuous.comp ((hp t).comp
        (continuous_snd.fst.prodMk (continuous_snd.snd.prodMk continuous_fst)))⟩
  let U (x : K) : Set K :=
    ⋂ t : Fin N, (F t).curry ⁻¹' Metric.ball ((F t).curry x) (ε / 2)
  have hU (x : K) : U x ∈ 𝓝 x := by
    have ho : IsOpen (U x) :=
      isOpen_iInter_of_finite fun t => Metric.isOpen_ball.preimage (F t).curry.continuous
    exact ho.mem_nhds (Set.mem_iInter.mpr fun _ =>
      Set.mem_preimage.mpr (Metric.mem_ball_self (half_pos he)))
  obtain ⟨s, hs⟩ := CompactSpace.elim_nhds_subcover U hU
  have hcover (x : K) : ∃ y : ↥s, x ∈ U y := by
    have h : x ∈ ⋃ y ∈ s, U y := by
      rw [hs]
      exact Set.mem_univ _
    obtain ⟨y, hy, hxy⟩ := Set.mem_iUnion₂.mp h
    exact ⟨⟨y, hy⟩, hxy⟩
  choose j hj using hcover
  refine ⟨s.card, fun x => s.equivFin (j x), ?_⟩
  intro t ht a b c d hcd
  have h := s.equivFin.injective hcd
  let i : Fin N := ⟨t, ht⟩
  have near (x : K) : dist ((F i).curry x) ((F i).curry (j x)) < ε / 2 :=
    Metric.mem_ball.mp (Set.mem_iInter.mp (hj x) i)
  have hc := near c
  rw [h] at hc
  rw [← Real.dist_eq]
  exact lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist
      (f := (F i).curry c) (g := (F i).curry d) (a, b))
    (lt_of_le_of_lt (dist_triangle_right _ _ ((F i).curry (j d)))
      ((add_lt_add hc (near d)).trans_eq (add_halves ε)))

/-- A sufficiently late parameter gives one approximation on all of K. -/
theorem shrink [T2Space K] (r : Set.Icc (0:ℝ) 1 → K → K)
    (hr : Continuous (fun x : Set.Icc (0:ℝ) 1 × K => r x.1 x.2))
    (hr1 : ∀ x, r ⟨1, by simp⟩ x = x)
    (q : ℕ → Set.Icc (0:ℝ) 1)
    (hq : Filter.Tendsto q Filter.atTop (nhds ⟨1, by simp⟩))
    (f : C(K, ℝ)) :
    ∃ n : ℕ, 0 < n ∧ ∀ x, |f (r (q n) x) - f x| < 1/8 := by
  let F : C(Set.Icc (0:ℝ) 1 × K, ℝ) :=
    ⟨fun x => f (r x.1 x.2), f.continuous.comp hr⟩
  let e : Set.Icc (0:ℝ) 1 := ⟨1, by simp⟩
  have he : F.curry e = f := by
    ext x
    exact congrArg f (hr1 x)
  have ht : Filter.Tendsto (fun n => F.curry (q n)) Filter.atTop (𝓝 f) := by
    simpa only [he, Function.comp_def] using (F.curry.continuous.tendsto e).comp hq
  have hp : (0:ℝ) < 1/8 := by positivity
  obtain ⟨n, hn, h⟩ := ((Filter.eventually_gt_atTop 0).and
    ((Metric.tendsto_nhds.mp ht) (1/8) hp)).exists
  refine ⟨n, hn, fun x => ?_⟩
  rw [← Real.dist_eq]
  exact lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := F.curry (q n)) (g := f) x) h

end OrderedBalls

#print axioms OrderedBalls.partition
#print axioms OrderedBalls.shrink
