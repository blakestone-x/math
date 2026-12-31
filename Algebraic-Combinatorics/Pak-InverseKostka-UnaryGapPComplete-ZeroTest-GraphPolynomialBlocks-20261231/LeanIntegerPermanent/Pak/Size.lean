import Pak.Final
namespace Pak
namespace Construct
variable {e M : ℕ} (u v : Fin e → ℕ) (uv : ∀ j, 0 < u j ∧ u j < v j ∧ v j ≤ M)

theorem offset_upper (i : Idx (gaps u v uv) e) :
    (layout u v uv).offset i ≤
      (width e M:ℤ)^2 + 4*width e M + 2*M+1 := by
  have hd := dimensions u v uv
  cases i with
  | inl i =>
    change dummy (width e M) M (gaps u v uv) i ≤ _
    unfold dummy C
    have h : ((gaps u v uv-i.val:ℕ):ℤ) ≤ width e M := by
      have h' : gaps u v uv-i.val ≤ width e M := by omega
      exact_mod_cast h'
    have h' := mul_le_mul_of_nonneg_right h (by positivity : (0:ℤ)≤width e M+1)
    nlinarith
  | inr a =>
    rcases a with ⟨j,k⟩
    change active (width e M) M j (if k=0 then u j else v j) ≤ _
    unfold active C
    have h : (0:ℤ) ≤ (width e M:ℤ)^2 := by positivity
    omega

theorem lambda_upper (i : Fin (width e M)) :
    lambda u v uv i ≤ (width e M:ℤ)^2 + 5*width e M + 2*M+1 := by
  unfold lambda
  have h := offset_upper u v uv ((rowEquiv u v uv).symm i)
  have hi := i.isLt
  omega

theorem unary_boxes_bound :
    (∑ i, lambda u v uv i) ≤
      (width e M:ℤ)*((width e M:ℤ)^2 + 5*width e M + 2*M+1) := by
  calc
    _ ≤ ∑ _i : Fin (width e M), ((width e M:ℤ)^2 + 5*width e M + 2*M+1) :=
      Finset.sum_le_sum (fun i _ => lambda_upper u v uv i)
    _ = _ := by simp

theorem width_formula : width e M = 1+e*(4*M+1) := rfl

/-- All mathematical clauses of the graph-polynomial to Jacobi–Trudi
coefficient reduction, for arbitrary ordered loopless edge lists, including parallel edges. -/
theorem actual_graph_to_partition_coefficient (a : Fin M →₀ ℕ) (ha : ∑ t, a t = e) :
    (∀ i, 0 < lambda u v uv i) ∧ Antitone (lambda u v uv) ∧
    (mu u v uv a).Pairwise (· ≥ ·) ∧
    (∀ x ∈ mu u v uv a, 0 < x) ∧
    (mu u v uv a).length = width e M ∧
    (mu u v uv a).sum = ∑ i, lambda u v uv i ∧
    (∑ i, lambda u v uv i) ≤
      (width e M:ℤ)*((width e M:ℤ)^2 + 5*width e M + 2*M+1) ∧
    (∃ ε : ℤ, (ε=1 ∨ ε=-1) ∧
      MvPolynomial.coeff ((↑(mu u v uv a) : Multiset ℤ).toFinsupp)
        ((JT (M:=M) (e:=e) (lambda u v uv)).det) =
      ε * MvPolynomial.coeff a ((layout u v uv).graphPoly)) := by
  exact ⟨lambda_positive u v uv,lambda_antitone u v uv,mu_sorted u v uv a,
    mu_positive u v uv a,mu_length u v uv a ha,same_size u v uv a ha,
    unary_boxes_bound u v uv,inverse_kostka_coefficient u v uv a⟩
end Construct
end Pak

#print axioms Pak.Construct.offset_upper
#print axioms Pak.Construct.lambda_upper
#print axioms Pak.Construct.unary_boxes_bound
#print axioms Pak.Construct.width_formula
#print axioms Pak.Construct.actual_graph_to_partition_coefficient
