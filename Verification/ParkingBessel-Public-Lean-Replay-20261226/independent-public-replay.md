# ParkingBessel independent immutable public source and object replay PASS (2026-12-26 UTC)

Immutable GitHub commit fb02c7e38132191624b3144dd9d03fc7eeba0902, folder Combinatorics/Bruner-Panholzer-Recursive-Increasing-Tree-Parking-Bessel-Enumeration-Sharp-Asymptotics-20261226/formal-inverse-borel-pde. All eleven exact GitHub base64 blobs independently fetched and Git SHA1(blob header + bytes) and SHA256 recalculated; all eleven SHA1s match, ten SHA256 manifest entries match, all nine dependency HEADs match actual public manifest. Direct source from public bytes elaborated EXIT0 4.194 s using only pinned package libraries. Exact public source and Check byte-for-byte matched root's fresh public build dir fresh object directory Actual public Check bytes independently imported against this fresh object + pinned libraries only, EXIT0 2.484s, 31 theorem signatures and 31+31 standard-only axiom reports, no sorryAx or warnings. Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a. Object 1251680 B SHA256 b82f4162d31e3a66f0bac46cb2b833e4e762bed6272c3594defcae6750d93fbc; proof log 3bc5f35c95be50fbd9425f2b7f8dc0ebbb45683fe4a111b61f5bc5e587eefc02; Check log 75bfd3ad1937ee7aff9a65253dc5e8217c973a75ef833e4c860cb84fa26ccd4d.

Formal scope: concrete nested formal power series any char-zero field, parameter x, inverse Borel shift, reciprocal initial condition, primitive Z, actual compositional inverse W, projected G0, transformed nonlinear differential equation uG_z G0=(1−u)G−A G0 existence and coefficient-induction uniqueness, exact Bessel formal coefficient and primitive identities, overflow operation. No Lean combinatorial bridge, logarithmic F conversion, Lagrange extraction, full-load diagonal or asymptotic theorem. No external peer review or priority guarantee. No GitHub edits. 

## Exact immutable blob SHA and manifest verification 
```
Check.lean 2442 410f644fb2bb0059bb7af8e19d7ab3388e619300 48fb30f7bcc80638298226e2be8dff79dd8a4093cc480e3f8ea8f1759e23b9aa
ParkingBessel.lean 19514 67c51df69ab424706e4d91ad7f5f9aa6645473e5 2503b02b976944e2a1f0faf31dd2afc2f393020902bef5043ba3fbac01100f99
README.md 970 d9448853baea2622d03ed6815a86474467b98d3b 7c4154eba2ce086211a9c6e4f2143755ca7f94c44f80986d687b7fc1991e2f28
SHA256SUMS 831 ccd144d4d1af3a33504c0fe1a6f0d16e0730a03c 12317a9f1074b9ca52ca645cbd7e2a17f8a7f8ee6927ba1379a719966c73a710
author-check.md 11507 6f9200d90a50a26c8149cbcfe1228cdf8ae26f1c d51e68f08776dff9d57edafcd6f41375f663c5ea01993ed3dffc203a8423d3bd
build.sh 1642 cfdb22751fb29a51262cbd24e9ca3a7dd08cc216 17099e135e38278e2d960c5085969333622e2237ef6f26a5269bf27891c0a09e
independent-importer-check.md 12454 6c8c8231ae19afc0228ea2a678fdb0d9aa57f85b 2abed4df618795fcc7be1b2ad688c3a532d5d25e25bc7ef65b48c04cd8dcfaf1
independent-local-replay.md 1148 93e4f445845386270ddf30a7fc682576f1f43594 376ef708e871d7bb705d26c5e80b54a24054572e7b15b07a89e2906c33854187
lake-manifest.json 3199 d748ae132c7e639b8ba75ed418e257fd651a9be4 53109dd2841acd5056c885eec3e6c9894ef6053bb32db123cb8589198e352e56
lakefile.lean 243 8f0051fafe704dbfa047dae36d49b25eee616367 6c44a240c9b31dba36fcebf183dd097e8c852070075891431f6991130471fd14
lean-toolchain 29 2210cba4ff1d0d6de554d9ae30e6beec4639726a 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
MANIFEST PASS
mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2
plausible 264309b5c0c10e569025a53ab6440a45c03133e4
LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
importGraph 4411c5f89c797401c609b3a946c8874569e69731
proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
batteries bf597c77bf9b8e66720d724928207f5911533113
Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

```
## Public direct source elaboration 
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

```
## Independent exact public Check importer fresh root object
```
total 1264
-rw-r--r-- 1 agent agent    2442 Dec 25 19:11 Check.lean
-rw-r--r-- 1 agent agent   10113 Dec 25 19:11 Check.log
-rw-r--r-- 1 agent agent   19514 Dec 25 19:11 ParkingBessel.lean
-rw-r--r-- 1 agent agent    2775 Dec 25 19:11 ParkingBessel.log
-rw-r--r-- 1 agent agent 1251680 Dec 25 19:11 ParkingBessel.olean
48fb30f7bcc80638298226e2be8dff79dd8a4093cc480e3f8ea8f1759e23b9aa  fresh object directory
75bfd3ad1937ee7aff9a65253dc5e8217c973a75ef833e4c860cb84fa26ccd4d  fresh object directory
2503b02b976944e2a1f0faf31dd2afc2f393020902bef5043ba3fbac01100f99  fresh object directory
3bc5f35c95be50fbd9425f2b7f8dc0ebbb45683fe4a111b61f5bc5e587eefc02  fresh object directory
b82f4162d31e3a66f0bac46cb2b833e4e762bed6272c3594defcae6750d93fbc  fresh object directory
EXACT_PUBLIC_PROOF_AND_CHECK_MATCH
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

