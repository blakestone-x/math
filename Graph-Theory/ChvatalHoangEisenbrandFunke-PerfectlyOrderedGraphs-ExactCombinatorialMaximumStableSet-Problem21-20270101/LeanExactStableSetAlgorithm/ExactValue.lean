import ExactRounds
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
theorem exact_algorithm_value (G:SimpleGraph V) (α L:ℕ) (hn:0<Fintype.card V) (ha:0<α)
    (han:α≤Fintype.card V) (hL:0<L) (hbin:Fintype.card V+1≤2^L)
    (color:V→Fin α) (hc:∀ j,clique G (fiber α color j)) (C:ℕ→Finset V)
    (hC:∀ t,clique G (C t))
    (hmax:∀ t S,clique G S→∑ v∈S,integerWeight C (8*Fintype.card V) t v≤∑ v∈C t,integerWeight C (8*Fintype.card V) t v)
    (S:Finset V) (hs:stable G S) (hsα:S.card=α) :
    ∃ h:ℕ,0<h ∧ (∀ v,h≤hits C (rounds (Fintype.card V) L) v) ∧
      (∃ v,h=hits C (rounds (Fintype.card V) L) v) ∧
      rounds (Fintype.card V) L/h=α ∧
      ∀ A:Finset V,stable G A→A.card≤α := by
  let T:=rounds (Fintype.card V) L
  classical
  letI : Nonempty V:=Fintype.card_pos_iff.mp hn
  obtain ⟨v,hv,hmin⟩:=Finset.exists_min_image univ (hits C T) univ_nonempty
  have hcov:=exact_process_coverage G α L hn ha han hL hbin color hc C hmax v
  have hh:∀ x,hits C T v≤hits C T x:=fun x=>hmin x (mem_univ x)
  have ho:=certificate_optimal G C T (hits C T v) (fun t _=>hC t) hh hcov.1 S hs (by rw [hsα]; exact hcov.2)
  exact ⟨hits C T v,hcov.1,hh,⟨v,rfl⟩,ho.2.trans hsα,fun A hA=>(ho.1 A hA).trans_eq hsα⟩
end PerfectOrder

#print axioms PerfectOrder.exact_algorithm_value
