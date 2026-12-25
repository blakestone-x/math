module

public import Mathlib.Data.Real.Archimedean
public import Mathlib.Analysis.Normed.Group.Real
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Analysis.Convex.Topology
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Push
public import Mathlib.Tactic.FinCases

@[expose] public section
namespace LX9

abbrev ZTriple := ℤ × ℤ × ℤ
abbrev Point := ℝ × ℝ × ℝ
def castZ (z : ZTriple) : Point := ((z.1:ℝ),(z.2.1:ℝ),(z.2.2:ℝ))

/-- Integer affine halfspace, a*x+b*y+c*z≤d. -/
structure Row where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  deriving DecidableEq, Repr

def Row.holds (r : Row) (x : Point) : Prop :=
  (r.a:ℝ)*x.1+(r.b:ℝ)*x.2.1+(r.c:ℝ)*x.2.2≤(r.d:ℝ)
def Sat (rs : List Row) (x : Point) : Prop := ∀ r∈rs,r.holds x
def zeroRow : Row := ⟨0,0,0,0⟩
def addRow (r s : Row) : Row := ⟨r.a+s.a,r.b+s.b,r.c+s.c,r.d+s.d⟩
def scaleRow (w : ℕ) (r : Row) : Row := ⟨w*r.a,w*r.b,w*r.c,w*r.d⟩
def negRow (r : Row) : Row := ⟨-r.a,-r.b,-r.c,-r.d⟩
def shiftRow (z : ZTriple) (r : Row) : Row :=
  ⟨r.a,r.b,r.c,r.d+r.a*z.1+r.b*z.2.1+r.c*z.2.2⟩
def shiftRows (rs : List Row) (z : ZTriple) : List Row := rs.map (shiftRow z)

theorem holds_zero (x : Point) : zeroRow.holds x := by
  simp [zeroRow,Row.holds]
theorem holds_add {r s : Row} {x : Point} (hr : r.holds x) (hs : s.holds x) :
    (addRow r s).holds x := by
  unfold Row.holds addRow at *
  push_cast
  linarith

theorem holds_scale (w : ℕ) {r : Row} {x : Point} (hr : r.holds x) :
    (scaleRow w r).holds x := by
  unfold Row.holds scaleRow at *
  push_cast
  have hh:=mul_le_mul_of_nonneg_left hr (by positivity : (0:ℝ)≤w)
  linarith

theorem holds_getD {rs : List Row} {x : Point} (h : Sat rs x) (i : ℕ) :
    (rs.getD i zeroRow).holds x := by
  unfold List.getD
  cases he : rs[i]? with
  | none => simpa [he] using holds_zero x
  | some r => simpa [he] using h r (List.mem_of_getElem? he)

/-- An exact nonnegative integer linear combination of selected hypothesis rows. -/
def sumRows (rs : List Row) : List (ℕ × ℕ) → Row
  | [] => zeroRow
  | (i,w)::tail => addRow (scaleRow w (rs.getD i zeroRow)) (sumRows rs tail)

theorem holds_sumRows {rs : List Row} {x : Point} (h : Sat rs x)
    (ws : List (ℕ × ℕ)) : (sumRows rs ws).holds x := by
  induction ws with
  | nil => exact holds_zero x
  | cons iw ws ih =>
    obtain ⟨i,w⟩:=iw
    exact holds_add (holds_scale w (holds_getD h i)) ih

structure Cert where
  den : ℕ
  terms : List (ℕ × ℕ)
  deriving Repr

def GoodCert (rs : List Row) (r : Row) (cert : Cert) : Prop :=
  let s := sumRows rs cert.terms
  0<cert.den ∧ s.a=cert.den*r.a ∧ s.b=cert.den*r.b ∧
    s.c=cert.den*r.c ∧ s.d≤cert.den*r.d

instance (rs : List Row) (r : Row) (cert : Cert) : Decidable (GoodCert rs r cert) := by
  unfold GoodCert
  infer_instance

theorem goodCert_sound {rs : List Row} {r : Row} {cert : Cert} {x : Point}
    (hc : GoodCert rs r cert) (hx : Sat rs x) : r.holds x := by
  let s := sumRows rs cert.terms
  change 0<cert.den ∧ s.a=cert.den*r.a ∧ s.b=cert.den*r.b ∧
    s.c=cert.den*r.c ∧ s.d≤cert.den*r.d at hc
  obtain ⟨hden,ha,hb,hc,hd⟩:=hc
  have hs : s.holds x := holds_sumRows hx cert.terms
  unfold Row.holds at hs ⊢
  rw [ha,hb,hc] at hs
  push_cast at hs
  have hd' : (s.d:ℝ)≤(cert.den:ℝ)*r.d := by exact_mod_cast hd
  have hsum : (cert.den:ℝ)*((r.a:ℝ)*x.1+(r.b:ℝ)*x.2.1+(r.c:ℝ)*x.2.2)≤
      (cert.den:ℝ)*r.d := by linarith
  exact le_of_mul_le_mul_left hsum (by exact_mod_cast hden)

def checkRows (hs : List Row) : List Row → List Cert → Bool
  | [],[] => true
  | r::rs,c::cs => decide (GoodCert hs r c) && checkRows hs rs cs
  | _,_ => false

theorem checkRows_sound {hs rs : List Row} {cs : List Cert} {x : Point}
    (hc : checkRows hs rs cs = true) (hx : Sat hs x) : Sat rs x := by
  induction rs generalizing cs with
  | nil =>
    intro r hr
    simp at hr
  | cons r rs ih =>
    cases cs with
    | nil => simp [checkRows] at hc
    | cons c cs =>
      simp [checkRows] at hc
      intro t ht
      simp only [List.mem_cons] at ht
      rcases ht with rfl|ht
      · exact goodCert_sound hc.1 hx
      · exact ih hc.2 t ht

theorem shifted_sound {rs : List Row} {z : ZTriple} {x : Point}
    (h : Sat (shiftRows rs z) x) : Sat rs (x-castZ z) := by
  intro r hr
  have hh := h (shiftRow z r) (List.mem_map_of_mem hr)
  unfold Row.holds at hh ⊢
  unfold shiftRow at hh
  change (r.a:ℝ)*(x.1-(z.1:ℝ))+(r.b:ℝ)*(x.2.1-(z.2.1:ℝ))+
    (r.c:ℝ)*(x.2.2-(z.2.2:ℝ))≤(r.d:ℝ)
  push_cast at hh
  linarith

def CoverResult (rs : List Row) (x : Point) : Prop := ∃ z : ZTriple,Sat rs (x-castZ z)

theorem cover_leaf {hs rs : List Row} {z : ZTriple} {cs : List Cert} {x : Point}
    (hc : checkRows hs (shiftRows rs z) cs=true) (hx : Sat hs x) :
    CoverResult rs x := ⟨z,shifted_sound (checkRows_sound hc hx)⟩

theorem cover_node {hs rs : List Row} {r : Row} {x : Point}
    (hx : Sat hs x)
    (hl : Sat (r::hs) x → CoverResult rs x)
    (hr : Sat (negRow r::hs) x → CoverResult rs x) : CoverResult rs x := by
  by_cases h : r.holds x
  · apply hl
    intro t ht
    rcases List.mem_cons.mp ht with rfl|ht
    · exact h
    · exact hx _ ht
  · apply hr
    intro t ht
    rcases List.mem_cons.mp ht with rfl|ht
    · unfold Row.holds negRow at *
      push_cast
      linarith
    · exact hx _ ht

#print axioms goodCert_sound
#print axioms checkRows_sound
#print axioms cover_leaf
#print axioms cover_node

end LX9

