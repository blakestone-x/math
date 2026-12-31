import JacobiProjective
namespace GaussBounds
open scoped BigOperators
open Finset
variable {F : Type*} [Field F] [Fintype F]
variable (p m l : ℕ) [Fact p.Prime]

variable (π : F →+ QSpace p l)
variable (embed : PSpace p m →+ F) (ρ : F →+ PSpace p m)
variable (hker : ∀ x : F, π x = 0 ↔ ∃ u : PSpace p m, embed u = x)
variable (hret : ∀ u : PSpace p m, ρ (embed u) = u)

include hker hret in
/-- Exact triple-completion in prescribed nonzero additive quotient fibers.
    The splitting is explicit input; all character, density, and Fourier
    estimates are discharged. This is the algebraic core of the high-rank
    projective construction. -/
theorem triple_coset_completion_sharp
    (χ : MulChar F ℂ) (k : ℕ) (hk : 0 < k) (hχ : χ^k=1)
    (horder : ∀ j : Fin k, (j:ℕ) ≠ 0 → χ^(j:ℕ) ≠ 1)
    (c₁ c₂ c₃ : F) (hc₁ : c₁ ≠ 0) (hc₂ : c₂ ≠ 0) (hc₃ : c₃ ≠ 0)
    (a₁ a₂ a₃ : F) (ha₁ : π a₁ ≠ 0) (ha₂ : π a₂ ≠ 0) (ha₃ : π a₃ ≠ 0)
    (ha : a₁+a₂+a₃=0)
    (hsurj : Function.Surjective π)
    (hr0 : 0 < (Fintype.card (PSpace p m):ℝ)/(k:ℝ)-Real.sqrt (Fintype.card F))
    (hthreshold : Real.sqrt (Fintype.card F) * (Fintype.card (PSpace p m):ℝ) <
      ((Fintype.card (PSpace p m):ℝ)/(k:ℝ)-Real.sqrt (Fintype.card F))^2)
    (x : PSpace p m) :
    ∃ x₁ ∈ cosetFiber χ c₁ π (π a₁),
      ∃ x₂ ∈ cosetFiber χ c₂ π (π a₂),
        ∃ x₃ ∈ cosetFiber χ c₃ π (π a₃), x₁+x₂+x₃=embed x := by
  classical
  let r : ℝ := (Fintype.card (PSpace p m):ℝ)/(k:ℝ)-Real.sqrt (Fintype.card F)
  let δ : ℝ := Real.sqrt (Fintype.card F)
  have hδ : 0 ≤ δ := by positivity
  have hcard := Fintype.card_congr (kernelEquiv p m l π embed ρ hker hret)
  have dense : ∀ c a : F, c ≠ 0 → π a ≠ 0 → r ≤ ((sectionSet p m l π embed χ c a).card:ℝ) := by
    intro c a hc ha
    have hh := coset_density_near_uniform (FourierTriple.primeDual p l) χ k hk hχ horder c hc π hsurj (π a) ha
    dsimp [r]
    rw [hcard,section_card p m l π embed ρ hker hret]
    linarith [(abs_le.mp hh).1]
  let A := sectionSet p m l π embed χ c₁ a₁
  let B := sectionSet p m l π embed χ c₂ a₂
  let C := sectionSet p m l π embed χ c₃ a₃
  have hA := dense c₁ a₁ hc₁ ha₁
  have hB := dense c₂ a₂ hc₂ ha₂
  have hC := dense c₃ a₃ hc₃ ha₃
  have hF : ∀ t : PSpace p m, t ≠ 0 → ‖FourierTriple.hat (FourierTriple.primeDual p m) C t‖ ≤ δ :=
    fun t ht => section_fourier_bound p m l π embed ρ hker hret χ k hk hχ c₃ hc₃ a₃ t ht
  obtain ⟨u,hu,v,hv,w,hw,he⟩ :=
    FourierTriple.prime_dense_triple_cover p m A B C δ r hδ hr0 hA hB hC hF hthreshold x
  refine ⟨a₁+embed u,(Finset.mem_filter.mp hu).2,
    a₂+embed v,(Finset.mem_filter.mp hv).2,
    a₃+embed w,(Finset.mem_filter.mp hw).2,?_⟩
  have hh := congrArg embed he
  simp only [map_add] at hh
  calc
    _ = (a₁+a₂+a₃)+(embed u+embed v+embed w) := by abel
    _ = _ := by rw [ha,hh,zero_add]

#print axioms triple_coset_completion_sharp
end GaussBounds
