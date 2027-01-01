import DGKPlanar
namespace DGK
open Set Classical Metric
noncomputable section
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]

theorem mesh_forbidden_of_topology (S : E≃ₗᵢ[ℝ] E)
    (hS : ¬ContinuousMap.Homotopic (ContinuousMap.id (Sphere E)) (sphereMap S)) {l : ℝ} (hl : 0<l) (hl' : l<1) :
    ∃ V : Finset (Sphere E), ¬Contract (meshPoints (fun i : V => (i:Sphere E)))
      (fun i => l•S (meshPoints (fun i : V => (i:Sphere E)) i)) := by
  let ε := l/4
  obtain ⟨V,hV⟩ := finite_net (E:=E) (show 0<ε by dsimp [ε]; positivity)
  refine ⟨V,?_⟩
  intro hC
  exact hS (mesh_contract_homotopy (fun i : V => (i:Sphere E)) S (ε:=ε) hl
    (by dsimp [ε]; linarith) (by dsimp [ε]; linarith)
    (fun u => by obtain ⟨w,hw,huw⟩ := hV u; exact ⟨⟨w,hw⟩,huw⟩) hC)
end
end DGK

#print axioms DGK.mesh_forbidden_of_topology
