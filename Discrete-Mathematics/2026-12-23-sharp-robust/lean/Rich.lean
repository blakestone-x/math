import Survival

/-! A set of first steps and the corresponding set of second steps.
Each set separately is disjoint from its negative. -/
namespace Sharp
open Finset Robust
set_option maxHeartbeats 900000
variable {G H : Type} [AddCommGroup G] [AddCommGroup H] {k : ℕ}

def Paths (S : Finset G) (k : ℕ) (z : G) : Prop :=
  ∃ J : Finset G, (∀ a ∈ J, a ∈ S ∧ z-a ∈ S) ∧
    2*k ≤ J.card ∧ (∀ a ∈ J, ∀ b ∈ J, -(z-a) ≠ z-b) ∧ (∀ a ∈ J, -a ∉ J)

theorem Paths.mono {S T : Finset G} {z : G} (h : Paths S k z) (s : S ⊆ T) :
    Paths T k z := by
  obtain ⟨J,g,c⟩ := h
  exact ⟨J,fun a ha => ⟨s (g a ha).1,s (g a ha).2⟩,c⟩

theorem transport [DecidableEq H] (e : G ≃+ H) (S : Finset G) (s : ∀ z, Paths S k z) :
    ∀ z, Paths (S.image e) k z := by
  intro z
  obtain ⟨J,g,c⟩ := s (e.symm z)
  have t (x) : e (e.symm z - x) = z - e x := by rw [map_sub,e.apply_symm_apply]
  refine ⟨J.image e,?_,?_⟩
  · intro x hx
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hx
    exact ⟨mem_image_of_mem _ (g u hu).1,mem_image.mpr ⟨_,(g u hu).2,t u⟩⟩
  rw [card_image_of_injective _ e.injective]
  obtain ⟨a,b,d⟩ := c
  refine ⟨a,?_,?_⟩
  · intro x hx y hy bad
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hy
    apply b u hu v hv
    apply e.injective
    rw [map_neg,t,t]
    exact bad
  · intro x hx hy
    obtain ⟨u,hu,rfl⟩ := mem_image.mp hx
    obtain ⟨v,hv,h⟩ := mem_image.mp hy
    rw [← map_neg] at h
    exact d u hu (e.injective h ▸ hv)

variable {n m l : ℕ} [NeZero n] [NeZero l]

theorem amplify (S : Finset (ZMod n)) (s : ∀ z, Paths S k z) (hm : m ≤ l*k) :
    ∀ z, Paths (pre l S) m z := by
  intro z
  obtain ⟨J,g,c⟩ := s (red l n z)
  refine ⟨pre l J,?_,?_⟩
  · intro x hx
    rw [mem_pre,mem_pre,map_sub]
    exact g _ (mem_pre.mp hx)
  rw [pre_card]
  obtain ⟨a,b,d⟩ := c
  refine ⟨by nlinarith [Nat.mul_le_mul_left l a],?_,?_⟩
  · intro x hx y hy bad
    have h := congrArg (red l n) bad
    rw [map_neg,map_sub,map_sub] at h
    exact b _ (mem_pre.mp hx) _ (mem_pre.mp hy) h
  · intro x hx
    rw [mem_pre,map_neg]
    exact d _ (mem_pre.mp hx)

end Sharp
