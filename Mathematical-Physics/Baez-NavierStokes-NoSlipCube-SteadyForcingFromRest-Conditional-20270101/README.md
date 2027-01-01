# Steady forcing from rest and a conditional counterexample to Baez’s regularity conjecture

**1 January 2027 UTC · Mathematical physics · AI-generated research draft for review**

[Main paper](paper.pdf) · [LaTeX](paper.tex) · [Probability bounds](probability.pdf) · [Exact targeting](targets.pdf) · [Verification notes](VERIFICATION.md)

[John Baez’s Post-Millennium Problem 5](https://johncarlosbaez.wordpress.com/2026/12/29/post-millennium-problem-5/) asks whether a randomly started and steadily stirred fluid in a no-slip cube stays smooth almost surely. Only the inputs use finitely many modes. The motion obeys the full three-dimensional Navier–Stokes equations.

**The proposed answer to the generic-regularity clause is no, conditional on one whole-space stability result.** The input is Hypothesis 1.2, extracted from Theorem 1.5 and Lemma 7.6 of [OpenAI’s Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf). That construction has not been independently verified here. The transfer to the cube is a proposed analytic proof. Section 7 gives the precise scope of the Lean checks.

## What follows from that input

Pick a positive viscosity, a ball strictly inside the cube and an arbitrarily short positive deadline. For every sufficiently large finite mode count, the draft proves the following implications.

* **Random data.** A nonempty open set of initial-velocity and steady-force coefficients leads to an interior singularity in that ball before the deadline. Every such open set has positive probability under the Gaussian sampling rule. It can contain a pair with zero force.
* **Starting from rest.** Given any finite bound on the initial velocity in the Stokes form norm, a single open set of steady forces works for every initial velocity within the bound, including zero. The required mode count can depend on the bound.
* **Prescribed observations.** Fix any finite number of the lowest velocity and force coefficients in advance, within any prescribed bounded set. One open set of the remaining coefficients works for every such choice. This uses the first construction.

The conclusions hold throughout a small interval around the chosen viscosity. With the additional preparation theorem in Paper V, one may prescribe any compact interval of positive viscosities. A single viscosity suffices to contradict the conjectured probability-one statement.

The original proof gives no effective numerical threshold. The probability paper below obtains the cutoff scale for forcing from rest. Neither result settles the separate energy dissipation inequality or gives an unconditional resolution of the Clay problem.

## Two further results from the same return argument

### How rare is early breakdown?

[Probability paper](probability.pdf) · [LaTeX](probability.tex)

Start from rest. Draw the independent Gaussian force coefficients once and keep the force fixed. Write $P_N(h)$ for the probability of loss of mild regularity by time $h$. For fixed positive viscosity and force amplitude, small $h$ and $N$ at least a sufficiently large constant times $h^{-3/2}$, the proposed bounds are

$
\exp(-C h^{-3/2})\ \le\ P_N(h)\ \le\ \exp(-c h^{-3/2}).
$

**The upper bound is unconditional. The matching lower bound uses the stable family.** This determines the exponent, leaving the leading constant unknown. A sharper upper estimate shows that the probability decays faster if $N h^{3/2}$ tends to zero.

Theorem 8.1 couples all the forces using successive prefixes of one Gaussian sequence. Without any blowup hypothesis there is positive probability of global mild regularity at every cutoff, including the infinite spatial white-noise limit. Under the stable-family hypothesis another positive-probability event gives early breakdown for every sufficiently large cutoff at once. The times and unique interior locations converge to those of the infinite force. This noise is drawn in space once and frozen in time.

**Baez also randomizes the initial velocity.** Corollary 7.1 gives a separate lower bound for his two-draw experiment. The matching short-time estimates above apply to the experiment starting from rest.

### Can one steady force prescribe the first event?

[Exact targeting paper](targets.pdf) · [LaTeX](targets.tex)

Under the stable-family hypothesis, in a no-slip cube starting from rest, one can hit a given interior point at a given sufficiently short time. The singular site is unique in the interior. With the target-curve form of Paper V’s Theorem 1.1, choose several distinct positive viscosities, distinct interior points and sufficiently short times in fixed ratios. A single finite-mode steady force gives each experiment its assigned first point and time. It can preserve regularity for another compact set of viscosities over an arbitrarily prescribed multiple of that short time scale. Only neighborhoods of the prescribed events are assigned positive probability.

## Two ideas in the proof

**Walls.** A solution in a large box can resemble a singularity-forming whole-space solution up to a regular time and still miss the singularity. Section 3 proves that a neighborhood returns to itself on a smaller scale. It compares an entire unit of linear Stokes evolution at each restart, so the argument needs only domain-independent Hilbert-space estimates. Any small remainder that escapes to distant parts of the box contracts after rescaling.

**Steady force.** Sections 5–6 use an accelerating frame. A spatial pattern fixed in the laboratory sweeps past the observer, producing a short impulse. An inverse Abel integral designs the pattern. The proof localizes the accelerating background to keep its energy finite and puts it back before transferring to the cube.

**Independent result.** Theorem 6.2 uses neither blowup nor viscosity preparation. In the whole space, over any compact positive-time interval on which the target is regular, a fluid starting from rest under one smooth compactly supported steady force can approximate the vorticity of a smooth, compactly launched unforced flow on a fixed observation ball in the accelerating frame. This holds to arbitrary spatial derivative order, uniformly for a compact range of positive viscosities with a common regular interval.

## Reproducible checks

| Files | Scope |
| --- | --- |
| [Abel.lean](Abel.lean) · [StableReturns.lean](StableReturns.lean) · [Lean log](lean-run.txt) | Scalar integral identity, abstract restart and open-set probability arguments |
| [check.py](check.py) · [Run log](check-run.txt) | Exact symbolic change of frame, independent polynomial-ray tests of Abel inversion, powers of scale and transcript checks |
| [Events.lean](Events.lean) · [Gaussian.lean](Gaussian.lean) · [Lean log](addenda-lean-run.txt) | Abstract continuity, reduction to Brouwer, logarithmic exponent from two bounds, and Gaussian measure of a translated symmetric set |
| [check_addenda.py](check_addenda.py) · [Run log](addenda-check-run.txt) | Rational arithmetic for the kernel and probability estimates, plus transcript consistency |
| [Verification notes](VERIFICATION.md) · [Checksums](SHA256SUMS) | Source pins, review targets, limitations and replay commands |

The most important open check is the external stable-profile input. For the new argument, the most useful independent review would examine Proposition 3.1 and the order of limits in Theorem 6.3.
