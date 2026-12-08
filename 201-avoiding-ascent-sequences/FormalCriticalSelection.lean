import GenericSeries

/-! A formal replacement for the local Rouché step: critical-point lifting and
a unit-derivative test on the square identity. -/
open Lean Grind
namespace A202062.FormalCritical
open A202062.GenericSeries
variable {R : Type} [Field R]
local notation "S" => Series R

private theorem cfzero (n:Nat) : (0:S).cf n=0 := by change (const (0:R)).cf n=0; simp [const]

private theorem factor_X {v:S} (h:X*v=0) : v=0 := by
  apply ext; intro n
  have he := congrArg (fun p:S=>p.cf (n+1)) h
  simpa only [XmulS,cfzero] using he

private theorem field_cancel {a b:R} (ha:a≠0) (h:a*b=0) : b=0 := by
  have hi := Field.mul_inv_cancel ha
  calc
    b = a⁻¹*(a*b) := by clear h; grind
    _ = 0 := by rw [h, Semiring.mul_zero]

private theorem cancel_unit {a b:S} (ha:a.cf 0≠0) (h:a*b=0) : b=0 := by
  apply ext
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have e := congrArg (fun v:S=>v.cf n) h
    change conv a b n=(0:S).cf n at e
    rw [cfzero] at e ⊢
    apply field_cancel ha
    cases n with
    | zero => exact e
    | succ n =>
      rw [cS,vanish (tail a) b n (by intro k hk; simpa only [cfzero] using ih k (by omega)),
        Semiring.add_zero] at e
      exact e

/-- Hensel lifts the two simple roots of the normalized derivative: use a=1 and a=−1.
The supplied remainder is required only to preserve agreement of coefficient prefixes. -/
theorem lift_scaled_critical (a:R) (ha : a^2=1) (hsimple : (8:R)*a≠0)
    (rem : S→S) (hrem : ∀ n f g, Agree n f g → Agree n (rem f) (rem g)) :
    ∃ s:S, s.cf 0=a ∧ (4:S)-(4:S)*s^2+X*rem s=0 ∧
      ∀ u:S, u.cf 0=a → (4:S)-(4:S)*u^2+X*rem u=0 → u=s := by
  let a₀ : S := const a
  let d : S := const ((8:R)*a)
  let e : S := const (((8:R)*a)⁻¹)
  have hde : d*e=1 := by dsimp only [d,e]; rw [←const_mul,Field.mul_inv_cancel hsimple,const_one]
  have hda : d=8*a₀ := by
    dsimp only [d,a₀]
    rw [const_mul]
    rfl
  have haa : a₀^2=1 := by
    dsimp only [a₀]
    rw [Semiring.pow_succ,Semiring.pow_one,←const_mul]
    have ha' : a*a=1 := by simpa only [Semiring.pow_succ,Semiring.pow_zero,Semiring.one_mul] using ha
    rw [ha',const_one]
  let F (v:S) : S := e*(-4*X*v^2+rem (a₀+X*v))
  have Fcon (n:Nat) (b c:S) (h:Agree n b c) : Agree (n+1) (F b) (F c) := by
    have H := agree_step_of_mulX (agree_pow h 2)
    have H' := agree_step_of_mulX h
    have HX : (-4:S)*X*b^2 = (-4:S)*(X*b^2) := Semiring.mul_assoc ..
    have HY : (-4:S)*X*c^2 = (-4:S)*(X*c^2) := Semiring.mul_assoc ..
    dsimp only [F]
    rw [HX,HY]
    exact agree_mul (agree_refl _ _) (agree_add (agree_mul (agree_refl _ _) H)
      (hrem _ _ _ (agree_add (agree_refl _ _) H')))
  have equivalence (v:S) : (4:S)-4*(a₀+X*v)^2+X*rem (a₀+X*v)=0 ↔ v=F v := by
    have he : (4:S)-4*(a₀+X*v)^2+X*rem (a₀+X*v) =
        X*(-d*v+(-4*X*v^2+rem (a₀+X*v))) := by
      rw [hda]
      clear hde hsimple
      grind only
    rw [he]
    constructor
    · intro h
      have h0 := factor_X h
      dsimp only [F]
      clear h he
      grind only
    · intro h
      dsimp only [F] at h
      clear he
      grind only
  obtain ⟨v,hv,hu⟩ := fixed_point F Fcon
  refine ⟨a₀+X*v, by change (const a+X*v).cf 0=a; rw [cf_add,cf_const0,Xmul0,Semiring.add_zero],
    (equivalence v).2 hv,?_⟩
  intro b hb hk
  have he : b = a₀+X*tail b := by dsimp [a₀]; rw [←hb]; exact Xtail b
  rw [he] at hk
  rw [he,hu _ ((equivalence _).1 hk)]

/-- At a critical point, an exact square identity and its derivative force the
squared series itself to vanish when its derivative has nonzero constant coefficient.
In the application the derivative starts at −8, as the critical-point variable is s=±1. -/
theorem critical_square_selection (J b C Q dJ dQ : S)
    (hSq : Q^2=(J-b)^2-C)
    (hDer : 2*Q*dQ=2*(J-b)*dJ)
    (hCrit : dJ=0) (h2 : (2:R)≠0) (hUnit : dQ.cf 0≠0) :
    Q=0 ∧ (J-b)^2=C := by
  have hu : ((2:S)*dQ).cf 0≠0 := by
    rw [cf_mul0]
    change (2:R)*dQ.cf 0 ≠ 0
    exact fun h=>hUnit (field_cancel h2 h)
  have hz : ((2:S)*dQ)*Q=0 := by rw [hCrit] at hDer; grind only
  have he := cancel_unit hu hz
  rw [he] at hSq
  exact ⟨he, by grind only⟩

#print axioms lift_scaled_critical
#print axioms critical_square_selection

end A202062.FormalCritical
