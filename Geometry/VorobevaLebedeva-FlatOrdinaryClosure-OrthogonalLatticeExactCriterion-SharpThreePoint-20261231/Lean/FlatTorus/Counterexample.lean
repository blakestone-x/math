import FlatTorus.Hull
namespace FlatTorus
noncomputable section

def phase : Torus → ℝ := Quotient.lift (fun p : E => Real.sin (2*Real.pi*p.2)) (by
  rintro p q ⟨m,n,rfl⟩
  simp only [shift,deck]
  rw [show 2*Real.pi*(p.2+(n:ℝ))=(2*Real.pi*p.2)+(n:ℝ)*(2*Real.pi) by ring,
    Real.sin_add_int_mul_two_pi])

theorem phase_pi (p : E) : phase (pi p) = Real.sin (2*Real.pi*p.2) := rfl

theorem phase_continuous : Continuous phase := by
  exact (Real.continuous_sin.comp (continuous_const.mul continuous_snd :
      Continuous (fun p : E => 2*Real.pi*p.2))).quotient_lift _

theorem U_phase (z : Torus) (hz : z ∈ U) : 0 ≤ phase z := by
  rcases hz with ⟨p,hp,rfl⟩
  rw [phase_pi]
  have hpB := B_bounds hp
  apply Real.sin_nonneg_of_nonneg_of_le_pi
  · exact mul_nonneg (by positivity) hpB.1
  · nlinarith [mul_nonneg (show 0 ≤ Real.pi by positivity) (show 0 ≤ 3/8-p.2 by linarith [hpB.2]), Real.pi_pos]

theorem closure_phase (z : Torus) (hz : z ∈ closure H) : 0 ≤ phase z := by
  have hc : IsClosed {z : Torus | 0 ≤ phase z} := isClosed_le continuous_const phase_continuous
  have hsub : H ⊆ {z : Torus | 0 ≤ phase z} :=
    fun z hz => U_phase z (hull_subset B_sources U_strong hz)
  exact closure_minimal hsub hc hz

def q : E := (1/2,3/8)
def qoff : E := (0,-5/8)

theorem qoff_shift : qoff = shift q 0 (-1) := by norm_num [qoff,q,shift,deck]

theorem qoff_proj : pi qoff = pi q := by rw [qoff_shift,pi_shift]

theorem qoff_nearest : Nearest a qoff := by
  have hq : Nearest a q := nearest_normal _ _ (by norm_num [a,q]) (by norm_num [a,q])
  have he : sqDist a qoff = sqDist a q := by norm_num [a,q,qoff,sqDist]
  intro m n
  rw [he,qoff_shift,shift_add]
  exact hq (0+m) (-1+n)

theorem off_midpoint : pi (interp a qoff (1/2)) ∉ closure H := by
  intro h
  have hphase := closure_phase _ h
  rw [phase_pi] at hphase
  have harg : 2*Real.pi*(interp a qoff (1/2)).2 = -5/8*Real.pi := by
    norm_num [interp,a,qoff]; ring
  rw [harg] at hphase
  have hneg : Real.sin (-5/8*Real.pi) < 0 := by
    apply Real.sin_neg_of_neg_of_neg_pi_lt <;> linarith [Real.pi_pos]
  linarith

def UniqueLift (p q : E) : Prop := Nearest p q ∧
  ∀ m n : ℤ, Nearest p (shift q m n) → m=0 ∧ n=0

theorem unique_normal (p q : E) (hx : |q.1-p.1| < 1/2)
    (hy : |q.2-p.2| ≤ 3/8) : UniqueLift p q := by
  refine ⟨nearest_normal p q hx.le hy,?_⟩
  intro m n hm
  by_contra h
  have hne : m≠0 ∨ n≠0 := by tauto
  have hlt := strict_normal p q hx hy m n hne
  have hh := hm (-m) (-n)
  rw [shift_add,add_neg_cancel,add_neg_cancel,shift_zero] at hh
  linarith

theorem sources_unique : UniqueLift a b ∧ UniqueLift b c ∧ UniqueLift c (shift a 1 0) := by
  refine ⟨unique_normal _ _ ?_ ?_,unique_normal _ _ ?_ ?_,unique_normal _ _ ?_ ?_⟩ <;>
    norm_num [a,b,c,shift,deck]

/-- Exact rational flat quotient witness from §5 of source manuscript:
three sources with unique minimizing lifts, ordinary hull closure not
strongly convex for projected minimizing Euclidean segments. -/
theorem rational_flat_counterexample :
    UniqueLift a b ∧ UniqueLift b c ∧ UniqueLift c (shift a 1 0) ∧
    pi a ∈ closure (ordinaryHull sources) ∧
    pi qoff ∈ closure (ordinaryHull sources) ∧
    Nearest a qoff ∧
    pi (interp a qoff (1/2)) ∉ closure (ordinaryHull sources) ∧
    ¬ Strong (closure (ordinaryHull sources)) := by
  have ha : pi a ∈ closure H := subset_closure mem_a
  have hq : pi qoff ∈ closure H := by rw [qoff_proj]; exact q_closure
  refine ⟨sources_unique.1,sources_unique.2.1,sources_unique.2.2,ha,hq,qoff_nearest,off_midpoint,?_⟩
  intro hs
  exact off_midpoint (hs a qoff ha hq qoff_nearest (1/2) (by norm_num) (by norm_num))

end
end FlatTorus

#print axioms FlatTorus.phase_pi
#print axioms FlatTorus.phase_continuous
#print axioms FlatTorus.U_phase
#print axioms FlatTorus.closure_phase
#print axioms FlatTorus.qoff_shift
#print axioms FlatTorus.qoff_proj
#print axioms FlatTorus.qoff_nearest
#print axioms FlatTorus.off_midpoint
#print axioms FlatTorus.unique_normal
#print axioms FlatTorus.sources_unique
#print axioms FlatTorus.rational_flat_counterexample
