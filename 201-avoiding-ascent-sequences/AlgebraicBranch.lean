import CubicRecurrence
/-! A constructive regular branch over ℤ[[X]], with a complete characterization by the scalar recurrence and five initial coefficients. No identification with enumerated combinatorial objects is assumed or asserted. -/
open Lean Grind
namespace A202062.Power
open A202062.Scalar
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000
def phi {R:Type} [CommRing R] (z g:R) : R :=
 -(z*(z*(z*(z*(z*(-4*z-335)+1419)-2082)+1249)-272)+27)
 -(z*(z*(z*(z*(z*(z*(z+148)+226)-1952)+2819)-1512)+298)-28)*g
 -z^2*(z*(z*(z*(z*(-16*z-400)+1136)-1008)+272)+16)*g^2
 -z^5*(z*(64*z-128)+64)*g^3
theorem guarded_identity {R:Type} [CommRing R] (z g:R) :
 curve z g = g - 1 - z*phi z g := by
 unfold curve phi; grind only
def step (a:S):S := 1 + X * phi X a
theorem zero_iff (a:S): curve X a=0 ↔ a=step a := by
 rw [guarded_identity]; unfold step; constructor <;> intro h <;> grind only

/-- Equality modulo X^n, expressed without division. -/
def Agree (n:Nat)(a b:S):Prop := ∀ i, i<n → a.cf i = b.cf i
theorem agree_refl (n:Nat)(a:S):Agree n a a := by intro _ _; rfl
theorem agree_down {m n:Nat}{a b:S}(h:Agree n a b)(hk:m≤n):Agree m a b := by
 intro i hi; exact h i (by omega)
theorem agree_conv (a b c d:S)(k:Nat)(u:Agree (k+1) a b)(v:Agree (k+1) c d):
 conv a c k=conv b d k := by
 induction k generalizing a b c d with
 | zero => rw [c0,c0,u 0 (by decide),v 0 (by decide)]
 | succ k ih =>
   rw [cS,cS,u 0 (by omega), v (k+1) (by omega)]
   rw [ih (tail a) (tail b) c d (by intro i hi; apply u (i+1); omega) (agree_down v (by omega))]
theorem agree_mul {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a*c) (b*d) := by
 intro k hk; exact agree_conv _ _ _ _ k (agree_down u (by omega)) (agree_down v (by omega))
theorem agree_add {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a+c) (b+d) := by
 intro k hk; simp only [cf_add,u k hk,v k hk]
theorem agree_sub {n:Nat}{a b c d:S}(u:Agree n a b)(v:Agree n c d):Agree n (a-c) (b-d) := by
 intro k hk; simp only [cf_sub,u k hk,v k hk]
theorem agree_pow {n:Nat}{a b:S}(u:Agree n a b)(j:Nat):Agree n (a^j) (b^j) := by
 induction j with
 | zero => rw [Semiring.pow_zero,Semiring.pow_zero]; exact agree_refl _ _
 | succ j ih => rw [Semiring.pow_succ,Semiring.pow_succ]; exact agree_mul ih u

theorem phi_agree {n:Nat}{a b:S}(u:Agree n a b):Agree n (phi X a) (phi X b) := by
 unfold phi
 repeat' first | exact u | exact agree_refl _ _ | apply agree_sub | apply agree_mul | apply agree_pow

theorem step_agree {n:Nat}{a b:S}(h:Agree n a b):Agree (n+1) (step a) (step b) := by
 intro k hk
 cases k with
 | zero => simp [step,cf_add]
 | succ k => simp only [step,cf_add,XmulS,phi_agree h k (by omega)]

def iterate : Nat→S
| 0 => 0
| n+1 => step (iterate n)
theorem adjacent (n:Nat):Agree n (iterate n) (iterate (n+1)) := by
 induction n with
 | zero => intro k h; omega
 | succ n ih => exact step_agree ih
theorem iterate_agree {n m:Nat}(h:n≤m) : Agree n (iterate n) (iterate m) := by
 induction m with
 | zero =>
   have e : n=0 := by omega
   rw [e]; exact agree_refl _ _
 | succ m ih =>
   by_cases h':n≤m
   · intro k hk; exact (ih h' k hk).trans (adjacent m k (by omega))
   · have e : n=m+1 := by omega
     rw [e]; exact agree_refl _ _
def algebraicBranch : S := ⟨fun n=>(iterate (n+1)).cf n⟩
theorem branch_agree (n:Nat):Agree n algebraicBranch (iterate n) := by
 intro k hk
 exact iterate_agree (show k+1≤n by omega) k (by omega)
theorem algebraicBranch_curve : curve X algebraicBranch=0 := by
 apply (zero_iff _).mpr; apply ext; intro n
 exact (step_agree (branch_agree n) n (by omega)).symm

theorem unique_branch {a:S}(ha:curve X a=0) : a=algebraicBranch := by
 have e := (zero_iff a).mp ha
 have h (n:Nat):Agree n a (iterate n) := by
   induction n with
   | zero => intro k hk; omega
   | succ n ih =>
     exact e ▸ step_agree ih
 apply ext; intro n
 exact h (n+1) n (by omega)
theorem algebraic_recurrence (n:Nat): A202062.recurrence algebraicBranch.cf n=0 :=
 cubic_implies_recurrence _ algebraicBranch_curve n
theorem initials : (List.range 5).map algebraicBranch.cf = [1,1,2,5,15] := by decide

/-- The primitive cubic and the all-index recurrence with its five initials
are equivalent in the actual integer coefficient ring. -/
theorem exact_characterization (a:S) :
    curve X a=0 ↔ (∀ n, A202062.recurrence a.cf n=0) ∧
        (List.range 5).map a.cf = [1,1,2,5,15] := by
 constructor
 · intro h
   rw [unique_branch h]
   exact ⟨algebraic_recurrence,initials⟩
 · rintro ⟨hr,hi⟩
   have e := hi.trans initials.symm
   change [a.cf 0,a.cf 1,a.cf 2,a.cf 3,a.cf 4] =
          [algebraicBranch.cf 0,algebraicBranch.cf 1,algebraicBranch.cf 2,
           algebraicBranch.cf 3,algebraicBranch.cf 4] at e
   simp only [List.cons.injEq, and_true] at e
   obtain ⟨e0,e1,e2,e3,e4⟩ := e
   have he := A202062.unique_from_five a.cf algebraicBranch.cf hr algebraic_recurrence (by
     intro k hk
     have he : k=0 ∨ k=1 ∨ k=2 ∨ k=3 ∨ k=4 := by omega
     rcases he with h|h|h|h|h <;> subst k <;> assumption)
   have e' : a=algebraicBranch := ext (fun n=>congrFun he n)
   rw [e']; exact algebraicBranch_curve
end A202062.Power
#print axioms A202062.Power.exact_characterization
#print axioms A202062.Power.unique_branch
#print axioms A202062.Power.algebraic_recurrence
