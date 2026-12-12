import FormalSubstitution
import KernelRoots

open Lean Grind
namespace A202062.FormalKernel
open A202062.GenericSeries
variable {R : Type} [CommRing R]
local notation "S" => Series R

/-- Given equality of the lower-index summands, the coefficient at the first
unmatched index comes entirely from that summand's constant term. -/
theorem diagonal_first_difference (n:Nat) (f g:Nat→S) (h:∀ i<n,f i=g i) :
    (diagonal f).cf n - (diagonal g).cf n = (f n).cf 0 - (g n).cf 0 := by
  induction n generalizing f g with
  | zero => rfl
  | succ n ih =>
    have h₀ : f 0=g 0 := h 0 (by omega)
    have hh : ∀ i<n,f (i+1)=g (i+1) := by intro i hi; exact h _ (by omega)
    have e := ih (fun i=>f (i+1)) (fun i=>g (i+1)) hh
    simp only [diagonalS,h₀]
    grind only

/-- A lower-prefix peeling rule for any coefficient-evaluation model. To apply it
to polynomials, prove that constant evaluation on all parameters implies a constant
polynomial, and that the evaluation on series has the stated augmentation property. -/
theorem diagonal_principle (p:Nat→S→S) (v:Nat→R→R) (left right:R→S)
    (lc:∀ y, (left y).cf 0=y) (rc:∀ y, (right y).cf 0=1)
    (test:R→Prop)
    (compat:∀ n x, (p n x).cf 0=v n (x.cf 0))
    (separates:∀ n, (∀ y,test y→v n y=v n 1) → ∀ x, p n x=const (v n 1))
    (invariance:∀ y,test y→diagonal (fun i=>p i (left y))=diagonal (fun i=>p i (right y))) :
    ∀ n x, p n x=const (v n 1) := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    apply separates n
    intro y hy
    have h := invariance y hy
    have e := diagonal_first_difference n (fun i=>p i (left y)) (fun i=>p i (right y))
      (by intro i hi; dsimp only; rw [ih i hi,ih i hi])
    have e₀ := congrArg (fun x:S=>x.cf n) h
    dsimp only at e e₀
    simp only [compat,lc,rc,e₀] at e
    grind only

#print axioms diagonal_principle


/-- Coefficients are in increasing order, so evaluation uses low-to-high Horner form. -/
def horner [CommRing B] (f : A→B) (x : B) : List A → B
  | [] => 0
  | a :: p => f a+x*horner f x p

section Horner
variable {R : Type} [Field R]

/-- The quotient by X−a from synthetic division (with the remainder left out). -/
def synthetic (a:R) : List R → List R
  | [] => []
  | [_] => []
  | _::b::p => horner id a (b::p) :: synthetic a (b::p)

theorem synthetic_identity (a x:R) (p:List R) :
    horner id x p = horner id a p+(x-a)*horner id x (synthetic a p) := by
  induction p with
  | nil => simp [horner,synthetic]; grind
  | cons b p ih =>
    cases p with
    | nil => simp [horner,synthetic]; grind
    | cons c p =>
      rw [synthetic]
      change b + x * horner id x (c :: p) =
          b + a * horner id a (c :: p) +
          (x-a)*(horner id a (c :: p)+x*horner id x (synthetic a (c :: p)))
      grind only

private def Proper : List R → Prop
  | [] => False
  | [a] => a ≠ 0
  | _::b::p => Proper (b::p)

private theorem synth_proper (a b c:R) (p:List R) (h:Proper (b::c::p)) :
    Proper (synthetic a (b::c::p)) := by
  induction p generalizing b c with
  | nil =>
    change horner id a [c] ≠ 0
    simp only [horner,id_eq,Semiring.mul_zero,Semiring.add_zero]
    exact h
  | cons d p ih =>
    change Proper (horner id a (d::p) :: synthetic a (d::p))
    exact ih c d h

private theorem synth_short (a:R) (p:List R) : (synthetic a p).length = p.length-1 := by
  induction p with
  | nil => rfl
  | cons b p ih =>
    cases p with
    | nil => rfl
    | cons c p =>
      rw [synthetic]
      simp only [List.length_cons] at *
      omega

private theorem mul_cancel_field {a b:R} (ha:a≠0) (h:a*b=0) : b=0 := by
  have hi := Field.mul_inv_cancel ha
  calc
    b = a⁻¹*(a*b) := by clear h; grind
    _ = 0 := by rw [h,Semiring.mul_zero]

/-- A nonzero polynomial cannot vanish on an entire tail of any injectively indexed sample. -/
private theorem some_nonroot_after (sample:Nat→R) (hi:∀ m n, sample m=sample n → m=n)
    (p:List R) (hp:Proper p) (N:Nat) :
    ∃ k, N≤k ∧ horner id (sample k) p ≠ 0 := by
  induction h:p.length using Nat.strongRecOn generalizing p N with
  | ind n ih =>
    cases p with
    | nil => contradiction
    | cons b p =>
      cases p with
      | nil =>
        refine ⟨N, by omega, ?_⟩
        simpa only [horner,id_eq,Semiring.mul_zero,Semiring.add_zero] using hp
      | cons c p =>
        by_cases hz : horner id (sample N) (b::c::p)=0
        · let q := synthetic (sample N) (b::c::p)
          have hlen : q.length<n := by
            dsimp only [q]
            rw [synth_short, ←h]
            simp
          obtain ⟨k,hk,hq⟩ := ih q.length hlen q (synth_proper (sample N) b c p hp) (N+1) rfl
          refine ⟨k,by omega,?_⟩
          intro he
          rw [synthetic_identity (sample N),hz] at he
          have hn : sample k - sample N ≠ 0 := by
            intro hs
            have h' : sample k = sample N := by grind
            have := hi k N h'
            omega
          have hm : (sample k - sample N)*horner id (sample k) q=0 := by
            exact Eq.trans (by grind only) he
          exact hq (mul_cancel_field hn hm)
        · exact ⟨N,by omega,hz⟩

open Classical in
private noncomputable def trim : List R → List R
  | [] => []
  | a :: p =>
    match trim p with
    | [] => if a=0 then [] else [a]
    | b::q => a::b::q

private theorem trim_property (p:List R) : trim p=[] ∨ Proper (trim p) := by
  induction p with
  | nil => exact Or.inl rfl
  | cons a p ih =>
    rw [trim]
    cases he : trim p with
    | nil =>
      by_cases ha:a=0
      · simp [ha]
      · exact Or.inr (by rw [if_neg ha]; exact ha)
    | cons b q =>
      rw [he] at ih
      change a::b::q=[] ∨ Proper (b::q)
      exact Or.inr (ih.resolve_left (by simp))

private theorem horner_trim {B:Type} [CommRing B] (f:R→B) (h₀:f 0=0) (x:B) (p:List R) :
    horner f x (trim p)=horner f x p := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    rw [trim]
    cases he : trim p with
    | nil =>
      rw [he,horner] at ih
      simp only [horner,←ih,Semiring.mul_zero,Semiring.add_zero]
      by_cases ha:a=0
      · rw [ha,if_pos rfl,horner,h₀]
      · rw [if_neg ha]
        simp [horner,Semiring.mul_zero,Semiring.add_zero]
    | cons b q =>
      rw [he] at ih
      change f a + x*horner f x (b::q)=f a+x*horner f x p
      rw [ih]

/-- The zero polynomial follows from vanishing on the cofinite rational sample y≠0,1.
The conclusion is evaluation at *any* series, not just at constant series. -/
theorem rat_horner_zero (p:List Rat) (h:∀ y:Rat,y≠0→y≠1→horner id y p=0) :
    ∀ x:Series Rat, horner const x p=0 := by
  have hz : trim p=[] := by
    rcases trim_property p with h'|hn
    · exact h'
    · obtain ⟨k,hk,he⟩ := some_nonroot_after (fun k:Nat => (k:Rat)) (fun _ _ h=>Rat.natCast_inj.mp h)
        (trim p) hn 2
      rw [horner_trim id rfl] at he
      have h0 : (k:Rat) ≠ 0 := by
        intro h₀
        have he : k=(0:Nat) := Rat.natCast_inj.mp h₀
        omega
      have h1 : (k:Rat) ≠ 1 := by
        intro h₁
        have he : k=(1:Nat) := Rat.natCast_inj.mp h₁
        omega
      exact False.elim (he (h _ h0 h1))
  intro x
  rw [←horner_trim const const_zero x p,hz]
  rfl

private def subtractConst (c:R) : List R→List R
  | [] => [-c]
  | a::p => (a-c)::p

private theorem horner_subtractConst (c x:R) (p:List R) :
    horner id x (subtractConst c p)=horner id x p-c := by
  cases p <;> simp only [subtractConst,horner,id_eq] <;> grind

private theorem horner_subtractConst_series (c:Rat) (x:Series Rat) (p:List Rat) :
    horner const x (subtractConst c p)=horner const x p-const c := by
  have hsub (a b:Rat) : const (a-b)= (const a-const b : Series Rat) := by
    rw [Ring.sub_eq_add_neg,const_add,const_neg,Ring.sub_eq_add_neg]
  cases p <;> simp only [subtractConst,horner,const_neg,hsub] <;> grind

/-- Polynomial coefficients that evaluate constantly on y≠0,1 are constant
as polynomial functions, including on arbitrary formal series arguments. -/
theorem rat_horner_constant (p:List Rat)
    (h:∀ y:Rat,y≠0→y≠1→horner id y p=horner id 1 p) :
    ∀ x:Series Rat, horner const x p=const (horner id 1 p) := by
  intro x
  have hz := rat_horner_zero (subtractConst (horner id 1 p) p) (by
    intro y h0 h1
    rw [horner_subtractConst,h y h0 h1]
    grind) x
  rw [horner_subtractConst_series] at hz
  grind

theorem horner_cf_zero (x:Series R) (p:List R) :
    (horner const x p).cf 0=horner id (x.cf 0) p := by
  induction p with
  | nil => rfl
  | cons a p ih => simp only [horner,id_eq,cf_add,cf_const0,cf_mul0,ih]

end Horner

/-- Concrete kernel invariant-constancy criterion over rational polynomial coefficients.
No polynomial separation hypothesis remains. -/
theorem rational_polynomial_diagonal_constancy (p:Nat→List Rat) (l r:Rat→Series Rat)
    (hl:∀ y, (l y).cf 0=y) (hr:∀ y, (r y).cf 0=1)
    (h:∀ y:Rat,y≠0→y≠1→diagonal (fun i=>horner const (l y) (p i))=
                            diagonal (fun i=>horner const (r y) (p i))) :
    ∀ n (x:Series Rat), horner const x (p n)=const (horner id 1 (p n)) := by
  refine diagonal_principle (fun i x => horner const x (p i)) (fun i y=>horner id y (p i))
    l r hl hr (fun y=>y≠0 ∧ y≠1) (fun n x=>horner_cf_zero x (p n)) ?_ ?_
  · intro n hn
    exact rat_horner_constant (p n) (fun y h0 h1=>hn y ⟨h0,h1⟩)
  · intro y hy
    exact h y hy.1 hy.2


private theorem diagonal_constants (f:Nat→Rat) : diagonal (fun i=>const (f i)) = ⟨f⟩ := by
  apply ext
  intro n
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [diagonalS, show (const (f 0)).cf (n+1)=0 by simp [const]]
    have h := ih (fun i=>f (i+1))
    change (diagonal (fun i=>const (f (i+1)))).cf n=f (n+1) at h
    rw [h, Semiring.add_comm, Semiring.add_zero]

/-- The manuscript's constant-in-x principle in the genuine formal kernel:
a Laurent invariant can be shifted by a fixed power of z to have the input form
of ordinary series with polynomial coefficients. -/
theorem kernel_pair_polynomial_constancy (p:Nat→List Rat)
    (h:∀ (y:Rat) (l r:Series Rat), y≠0 → y≠1 → l.cf 0=y → r.cf 0=1 →
      A202062.KernelBoundary.K X l (const y)=0 →
      A202062.KernelBoundary.K X r (const y)=0 →
      diagonal (fun i=>horner const l (p i))=diagonal (fun i=>horner const r (p i))) :
    ∀ x:Series Rat, diagonal (fun i=>horner const x (p i))=⟨fun n=>horner id 1 (p n)⟩ := by
  classical
  have hl' (y:Rat) (hy:y≠1) := kernel_root y y (Or.inr rfl) hy
  have hr' (y:Rat) (hy:y≠1) := kernel_root 1 y (Or.inl rfl) hy
  let l (y:Rat) : Series Rat := if hy:y≠1 then Classical.choose (hl' y hy) else const y
  let r (y:Rat) : Series Rat := if hy:y≠1 then Classical.choose (hr' y hy) else const 1
  have hc₁ (y:Rat) : (l y).cf 0=y := by
    by_cases hy:y≠1
    · simp only [l, dif_pos hy]
      exact (Classical.choose_spec (hl' y hy)).1
    · simp only [l,dif_neg hy,cf_const0]
  have hc₂ (y:Rat) : (r y).cf 0=1 := by
    by_cases hy:y≠1
    · simp only [r, dif_pos hy]
      exact (Classical.choose_spec (hr' y hy)).1
    · simp only [r,dif_neg hy,cf_const0]
  have hi (y:Rat) (hy₀:y≠0) (hy₁:y≠1) := h y (l y) (r y) hy₀ hy₁ (hc₁ y) (hc₂ y)
    (by simpa only [l,dif_pos hy₁] using (Classical.choose_spec (hl' y hy₁)).2.1)
    (by simpa only [r,dif_pos hy₁] using (Classical.choose_spec (hr' y hy₁)).2.1)
  intro x
  have e := rational_polynomial_diagonal_constancy p l r hc₁ hc₂ hi
  rw [show (fun n=>horner const x (p n))=(fun n=>const (horner id 1 (p n))) from funext (fun n=>e n x)]
  exact diagonal_constants _

#print axioms kernel_pair_polynomial_constancy
#print axioms rat_horner_constant
#print axioms rational_polynomial_diagonal_constancy
end A202062.FormalKernel
