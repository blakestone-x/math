import Graph

namespace Kidney
open Finset
open scoped BigOperators
variable {X J : Type*} [Fintype X] [Fintype J]

def GraphMatching.welfare (F : Formula X J) (G : GraphMatching F) :=
  2*(∑ e, weight F e * G.select e)

noncomputable def GraphMatching.vertexUtility (F : Formula X J) (G : GraphMatching F) (v : Vertex F) :=
  ((incidentList F (nodeDecode F v)).map (fun e => weight F e * G.select e)).sum

noncomputable def GraphMatching.utility (F : Formula X J) (G : GraphMatching F) (c : Country F) :=
  G.vertexUtility F (c,false) + G.vertexUtility F (c,true)

def GraphMatching.maximal (F : Formula X J) (G : GraphMatching F) :=
  ∀ H : GraphMatching F, H.welfare F ≤ G.welfare F

noncomputable def GraphMatching.fair (F : Formula X J) (G : GraphMatching F) :=
  ∀ c, G.utility F c ≤ target c+6 ∧ target c ≤ G.utility F c+6

theorem graphWelfare_toGraph (F : Formula X J) (M : ExtendedMatching F) :
    (toGraph F M).welfare F = M.welfare F := by
  classical
  unfold GraphMatching.welfare ExtendedMatching.welfare Matching.welfare
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  have h1 : ∑ p : Occ F × Fin 4, weight F (.inl (.inl p)) * (toGraph F M).select (.inl (.inl p)) =
      ∑ x, (M.base.cycle x).weight (F.sign x) := by
    rw [Fintype.sum_prod_type,Fintype.sum_sigma]
    apply sum_congr rfl
    intro x _
    apply sum_congr rfl
    intro j _
    rw [Fin.sum_univ_four]
    simp [weight,toGraph,edgeSelection]
  have h2 : ∑ p : J × Fin 7, weight F (.inl (.inr p)) * (toGraph F M).select (.inl (.inr p)) =
      ∑ j, (M.base.clause j).weight := by
    rw [Fintype.sum_prod_type]
    apply sum_congr rfl
    intro j _
    simp [Fin.sum_univ_succ,weight,toGraph,edgeSelection,ClauseMatch.weight]
    omega
  have h3 : 2*(∑ d : Fin (6*Fintype.card J), weight F (.inr d) * (toGraph F M).select (.inr d)) =
      ∑ d, if M.dummy d then 96 else 0 := by
    rw [mul_sum]
    apply sum_congr rfl
    intro d _
    simp [weight,toGraph,edgeSelection]
  rw [h1,h2,Nat.mul_add,h3]

theorem graphUtility_toGraph (F : Formula X J) (M : ExtendedMatching F) (c : Country F) :
    (toGraph F M).utility F c = M.utility F c := by
  rcases c with ⟨j,i⟩|(⟨x,i⟩|⟨j,i⟩)
  · fin_cases i <;>
      simp [GraphMatching.utility,GraphMatching.vertexUtility,nodeDecode,incidentList,ev,ec,weight,toGraph,edgeSelection,
        ExtendedMatching.utility,Matching.pairUtility,CycMatch.port,ClauseMatch.port]
    all_goals omega
  · fin_cases i <;>
      simp [GraphMatching.utility,GraphMatching.vertexUtility,nodeDecode,incidentList,ev,weight,toGraph,edgeSelection,
        ExtendedMatching.utility,singletonUtility,CycMatch.utility,nextOcc,Nat.mul_add]
  · fin_cases i <;>
      simp [GraphMatching.utility,GraphMatching.vertexUtility,nodeDecode,incidentList,ec,weight,toGraph,edgeSelection,
        ExtendedMatching.utility,singletonUtility,ClauseMatch.right,Nat.mul_add]
    all_goals split <;> omega

omit [Fintype X] in
theorem graph_select_recovery (F : Formula X J) (G : GraphMatching F) :
    (toGraph F (fromGraph F G)).select = G.select := by
  funext e
  exact fromGraph_selection F G e

theorem welfare_of_select (F : Formula X J) (G H : GraphMatching F)
    (h : G.select = H.select) : G.welfare F = H.welfare F := by
  simp [GraphMatching.welfare,h]

theorem utility_of_select (F : Formula X J) (G H : GraphMatching F)
    (h : G.select = H.select) (c : Country F) : G.utility F c = H.utility F c := by
  simp [GraphMatching.utility,GraphMatching.vertexUtility,h]

theorem graphWelfare_fromGraph (F : Formula X J) (G : GraphMatching F) :
    (fromGraph F G).welfare F = G.welfare F := by
  rw [←graphWelfare_toGraph]
  exact welfare_of_select F _ _ (graph_select_recovery F G)

theorem graphUtility_fromGraph (F : Formula X J) (G : GraphMatching F) (c : Country F) :
    (fromGraph F G).utility F c = G.utility F c := by
  rw [←graphUtility_toGraph]
  exact utility_of_select F _ _ (graph_select_recovery F G) c

theorem exact_graph_reduction (F : Formula X J) :
    (∃ a, F.sat a) ↔ ∃ G : GraphMatching F, G.maximal F ∧ G.fair F := by
  rw [exact_width_two_reduction F]
  constructor
  · rintro ⟨M,hm,hf⟩
    refine ⟨toGraph F M,?_,?_⟩
    · intro G
      rw [graphWelfare_toGraph,←graphWelfare_fromGraph F G]
      exact hm _
    · intro c
      rw [graphUtility_toGraph]
      exact hf c
  · rintro ⟨G,hm,hf⟩
    refine ⟨fromGraph F G,?_,?_⟩
    · intro M
      rw [graphWelfare_fromGraph,←graphWelfare_toGraph F M]
      exact hm _
    · intro c
      rw [graphUtility_fromGraph]
      exact hf c

theorem source_graph_reduction (F : RawFormula X J) :
    (∃ a, F.sat a) ↔ ∃ G : GraphMatching (transform F), G.maximal (transform F) ∧ G.fair (transform F) :=
  (preprocessing_iff F).trans (exact_graph_reduction (transform F))

theorem generic_max_perfect (F : Formula X J) (G : GraphMatching F) (hm : G.maximal F) :
    ∀ v, ((incidentList F v).map G.select).sum = 1 := by
  have hmax : (fromGraph F G).maximal F := by
    intro M
    rw [graphWelfare_fromGraph,←graphWelfare_toGraph F M]
    exact hm _
  have hp := max_ext_perfect F (fromGraph F G) hmax
  let M := fromGraph F G
  change M.perfect F at hp
  have he : G.select = (toGraph F M).select := (graph_select_recovery F G).symm
  rw [he]
  intro v
  rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
  · have hx := hp.1.1 x.1 x.2
    fin_cases i <;> simp [toGraph,edgeSelection,incidentList,ev,nextOcc] <;> simp at hx <;> omega
  · have hj := hp.1.2 j
    unfold ClauseMatch.perfect at hj
    cases i with
    | inl i => fin_cases i <;> simp [toGraph,edgeSelection,incidentList,ec] <;> omega
    | inr i => fin_cases i <;> simp [toGraph,edgeSelection,incidentList,ec] <;> omega
  · simp [toGraph,edgeSelection,incidentList,hp.2]

omit [Fintype X] in
theorem incident_degree_bound (F : Formula X J) (v : Node F) : (incidentList F v).length ≤ 3 := by
  rcases v with (⟨x,i⟩|⟨j,i⟩)|⟨d,b⟩
  · fin_cases i <;> simp [incidentList]
  · cases i with
    | inl i => fin_cases i <;> simp [incidentList]
    | inr i => fin_cases i <;> simp [incidentList]
  · simp [incidentList]

#print axioms GraphMatching.welfare
#print axioms GraphMatching.vertexUtility
#print axioms GraphMatching.utility
#print axioms GraphMatching.maximal
#print axioms GraphMatching.fair
#print axioms graphWelfare_toGraph
#print axioms graphUtility_toGraph
#print axioms graph_select_recovery
#print axioms welfare_of_select
#print axioms utility_of_select
#print axioms graphWelfare_fromGraph
#print axioms graphUtility_fromGraph
#print axioms exact_graph_reduction
#print axioms source_graph_reduction
#print axioms generic_max_perfect
#print axioms incident_degree_bound

end Kidney
