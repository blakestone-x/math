import Mathlib.Topology.ContinuousMap.Compact

open scoped Topology
noncomputable section
namespace OrderedBalls

abbrev UnitI := Set.Icc (0:ℝ) 1

/-- The operations used in the signed comparison.
On a dual unit ball q n = n/(n+2), z n t a b = (t a + (n-t)b)/(n+2),
and p n t a b c = ((t+1)a + (n-t)b - c)/(n+2) for t < n. -/
structure Ops (K : Type) [TopologicalSpace K] where
  r : UnitI → K → K
  hr : Continuous (fun x : UnitI × K => r x.1 x.2)
  hr1 : ∀ x, r ⟨1, by simp⟩ x = x
  q : ℕ → UnitI
  hq : Filter.Tendsto q Filter.atTop (nhds ⟨1, by simp⟩)
  z : ℕ → ℕ → K → K → K
  p : ℕ → ℕ → K → K → K → K
  hp : ∀ n t, Continuous (fun x : K × K × K => p n t x.1 x.2.1 x.2.2)
  zero : ∀ n a b, z n 0 a b = r (q n) b
  last : ∀ n a b, z n n a b = r (q n) a
  left : ∀ n t, t < n → ∀ a b, p n t a b a = z n t a b
  right : ∀ n t, t < n → ∀ a b, p n t a b b = z n (t+1) a b

end OrderedBalls
