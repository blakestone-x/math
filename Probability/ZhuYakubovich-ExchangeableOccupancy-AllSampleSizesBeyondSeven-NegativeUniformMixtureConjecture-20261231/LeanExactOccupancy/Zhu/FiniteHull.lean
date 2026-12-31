import Zhu.Mixture
namespace Zhu
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
variable {A : Type*} [Fintype A] [DecidableEq A]

theorem occupancy_le_samples (x : Fin n→A) : occupancy x≤n := by
  unfold occupancy labels
  exact le_trans Finset.card_image_le (by simp)

theorem law_support (w : A→ℚ) (n r : ℕ) (hn : 0<n) (hr : r=0 ∨ n<r) : occupancyLaw w n r=0 := by
  apply Finset.sum_eq_zero
  intro x _
  rw [if_neg]
  rcases hr with rfl|h
  · obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    exact occupancy_zero x
  · exact ne_of_lt (lt_of_le_of_lt (occupancy_le_samples x) h)

theorem projected_total (w : A→ℚ) (h : ∑ i,w i=1) (n : ℕ) (hn : 0<n) :
    ∑ r : Fin n, occupancyLaw w n (r.val+1)=1 := by
  classical
  unfold occupancyLaw
  rw [Finset.sum_comm]
  have H (x : Fin n→A) : ∑ r : Fin n, (if occupancy x=r.val+1 then weight w x else 0)=weight w x := by
    have hx0 : 0<occupancy x := by obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; exact Nat.pos_of_ne_zero (occupancy_zero x)
    have hx1 := occupancy_le_samples x
    let r₀ : Fin n := ⟨occupancy x-1,by omega⟩
    rw [Finset.sum_eq_single r₀]
    · have hr : occupancy x=r₀.val+1 := by dsimp [r₀]; omega
      simp [hr]
    · intro r _ hr
      rw [if_neg (fun he => hr (Fin.ext (by dsimp [r₀]; omega)))]
    · simp
  simp_rw [H]
  exact weights_total w h n

def project (n : ℕ) : (ℕ→ℝ) →ₗ[ℝ] (Fin n→ℝ) where
  toFun u i := u (i.val+1)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def finiteHull (n : ℕ) : Set (Fin n→ℝ) := convexHull ℝ (project n '' generators n)

theorem generator_support (n : ℕ) (hn : 0<n) (v : ℕ→ℝ) (hv : v∈generators n) (r : ℕ) (hr : r=0 ∨ n<r) : v r=0 := by
  rcases hv with ⟨m,rfl⟩|h
  · change (occupancyLaw (fun _ : Fin (m+1) => 1/((m+1:ℕ):ℚ)) n r : ℝ)=0
    rw [law_support _ n r hn hr,Rat.cast_zero]
  · rcases Set.mem_singleton_iff.mp h with rfl
    unfold infiniteLaw; rw [if_neg]; omega

theorem hull_support (n : ℕ) (hn : 0<n) (v : ℕ→ℝ) (hv : v∈hull n) (r : ℕ) (hr : r=0 ∨ n<r) : v r=0 := by
  obtain ⟨K,inst,w,z,hw,hwt,hz,he⟩ := mem_convexHull_iff_exists_fintype.mp hv
  letI : Fintype K := inst
  rw [←he]
  simp [Finset.sum_apply,Pi.smul_apply,generator_support n hn _ (hz _) r hr]

theorem finite_not_hull (n : ℕ) (hn : 8≤n) (e : ℚ) (he : 0<e) (heps : e≤epsilon n) :
    project n (castLaw (occupancyLaw (atomWeight e) n)) ∉ finiteHull n := by
  intro H
  unfold finiteHull at H
  rw [←(project n).image_convexHull] at H
  obtain ⟨v,hv,hproj⟩ := H
  have heq : v=castLaw (occupancyLaw (atomWeight e) n) := by
    funext r
    by_cases hr : r=0 ∨ n<r
    · rw [hull_support n (by omega) v hv r hr]
      unfold castLaw
      rw [law_support _ n r (by omega) hr,Rat.cast_zero]
    · let i : Fin n := ⟨r-1,by omega⟩
      have hi : i.val+1=r := by dsimp [i]; omega
      have H := congrFun hproj i
      change v (i.val+1)=castLaw (occupancyLaw (atomWeight e) n) (i.val+1) at H
      rw [hi] at H; exact H
  rw [heq] at hv
  exact four_atom_not_hull n hn e he heps hv

theorem actual_four_atom_counterexample (n : ℕ) (hn : 8≤n) : ∃ w : Option (Fin 3)→ℚ,
    (∀ a,0<w a) ∧ (∑ a,w a=1) ∧ (∀ r : Fin n,0≤occupancyLaw w n (r.val+1)) ∧
    (∑ r : Fin n, occupancyLaw w n (r.val+1)=1) ∧
    project n (castLaw (occupancyLaw w n)) ∉ finiteHull n := by
  let w := atomWeight (epsilon n)
  have hpos : ∀ a,0<w a := atomWeight_positive n hn _ (epsilon_pos n hn) le_rfl
  have hsum : ∑ a,w a=1 := atomWeight_total _
  refine ⟨w,hpos,hsum,fun r => occupancy_nonneg w (fun a => (hpos a).le) n _,projected_total w hsum n (by omega),?_⟩
  exact finite_not_hull n hn _ (epsilon_pos n hn) le_rfl

end Zhu

#print axioms Zhu.occupancy_le_samples
#print axioms Zhu.law_support
#print axioms Zhu.projected_total
#print axioms Zhu.project
#print axioms Zhu.finiteHull
#print axioms Zhu.generator_support
#print axioms Zhu.hull_support
#print axioms Zhu.finite_not_hull
#print axioms Zhu.actual_four_atom_counterexample
