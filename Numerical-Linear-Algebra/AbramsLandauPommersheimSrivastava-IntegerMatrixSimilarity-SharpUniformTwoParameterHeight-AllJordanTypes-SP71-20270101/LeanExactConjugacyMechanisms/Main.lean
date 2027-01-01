import Domain
namespace SP71
open Matrix
theorem nilpotent_exact_minimum (n:ℕ) (H:ℤ) (hH:1≤H) :
    heightLE (jordan (n+1)) H ∧ heightLE (scaledJordan (n+1) H) H ∧
    (∃ S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ, S.det≠0 ∧
      jordan (n+1)*S=S*scaledJordan (n+1) H ∧ heightLE S (H^n)) ∧
    (∀ S:Matrix (Fin (n+1)) (Fin (n+1)) ℤ,S.det≠0→
      jordan (n+1)*S=S*scaledJordan (n+1) H→H^n≤|S (Fin.last n) (Fin.last n)|) :=
  ⟨jordan_height hH,scaledJordan_height hH,
   ⟨diagonalWitness (n+1) H,diagonalWitness_det hH,diagonalWitness_intertwines _ _,
     diagonalWitness_height n H hH⟩,
   fun S hd hs=>nilpotent_lower S H hH hs hd⟩
variable {I J F:Type*} [Fintype J] [DecidableEq J] [Field F]
omit [Fintype J] in theorem free_coordinates_independent (e:J→I) (v:J→I→F) (d:F) (hd:d≠0)
    (h:∀ j k,v j (e k)=if j=k then d else 0) : LinearIndependent F v := by
  rw [linearIndependent_iff']
  intro s g hg i hi
  have he:=congrFun hg (e i)
  simp only [Finset.sum_apply,Pi.smul_apply,Pi.zero_apply,smul_eq_mul,h,mul_ite,mul_zero] at he
  rw [Finset.sum_ite_eq',if_pos hi] at he
  exact (mul_eq_zero.mp he).resolve_right hd
end SP71

#print axioms SP71.nilpotent_exact_minimum
#print axioms SP71.free_coordinates_independent
