import AlgebraicBranch
import CubicTransform
open Lean Grind
namespace A202062.Power
open A202062.Scalar
set_option maxRecDepth 16000
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false
theorem cancel_nonzero {a b:S} (h0:a.cf 0≠0)(h:a*b=0):b=0 := by
 apply ext; intro n; change b.cf n=(const 0).cf n; simp only [const,ite_self]
 induction n using Nat.strongRecOn with
 | ind n ih =>
   have e := congrArg (fun v:S=>v.cf n) h
   change conv a b n=(const 0).cf n at e
   simp only [const,ite_self] at e
   cases n with
   | zero => rw [c0] at e; exact (Int.mul_eq_zero.mp e).resolve_left h0
   | succ n =>
     rw [cS,vanish (tail a) b n (by intro k hk; apply ih; omega),Int.add_zero] at e
     exact (Int.mul_eq_zero.mp e).resolve_left h0
theorem cancel_X {a:S}(h:X*a=0) : a=0 := by
 apply ext; intro n
 have e:=congrArg (fun v:S=>v.cf (n+1)) h
 change (X*a).cf (n+1)=(0:S).cf (n+1) at e
 rw [XmulS] at e
 exact e.trans (by change (const 0).cf (n+1)=(const 0).cf n; simp [const])

def targetY (a:S):S := 2*(1-X)^2*paperY X a
def targetC (v:S):S :=
 v^3-3*paperD X*(1-X)^4*v-2*paperQ X*(1-X)^6
private theorem wroot {w:S}(hw:Cubic.P X w=0):targetC (Cubic.M X w)=0 :=
 Cubic.cubic_transform X w hw
private theorem groot {a:S}(ha:curve X a=0):targetC (targetY a)=0 := by
 have h:=depressed_curve_identity X a
 rw [ha] at h
 unfold targetC targetY
 grind only
private theorem M0 {w:S}(h:w.cf 0=0):(Cubic.M X w).cf 0=2 := by
 unfold Cubic.M
 simp only [cf_add,cf_sub,cf_mul0,cf_pow0,X0,h]
 simp; rfl
private theorem T0 (a:S):(targetY a).cf 0=2 := by
 unfold targetY paperY
 simp only [cf_add,cf_sub,cf_mul0,cf_pow0,X0]
 simp; rfl
private theorem pd0:(paperD X).cf 0=1:=by
 unfold paperD
 simp only [cf_add,cf_sub,cf_mul0,cf_pow0,X0]
 simp; rfl

/-- The transform sends every auxiliary solution with zero constant term to
the distinguished target branch. The other two target roots at X=0 are not used. -/
theorem regular_transform {w:S}(hw:Cubic.P X w=0)(h0:w.cf 0=0):
 Cubic.M X w = targetY algebraicBranch := by
 let u:=Cubic.M X w
 let v:=targetY algebraicBranch
 have hu:targetC u=0:=wroot hw
 have hv:targetC v=0:=groot algebraicBranch_curve
 have h:(u^2+u*v+v^2-3*paperD X*(1-X)^4)*(u-v)=0 := by
   unfold targetC at hu hv; grind only
 have h0u:u.cf 0=2:=M0 h0
 have h0v:v.cf 0=2:=T0 _
 have hh:(u^2+u*v+v^2-3*paperD X*(1-X)^4).cf 0≠0 := by
   simp only [cf_add,cf_sub,cf_mul0,cf_pow0,pd0,X0,h0u,h0v]
   decide
 have hz:=cancel_nonzero hh h
 change u=v
 grind only
theorem target_injective {a b:S} (h:targetY a=targetY b):a=b := by
 unfold targetY paperY at h
 have e:(24*(1-X)^3)*(X*(X*(X*(a-b))))=0:=by grind only
 have hc:(24*(1-X)^3).cf 0≠0 := by
   simp only [cf_mul0,cf_pow0,cf_sub,X0]; decide
 have e':=cancel_X (cancel_X (cancel_X (cancel_nonzero hc e)))
 grind only
/-- To identify an actual counting series, it suffices to derive its explicit
transform value at a zero-constant solution of the auxiliary cubic. -/
theorem transform_iff {w:S}(hw:Cubic.P X w=0)(h0:w.cf 0=0)(a:S):
 Cubic.M X w = targetY a ↔ curve X a=0 := by
 rw [regular_transform hw h0]
 constructor
 · intro h
   rw [← target_injective h]; exact algebraicBranch_curve
 · intro h; rw [unique_branch h]
/-! Construction of the zero-constant auxiliary root. Write w=X*v.
After canceling X from P(X,X*v), the equation is again guarded. -/
def psi {R:Type} [CommRing R] (z v:R):R :=
 -z*v^3 + (2+z-2*z^2)*v^2 + (2-2*z+2*z^2-z^3)*v + (-4+6*z-4*z^2+z^3)
theorem auxiliary_guard {R:Type} [CommRing R] (z v:R):
 Cubic.P z (z*v)=z*(v-1-z*psi z v) := by unfold Cubic.P psi; grind only
def auxStep (v:S):S:=1+X*psi X v
theorem auxStep_agree {n:Nat}{a b:S}(h:Agree n a b):Agree (n+1) (auxStep a) (auxStep b) := by
 have hp: Agree n (psi X a) (psi X b) := by
   unfold psi
   repeat' first | exact h | exact agree_refl _ _ | apply agree_add | apply agree_mul | apply agree_pow
 intro k hk
 cases k with
 | zero => simp [auxStep,cf_add]
 | succ k => simp only [auxStep,cf_add,XmulS,hp k (by omega)]
def ai : Nat→S
| 0 => 0
| n+1 => auxStep (ai n)
private theorem ai_adj (n:Nat):Agree n (ai n) (ai (n+1)) := by
 induction n with
 | zero => intro k h; omega
 | succ n ih => exact auxStep_agree ih
private theorem ai_agree {n m:Nat}(h:n≤m):Agree n (ai n) (ai m) := by
 induction m with
 | zero =>
   have e:n=0:=by omega
   rw [e]; exact agree_refl _ _
 | succ m ih =>
   by_cases e:n≤m
   · intro k hk; exact (ih e k hk).trans (ai_adj m k (by omega))
   · have he:n=m+1:=by omega
     rw [he]; exact agree_refl _ _
def auxSlope:S:=⟨fun n=>(ai (n+1)).cf n⟩
theorem auxSlope_fixed : auxSlope=auxStep auxSlope := by
 apply ext; intro n
 have he: Agree n auxSlope (ai n):=by
   intro k hk; exact ai_agree (show k+1≤n by omega) k (by omega)
 exact (auxStep_agree he n (by omega)).symm
theorem auxSlope_unique (a:S)(e:a=auxStep a):a=auxSlope := by
 have h (n:Nat):Agree n a (ai n) := by
   induction n with
   | zero => intro k hk; omega
   | succ n ih => exact e ▸ auxStep_agree ih
 apply ext; intro n; exact h (n+1) n (by omega)
def auxiliaryRoot:S := X*auxSlope
theorem auxiliaryRoot_zero : auxiliaryRoot.cf 0=0 := Xmul0 _
theorem auxiliaryRoot_eqn : Cubic.P X auxiliaryRoot=0 := by
 unfold auxiliaryRoot
 rw [auxiliary_guard]
 have e:=auxSlope_fixed
 unfold auxStep at e
 grind only
theorem auxiliaryRoot_unique {w:S}(hw:Cubic.P X w=0)(h0:w.cf 0=0):w=auxiliaryRoot := by
 have ew:w=X*tail w:=by
   apply ext; intro k; cases k with
   | zero => rw [h0,Xmul0]
   | succ n => rw [XmulS]; rfl
 rw [ew,auxiliary_guard] at hw
 have h:=cancel_X hw
 have e:tail w=auxStep (tail w):=by unfold auxStep; grind only
 exact ew.trans (congrArg (fun v:S=>X*v) (auxSlope_unique _ e))

/-- The only remaining ingredient on the counting side is to derive this
explicit transform equation. All branch, regularity and extraction claims on
the scalar side have now been discharged over ℤ[[X]]. -/
theorem exact_transform_characterization (a:S):
 Cubic.M X auxiliaryRoot=targetY a ↔
  (∀ n, A202062.recurrence a.cf n=0) ∧ (List.range 5).map a.cf=[1,1,2,5,15] :=
 (transform_iff auxiliaryRoot_eqn auxiliaryRoot_zero a).trans (exact_characterization a)

end A202062.Power
#print axioms A202062.Power.exact_transform_characterization
#print axioms A202062.Power.auxiliaryRoot_unique
#print axioms A202062.Power.transform_iff
