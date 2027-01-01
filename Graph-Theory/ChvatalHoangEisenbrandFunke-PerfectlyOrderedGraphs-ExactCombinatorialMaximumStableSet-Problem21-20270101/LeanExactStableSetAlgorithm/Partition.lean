import Certificate
namespace PerfectOrder
open Finset
variable {V:Type*} [Fintype V] [DecidableEq V]
def fiber (α:ℕ) (c:V→Fin α) (j:Fin α) : Finset V := univ.filter (fun v=>c v=j)
omit [DecidableEq V] in theorem fiber_mass_sum (α:ℕ) (c:V→Fin α) (w:V→ℝ) :
    ∑ j,mass w (fiber α c j)=mass w univ := by
  unfold fiber mass
  exact sum_fiberwise univ c w
omit [DecidableEq V] in theorem partition_clique_lower (G:SimpleGraph V) (α:ℕ) (ha:0<α) (c:V→Fin α)
    (hc:∀ j,clique G (fiber α c j)) (w:V→ℝ) (C:Finset V)
    (hmax:∀ S,clique G S→mass w S≤mass w C) :
    (1/(α:ℝ))*mass w univ≤mass w C := by
  have hsum : ∑ j,mass w (fiber α c j)≤∑ _ : Fin α,mass w C :=
    sum_le_sum (fun j _=>hmax _ (hc j))
  rw [fiber_mass_sum] at hsum
  simp only [sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul] at hsum
  rw [one_div,mul_comm,←div_eq_mul_inv,div_le_iff₀ (by positivity)]
  simpa [mul_comm] using hsum
theorem max_clique_mass_process (G:SimpleGraph V) (α:ℕ) (ha:0<α) (c:V→Fin α)
    (hc:∀ j,clique G (fiber α c j)) (C:ℕ→Finset V) (b:ℕ) (hb:2≤b)
    (hmax:∀ t S,clique G S→∑ v∈S,integerWeight C b t v≤∑ v∈C t,integerWeight C b t v) :
    ∀ t,(1/(α:ℝ))*potential C (1/(b:ℝ)) t≤mass (normalized C (1/(b:ℝ)) t) (C t) := by
  intro t
  exact partition_clique_lower G α ha c hc _ _ (integer_max_normalized G C b hb hmax t)
end PerfectOrder

#print axioms PerfectOrder.fiber
#print axioms PerfectOrder.fiber_mass_sum
#print axioms PerfectOrder.partition_clique_lower
#print axioms PerfectOrder.max_clique_mass_process
