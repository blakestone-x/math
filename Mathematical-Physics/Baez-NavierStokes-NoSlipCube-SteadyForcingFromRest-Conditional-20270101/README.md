# Steady forcing from rest and a conditional counterexample to Baez’s regularity conjecture

**1 January 2027 UTC · Mathematical physics · AI-generated research draft for review**

[Read the 13-page paper](paper.pdf) · [Editable LaTeX](paper.tex) · [Dependency and verification notes](VERIFICATION.md)

[John Baez’s Post-Millennium Problem 5](https://johncarlosbaez.wordpress.com/2026/12/29/post-millennium-problem-5/) asks whether a randomly started and steadily stirred fluid in a no-slip cube stays smooth almost surely. Only the inputs use finitely many modes. The motion obeys the full three-dimensional Navier–Stokes equations.

**The proposed answer to the generic-regularity clause is no, conditional on one whole-space stability result.** The input is Hypothesis 1.2, extracted from Theorem 1.5 and Lemma 7.6 of [OpenAI’s Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf). That construction has not been independently verified here. The transfer to the cube is a proposed analytic proof. Section 7 gives the precise scope of the Lean checks.

## What follows from that input

Pick a positive viscosity, a ball strictly inside the cube and an arbitrarily short positive deadline. For every sufficiently large finite mode count, the draft proves the following implications.

* **Random data.** A nonempty open set of initial-velocity and steady-force coefficients leads to an interior singularity in that ball before the deadline. Every such open set has positive probability under the Gaussian sampling rule. It can contain a pair with zero force.
* **Starting from rest.** Given any finite bound on the initial velocity in the Stokes form norm, a single open set of steady forces works for every initial velocity within the bound, including zero. The required mode count can depend on the bound.
* **Prescribed observations.** Fix any finite number of the lowest velocity and force coefficients in advance, within any prescribed bounded set. One open set of the remaining coefficients works for every such choice. This uses the first construction.

The conclusions hold throughout a small interval around the chosen viscosity. With the additional preparation theorem in Paper V, one may prescribe any compact interval of positive viscosities. A single viscosity suffices to contradict the conjectured probability-one statement.

The result gives no probability estimate uniform in the mode count, no explicit threshold and no conclusion about the separate energy dissipation inequality. It gives no unconditional resolution of the Clay problem.

## Two ideas in the proof

**Walls.** A solution in a large box can resemble a singularity-forming whole-space solution up to a regular time and still miss the singularity. Section 3 proves that a neighborhood returns to itself on a smaller scale. It compares an entire unit of linear Stokes evolution at each restart, so the argument needs only domain-independent Hilbert-space estimates. Any small remainder that escapes to distant parts of the box contracts after rescaling.

**Steady force.** Sections 5–6 use an accelerating frame. A spatial pattern fixed in the laboratory sweeps past the observer, producing a short impulse. An inverse Abel integral designs the pattern. The proof localizes the accelerating background to keep its energy finite and puts it back before transferring to the cube.

**Independent result.** Theorem 6.2 uses neither blowup nor viscosity preparation. In the whole space, over any compact positive-time interval on which the target is regular, a fluid starting from rest under one smooth compactly supported steady force can approximate the vorticity of a smooth, compactly launched unforced flow on a fixed observation ball in the accelerating frame. This holds to arbitrary spatial derivative order, uniformly for a compact range of positive viscosities with a common regular interval.

## Reproducible checks

| Files | Scope |
| --- | --- |
| [Abel.lean](Abel.lean) · [StableReturns.lean](StableReturns.lean) · [Lean log](lean-run.txt) | Scalar integral identity, abstract restart and open-set probability arguments |
| [check.py](check.py) · [Run log](check-run.txt) | Exact symbolic change of frame, independent polynomial-ray tests of Abel inversion, powers of scale and transcript checks |
| [Verification notes](VERIFICATION.md) · [Checksums](SHA256SUMS) | Source pins, review targets, limitations and replay commands |

The most important open check is the external stable-profile input. For the new argument, the most useful independent review would examine Proposition 3.1 and the order of limits in Theorem 6.3.
