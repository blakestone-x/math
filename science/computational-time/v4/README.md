# The Stone conjecture on minimum waiting

Research notes and reproducible checks · 19 December 2026

## Read first

Start with **Stone-conjecture.pdf**. **Stone-technical-papers.pdf** contains the 18 papers below with a clickable contents page. Primary mathematical text is included in Markdown, with local references and local notation. The prior directory preserves the 21 preceding proof notes for cross-references. In particular, prior/depthshape.md supplies the shape limit, prior/processes.md supplies the earlier general error analysis, and prior/curvature.md supplies the varying-density argument. Files from the preceding volume are included as mathematical background, separate from the new verification run.

The strongest candidate result is in mixer.md, especially Sections 3 through 8. It produces a four-coordinate cone and a uniform interval sampler from passive operations. It also supplies a clock when each immediate relation carries a channel. Real controls, conservation, unrestricted passive settings, fresh interventions, resolution and the existence of channels are assumptions. These notes do not demonstrate that those assumptions hold in nature. The two variance tests characterize a model under exact structural hypotheses. The statistical certificate adds explicit sampling assumptions. The proof of the general Stone conjecture is open.

| Paper | File | Main question |
|---|---|---|
| 1 | mixer.md | Can passive mixing select dimension, generate sites and carry the signals for a clock? |
| 2 | reset.md | How much does a residual budget detector reveal? |
| 3 | amplitudes.md | Which quadratic rules admit regular coverage by a fixed number of contributions? |
| 4 | relativity.md | Can an equal-tick exchange law force a quadratic clock? |
| 5 | reciprocity.md | How does exchange error control excess serial work? |
| 6 | dynamics.md | Can gains in common accessibility select Lorentz geometry? |
| 7 | stone.md | Which finite scheduling inequality is conjectured? |
| 8 | height.md | Which deadlines, path laws and expectations can be compared exactly? |
| 9 | coupling.md | Which stronger graph comparison fails? |
| 10 | audit.md | Can hidden correlations fool every fixed-size intervention? |
| 11 | waves.md | What does uniform coverage by boundary signals select? |
| 12 | primitive.md | Which homogeneous cones allow two indivisible contributions on both sides? |
| 13 | primitive_all.md | How far does the dual classification extend using only second moments? |
| 14 | four.md | When do reversible interactions select a quantum state space? |
| 15 | complete.md | Can stationarity force separation? |
| 16 | sectors.md | Which classical sectors are still possible? |
| 17 | gravity.md | How much bit work suffices in terms of local dynamical time? |
| 18 | gravityfamily.md | How much accumulated dynamical time is in the preprint's example? |

## Reproduce

Use Python with NumPy and SciPy. The full rebuild also calls g++ with C++17 and threading support. The recorded run used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and GCC 14.2.0 on Linux. Run these commands in the extracted top-level folder with assertions enabled.

```sh
sha256sum -c SHA256SUMS --quiet
python3 verify.py
python3 verify.py --full
```

The quick mode runs 11 seeded or deterministic Python checks using the saved schedule histogram. The full mode first compiles stone.cpp in a temporary directory and checks its regenerated stone.csv byte for byte. It then runs the same Python checks. The C++ standard library's random variate implementation can differ among platforms. If it differs, use the supplied CSV for the recorded comparison. verification.txt contains the complete captured full run. All observations are synthetic. Numerical checks can expose mistakes but do not verify proofs.

- calibration_check.py runs the finite procedure on two devices using 1,419,648 mixer trials per device. Only the repeated trials discriminate the two models. Its probability bound is conditional on the full promised model, exact readout and independent randomized settings and preparations.
- mixer_check.py checks analytic share laws, Gaussian row normalization, the uniform interval sampler and the sharp planar triple. The printed large-net calculation is an illustration only.
- routing_check.py checks the graph layers on 150 orders and exhaustively varies a sender symbol with all backgrounds on a six-input, six-output layer. It uses the measured minimum coefficient for the complex bin test. The random routing theorem gives a separate conservative bound without measuring that coefficient first.
- stone_check.py analyzes 1,603,250 independent synthetic schedules. Each row in stone.csv gives dimension, sites, dimension of the Lorentz factor, replicates, height and count. A Lorentz factor of one means coordinatewise order. Omitted heights have zero observed count. All three unfavorable tail estimates are recorded below. No reversal crossed the simultaneous bound.
- amplitudes_check.py, dynamics_check.py, relativity_check.py, height_check.py, audit_check.py, waves_check.py and four_check.py probe the other models. The mathematical arguments in the final two gravity notes use the cited external preprint as an input. No simulation of its reduction or independent Lean verification is claimed here.

| D | Sites | Threshold h | Product competitor | Replicates per model | Lorentz count at height ≥ h | Competitor count |
|---|---|---|---|---|---|---|
| 4 | 5 | 4 | L3 × ray | 40,000 | 5 | 4 |
| 6 | 8 | 4 | L5 × ray | 40,000 | 1 | 0 |
| 6 | 128 | 5 | L5 × ray | 2,600 | 2 | 1 |

## Review priorities

1. Check the commutant and real-sector elimination in mixer.md independently. Challenge the assumption of access to the full passive group.
2. Test whether an intrinsic local dynamical rule can supply the cover channels and adequate measurement resolution. The order alone cannot establish this.
3. Attempt the height comparison beyond four sites. Any proposed argument relying on inclusion of all directed edges must address coupling.md.
4. Check the bit length and normalized Taylor error estimates in gravity.md against the exact encoding in the cited preprint. Large accumulated dynamical time on a reduction does not imply a lower bound for arbitrary predictors.

This is a research draft for independent review. No claim of priority, peer review or direct observation of spacetime emergence is made. The name Stone conjecture labels the stated question in this project.
