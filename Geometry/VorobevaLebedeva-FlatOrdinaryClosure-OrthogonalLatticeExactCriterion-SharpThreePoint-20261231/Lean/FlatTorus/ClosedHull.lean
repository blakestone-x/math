import FlatTorus.ExactHull
namespace FlatTorus
noncomputable section

def closedStrongHull (S : Set Torus) : Set Torus :=
  {x | ∀ T : Set Torus, S ⊆ T → IsClosed T → Strong T → x ∈ T}

theorem nearest_vertical_off (x : ℝ) : Nearest (x,0) (x,-5/8) := by
  have hn : Nearest (x,0) (x+1/2,3/8) := nearest_normal _ _
    (by change |x+1/2-x| ≤ (1/2:ℝ); rw [show x+1/2-x=(1/2:ℝ) by ring]; norm_num)
    (by norm_num)
  have he : (x,-5/8) = shift (x+1/2,3/8) 0 (-1) := by
    apply Prod.ext <;> norm_num [shift,deck]
  have hd : sqDist (x,0) (x,-5/8) = sqDist (x,0) (x+1/2,3/8) := by
    simp [sqDist]; ring
  intro m n
  rw [hd,he,shift_add]
  exact hn (0+m) (-1+n)

theorem closed_hull_full : closedStrongHull sources = Set.univ := by
  apply Set.Subset.antisymm (Set.subset_univ _)
  intro z hz T hs hc ht
  have hsub : H ⊆ T := hull_subset hs ht
  have hstrip : closedStrip ⊆ T := by
    rw [← closure_H_eq_strip]; exact closure_minimal hsub hc
  have hcircle : ∀ x y : ℝ, -5/8 ≤ y → y ≤ 3/8 → pi (x,y) ∈ T := by
    intro x y h1 h2
    by_cases hy : 0 ≤ y
    · exact hstrip ⟨(x,y),⟨hy,h2⟩,rfl⟩
    · have hzero : pi (x,0) ∈ T := hstrip ⟨(x,0),by norm_num,rfl⟩
      have hup : pi (x+1/2,3/8) ∈ T := hstrip ⟨(x+1/2,3/8),by norm_num,rfl⟩
      have he : (x,-5/8) = shift (x+1/2,3/8) 0 (-1) := by
        apply Prod.ext <;> norm_num [shift,deck]
      have hoff : pi (x,-5/8) ∈ T := by rw [he,pi_shift]; exact hup
      have hh := ht _ _ hzero hoff (nearest_vertical_off x) (-8*y/5)
        (by linarith) (by linarith)
      have hi : interp (x,0) (x,-5/8) (-8*y/5) = (x,y) := by
        apply Prod.ext <;> simp [interp] <;> ring
      rw [hi] at hh; exact hh
  obtain ⟨p,rfl⟩ := Quotient.exists_rep z
  let n := ⌊p.2+5/8⌋
  have h1 := Int.floor_le (p.2+5/8)
  have h2 := Int.lt_floor_add_one (p.2+5/8)
  have hl : -5/8 ≤ (shift p 0 (-n)).2 := by simp [shift,deck,n]; linarith
  have hu : (shift p 0 (-n)).2 ≤ 3/8 := by simp [shift,deck,n]; linarith
  have hh := hcircle (shift p 0 (-n)).1 (shift p 0 (-n)).2 hl hu
  change pi (shift p 0 (-n)) ∈ T at hh
  rw [pi_shift] at hh
  exact hh

theorem pi_neq_vert (p q : E) (h0 : 0 < q.2-p.2) (h1 : q.2-p.2 < 1) :
    pi p ≠ pi q := by
  intro h
  rcases pi_eq_iff.mp h with ⟨m,n,he⟩
  have hv : q.2-p.2=(n:ℝ) := by rw [he]; simp [shift,deck]
  have hi0 : 0 < n := by exact_mod_cast (show 0 < (n:ℝ) by linarith)
  have hi1 : n < 1 := by exact_mod_cast (show (n:ℝ)<1 by linarith)
  omega

theorem distinct_sources : pi a ≠ pi b ∧ pi a ≠ pi c ∧ pi b ≠ pi c := by
  refine ⟨pi_neq_vert _ _ ?_ ?_,pi_neq_vert _ _ ?_ ?_,(pi_neq_vert c b ?_ ?_).symm⟩ <;>
    norm_num [a,b,c]

theorem exact_rational_example :
    H = U ∧ closure H = closedStrip ∧ ¬ Strong (closure H) ∧
    closedStrongHull sources = Set.univ ∧
    UniqueLift a b ∧ UniqueLift b c ∧ UniqueLift c (shift a 1 0) := by
  exact ⟨H_eq_U,closure_H_eq_strip,rational_flat_counterexample.2.2.2.2.2.2.2,
    closed_hull_full,sources_unique⟩

end
end FlatTorus

#print axioms FlatTorus.nearest_vertical_off
#print axioms FlatTorus.closed_hull_full
#print axioms FlatTorus.pi_neq_vert
#print axioms FlatTorus.distinct_sources
#print axioms FlatTorus.exact_rational_example
