# Exact normalized three-unitary moments and finite phase rounding (Lean)

This formal proof accompanies §§3–4 of `Narasimhachar-Gour-CoolingMaps-FiniteGroundSpace-Exact-DimensionThree-ClosureFour-Complete-RankTwo-RationalWeights-Qutrit-Diophantine-Approximation-PriorAware-Editorial-20261229.md`.

**Prior matters.** The three-unitary irrational-weight witness is Musat–Rørdam, Commun. Math. Phys. 375 (2020), 1761–1776, arXiv:1806.10242, Cor. 3.3 and Ex. 3.4, up to coordinate conjugation and rephasing. Dykema–Juschenko, Math. Scand. 109 (2011), 225–239, arXiv:0901.0288v2 Prop. 2.10 already proved the normalized rank-two commuting mechanism. He WRS-P002433-v1 cites the irrational obstruction; TruReturing and He WRS-P002932-v2 give the prior four-level impossible realization/distances. The classical qualitative witness and rank-two algebra are not claimed new. The fixed-g quantitative approximation under population transfer is the manuscript's candidate refinement. This archive checks its finite complex matrix and finite spectral-phase rounding ingredients.

## Checked mathematics, exactly

Let A_i be ordinary finite complex matrices. `moment A B = Tr(B† A)` is the (unnormalized) Hilbert–Schmidt pairing, not a Boolean proxy.

* `moment_left_combination` and `moment_right_combination` give exact linear and conjugate-linear identities; `moment_self_zero_iff` gives faithfulness. `gram_relation_transfer` proves *every* finite complex linear dependence transfers both directions between matrix families with proportional Gram matrices by a fixed nonzero scalar; this handles normalized moment scaling. `gram_linear_relation` specializes to arbitrary triple relations with arbitrary complex coefficients. `normalized_rank_two` proves that if the Gram vectors all lie in the two-generator span represented explicitly by α_i,β_i, then after left normalization all matching unitaries have the actual form α_i I+β_i W for a single unitary W. No assumption of commutation or desired matrix identity was inserted.
* `skew_of_sum_unitary` proves that if U,V,Z are actual unitary matrices and Z=a(U+V) with real a²=1/2, then W=U†V is unitary and skew-Hermitian. `hermitian_idempotent_trace` proves an arbitrary Hermitian idempotent matrix over ℂ has integer trace m between 0 and its dimension using Mathlib's actual Hermitian spectral theorem, diagonalization, idempotent eigenvalues 0/1, and the sum of eigenvalues. `plusProjection` is the actual matrix (I−iW)/2; its Hermiticity, idempotence and multiplicity trace formula are verified. `skew_trace_multiplicity` thus derives Tr W=i(2m−g) with bounded integer m.
* `phase a b` is exactly the two source phase configurations (1,±i,a(1±i)); `weightedRows a w` uses sqrt(w) and sqrt(1−w) to define the actual two-coordinate Gram representation, and `coolCorr` is its literal matrix Gram. The linear dependence and off-diagonal trace are explicitly computed. `actual_coolCorr_necessity` derives Z=a(U+V) and Tr W=ig(2w−1) directly from the specified full Gram equalities and unitary hypotheses, so w=m/g necessarily. `phaseWitness` gives actual diagonal g×g complex matrices, with m copies of one phase and g−m copies of the other. Both unitary sides and every normalized moment equality are proved for arbitrary indices. The final theorem `actual_coolCorr_iff` is exactly: for every positive integer ground dimension g, real a with a²=1/2, and real 0≤w≤1, the prescribed complex three-unitary moment matrix has a realization in g×g normalized full matrix trace iff w=m/g with an integer 0≤m≤g. Thus the algebraic exact fixed-multiplicity classification of this specific prior witness is fully formalized, including endpoints.
* `phase_rounding` proves the exact scalar inequality |Im(z)−sign(Im(z))|≤Re(z)² for every complex unit phase, using sign(0)=+1. `finite_phase_rounding` proves the exact finite average and integer multiplicity estimate for arbitrary g unit phases (not an asymptotic statement). `quantitative_phase_multiplicity` proves the final quantitative implication: if the mean squared real part is ≤K ε and the mean imaginary part differs from 2w−1 by ≤L ε, there exists integer m∈[0,g] with |w−m/g|≤(K+L) ε/2. The coefficient is exactly the one used in the source manuscript's ground-multiplicity lower bound after its polar-replacement estimates.

## Scope not checked

This proof does not establish the full physical thermal-operation reduction to a contraction Gram, the distinct-gap channel realization, the energy-loss and polar-replacement estimates from leaked populations, the spectral distribution compactness for arbitrary rank-two Gram vectors, the full general spectral-support S_C classification, the interior phase-hull averaging-set theorem, or the all-dimension channel closure threshold. Those are prose statements (with their cited prior) of the manuscript. It also does not assert physical cooling realizability at nonzero temperature or any implementation. Only the actual finite normalized unitary witness theorem, rank-two linear-relation/normalization mechanism and exact phase rounding inequalities are kernel-checked here.

## Build

Rename the three archived files `CoolingMoments.lean`, `Check.lean`, `build.sh`. The wrapper verifies Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a`, Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and all package commit pins. Supply a compatible precompiled dependency cache.

```sh
COOLINGMOMENTS_DEPS=/path/to/pinned/project/.lake/packages \
LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

Fresh author source object and separate importer both exited zero in `/tmp/cooling-moments-build.XUX6e2`. 28 theorem axiom reports in the source and 28 repeated in the importer were all exactly `[propext, Classical.choice, Quot.sound]`; no warnings/errors, custom axioms or admitted proofs. This is author local replay against pinned precompiled dependencies, not public CI.

Frozen SHA-256:
- CoolingMoments.lean: 20380 bytes, `8fd95ff0e794879349396f669b5bc1d184ccce112c3664f0c95adb84cff13511`
- Check.lean: 2825 bytes, `7789c4895dd416c66a6fec9a913e68fda1932a1ac7f9e8e2501380841b7fea83`
- build.sh: 1644 bytes, `44113c5cb400f3f1c325658a344932f9b4f167a4e273d49221820544d26dce09`

Independent fresh root object and importer replay also passed, 56 standard-only axiom reports and no warnings/errors. [Fresh replay log](root-replay.log). Physical thermal-operation reduction, leakage and general phase classification remain mathematical prose; exact fixed-multiplicity three-unitary obstruction itself is prior-derived (Musat–Rørdam).