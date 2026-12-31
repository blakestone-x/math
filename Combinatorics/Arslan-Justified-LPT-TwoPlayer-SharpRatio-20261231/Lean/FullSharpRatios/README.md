# Lean: unconditional sharp two-player Arslan scheduling ratios

Source: Burak Arslan, arXiv:2612.46879v1, §4.1 and §9 Question 2. Parent mathematically audited finite-certificate packets are `Combinatorics/Arslan-Justified-LPT-TwoPlayer-SharpRatio-20261231` and `Combinatorics/Arslan-Justified-LPT-TwoPlayer-SharpMinimumLoad-20261231`. This packet closes the earlier Lean phase's finite-dual-family hypotheses for both objectives.

## Final actual theorems

**`ArslanCert.makespan_sharp_unconditional`**: For every finite decreasing sequence of nonnegative real jobs and every actual two-player LPT and justified allocation, LPT's largest load is at most 11/10 times the justified largest load. No smaller universal factor is valid.

**`ArslanCert.minload_sharp_unconditional`**: For the same actual scheduling model, the justified smallest load is at most 10/9 times LPT's smallest load. No smaller universal factor is valid.

The existing literal example [7,3,3,3,2,2] attains both bounds. The theorem is all lengths, not just eight-job schedules. No arbitrary-player extension is asserted.

## Complete proof architecture

`ArslanTwo.lean` and `ArslanDualRows.lean` are the unchanged earlier model, all-length critical-job/zero-padding reduction, finite row correspondence, and weak-duality proof (published at e57429ec8600fbb0c580e8ab10a77f4ddfd04923 under Lean/AllLengthDualReduction). They reduce all strict violations to a normalized eight-job schedule with justified cardinalities (4,4), first labels zero, and two target-player choices. The earlier proofs required exact finite dual-family hypotheses.

`ArslanCert.lean` defines the canonical integer matrix rows independently of certificate data and proves their literal coercion to the actual real matrix rows. Sparse certificates consist of a positive common denominator and a list of nonnegative integer numerators indexed by actual row types. Exact integer dot products are proved to equal the finite real weighted row sums divided by that denominator. A checked nonnegative certificate therefore constructs the actual real dual of the earlier finite theorem; there is no oracle assumption.

`ArslanCoverage.lean` proves finite word-code coverage: the 128 first-zero words and 35 first-zero balanced words are enumerated by explicit binary masks, with a checked inverse to arbitrary Fin 8 Boolean assignment words.

The included original `makespan-certificates.json` and `minload-certificates.json` are the parent packets' exact sparse rational data. `generate_certificates.py` deterministically reindexes omitted inactive justified rows to the earlier Lean fixed zero-row convention, then scales each rational vector by its own least common multiple of denominators. No optimization or floating-point arithmetic. The generated `ArslanMake00..34` and `ArslanMin00..34` modules prove every one of the **17,920** certificate cases by ordinary Lean kernel `decide`, with exact integer inequalities. Each module checks 128 LPT words × 2 targets for one justified word. Positive denominators and all coordinate/objective bounds are checked, and missing entries would fail. The generated data are checked against original JSON by the build script.

`ArslanAllMake.lean` and `ArslanAllMin.lean` use the 70 exhaustive kernel checks to discharge the actual finite dual-family hypotheses. `ArslanSharp.lean` concludes the two unconditional all-length inequalities and exact best-constant statements using the literal witness. No external certificate checker, solver, axiom beyond the standard Lean axioms, native decision, or admitted proposition is needed.

## Reproduce

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with the pinned Mathlib import dependencies built. The full kernel replay is computationally substantial. The 70 independent certificate modules are compiled in parallel with a default cap of three workers; set ARSLAN_JOBS=1 if memory is limited. The script checks source hashes, deterministic data generation, all new modules from an empty build directory, and a separate fresh-import axiom report. All proof reports must match exactly, using standard axioms only.

## Immutable source identities

At repository commit `e57429ec8600fbb0c580e8ab10a77f4ddfd04923`:

- [Original makespan certificates](https://github.com/blakestone-x/math/blob/e57429ec8600fbb0c580e8ab10a77f4ddfd04923/Combinatorics/Arslan-Justified-LPT-TwoPlayer-SharpRatio-20261231/certificates.json): Git blob `148c8b41e5def2bafd5cd469f4711c771f878ffd`, SHA256 `1893e97aa9c4198317d9aca64b91217cfbe5959463b73889b24839e288170112`.
- [Original minimum-load certificates](https://github.com/blakestone-x/math/blob/e57429ec8600fbb0c580e8ab10a77f4ddfd04923/Combinatorics/Arslan-Justified-LPT-TwoPlayer-SharpMinimumLoad-20261231/certificates.json): Git blob `cbc2f1ed74f4d78eef473437c5f085ea3705f1cc`, SHA256 `f46c7e0e7e9a85fdd182fe8a130f96bc52ba04e56933f6fcf8e4e8211a664a71`.
- Unchanged `ArslanTwo.lean`: Git blob `07bf9faa1118523fe446e2dc3494d6ad0ab9364d`, SHA256 `cbb2be0894563522e78803b050517090c517740979f7a594cd06acec6a84fedb`.
- Unchanged `ArslanDualRows.lean`: Git blob `ea9ffcbd4193e7d570d5013d1de3af34ea8d6300`, SHA256 `3cad7f2ba88dbbaa6c32f0be85b6c7c6913cccbd0170afa722feb457f07c32a6`.
