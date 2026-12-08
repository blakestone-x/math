import FormalSubstitution

/-! The formal branch at (x,y)=(1,1), its companion x-root, and the order-two
cancellation rule for any regular invariant in the local x-coordinate. -/
open Lean Grind
namespace A202062.LocalKernel
open A202062.GenericSeries
open A202062.FormalKernel
variable {R : Type} [Field R]
local notation "S" => Series R

private theorem c0 (n:Nat) : (0:S).cf n=0 := by
  change (const (0:R)).cf n = 0
  simp [const]

private theorem c1 (n:Nat) : (1:S).cf n = if n=0 then (1:R) else 0 := rfl

private theorem cancel_X {a b:S} (h:X*a=X*b) : a=b := by
  apply ext; intro n
  have e := congrArg (fun u:S=>u.cf (n+1)) h
  simpa only [XmulS] using e

private theorem mul_cf1 (a b:S) :
    (a*b).cf 1=a.cf 0*b.cf 1+a.cf 1*b.cf 0 := rfl

private theorem const_sub (a b:R) : const (a-b) = (const a-const b : S) := by
  rw [Ring.sub_eq_add_neg,const_add,const_neg,Ring.sub_eq_add_neg]

def localX : S := 1+X

@[simp] theorem localX0 : (localX:S).cf 0=1 := by
  simp only [localX,cf_add,c1,if_true,cf_X0,Semiring.add_zero]

@[simp] theorem localX1 : (localX:S).cf 1=1 := by
  change (1:S).cf 1+(X:S).cf 1=1
  rw [c1,if_neg (by decide : (1:Nat)≠0)]
  change (0:R)+1=1
  grind

private def tS (z:R) : S := const (1-z)
private def zS (z:R) : S := const z

private def slopeRemainder (z:R) : S :=
  zS z^2 - tS z*(tS z-zS z)+ tS z*zS z*X

private def yStep (z:R) (v:S) : S :=
  -(const z⁻¹) * (X * (tS z+slopeRemainder z*v+zS z^2*localX*v^2))

private theorem yStep_agree (z:R) (n:Nat) (a b:S) (h:Agree n a b) :
    Agree (n+1) (yStep z a) (yStep z b) := by
  unfold yStep
  exact agree_mul (agree_refl _ _) (agree_step_of_mulX (agree_add
    (agree_add (agree_refl _ _) (agree_mul (agree_refl _ _) h))
    (agree_mul (agree_refl _ _) (agree_pow h 2))))

private theorem local_expansion (z:R) (v:S) :
    A202062.KernelBoundary.K (zS z) localX (1+X*v) =
      X*(zS z*v+X*(tS z+slopeRemainder z*v+zS z^2*localX*v^2)) := by
  unfold A202062.KernelBoundary.K localX slopeRemainder tS zS
  rw [const_sub, const_one]
  grind only

private theorem local_fixed (z:R) (hz:z≠0) (v:S) :
    A202062.KernelBoundary.K (zS z) localX (1+X*v)=0 ↔ v=yStep z v := by
  have hi : zS z * (const z⁻¹:S)=1 := by unfold zS; rw [←const_mul,Field.mul_inv_cancel hz,const_one]
  rw [local_expansion]
  unfold yStep
  constructor
  · intro h
    have h' : zS z*v+X*(tS z+slopeRemainder z*v+zS z^2*localX*v^2)=0 := by
      exact cancel_X (by rwa [Semiring.mul_zero])
    clear h hz
    grind only
  · intro h
    clear hz
    grind only

/-- The local y-root over any field with z≠0, centered at x=1+u, starts
1−((1−z)/z)u². Here X is the local coordinate u, not the length marker z. -/
theorem local_y_root (z:R) (hz:z≠0) :
    ∃ y:S, y.cf 0=1 ∧ y.cf 1=0 ∧ y.cf 2= -(1-z)*z⁻¹ ∧
      A202062.KernelBoundary.K (const z) localX y=0 ∧
      ∀ y':S, y'.cf 0=1 → A202062.KernelBoundary.K (const z) localX y'=0 → y'=y := by
  obtain ⟨v,hv,hu⟩ := fixed_point (yStep z) (yStep_agree z)
  have h00 : v.cf 0=0 := by
    conv => lhs; rw [hv]
    unfold yStep
    simp only [cf_mul0,cf_X0,Semiring.mul_zero,Semiring.zero_mul]
  have h11 : v.cf 1= -(1-z)*z⁻¹ := by
    conv => lhs; rw [hv]
    unfold yStep
    simp only [mul_cf1,cf_neg,cf_const0,XmulS,cf_add,cf_mul0,cf_X0,h00,
      Semiring.pow_succ,Semiring.pow_zero,Semiring.mul_zero,Semiring.zero_mul,
      Semiring.add_zero,tS]
    grind only
  refine ⟨1+X*v, ?_, ?_, ?_, (local_fixed z hz v).2 hv, ?_⟩
  · simp only [cf_add,c1,if_true,Xmul0,Semiring.add_zero]
  · simp only [cf_add,c1,if_neg (by decide : (1:Nat)≠0),XmulS,h00,Semiring.add_zero]
  · simp only [cf_add,c1,if_neg (by decide : (2:Nat)≠0),XmulS,h11]
    grind
  · intro y' hy hky
    have he : y'=1+X*tail y' := by rw [←const_one,←hy]; exact Xtail y'
    rw [he] at hky
    exact he.trans (congrArg (fun p:S=>1+X*p) (hu _ ((local_fixed z hz _).1 hky)))

private theorem inv_constant_one (a:S) (ha:a.cf 0=1) : ∃ b:S, a*b=1 := by
  have he : a=1+X*tail a := by rw [←const_one,←ha]; exact Xtail a
  let F (b:S) := 1-X*(tail a*b)
  have hc : ∀ n f g, Agree n f g → Agree (n+1) (F f) (F g) := by
    intro n f g h
    exact agree_sub (agree_refl _ _) (agree_step_of_mulX (agree_mul (agree_refl _ _) h))
  obtain ⟨b,hb,_⟩ := fixed_point F hc
  refine ⟨b,?_⟩
  dsimp only [F] at hb
  rw [he]
  grind only

/-- At the actual local y-root, the other x-root is 1−u modulo u². This is
proved by multiplying the Vieta formula, not by making an analytic continuation. -/
theorem companion_x_root (z:R) (y:S) (hy0:y.cf 0=1) (hy1:y.cf 1=0)
    (hk:A202062.KernelBoundary.K (const z) localX y=0) :
    ∃ q:S, q.cf 0=1 ∧ q.cf 1= -1 ∧
      localX*(tS z+zS z*y)*q=y ∧ A202062.KernelBoundary.K (const z) q y=0 := by
  let a : S := localX*(tS z+zS z*y)
  have h0 : a.cf 0=1 := by
    simp only [a,cf_mul0,localX0,cf_add,tS,zS,cf_const0,hy0,Semiring.one_mul,Semiring.mul_one]
    grind
  have h1 : a.cf 1=1 := by
    simp only [a,mul_cf1,localX0,localX1,cf_add,tS,zS,hy0,hy1,
      Semiring.one_mul,Semiring.mul_one,Semiring.mul_zero,
      const,if_neg (by decide : (1:Nat)≠0),Semiring.add_zero]
    change (0:R)+(1-z+(const z*y).cf 0) = 1
    rw [cf_mul0,cf_const0,hy0,Semiring.mul_one]
    grind
  obtain ⟨b,hb⟩ := inv_constant_one a h0
  obtain ⟨v,hv⟩ := inv_constant_one (localX:S) localX0
  let q := b*y
  have hq : a*q=y := by dsimp only [q]; rw [←Semiring.mul_assoc,hb,Semiring.one_mul]
  have hq₀ : q.cf 0=1 := by
    have h := congrArg (fun v:S=>v.cf 0) hq
    dsimp only at h
    rw [cf_mul0,h0,hy0,Semiring.one_mul] at h
    exact h
  have hq₁ : q.cf 1= -1 := by
    have h := congrArg (fun v:S=>v.cf 1) hq
    dsimp only at h
    rw [mul_cf1,h0,h1,hq₀,hy1,Semiring.one_mul,Semiring.one_mul] at h
    grind
  have hcomp : (localX:S)*A202062.KernelBoundary.K (const z) q y =
      q*A202062.KernelBoundary.K (const z) localX y := by
    have he (a b:S) :
        a*A202062.KernelBoundary.K (const z) b y-b*A202062.KernelBoundary.K (const z) a y =
        (b-a)*tS z*(a*(tS z+zS z*y)*b-y) := by
      unfold A202062.KernelBoundary.K tS zS
      rw [const_sub,const_one]
      grind only
    have he' := he localX q
    change _ = _ * _ * (a*q-y) at he'
    rw [hq] at he'
    grind only
  rw [hk,Semiring.mul_zero] at hcomp
  have hK := congrArg (fun p:S=>v*p) hcomp
  dsimp only at hK
  have hvg : v*localX=1 := by rw [CommSemiring.mul_comm,hv]
  rw [←Semiring.mul_assoc,hvg,Semiring.one_mul,Semiring.mul_zero] at hK
  exact ⟨q,hq₀,hq₁,hq,hK⟩

/-- Substitution u ↦ u·b into a regular local series. -/
def localCompose (h b:S) : S := diagonal (fun n => const (h.cf n)*b^n)

private theorem localCompose_cf1 (h b:S) : (localCompose h b).cf 1=h.cf 1*b.cf 0 := by
  unfold localCompose
  rw [diagonalS,diagonal0]
  simp only [Semiring.pow_zero,Semiring.mul_one,cf_mul0,const,
    if_neg (by decide : (1:Nat)≠0)]
  grind

/-- If a regular expression is unchanged by an exchange with local linear term −u,
its nonconstant part is divisible by u². -/
theorem regular_swap_order_two (h q:S) (hq₁:q.cf 1= -1)
    (h₂:(2:R)≠0) (hinv:localCompose h (tail q)=h) :
    h.cf 1=0 ∧ ∃ g:S, h=const (h.cf 0)+X*(X*g) := by
  have e := congrArg (fun f:S=>f.cf 1) hinv
  dsimp only at e
  rw [localCompose_cf1] at e
  change h.cf 1*q.cf 1=h.cf 1 at e
  rw [hq₁] at e
  have he : (2:R)*h.cf 1=0 := by grind
  have hi := Field.mul_inv_cancel h₂
  have hz : h.cf 1=0 := by
    calc
      h.cf 1 = (2:R)⁻¹*((2:R)*h.cf 1) := by clear e he; grind only
      _ = 0 := by rw [he,Semiring.mul_zero]
  refine ⟨hz,tail (tail h),?_⟩
  have e' := Xtail (tail h)
  change tail h=const (h.cf 1)+X*tail (tail h) at e'
  rw [hz,const_zero] at e'
  have hh : tail h=X*tail (tail h) := by grind
  rw [←hh]
  exact Xtail h


/-- The nontrivial local kernel swap exists and kills the first-order term of
every regular invariant. This is the x=1 double-zero mechanism in the pole proof. -/
theorem local_invariant_double_zero (z:R) (hz:z≠0) (h₂:(2:R)≠0) (h:S)
    (hinv : ∀ (y q:S), y.cf 0=1 → y.cf 1=0 → q.cf 0=1 → q.cf 1= -1 →
      A202062.KernelBoundary.K (const z) localX y=0 →
      A202062.KernelBoundary.K (const z) q y=0 →
      localCompose h (tail q)=h) :
    h.cf 1=0 ∧ ∃ g:S, h=const (h.cf 0)+X*(X*g) := by
  obtain ⟨y,hy0,hy1,_,hyK,_⟩ := local_y_root z hz
  obtain ⟨q,hq0,hq1,_,hqK⟩ := companion_x_root z y hy0 hy1 hyK
  exact regular_swap_order_two h q hq1 h₂ (hinv y q hy0 hy1 hq0 hq1 hyK hqK)

#print axioms local_invariant_double_zero
#print axioms local_y_root
#print axioms companion_x_root
#print axioms regular_swap_order_two
end A202062.LocalKernel
