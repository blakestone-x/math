import MaLee.Tensor
namespace MaLee
open Matrix
noncomputable section

theorem rank_one_coordinates (a b c d:ℝ) :
    a*d-b*c=0 ↔ ∃ x0 x1 y0 y1:ℝ,
      a=x0*y0 ∧ b=x0*y1 ∧ c=x1*y0 ∧ d=x1*y1 := by
  constructor
  · intro h
    by_cases ha:a=0
    · subst a
      by_cases hb:b=0
      · subst b; exact ⟨0,1,c,d,by ring,by ring,by ring,by ring⟩
      · have hc:c=0:=by
          have hbc:b*c=0:=by linarith
          exact (mul_eq_zero.mp hbc).resolve_left hb
        subst c
        exact ⟨b,d,0,1,by ring,by ring,by ring,by ring⟩
    · refine ⟨a,c,1,b/a,by ring,?_,by ring,?_⟩
      · field_simp
      · field_simp
        linarith
  · rintro ⟨x0,x1,y0,y1,rfl,rfl,rfl,rfl⟩
    ring

/-- The genuine 2×2 rank-one condition on the four flattened coordinates. -/
theorem Q_rank_one (v:Fin 4→ℝ) :
    v ⬝ᵥ Q.mulVec v=0 ↔ ∃ x0 x1 y0 y1:ℝ,
       v 0=x0*y0 ∧ v 1=x0*y1 ∧ v 2=x1*y0 ∧ v 3=x1*y1 := by
  rw [Q_quadratic,←rank_one_coordinates]
  constructor <;> intro h <;> linarith

end
end MaLee

#print axioms MaLee.rank_one_coordinates
#print axioms MaLee.Q_rank_one
