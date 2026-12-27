import Centers

noncomputable section
open Filter Set Topology
open scoped InnerProductSpace
namespace Farthest
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

variable [CompleteSpace H] {K : Set H}

theorem attain (hk : K.Nonempty) (hb : ∀ x ∈ K, ‖x‖ ≤ 1)
    (hc : IsClosed K) (z : H)
    (hz : z ∈ ⋂ n : ℕ, centers K (1/((n:ℝ)+1))) :
    ∃ y ∈ K, ∀ x ∈ K, cost z x ≤ cost z y := by
  have bd : BddAbove (cost z '' K) := by
    refine ⟨1 + 2*‖z‖, ?_⟩
    rintro _ ⟨x,hx,rfl⟩
    exact cost_bound z x (hb x hx)
  obtain ⟨u,_,hu,hm⟩ := exists_seq_tendsto_sSup (hk.image (cost z)) bd
  have hf : ∀ i, ∃ x ∈ K, cost z x = u i := hm
  choose f hfk hfu using hf
  have hfc : CauchySeq f := by
    rw [Metric.cauchySeq_iff]
    intro ε he
    obtain ⟨n,hn⟩ := exists_nat_one_div_lt (show 0 < ε/2 by positivity)
    obtain ⟨y,hy,a,ha,h⟩ := (mem_iInter.mp hz n)
    have up := le_csSup bd (mem_image_of_mem (cost z) hy)
    obtain ⟨N,hN⟩ := eventually_atTop.mp
      (hu.eventually (Ioi_mem_nhds (show cost z y - a < sSup (cost z '' K) by linarith)))
    have v : ∀ i ≥ N, dist (f i) y < ε / 2 := by
      intro i hi
      refine lt_trans (h _ (hfk i) ?_) hn
      rw [hfu i]
      have t : cost z y - a < u i := hN i hi
      linarith
    refine ⟨N, ?_⟩
    intro i hi j hj
    have b := dist_triangle (f i) y (f j)
    rw [dist_comm y] at b
    linarith [v i hi, v j hj]
  obtain ⟨y,hy⟩ := cauchySeq_tendsto_of_complete hfc
  refine ⟨y, hc.mem_of_tendsto hy (Eventually.of_forall hfk), ?_⟩
  have hcst : Tendsto u atTop (𝓝 (cost z y)) := by
    have e : u = fun n => ‖z-f n‖^2-‖z‖^2 := by
      funext i
      rw [← hfu i, cost_eq]
    rw [e, cost_eq]
    exact (((tendsto_const_nhds.sub hy).norm.pow 2).sub tendsto_const_nhds)
  intro x hx
  rw [tendsto_nhds_unique hcst hu]
  exact le_csSup bd (mem_image_of_mem (cost z) hx)

end Farthest
#print axioms Farthest.attain
