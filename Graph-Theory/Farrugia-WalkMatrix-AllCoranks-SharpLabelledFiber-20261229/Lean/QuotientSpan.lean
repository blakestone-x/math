import Prefix
namespace WalkFiber
open Finset
open scoped BigOperators InnerProductSpace
open WithLp Module.End

noncomputable def scaledVec {k:ℕ} (x:Cell k→ℝ):EuclideanSpace ℝ (Cell k):=
  toLp 2 (fun i=>scale i*x i)

theorem scaled_equiv_action (k:ℕ) (x:Cell k→ℝ):
    (transformed k).toEuclideanLin (scaledVec x)=
      scaledVec (mulVec (quotient k (chosenFlag k-1)) x):=by
  ext i
  rw [Matrix.toLpLin_apply]
  change (∑ j,transformed k i j*(scale j*x j))=scale i*(∑ j,quotient k (chosenFlag k-1) i j*x j)
  rw [Finset.mul_sum]
  apply sum_congr rfl
  intro j hj
  unfold transformed
  field_simp [(scale_pos j).ne']

theorem transformed_power_walk (k n:ℕ):
    (((transformed k).toEuclideanLin)^n) (startVec k)=
      scaledVec (walk (quotient k (chosenFlag k-1)) (fun _=>1) n):=by
  induction n with
  | zero=>
    simp only [pow_zero,Module.End.one_apply,walk]
    ext i
    change scale i=scale i*1
    ring
  | succ n ih=>rw [pow_succ',Module.End.mul_apply,ih,scaled_equiv_action,walk_step]

theorem actual_quotient_span (k:ℕ) (hk:0<k) (z:Cell k→ℝ):
    ∃ coeff:Fin (2*k)→ℝ,∀ i:Cell k,z i=
      ∑ j,coeff j*walk (quotient k (chosenFlag k-1)) (fun _=>1) j.val i:=by
  have h:=finite_prefix_cyclic (transformed k).toEuclideanLin (startVec k) (transformed_quotient_cyclic k hk)
  have hd:Module.finrank ℝ (EuclideanSpace ℝ (Cell k))=2*k:=by
    rw [finrank_euclideanSpace]
    simp [Cell]
    omega
  rw [hd] at h
  have hm:scaledVec z∈prefixSpan (transformed k).toEuclideanLin (startVec k) (2*k):=by rw [h]; trivial
  unfold prefixSpan at hm
  obtain ⟨coeff,hcoeff⟩:=(Submodule.mem_span_range_iff_exists_fun ℝ).1 hm
  refine ⟨coeff,?_⟩
  intro i
  have he:=congrArg (EuclideanSpace.projₗ i) hcoeff
  simp only [map_sum,map_smul,transformed_power_walk,smul_eq_mul] at he
  change (∑ j,coeff j*(scale i*walk (quotient k (chosenFlag k-1)) (fun _=>1) j.val i))=scale i*z i at he
  have hh:(∑ j,coeff j*(scale i*walk (quotient k (chosenFlag k-1)) (fun _=>1) j.val i))=
      scale i*(∑ j,coeff j*walk (quotient k (chosenFlag k-1)) (fun _=>1) j.val i):=by
    rw [mul_sum]; apply sum_congr rfl; intro j hj; ring
  rw [hh] at he
  exact (mul_left_cancel₀ (scale_pos i).ne' he).symm

end WalkFiber

#print axioms WalkFiber.scaled_equiv_action
#print axioms WalkFiber.transformed_power_walk
#print axioms WalkFiber.actual_quotient_span
