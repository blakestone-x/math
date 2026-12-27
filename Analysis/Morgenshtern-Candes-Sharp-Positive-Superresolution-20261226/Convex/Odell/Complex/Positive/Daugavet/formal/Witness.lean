import Sharp

noncomputable section
namespace CubeFBL

def edge (i j : Fin 4) : Row :=
  ⟨fun k => (if k = i then (1:ℝ) else 0) - (if k = j then (1:ℝ) else 0),
   by simp [Finset.sum_sub_distrib]⟩

def triangle (k : Fin 4) (i : Fin 3) : Row :=
  edge (k.succAbove i) (k.succAbove (i+1))

theorem triangle_cap (k l : Fin 4) :
    ∑ i : Fin 3, (1/2 : ℝ) * a l (triangle k i) ≤ 1 := by
  fin_cases k <;> fin_cases l <;> norm_num [Fin.sum_univ_three, a, triangle, edge, Fin.succAbove]

theorem test_exact (k : Fin 4) : Exact (tests k) 1 := by
  refine ⟨test_cap k, fun s hs => ?_⟩
  have q := hs 3 (fun _ => 1/2) (triangle k) (fun _ => by norm_num) 1 (triangle_cap k)
  fin_cases k <;> norm_num [Fin.sum_univ_three, tests, Fin.sum_univ_four,
    a, triangle, edge, Fin.succAbove] at q <;> exact q


theorem average_exact : Exact average 1 := by
  refine ⟨average_cap, fun s hs => ?_⟩
  let U : Fin 2 → Row := fun i => if i = 0 then edge 0 1 else edge 2 3
  have hU : ∀ k, ∑ i, (1:ℝ) * a k (U i) ≤ 1 := by
    intro k
    fin_cases k <;> norm_num [Fin.sum_univ_two, a, U, edge]
  have q := hs 2 (fun _ => 1) U (fun _ => by norm_num) 1 hU
  norm_num [Fin.sum_univ_two, average, Fin.sum_univ_four, a, U, edge] at q
  exact q

theorem attain (k : Fin 4) : Exact (tests k + average) (7/4) := by
  have e : ∀ u, |average u| ≤ ∑ i, (1/4 : ℝ) * a i u := by
    intro u
    have h : 0 ≤ average u := div_nonneg (Finset.sum_nonneg fun i _ => a_nonneg i u) (by norm_num)
    rw [abs_of_nonneg h, ← Finset.mul_sum]
    unfold average
    exact le_of_eq (by ring)
  refine ⟨key (fun _ => 1/4) (fun _ => by norm_num) (by norm_num) e k le_rfl, fun s hs => ?_⟩
  have q := hs 3 (fun _ => 1/2) (triangle k) (fun _ => by norm_num) 1 (triangle_cap k)
  fin_cases k <;> norm_num [Fin.sum_univ_three, Pi.add_apply, tests, average, Fin.sum_univ_four,
    a, triangle, edge, Fin.succAbove] at q <;> exact q

end CubeFBL

#print axioms CubeFBL.triangle_cap
#print axioms CubeFBL.test_exact
#print axioms CubeFBL.average_exact
#print axioms CubeFBL.attain
