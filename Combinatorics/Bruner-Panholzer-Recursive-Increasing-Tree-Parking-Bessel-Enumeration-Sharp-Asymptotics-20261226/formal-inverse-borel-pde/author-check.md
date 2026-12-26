# ParkingBessel author direct Lean elaboration PASS (2026-12-26 UTC)

Exact source frozen source 19514 B SHA256 2503b02b976944e2a1f0faf31dd2afc2f393020902bef5043ba3fbac01100f99. Same stem -Check-20261226.lean 2442 B SHA256 48fb30f7bcc80638298226e2be8dff79dd8a4093cc480e3f8ea8f1759e23b9aa. Same stem -Build-20261226.sh 1642 B SHA256 17099e135e38278e2d960c5085969333622e2237ef6f26a5269bf27891c0a09e.

Substantial formal core of the exact recursive parking manuscript frozen source Actual nested Mathlib power series over any char-zero field K with x:K (e.g. rational functions in an indeterminate x), inner variable u and outer variable w/z. Formal series b_j=coeff j a⁻¹*x^j; B and derivative generating series S with actual coefficients; shift u∂wS=S−B; reciprocal initial product with rescaled weights; explicit exponential e^(−w), H differential and u=0 projection; primitive Z of e^(−w)B with zero constant and first coefficient1; actual compositional inverse W by Mathlib substInv and chain-rule derivative product; G=H(W), projected G0, constant 1; exact transformed nonlinear equation uG_z G0=(1−u)G−A G0 as formal series. Coefficient-strong-induction uniqueness of arbitrary formal-series solutions of this cross-multiplied equation, including actual cancellation of u and n+1, and final ∃! theorem. G0 has unit constant as required by manuscript. Exponential input reciprocal equals e^(−x), Bessel J0 coefficients and Bessel J1 formal primitive exact; actual overflow operator coefficients and u multiplication identity, not merely numerical examples. No formal claim for combinatorial enumeration-to-DE bridge, logarithm transform from combinatorial F, Lagrange coefficient extraction, or occupation diagonal / analytic Bessel special-function identity. This is an exact transformed formal differential-equation solution, not a full formal proof of original parking problem.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a source direct elaboration EXIT0 twice no warnings (only unused-section-variable linter disabled; no other diagnostics suppressed). 31 theorem reports exactly [propext, Classical.choice, Quot.sound], no sorryAx. Root fresh wrapper pending, no immutable public replay yet. No GitHub writes. Actual direct signature/axiom output from second EXIT0 6.258689253s:

```
'ParkingBessel.inner_coeff_S' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.S_shift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.S_project' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.S_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.A_mul_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.E_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.derivative_E' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.derivative_lift' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.H_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.H_project' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.H_differential' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.derivative_primitive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Z_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Z_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.B_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Z_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.W_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.inverse_Z_W' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.W_derivative_product' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.G_project' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.G_initial' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.G_satisfies_transformed_PDE' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.PDE_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.arrivalExp_inv' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Bessel_coeff' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Bessel_primitive_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.Bessel_primitive_derivative' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.overflow_coeff_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.overflow_coeff_succ' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.overflow_mul_X' depends on axioms: [propext, Classical.choice, Quot.sound]
'ParkingBessel.unique_inverse_Borel_solution' depends on axioms: [propext, Classical.choice, Quot.sound]
ParkingBessel.inner_coeff_S.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (n j : ℕ) :
  (coeff j) ((coeff n) (ParkingBessel.S a x)) = ParkingBessel.b a x (n + j) / ↑n.factorial
ParkingBessel.S_shift.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) (ParkingBessel.S a x) =
    ParkingBessel.S a x - ParkingBessel.liftP (ParkingBessel.B a x)
ParkingBessel.S_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  ParkingBessel.project (ParkingBessel.S a x) = ParkingBessel.B a x
ParkingBessel.S_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  constantCoeff (ParkingBessel.S a x) = (rescale x) a⁻¹
ParkingBessel.A_mul_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  ParkingBessel.A a x * constantCoeff (ParkingBessel.S a x) = 1
ParkingBessel.E_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] : constantCoeff ParkingBessel.E = 1
ParkingBessel.derivative_E.{u_1} {K : Type u_1} [Field K] [CharZero K] : (d⁄dX K) ParkingBessel.E = -ParkingBessel.E
ParkingBessel.derivative_lift.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : K⟦X⟧) :
  (d⁄dX (ParkingBessel.U K)) (ParkingBessel.liftP f) = ParkingBessel.liftP ((d⁄dX K) f)
ParkingBessel.H_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  constantCoeff (ParkingBessel.H a x) = 1
ParkingBessel.H_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  ParkingBessel.project (ParkingBessel.H a x) = ParkingBessel.E * ParkingBessel.B a x
ParkingBessel.H_differential.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) (ParkingBessel.H a x) =
    (1 - ParkingBessel.umarker) * ParkingBessel.H a x -
      C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.E * ParkingBessel.B a x)
ParkingBessel.derivative_primitive.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : K⟦X⟧) :
  (d⁄dX K) (ParkingBessel.primitive f) = f
ParkingBessel.Z_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  constantCoeff (ParkingBessel.Z a x) = 0
ParkingBessel.Z_derivative.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) :
  (d⁄dX K) (ParkingBessel.Z a x) = ParkingBessel.E * ParkingBessel.B a x
ParkingBessel.B_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  constantCoeff (ParkingBessel.B a x) = 1
ParkingBessel.Z_one.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  (coeff 1) (ParkingBessel.Z a x) = 1
ParkingBessel.W_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  constantCoeff (ParkingBessel.W a x ha) = 0
ParkingBessel.inverse_Z_W.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  subst (ParkingBessel.W a x ha) (ParkingBessel.Z a x) = X
ParkingBessel.W_derivative_product.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K)
  (ha : constantCoeff a = 1) :
  subst (ParkingBessel.W a x ha) (ParkingBessel.E * ParkingBessel.B a x) * (d⁄dX K) (ParkingBessel.W a x ha) = 1
ParkingBessel.G_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  ParkingBessel.project (ParkingBessel.G a x ha) =
    subst (ParkingBessel.W a x ha) (ParkingBessel.E * ParkingBessel.B a x)
ParkingBessel.G_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K) (ha : constantCoeff a = 1) :
  constantCoeff (ParkingBessel.G a x ha) = 1
ParkingBessel.G_satisfies_transformed_PDE.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K)
  (ha : constantCoeff a = 1) :
  ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) (ParkingBessel.G a x ha) *
      ParkingBessel.liftP (ParkingBessel.project (ParkingBessel.G a x ha)) =
    (1 - ParkingBessel.umarker) * ParkingBessel.G a x ha -
      C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.project (ParkingBessel.G a x ha))
ParkingBessel.PDE_unique.{u_1} {K : Type u_1} [Field K] [CharZero K] (A0 : K⟦X⟧) (P Q : ParkingBessel.Outer K)
  (hp0 : constantCoeff P = 1) (hq0 : constantCoeff Q = 1)
  (hp :
    ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) P * ParkingBessel.liftP (ParkingBessel.project P) =
      (1 - ParkingBessel.umarker) * P - C A0 * ParkingBessel.liftP (ParkingBessel.project P))
  (hq :
    ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) Q * ParkingBessel.liftP (ParkingBessel.project Q) =
      (1 - ParkingBessel.umarker) * Q - C A0 * ParkingBessel.liftP (ParkingBessel.project Q)) :
  P = Q
ParkingBessel.arrivalExp_inv.{u_1} {K : Type u_1} [Field K] [CharZero K] : ParkingBessel.arrivalExp⁻¹ = ParkingBessel.E
ParkingBessel.Bessel_coeff.{u_1} {K : Type u_1} [Field K] [CharZero K] (x : K) (n : ℕ) :
  (coeff n) (ParkingBessel.B ParkingBessel.arrivalExp x) = (-1) ^ n * x ^ n / ↑n.factorial ^ 2
ParkingBessel.Bessel_primitive_exact.{u_1} {K : Type u_1} [Field K] [CharZero K] :
  ParkingBessel.primitive ParkingBessel.BesselJ0 = ParkingBessel.BesselJ1primitive
ParkingBessel.Bessel_primitive_derivative.{u_1} {K : Type u_1} [Field K] [CharZero K] :
  (d⁄dX K) ParkingBessel.BesselJ1primitive = ParkingBessel.BesselJ0
ParkingBessel.overflow_coeff_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : K⟦X⟧) :
  (coeff 0) (ParkingBessel.overflow f) = (coeff 0) f + (coeff 1) f
ParkingBessel.overflow_coeff_succ.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : K⟦X⟧) (n : ℕ) :
  (coeff (n + 1)) (ParkingBessel.overflow f) = (coeff (n + 2)) f
ParkingBessel.overflow_mul_X.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : K⟦X⟧) :
  X * ParkingBessel.overflow f = f + (X - 1) * C (constantCoeff f)
ParkingBessel.unique_inverse_Borel_solution.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : K⟦X⟧) (x : K)
  (ha : constantCoeff a = 1) :
  ∃! P,
    constantCoeff P = 1 ∧
      ParkingBessel.umarker * (d⁄dX (ParkingBessel.U K)) P * ParkingBessel.liftP (ParkingBessel.project P) =
        (1 - ParkingBessel.umarker) * P - C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.project P)

```

