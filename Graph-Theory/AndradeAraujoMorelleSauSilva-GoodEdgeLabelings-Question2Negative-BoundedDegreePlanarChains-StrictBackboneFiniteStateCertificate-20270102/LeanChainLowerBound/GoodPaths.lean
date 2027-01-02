import TokenWalk
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

namespace GelLower
variable {V : Type*}

def labels (l : V→V→ℝ) : List V → List ℝ
  | a::b::cs=>l a b :: labels l (b::cs)
  | _=>[]

def monotonePath (G : V→V→Prop) (l : V→V→ℝ) (p : List V) : Prop :=
  p.Nodup ∧ p.IsChain G ∧ (labels l p).IsChain (·≤·)

def Good (G : V→V→Prop) (l : V→V→ℝ) : Prop :=
  ∀ u v : V, u≠v → ∀ p q : List V,
    monotonePath G l (u::p++[v]) → monotonePath G l (u::q++[v]) → p=q

theorem two_paths_forbidden (G : V→V→Prop) (l : V→V→ℝ) (hg : Good G l)
    (a b c d : V) (hab:a≠b) (hac:a≠c) (had:a≠d) (hbc:b≠c) (hbd:b≠d) (hcd:c≠d)
    (eab:G a b) (ebc:G b c) (ead:G a d) (edc:G d c) :
    ¬(l a b≤l b c ∧ l a d≤l d c) := by
  rintro ⟨h1,h2⟩
  have hh := hg a c hac [b] [d]
    (by simp [monotonePath,labels,hab,hac,hbc,eab,ebc,h1])
    (by simp [monotonePath,labels,had,hac,hcd.symm,ead,edc,h2])
  exact hbd (by simpa using hh)

theorem two_path_directions (G : V→V→Prop) (l : V→V→ℝ) (hg : Good G l)
    (hG : ∀ a b,G a b↔G b a) (hl : ∀ a b,l a b=l b a)
    (a b c d : V) (hab:a≠b) (hac:a≠c) (had:a≠d) (hbc:b≠c) (hbd:b≠d) (hcd:c≠d)
    (eab:G a b) (ebc:G b c) (ead:G a d) (edc:G d c) :
    (l a b<l b c ∧ l a d>l d c) ∨ (l a b>l b c ∧ l a d<l d c) := by
  have h1:=two_paths_forbidden G l hg a b c d hab hac had hbc hbd hcd eab ebc ead edc
  have h2:=two_paths_forbidden G l hg c b a d hbc.symm hac.symm hcd hab.symm hbd had
    ((hG _ _).mp ebc) ((hG _ _).mp eab) ((hG _ _).mp edc) ((hG _ _).mp ead)
  rw [hl c b,hl b a,hl c d,hl d a] at h2
  push Not at h1 h2
  rcases lt_trichotomy (l a b) (l b c) with h|h|h
  · exact Or.inl ⟨h,h1 h.le⟩
  · exact False.elim (by linarith [h1 h.le,h2 h.ge])
  · exact Or.inr ⟨h,h2 h.le⟩

end GelLower

#print axioms GelLower.labels
#print axioms GelLower.monotonePath
#print axioms GelLower.Good
#print axioms GelLower.two_paths_forbidden
#print axioms GelLower.two_path_directions
