import Bundle
import Scale
import SharpSeed

/-! Transfer from a finite possibly incomplete symmetric two-term basis.
Every rational coefficient below 65/162 holds at all large exact degrees. -/
namespace Transfer
open Finset Lewis

theorem from_finite {n : ℕ} [NeZero n] (hn : n%2 = 0) (d r a b : ℕ)
    (hr : 0 < r) (S E : Finset (ZMod n)) (hsz : S.card ≤ d)
    (hb : E.card + 3*d+1 ≤ r^2) (hs : ∀ x ∈ S, -x ∈ S)
    (hc : ∀ z : ZMod n, z ∉ E → ∃ x ∈ S, ∃ y ∈ S, x+y=z)
    (h : a*(d+4*r)^2 < b*n) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^2 < b*N ∧ ExactTwo N D := by
  let L := n.factorial
  have hl : 0 < L := Nat.factorial_pos _
  obtain ⟨D₀,hD₀⟩ := scale a b n (d+4*r) (overhead n d r L) L r
    (NeZero.pos n) (by omega) hl h
  refine ⟨D₀,?_⟩
  intro D hD
  obtain ⟨t,q,eq,hq,hp,cost,hd,ratio⟩ := hD₀ D hD
  have hcp : L.Coprime q := by rw [eq,Nat.coprime_mul_right_add_right]; simp
  exact ⟨_,ratio,bundle hn d r q L D hr hq hp hl (dvd_refl _) hcp cost hd S E hsz hb hs hc⟩

theorem all_degrees (a b : ℕ) (hb : 0 < b) (h : 162*a < 65*b) :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, a*D^2 < b*N ∧ ExactTwo N D := by
  obtain ⟨n,d,r,nz,S,hn,hr,hb',hsz,hs,hc,h'⟩ := sharp_seed a b hb (by omega)
  exact from_finite hn d r a b hr S ∅ hsz (by simpa) hs (fun z _ => hc z) h'

theorem two_fifths :
    ∃ D₀ : ℕ, ∀ D ≥ D₀, ∃ N : ℕ, 2*D^2 < 5*N ∧ ExactTwo N D :=
  all_degrees 2 5 (by decide) (by decide)

#print axioms from_finite
#print axioms all_degrees
#print axioms two_fifths
end Transfer
