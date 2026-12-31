import Pak.Partitions
namespace Pak
open MvPolynomial

namespace Construct
variable {e M : ℕ} (u v : Fin e → ℕ) (uv : ∀ j, 0 < u j ∧ u j < v j ∧ v j ≤ M)
noncomputable def mu (a : Fin M →₀ ℕ) : List ℤ :=
  ((layout u v uv).target a).toMultiset.sort (· ≥ ·)

theorem mu_multiset (a : Fin M →₀ ℕ) :
    (↑(mu u v uv a) : Multiset ℤ) = ((layout u v uv).target a).toMultiset :=
  Multiset.sort_eq _ _

theorem mu_sorted (a : Fin M →₀ ℕ) : (mu u v uv a).Pairwise (· ≥ ·) :=
  Multiset.pairwise_sort _ _

theorem mu_positive (a : Fin M →₀ ℕ) (x : ℤ) (hx : x ∈ mu u v uv a) : 0 < x := by
  have hm : x ∈ ((layout u v uv).target a).toMultiset := by
    rw [← mu_multiset u v uv]; exact hx
  rw [Finsupp.mem_toMultiset, Finsupp.mem_support_iff] at hm
  have hp : 0 < (layout u v uv).target a x := Nat.pos_of_ne_zero hm
  rcases (layout u v uv).support_target a x hp with ⟨i,hi⟩|⟨hlo,_⟩
  · rw [hi]
    unfold Layout.targetDummy Layout.index
    have hp := offset_positive u v uv (.inl i)
    omega
  · unfold C at hlo; omega

theorem mu_length (a : Fin M →₀ ℕ) (ha : ∑ t, a t = e) :
    (mu u v uv a).length = width e M := by
  classical
  have h := congrArg Multiset.card (mu_multiset u v uv a)
  change (mu u v uv a).length = _ at h
  rw [h]
  unfold Layout.target
  simp only [Finsupp.toMultiset_add,Finsupp.toMultiset_sum,Finsupp.toMultiset_single,
    Multiset.card_add,Multiset.card_sum,Multiset.card_nsmul,Multiset.card_singleton,
    mul_one,Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [Finset.sum_add_distrib,ha]
  have hd := dimensions u v uv
  simpa [Nat.mul_two] using hd

theorem target_sum (a : Fin M →₀ ℕ) (ha : ∑ t, a t = e) :
    (((layout u v uv).target a).toMultiset).sum =
      (∑ i : Fin (gaps u v uv), (layout u v uv).targetDummy i) + 2*C (width e M) M*e := by
  classical
  unfold Layout.target
  simp only [Finsupp.toMultiset_add,Finsupp.toMultiset_sum,Finsupp.toMultiset_single,
    Multiset.sum_add,Multiset.sum_sum,Multiset.sum_nsmul,Multiset.sum_singleton,
    one_nsmul,Int.nsmul_eq_mul]
  congr 1
  calc
    _ = ∑ t : Fin M, (2*C (width e M) M) * (a t : ℤ) := by
      apply Finset.sum_congr rfl
      intro t _; ring
    _ = (2*C (width e M) M) * ∑ t : Fin M, (a t : ℤ) := by rw [Finset.mul_sum]
    _ = _ := by rw [← Nat.cast_sum,ha]

theorem lambda_sum :
    (∑ i, lambda u v uv i) =
      (∑ i : Fin (gaps u v uv), (layout u v uv).targetDummy i) + 2*C (width e M) M*e := by
  classical
  rw [← (rowEquiv u v uv).sum_comp (lambda u v uv)]
  simp only [lambda, Equiv.symm_apply_apply]
  rw [Finset.sum_add_distrib]
  have hc : (∑ x : Idx (gaps u v uv) e, ((rowEquiv u v uv x).val+1:ℤ)) =
      ∑ x : Idx (gaps u v uv) e, ((layout u v uv).column x:ℤ) := by
    simp only [column_eq,Nat.cast_add,Nat.cast_one]
    rw [(rowEquiv u v uv).sum_comp (fun i => (i.val+1:ℤ)),
      (columnEquiv u v uv).sum_comp (fun i => (i.val+1:ℤ))]
  rw [hc,← Finset.sum_add_distrib,Fintype.sum_sum_type,Fintype.sum_prod_type]
  change (∑ i : Fin (gaps u v uv), (layout u v uv).targetDummy i) + _ = _
  congr 1
  simp only [Fin.sum_univ_two]
  calc
    _ = ∑ _j : Fin e, 2*C (width e M) M := by
      apply Finset.sum_congr rfl
      intro j _
      change active (width e M) M j (u j) + (p M j:ℤ) +
        (active (width e M) M j (v j) + (q M j (u j) (v j):ℤ)) = _
      have h := total_edge (width e M) M j (u j) (v j)
      linarith
    _ = _ := by simp; ring

theorem same_size (a : Fin M →₀ ℕ) (ha : ∑ t, a t = e) :
    (mu u v uv a).sum = ∑ i, lambda u v uv i := by
  rw [← Multiset.sum_coe, mu_multiset, target_sum u v uv a ha,lambda_sum]

theorem mu_counts (a : Fin M →₀ ℕ) :
    (↑(mu u v uv a) : Multiset ℤ).toFinsupp = (layout u v uv).target a := by
  rw [mu_multiset]
  exact Multiset.toFinsupp.apply_symm_apply _

/-- Literal graph polynomial coefficient as an ordinary positive-partition Jacobi–Trudi
coefficient, up to a sign. The padded width does not change the coefficient. -/
theorem inverse_kostka_graph (a : Fin M →₀ ℕ) (ha : ∑ t, a t = e) :
    (∀ i, 0 < lambda u v uv i) ∧ Antitone (lambda u v uv) ∧
    (mu u v uv a).Pairwise (· ≥ ·) ∧
    (∀ x ∈ mu u v uv a, 0 < x) ∧
    (mu u v uv a).length = width e M ∧
    (mu u v uv a).sum = ∑ i, lambda u v uv i := by
  exact ⟨lambda_positive u v uv,lambda_antitone u v uv,mu_sorted u v uv a,
    mu_positive u v uv a,mu_length u v uv a ha,same_size u v uv a ha⟩

theorem inverse_kostka_coefficient (a : Fin M →₀ ℕ) :
    ∃ ε : ℤ, (ε=1 ∨ ε=-1) ∧
      coeff ((↑(mu u v uv a) : Multiset ℤ).toFinsupp) ((JT (M:=M) (e:=e) (lambda u v uv)).det) =
      ε * coeff a ((layout u v uv).graphPoly) := by
  rw [mu_counts]
  exact JT_det_sign u v uv a
end Construct
end Pak

#print axioms Pak.Construct.mu
#print axioms Pak.Construct.mu_multiset
#print axioms Pak.Construct.mu_sorted
#print axioms Pak.Construct.mu_positive
#print axioms Pak.Construct.mu_length
#print axioms Pak.Construct.target_sum
#print axioms Pak.Construct.lambda_sum
#print axioms Pak.Construct.same_size
#print axioms Pak.Construct.mu_counts
#print axioms Pak.Construct.inverse_kostka_graph
#print axioms Pak.Construct.inverse_kostka_coefficient
