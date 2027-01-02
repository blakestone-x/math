import FiniteMedianCheeger

noncomputable section

namespace AldousLi
open Finset
variable {V : Type*} [DecidableEq V] [Fintype V]

theorem reverse_spectral_certificate (w : V→V→ℝ) (hw : ∀ a b,0≤w a b)
    (hsym : ∀ a b,w a b=w b a) (D : ℝ) (hD : 0<D)
    (hdeg : ∀ a,degree w Finset.univ a≤D)
    (s R : ℕ) (g : ℝ) (hg : 0≤g) (hRpos : 0<R)
    (hs : 2*s≤R) (hR : 3*R≤Fintype.card V)
    (hn : ¬∃ W : Finset V,Fintype.card V-R+1≤W.card ∧ GapAtLeast w W (g^2/(2048*D))) :
    ∃ A : Finset V, R≤A.card ∧ cut w A (complement A)≤g*(A.card:ℝ)/32 ∧
      ∀ v : V→V→ℝ, (∀ a b,0≤v a b) → (∀ a b,v a b=v b a) →
      (∃ U : Finset V,Fintype.card V≤U.card+s ∧ GapAtLeast v U g) →
      g*(A.card:ℝ)/8≤cut v A (complement A) := by
  apply reverse_deterministic_certificate w hw s R g hg hRpos hs hR
  rintro ⟨W,hW,he⟩
  apply hn
  have hd (a : V) (ha : a∈W) : degree w W a≤D :=
    (degree_mono w hw (Finset.subset_univ _) a).trans (hdeg a)
  have hh := cheeger_lower w hw hsym W (g/32) D (by positivity) hD hd he
  have heq : (g/32)^2/(2*D)=g^2/(2048*D) := by ring
  rw [heq] at hh
  exact ⟨W,hW,hh⟩

end AldousLi

#print axioms AldousLi.reverse_spectral_certificate
