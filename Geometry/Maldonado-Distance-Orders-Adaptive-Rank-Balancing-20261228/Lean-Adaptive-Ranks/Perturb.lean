import LinePaths
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Tactic.Linarith

namespace RankBalance

theorem injective_near_finite {V : Type*} [Fintype V] [DecidableEq V] (x : V→ℚ)
    (δ : ℚ) (hδ : 0<δ) : ∃ g : V→ℚ, Function.Injective g ∧ ∀ v,|g v-x v|<δ := by
  classical
  have hpartial (S : Finset V) : ∃ g : V→ℚ, Set.InjOn g (↑S : Set V) ∧ ∀ v, |g v-x v|<δ := by
    induction S using Finset.induction_on with
    | empty =>
      exact ⟨x,by simp,by intro v; simp [hδ]⟩
    | @insert a S ha ih =>
      obtain ⟨g,hg,hnear⟩ := ih
      have hinterval : (Set.Ioo (x a-δ) (x a+δ)).Infinite := Set.Ioo_infinite (by linarith)
      obtain ⟨y,hy,havoid⟩ := hinterval.exists_notMem_finset (S.image g)
      let g' : V→ℚ := Function.update g a y
      refine ⟨g',?_,?_⟩
      · intro u hu v hv he
        change u∈insert a S at hu
        change v∈insert a S at hv
        rcases Finset.mem_insert.mp hu with hu' | hu'
        · subst u
          rcases Finset.mem_insert.mp hv with hv' | hv'
          · exact hv'.symm
          · have hvne : v≠a := fun h => ha (h ▸ hv')
            have he' : y=g v := by simpa [g',Function.update,hvne] using he
            exact False.elim (havoid (Finset.mem_image.mpr ⟨v,hv',he'.symm⟩))
        · have hune : u≠a := fun h => ha (h ▸ hu')
          rcases Finset.mem_insert.mp hv with hv' | hv'
          · subst v
            have he' : g u=y := by simpa [g',Function.update,hune] using he
            exact False.elim (havoid (Finset.mem_image.mpr ⟨u,hu',he'⟩))
          · have hvne : v≠a := fun h => ha (h ▸ hv')
            exact hg hu' hv' (by simpa [g',Function.update,hune,hvne] using he)
      · intro v
        by_cases hv : v=a
        · subst v
          change |Function.update g a y a-x a|<δ
          rw [Function.update_self]
          exact (abs_lt.mpr ⟨by linarith [hy.1],by linarith [hy.2]⟩)
        · simpa [g',Function.update,hv] using hnear v
  obtain ⟨g,hg,hn⟩ := hpartial Finset.univ
  exact ⟨g,fun u v h => hg (Finset.mem_univ _) (Finset.mem_univ _) h,hn⟩

theorem abs_length_change (a b c d : ℚ) :
    |(|a-b|)-(|c-d|)| ≤ |a-c|+|b-d| := by
  have hdiff : |(a-b)-(c-d)|≤|a-c|+|b-d| := by
    rw [show (a-b)-(c-d)=(a-c)+(-(b-d)) by ring]
    have h := abs_add_le (a-c) (-(b-d))
    rw [abs_neg] at h
    exact h
  have h1 : |a-b|≤|c-d|+|(a-b)-(c-d)| := by
    have h := abs_add_le (c-d) ((a-b)-(c-d))
    rwa [show c-d+(a-b-(c-d))=a-b by ring] at h
  have h2 : |c-d|≤|a-b|+|(a-b)-(c-d)| := by
    have h := abs_add_le (a-b) (-((a-b)-(c-d)))
    rw [show a-b+(-(a-b-(c-d)))=c-d by ring,abs_neg] at h
    exact h
  apply abs_le.mpr
  constructor <;> linarith

theorem perturb_edge_gap {V : Type*} (x g : V→ℚ) (hnear : ∀ v,|g v-x v|<1/16)
    (a b c d : V) (hgap : 1/2≤|x c-x d|-|x a-x b|) :
    (1:ℚ)/4 < |g c-g d| - |g a-g b| := by
  have h1 := abs_length_change (g a) (g b) (x a) (x b)
  have h2 := abs_length_change (g c) (g d) (x c) (x d)
  have h1' := abs_le.mp h1
  have h2' := abs_le.mp h2
  linarith [hnear a,hnear b,hnear c,hnear d]

theorem finite_perturb_preserves_orders {V : Type*} [Fintype V] [DecidableEq V] (x : V→ℚ) :
    ∃ g : V→ℚ, Function.Injective g ∧ (∀ v,|g v-x v|<1/16) ∧
    ∀ a b c d, 1/2≤|x c-x d|-|x a-x b|→(1:ℚ)/4 < |g c-g d| - |g a-g b| := by
  obtain ⟨g,hg,hn⟩ := injective_near_finite x (1/16) (by norm_num)
  exact ⟨g,hg,hn,perturb_edge_gap x g hn⟩

end RankBalance

#print axioms RankBalance.injective_near_finite
#print axioms RankBalance.abs_length_change
#print axioms RankBalance.perturb_edge_gap
#print axioms RankBalance.finite_perturb_preserves_orders
