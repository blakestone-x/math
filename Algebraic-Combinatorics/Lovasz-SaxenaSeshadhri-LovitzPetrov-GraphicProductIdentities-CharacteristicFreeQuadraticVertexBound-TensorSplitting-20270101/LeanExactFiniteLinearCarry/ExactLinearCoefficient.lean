import FiniteTransitions
namespace GraphicCarry
open MvPolynomial Classical
variable {V E:Type*} [Finite V] [Fintype E]
def zeroState (V:Type*) (q:ℕ) : CarryState V q:=fun _=>⟨0,Nat.zero_lt_succ q⟩
omit [Finite V] in theorem carryVal_zeroState (q:ℕ) : carryVal (zeroState V q)=0 := rfl
omit [Finite V] in theorem graphDigitChoicesBound {p:ℕ} [Fact p.Prime] (ends:E→V×V) (q:ℕ) (A:List (E→ℕ))
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p) :
    ∀ B∈A.map (fun a=>choices (edgeProduct (p:=p) ends a)),∀ b∈B,∀ i,b.1 i≤q*(p-1) := by
  intro B hB b hb i
  obtain ⟨a,ha,rfl⟩:=List.mem_map.mp hB
  obtain ⟨e,he,rfl⟩:=List.mem_map.mp hb
  exact edge_digit_support_bound ends a q hdeg (hdigit a ha) (by simpa using he) i
theorem graph_coefficient_finite_linear {p:ℕ} [Fact p.Prime] (ends:E→V×V) (q:ℕ) (A:List (E→ℕ))
    (zs:List (V→ℕ)) (hlen:A.length=zs.length) (hz:∀ z∈zs,∀ i,z i<p)
    (hdeg:∀ i,(incident ends i).card≤q) (hdigit:∀ a∈A,∀ e,a e<p) :
    coeff (Finsupp.equivFunOnFinite.symm (vectorValue p zs)) (edgeProduct (p:=p) ends (vectorValue p A)) =
      digitLinearRun (Fact.out : Nat.Prime p).two_le (A.map fun a=>choices (edgeProduct (p:=p) ends a))
        (graphDigitChoicesBound ends q A hdeg hdigit) zs (zeroState V q) := by
  rw [digitLinearRun_DP,carryVal_zeroState]
  exact graph_coefficient_DP p q ends A zs hlen hz hdeg hdigit
end GraphicCarry

#print axioms GraphicCarry.zeroState
#print axioms GraphicCarry.carryVal_zeroState
#print axioms GraphicCarry.graphDigitChoicesBound
#print axioms GraphicCarry.graph_coefficient_finite_linear
