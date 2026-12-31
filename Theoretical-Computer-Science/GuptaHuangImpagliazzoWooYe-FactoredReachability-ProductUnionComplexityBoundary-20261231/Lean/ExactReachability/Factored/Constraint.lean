import Factored.Lengths
import Factored.Digits

namespace Factored
universe u

abbrev APTable (B : ℕ) := Finset (Fin B × Fin B)

def APMember {B : ℕ} (P : APTable B) (n : ℕ) : Prop :=
  ∃ a d : Fin B, (a,d) ∈ P ∧ ∃ q : ℕ, n = a.val+d.val*q

def LeafConstraint {B L : ℕ} (hB : 0 < B) (P : APTable B) (x : Digits B L) : Prop :=
  ∃ a d : Fin B, (a,d) ∈ P ∧ ∃ y : Digits B L,
    CarryArray d.val 0 a ⟨0,hB⟩ y (fun _ => ⟨0,hB⟩) x

theorem leaf_constraint_iff {B L : ℕ} (hB : 0 < B) (P : APTable B) (x : Digits B L) :
    LeafConstraint hB P x ↔ APMember P (value x) := by
  constructor
  · rintro ⟨a,d,hd,y,hy⟩
    have h := (digit_multiply_add_iff hB a d y _ x).1 hy
    exact ⟨a,d,hd,value y,by omega⟩
  · rintro ⟨a,d,hd,q,hq⟩
    by_cases hz : d.val = 0
    · refine ⟨a,d,hd,encode B hB L 0,(digit_multiply_add_iff hB a d _ _ x).2 ?_⟩
      simp [hz] at hq ⊢
      exact hq.symm
    · have hsmall : q < B^L := by
        have H := Nat.mul_le_mul_right q (show 1 ≤ d.val by omega)
        have hv := value_lt hB x
        simp at H
        omega
      refine ⟨a,d,hd,encode B hB L q,(digit_multiply_add_iff hB a d _ _ x).2 ?_⟩
      rw [encode_value hB q hsmall]
      omega

def LEConstraint {B L : ℕ} (x bound : Digits B L) : Prop :=
  ∃ slack : Digits B L, CarryArray (C := 2) 1 1 0 0 x slack bound

theorem le_constraint_iff {B L : ℕ} (hB : 0 < B) (x bound : Digits B L) :
    LEConstraint x bound ↔ value x ≤ value bound := by
  constructor
  · rintro ⟨slack,h⟩
    have H := (digit_add_iff hB x slack bound).1 h
    omega
  · intro h
    let n := value bound-value x
    have hn : n < B^L := by
      have H := value_lt hB bound
      dsimp [n]; omega
    refine ⟨encode B hB L n,(digit_add_iff hB x _ bound).2 ?_⟩
    rw [encode_value hB n hn]
    dsimp [n]
    omega

inductive APExpr (B : ℕ)
  | leaf : APTable B → APExpr B
  | cart : APExpr B → APExpr B → APExpr B
  | tensor : APExpr B → APExpr B → APExpr B

def APExpr.feasible {B : ℕ} : APExpr B → ℕ → Prop
  | .leaf P,n => APMember P n
  | .cart A B,n => ∃ m k, n=m+k ∧ A.feasible m ∧ B.feasible k
  | .tensor A B,n => A.feasible n ∧ B.feasible n

def APExpr.constraint {B L : ℕ} (hB : 0 < B) : APExpr B → Digits B L → Prop
  | .leaf P,x => LeafConstraint hB P x
  | .cart A B,x => ∃ y z : Digits _ L,
      CarryArray (C := 2) 1 1 0 0 y z x ∧ A.constraint hB y ∧ B.constraint hB z
  | .tensor A B,x => A.constraint hB x ∧ B.constraint hB x

theorem APExpr.constraint_iff {B L : ℕ} (hB : 0 < B) (e : APExpr B) (x : Digits B L) :
    e.constraint hB x ↔ e.feasible (value x) := by
  induction e generalizing x with
  | leaf P =>
    exact leaf_constraint_iff hB P x
  | cart A D ihA ihB =>
    constructor
    · rintro ⟨y,z,heq,hy,hz⟩
      exact ⟨value y,value z,(digit_add_iff hB y z x |>.1 heq).symm,ihA y |>.1 hy,ihB z |>.1 hz⟩
    · rintro ⟨m,k,heq,hm,hk⟩
      have hv := value_lt hB x
      have hm' : m < B^L := by omega
      have hk' : k < B^L := by omega
      let y := encode _ hB L m
      let z := encode _ hB L k
      have hy : value y = m := encode_value hB m hm'
      have hz : value z = k := encode_value hB k hk'
      exact ⟨y,z,(digit_add_iff hB y z x).2 (by omega),
        (ihA y).2 (by rwa [hy]),(ihB z).2 (by rwa [hz])⟩
  | tensor A B ihA ihB =>
    exact and_congr (ihA x) (ihB x)

-- Each leaf table is assumed to be its exact unary-NFA normal form;
-- the original graph, endpoints, and expression are indexed explicitly.
inductive NormalForm (B : ℕ) : {α : Type u} → Expr α → α → α → APExpr B → Prop
  | leaf {α : Type u} (G : Graph α) (s t : α) (P : APTable B)
      (h : ∀ n, Length G n s t ↔ APMember P n) :
      NormalForm B (.leaf G) s t (.leaf P)
  | cart {α β : Type u} {A : Expr α} {D : Expr β} {s t : α × β} {P Q}
      (hA : NormalForm B A s.1 t.1 P) (hD : NormalForm B D s.2 t.2 Q) :
      NormalForm B (.cart A D) s t (.cart P Q)
  | tensor {α β : Type u} {A : Expr α} {D : Expr β} {s t : α × β} {P Q}
      (hA : NormalForm B A s.1 t.1 P) (hD : NormalForm B D s.2 t.2 Q) :
      NormalForm B (.tensor A D) s t (.tensor P Q)

theorem NormalForm.exact {B : ℕ} {α : Type u} {e : Expr α} {s t : α} {p : APExpr B}
    (h : NormalForm B e s t p) (n : ℕ) :
    e.feasible n s t ↔ p.feasible n := by
  induction h generalizing n with
  | leaf G s t P h => exact h n
  | cart hs ht ihs iht =>
    simp only [Expr.feasible,APExpr.feasible,ihs,iht]
  | tensor hs ht ihs iht =>
    exact and_congr (ihs n) (iht n)

theorem source_digit_CSP_threshold {B L : ℕ} (hB : 0 < B) {α : Type u}
    {e : Expr α} {s t : α} {p : APExpr B} (h : NormalForm B e s t p)
    (M : ℕ) (hM : M < B^L) :
    (∃ n ≤ M, Length e.graph n s t) ↔
      ∃ x : Digits B L, p.constraint hB x ∧ LEConstraint x (encode B hB L M) := by
  constructor
  · rintro ⟨n,hn,hw⟩
    have H : n < B^L := by omega
    let x := encode B hB L n
    have hx : value x = n := encode_value hB n H
    refine ⟨x,(p.constraint_iff hB x).2 ?_,(le_constraint_iff hB x _).2 ?_⟩
    · rw [hx,← h.exact,← Expr.length_iff_feasible]; exact hw
    · rw [hx,encode_value hB M hM]; exact hn
  · rintro ⟨x,hx,hle⟩
    refine ⟨value x,?_,?_⟩
    · have H := (le_constraint_iff hB x _).1 hle
      rwa [encode_value hB M hM] at H
    · rw [Expr.length_iff_feasible,h.exact,← p.constraint_iff hB]
      exact hx

end Factored

#print axioms Factored.leaf_constraint_iff
#print axioms Factored.le_constraint_iff
#print axioms Factored.APExpr.constraint_iff
#print axioms Factored.NormalForm.exact
#print axioms Factored.source_digit_CSP_threshold
