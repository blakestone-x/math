import Mathlib.Data.Nat.Basic
import Mathlib.Tactic
import Mathlib.Algebra.CharP.Lemmas
import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Data.Finsupp.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Finset.Dedup
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.Degrees
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.LinearAlgebra.Pi


namespace GraphicCarry
def value (p : ℕ) : List ℕ → ℕ
  | [] => 0
  | e::es => e+p*value p es
def accepts (p q : ℕ) : ℕ → List ℕ → List ℕ → Prop
  | c, [], [] => c=0
  | c, e::es, z::zs => ∃ c'≤q, c+e=z+p*c' ∧ accepts p q c' es zs
  | _, _, _ => False
theorem accepted_value {p q c : ℕ} {es zs : List ℕ} (h:accepts p q c es zs) :
    c+value p es=value p zs := by
  induction es generalizing c zs with
  | nil =>
    cases zs <;> simp [accepts,value] at *
    exact h
  | cons e es ih =>
    cases zs with
    | nil => simp [accepts] at h
    | cons z zs =>
      obtain ⟨c',_,he,ht⟩:=h
      have ht':=ih ht
      simp only [value]
      calc
        c+(e+p*value p es)=(c+e)+p*value p es:=by omega
        _=z+p*(c'+value p es):=by rw [he,Nat.mul_add]; omega
        _=z+p*value p zs:=by rw [ht']
theorem accepts_of_value {p q c : ℕ} (hp:2≤p) (hc:c≤q) {es zs : List ℕ}
    (hlen:es.length=zs.length) (he:∀ e∈es,e≤q*(p-1)) (hz:∀ z∈zs,z<p)
    (hv:c+value p es=value p zs) :
    accepts p q c es zs := by
  induction es generalizing c zs with
  | nil =>
    cases zs <;> simp [value,accepts] at *
    · exact hv
  | cons e es ih =>
    cases zs with
    | nil => simp at hlen
    | cons z zs =>
      have hz0:=hz z (by simp)
      have he0:=he e (by simp)
      have hlen':es.length=zs.length:=by simpa using hlen
      simp only [value] at hv
      let c' := (c+e)/p
      have hmod:(c+e)%p=z:=by
        have H:=congrArg (fun x:ℕ=>x%p) hv
        simpa [Nat.add_assoc,Nat.add_mod,Nat.mul_mod,Nat.mod_eq_of_lt hz0] using H
      have hc'eq:c+e=z+p*c':=by
        dsimp [c']
        rw [←hmod]
        exact (Nat.mod_add_div _ _).symm
      have hbound:c+e≤p*q:=by
        have Hp:p-1+1=p:=by omega
        calc
          c+e≤q+q*(p-1):=Nat.add_le_add hc he0
          _=q*p:=by calc
            q+q*(p-1)=q*((p-1)+1):=by ring
            _=q*p:=by rw [Hp]
          _=p*q:=Nat.mul_comm _ _
      have hc':c'≤q:=by
        dsimp [c']
        exact Nat.div_le_of_le_mul hbound
      have hv':c'+value p es=value p zs:=by
        have H:p*(c'+value p es)=p*value p zs:=by
          rw [Nat.mul_add]
          omega
        exact Nat.eq_of_mul_eq_mul_left (by omega :0<p) H
      exact ⟨c',hc',hc'eq,ih hc' hlen' (fun x hx=>he x (by simp [hx])) (fun x hx=>hz x (by simp [hx])) hv'⟩
theorem carry_iff {p q : ℕ} (hp:2≤p) {es zs : List ℕ}
    (hlen:es.length=zs.length) (he:∀ e∈es,e≤q*(p-1)) (hz:∀ z∈zs,z<p) :
    accepts p q 0 es zs ↔ value p es=value p zs := by
  constructor
  · intro h
    simpa using accepted_value h
  · intro h
    exact accepts_of_value hp (Nat.zero_le q) hlen he hz (by simpa using h)
end GraphicCarry

#print axioms GraphicCarry.value
#print axioms GraphicCarry.accepts
#print axioms GraphicCarry.accepted_value
#print axioms GraphicCarry.accepts_of_value
#print axioms GraphicCarry.carry_iff
