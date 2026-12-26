# ParkingBessel independent local object importer PASS (2026-12-26 UTC)

Actual fresh root object fresh object directory independently read and exact Check.lean imported with only pinned Mathlib/dependency libraries and fresh object; EXIT0 2.882s. All 31 theorem signatures and 31 standard-only reports [propext, Classical.choice, Quot.sound], no sorryAx/warnings. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Root source and Check exact frozen bytes:
ParkingBessel.lean 19514 B SHA256 2503b02b976944e2a1f0faf31dd2afc2f393020902bef5043ba3fbac01100f99
Check.lean 2442 B SHA256 48fb30f7bcc80638298226e2be8dff79dd8a4093cc480e3f8ea8f1759e23b9aa
ParkingBessel.olean 1251680 B SHA256 b82f4162d31e3a66f0bac46cb2b833e4e762bed6272c3594defcae6750d93fbc
ParkingBessel.log 2775 B SHA256 3bc5f35c95be50fbd9425f2b7f8dc0ebbb45683fe4a111b61f5bc5e587eefc02
Check.log 10113 B SHA256 75bfd3ad1937ee7aff9a65253dc5e8217c973a75ef833e4c860cb84fa26ccd4d

Scope actual nested formal power series any characteristic-zero field and parameter x, inverse Borel shift, reciprocal initial, primitive Z, actual compositional inverse W, projected G0, transformed nonlinear differential equation existence and coefficient induction uniqueness, actual Bessel coefficient and primitive identities, exact overflow operation. Not graph parking-to-DE derivation, F logarithm or Lagrange extraction, full occupation diagonal or full original problem formalization. No immutable public replay claim yet, human review or priority guarantee. No GitHub writes.

Actual independent importer:
```
total 1264
-rw-r--r-- 1 agent agent    2442 Dec 25 19:05 Check.lean
-rw-r--r-- 1 agent agent   10113 Dec 25 19:05 Check.log
-rw-r--r-- 1 agent agent   19514 Dec 25 19:05 ParkingBessel.lean
-rw-r--r-- 1 agent agent    2775 Dec 25 19:05 ParkingBessel.log
-rw-r--r-- 1 agent agent 1251680 Dec 25 19:05 ParkingBessel.olean
48fb30f7bcc80638298226e2be8dff79dd8a4093cc480e3f8ea8f1759e23b9aa  fresh object directory
75bfd3ad1937ee7aff9a65253dc5e8217c973a75ef833e4c860cb84fa26ccd4d  fresh object directory
2503b02b976944e2a1f0faf31dd2afc2f393020902bef5043ba3fbac01100f99  fresh object directory
3bc5f35c95be50fbd9425f2b7f8dc0ebbb45683fe4a111b61f5bc5e587eefc02  fresh object directory
b82f4162d31e3a66f0bac46cb2b833e4e762bed6272c3594defcae6750d93fbc  fresh object directory
ParkingBessel.inner_coeff_S.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) (n j : ℕ) :
  (PowerSeries.coeff j) ((PowerSeries.coeff n) (ParkingBessel.S a x)) = ParkingBessel.b a x (n + j) / ↑n.factorial
ParkingBessel.S_shift.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) (ParkingBessel.S a x) =
    ParkingBessel.S a x - ParkingBessel.liftP (ParkingBessel.B a x)
ParkingBessel.S_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  ParkingBessel.project (ParkingBessel.S a x) = ParkingBessel.B a x
ParkingBessel.S_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  PowerSeries.constantCoeff (ParkingBessel.S a x) = (PowerSeries.rescale x) a⁻¹
ParkingBessel.A_mul_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : ParkingBessel.A a x * PowerSeries.constantCoeff (ParkingBessel.S a x) = 1
ParkingBessel.E_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] : PowerSeries.constantCoeff ParkingBessel.E = 1
ParkingBessel.derivative_E.{u_1} {K : Type u_1} [Field K] [CharZero K] :
  (PowerSeries.derivative K) ParkingBessel.E = -ParkingBessel.E
ParkingBessel.derivative_lift.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : PowerSeries K) :
  (PowerSeries.derivative (ParkingBessel.U K)) (ParkingBessel.liftP f) =
    ParkingBessel.liftP ((PowerSeries.derivative K) f)
ParkingBessel.H_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : PowerSeries.constantCoeff (ParkingBessel.H a x) = 1
ParkingBessel.H_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  ParkingBessel.project (ParkingBessel.H a x) = ParkingBessel.E * ParkingBessel.B a x
ParkingBessel.H_differential.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) (ParkingBessel.H a x) =
    (1 - ParkingBessel.umarker) * ParkingBessel.H a x -
      PowerSeries.C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.E * ParkingBessel.B a x)
ParkingBessel.derivative_primitive.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : PowerSeries K) :
  (PowerSeries.derivative K) (ParkingBessel.primitive f) = f
ParkingBessel.Z_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  PowerSeries.constantCoeff (ParkingBessel.Z a x) = 0
ParkingBessel.Z_derivative.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K) :
  (PowerSeries.derivative K) (ParkingBessel.Z a x) = ParkingBessel.E * ParkingBessel.B a x
ParkingBessel.B_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : PowerSeries.constantCoeff (ParkingBessel.B a x) = 1
ParkingBessel.Z_one.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : (PowerSeries.coeff 1) (ParkingBessel.Z a x) = 1
ParkingBessel.W_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : PowerSeries.constantCoeff (ParkingBessel.W a x ha) = 0
ParkingBessel.inverse_Z_W.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  PowerSeries.subst (ParkingBessel.W a x ha) (ParkingBessel.Z a x) = PowerSeries.X
ParkingBessel.W_derivative_product.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  PowerSeries.subst (ParkingBessel.W a x ha) (ParkingBessel.E * ParkingBessel.B a x) *
      (PowerSeries.derivative K) (ParkingBessel.W a x ha) =
    1
ParkingBessel.G_project.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  ParkingBessel.project (ParkingBessel.G a x ha) =
    PowerSeries.subst (ParkingBessel.W a x ha) (ParkingBessel.E * ParkingBessel.B a x)
ParkingBessel.G_initial.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) : PowerSeries.constantCoeff (ParkingBessel.G a x ha) = 1
ParkingBessel.G_satisfies_transformed_PDE.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) (ParkingBessel.G a x ha) *
      ParkingBessel.liftP (ParkingBessel.project (ParkingBessel.G a x ha)) =
    (1 - ParkingBessel.umarker) * ParkingBessel.G a x ha -
      PowerSeries.C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.project (ParkingBessel.G a x ha))
ParkingBessel.PDE_unique.{u_1} {K : Type u_1} [Field K] [CharZero K] (A0 : PowerSeries K) (P Q : ParkingBessel.Outer K)
  (hp0 : PowerSeries.constantCoeff P = 1) (hq0 : PowerSeries.constantCoeff Q = 1)
  (hp :
    ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) P *
        ParkingBessel.liftP (ParkingBessel.project P) =
      (1 - ParkingBessel.umarker) * P - PowerSeries.C A0 * ParkingBessel.liftP (ParkingBessel.project P))
  (hq :
    ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) Q *
        ParkingBessel.liftP (ParkingBessel.project Q) =
      (1 - ParkingBessel.umarker) * Q - PowerSeries.C A0 * ParkingBessel.liftP (ParkingBessel.project Q)) :
  P = Q
ParkingBessel.arrivalExp_inv.{u_1} {K : Type u_1} [Field K] [CharZero K] : ParkingBessel.arrivalExp⁻¹ = ParkingBessel.E
ParkingBessel.Bessel_coeff.{u_1} {K : Type u_1} [Field K] [CharZero K] (x : K) (n : ℕ) :
  (PowerSeries.coeff n) (ParkingBessel.B ParkingBessel.arrivalExp x) = (-1) ^ n * x ^ n / ↑n.factorial ^ 2
ParkingBessel.Bessel_primitive_exact.{u_1} {K : Type u_1} [Field K] [CharZero K] :
  ParkingBessel.primitive ParkingBessel.BesselJ0 = ParkingBessel.BesselJ1primitive
ParkingBessel.Bessel_primitive_derivative.{u_1} {K : Type u_1} [Field K] [CharZero K] :
  (PowerSeries.derivative K) ParkingBessel.BesselJ1primitive = ParkingBessel.BesselJ0
ParkingBessel.overflow_coeff_zero.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : PowerSeries K) :
  (PowerSeries.coeff 0) (ParkingBessel.overflow f) = (PowerSeries.coeff 0) f + (PowerSeries.coeff 1) f
ParkingBessel.overflow_coeff_succ.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : PowerSeries K) (n : ℕ) :
  (PowerSeries.coeff (n + 1)) (ParkingBessel.overflow f) = (PowerSeries.coeff (n + 2)) f
ParkingBessel.overflow_mul_X.{u_1} {K : Type u_1} [Field K] [CharZero K] (f : PowerSeries K) :
  PowerSeries.X * ParkingBessel.overflow f = f + (PowerSeries.X - 1) * PowerSeries.C (PowerSeries.constantCoeff f)
ParkingBessel.unique_inverse_Borel_solution.{u_1} {K : Type u_1} [Field K] [CharZero K] (a : PowerSeries K) (x : K)
  (ha : PowerSeries.constantCoeff a = 1) :
  ∃! P,
    PowerSeries.constantCoeff P = 1 ∧
      ParkingBessel.umarker * (PowerSeries.derivative (ParkingBessel.U K)) P *
          ParkingBessel.liftP (ParkingBessel.project P) =
        (1 - ParkingBessel.umarker) * P -
          PowerSeries.C (ParkingBessel.A a x) * ParkingBessel.liftP (ParkingBessel.project P)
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

```

