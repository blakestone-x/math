# What a second frequency reveals

**Release 10 · Research begun 20 December 2026 · Proposed proofs for independent review**

Imagine a ball containing regions that speed up a wave and others that slow it down. The changes can average to zero. At one chosen frequency a real radial material can match an empty ball on as many angular modes as we prescribe. The remaining signal can shrink faster than exponentially with the number of canceled modes.

Now illuminate it twice from the same direction. In the three-dimensional scalar acoustic model we propose a pair of sufficiently low frequencies for which the two forward scattered amplitudes cannot both vanish unless the contrast is zero. Their normalized difference measures a positive quadratic quantity even when the mean vanishes. The proof controls the nonlinear error relative to that quantity, uniformly over real contrasts of bounded amplitude and known support. [Read the short proof](acoustic.md) or [open the paper](Real-potentials.pdf).

## Three different questions

Here $m>0$ is a smoothness budget in the sense of a fixed $C^m$ ball. In the detection rows $\delta$ is the amplitude tolerance and the powers give the order of the largest peak perturbation that may still fit empty data. All constants depend on the stated priors.

| Task | Observations | Proposed conclusion |
|---|---|---|
| Detect a real acoustic contrast in 3D | [Two low forward readings](acoustic.md) in a fixed direction | Sharp order $\delta^{m/(2m+5)}$. Any two distinct positive frequencies also suffice with an existential finite list of directions in a common open patch. |
| Detect a real Schrödinger potential in 3D | [Boundary readings](zero.md) at two energies in a common spectral gap with positive Dirichlet operator, or [scattering](scattering.md) at any two distinct positive frequencies | Sharp order $\delta^{m/(2m+7)}$. The boundary exponent in dimension $d$ is $m/(2m+d+4)$. |
| Test against zero at one chosen frequency | [All angular data](radial.md) | Real radial examples of size comparable to $N^{-m}$ have far-field signal at most $(C/N)^{2N}$ in 3D. |
| Distinguish two unknown real potentials | [Full data on a compact band](rotation.md) | Real pairs of separation $2bN^{-m}$ have exponentially close responses. The result also obstructs stable identification by moving exterior walls. |
| Identify an interior from its lowest resonance | [One prescribed sequence of wall movements](one-tone.md) or [a Robin control](robin.md) | Exact infinite data can determine the metric, topology and potential up to isometry. These measurements encode many independent variations. |

The essential distinction is **detection versus reconstruction**. The first experiment tests for a change from a known homogeneous medium. It does not provide a picture of the interior. It presumes a real frequency-independent contrast, calibrated amplitude and separation of the forward scattered field from the incident wave. At zero mean the signal can start at fourth power in the wavenumber. The sufficiency bound is deliberately conservative. There are no physical measurements in this release.

## Manuscripts

- [Real-potentials.pdf](Real-potentials.pdf) contains the acoustic argument, the positive boundary identity, the single-energy construction, finite-direction scattering and the real pair on a band. Start with Chapter 1, Sections 1–3. Chapter 3 is the most delicate construction.
- [One-tone.pdf](One-tone.pdf) treats the moving boundary, a [necessary and sufficient derivative order](third.md) for two unknown Euclidean coefficients, Robin measurements and [prior work](context.md). The original physical question about computational depth and time remains open.
- [Shape-and-noise.pdf](Shape-and-noise.pdf) contains [local reconstruction](local.md), [a nonsymmetric example](example.md), [one nested sweep](sweep.md), [one harmonic deformation](dipole.md), [unordered peaks](stability.md) and [review of release 9](review.md). The performance of a high-frequency estimator degraded markedly under a small input perturbation.

[Checkpoint and source comparison](../CHECKPOINT-2026-12-20-one-tone.md) · [Project history](../README.md) · [Verification output](verification.txt) · [Integrity manifest](SHA256SUMS)

## Reproduce the diagnostics

Run from this directory with assertions enabled. The scripts use Python, NumPy, SciPy and mpmath. Matplotlib is used for redrawing figures. The recorded run used Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and mpmath 1.3.0. No downloaded data are needed.

~~~sh
sha256sum -c SHA256SUMS
python3 verify.py
~~~

The eleven programs cover four layered acoustic balls, a one-dimensional compact layer, radial tests at zero and positive energy, opposite oscillations on a disk, a third variation, a Robin matrix model, a nonradial collar, a prescribed sweep, angular deformation and unordered peaks. Numerical values may vary slightly by platform. The tests do not constitute formal proof. In particular the finite-direction argument uses existence and compactness, with no estimate here for the number of extra directions needed at high frequencies. No claim of priority or external validation is made.
