# Dependencies, review targets and reproducibility

**Research checkpoint • 1 January 2027 UTC • Proposed conditional proof**

Read [the manuscript](paper.pdf) for the argument. This document separates outside statements, new deductions and machine checks. No independent referee report is claimed.

## Dependency map

| Conclusion in the draft | External mathematical input beyond standard analysis |
| --- | --- |
| Theorem 1.1(i), positive probability at a prescribed viscosity, and Corollary 6.4 | One compact stable returning family, Hypothesis 1.2 |
| Theorems 6.3 and 1.1(ii), steady force from rest | The same Hypothesis 1.2 |
| Any prescribed compact interval of positive viscosities at once | Add Hypothesis 1.3, preparation at a common time |
| Lemma 5.1 through Theorem 6.2, including the regular vorticity approximation | Neither hypothesis |

### What was read in the release

The source is [OpenAI’s 31 December release, family 388](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026), specifically the [28 December edition of Paper V](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Robust-blowup-in-unforced-3D-Navier-Stokes-V-Returning-profiles-and-control-across-viscosities-December-28-2026/paper.pdf). The version used has Git commit `a2bbc6fd79ca59f967fa6599169d1e688ca75185`, PDF blob `e4058c38624ae7ec6871987aa750c78468541c6f` and PDF SHA-256 `d1630a63c33c36d78e56c044fc393aef64e28ee4796bb64260a92440befe07ec`.

1. Paper V, p. 4, Theorem 1.5 supplies a moving class of transverse rank four. The rank formula gives $q=0$.
2. Pages 22–23 give the scale and tracking conventions, including the nonzero compact set of poses. A setting $(1/2,0,Y)$ has launch slice $Y$.
3. Page 28, Lemma 7.6 applies to data in the full solenoidal $L^4$ space, which is essential for a weak limit without a global energy bound. Use the compact family of those settings, take tolerance below $1/8$ and reduce the neighborhood radius. Equations (7.1) and (7.3) give a common rate and starting scale for tracking. This is the uniformity in Hypothesis 1.2. Existence of one singular solution or mere openness of an unspecified blowup set would not justify this step.
4. Page 2, Theorem 1.1 supplies the optional extra input. At inverse viscosity $c$ use target $p/c$ on the compact interval of interest, extend continuously to zero at $c=0$, and choose the approximation tolerance for the largest $c$. A small interval about one viscosity only needs ordinary continuity.

This checks how the stated results imply the hypotheses. The stable cascade and its auxiliary papers have not been certified in this project. If the construction fails, the implication from the explicit hypothesis remains available for review, and Theorem 6.2 is unaffected.

### Scope and nearby work

* [Baez, 29 December 2026](https://johncarlosbaez.wordpress.com/2026/12/29/post-millennium-problem-5/) specifies a no-slip cube, independent Gaussian coefficients in a finite Stokes basis and a steady force. The proposed contradiction concerns the first bullet, generic regularity. The second bullet asks for a separate lower bound on long-time dissipation.
* [Goel, version 2, 26 December 2026](https://github.com/david44hello/paper_navier_stokes_no_slip_singular_points) treats prescribed first singular sets in smooth bounded no-slip containers under a different profile assumption. The present argument permits corners and allows additional singular points. It concerns an open set of finite-mode data and forcing from rest. No priority claim is made for the general idea of localizing a singularity behind no-slip walls.
* [OpenAI’s earlier forced construction](https://cdn.openai.com/pdf/32d9f210-8b73-45e0-91bc-82a30aef8a9a/navier-stokes.pdf) uses a time-dependent force. Here stationarity in the laboratory is essential.
* This repository previously examined [finite initial observations](https://github.com/blakestone-x/math/blob/7979aa12cd4e1befd4661486e57627af8473ff53/Mathematical-Physics/OpenAI-NavierStokes-RemoteRapidBreakdown-ExactInitialObservationNonidentifiability-20261231/paper.md) and [terminal spectra](https://github.com/blakestone-x/math/blob/7979aa12cd4e1befd4661486e57627af8473ff53/Mathematical-Physics/OpenAI-NavierStokes-ReturningProfiles-ExactLogPeriodicTerminalSpectralLaw-20261231/paper.md) in the whole space.
* Searches for work on the Baez conjecture, steady forcing from rest, no-slip localization and open sets of singular data did not identify an earlier proof of this exact implication. This is a limited search. Recent unpublished results may overlap.

## Points most likely to invalidate an argument

**Continuity up to a regular time does not prove blowup.** A cutoff of a whole-space solution, or convergence on each fixed interval ending before its singular time, leaves the last scales uncontrolled. Proposition 3.1 obtains a single return with uniform clearance and force thresholds. These thresholds persist under iteration.

**The box can carry nonvanishing data far away.** Strong global convergence of a bounded sequence in $L^4$ would be unjustified. Only the local free paths converge. Split off the small global defect, solve its own nonlinear integral equation, and use local convergence of its Picard iterates to make the mixed stresses small. The pure defect remains in the estimate and pays the factor $\lambda^{1/4}$ at the next scale.

**The next restart needs its full free path.** Applying a putative domain-independent $L^4$ Stokes bound directly to the nonlinear error could hide a boundary assumption. Equation (10) reuses the original integral equation with an extra diffusion time on each term. This is the key step to check at a nonsmooth boundary. The zero extension is used for comparison, without asserting it solves the whole-space equation across the walls.

**Initial and final times matter in the accelerated frame.** The initial velocity is zero. The approximation only begins at a strictly positive time. The discarded initial time layer has small nonlinear integral because the stress kernel has power $-7/8$. After a positive restart the free response is small by integration by parts even though the instantaneous source is large.

**The auxiliary background can have very large global norm.** First fix the Abel cutoff, then the translation speed parameter. Choose a finite late visit where drift scaling suffices. Only then choose a large finite spatial cutoff, iterate in moving coordinates, and restore the background at smaller scales with that cutoff fixed. Taking an infinite-volume limit for the physical background would destroy the energy argument.

**The probability event must have thickness.** A single mode vector or a draw with exactly zero force has Gaussian probability zero. The proof obtains open neighborhoods in both coefficient factors. A nonempty open set already contradicts almost-sure universal regularity at one fixed viscosity. The fixed-low-mode statement is a statement about the law of the remaining independent coordinates.

## Replaying the checks

The transcript [lean-run.txt](lean-run.txt) was produced with Lean 4.19.0 and mathlib commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. With Git and elan installed, begin in a clean copy of this directory and use a separate working directory for mathlib.

```sh
packet="$(pwd)"
git clone --depth 1 --branch v4.19.0 https://github.com/leanprover-community/mathlib4.git ../mathlib-replay
cd ../mathlib-replay
git rev-parse HEAD
lake exe cache get
lake env lean -DwarningAsError=true "$packet/StableReturns.lean"
lake env lean -DwarningAsError=true "$packet/Abel.lean"
```

Both invocations exited successfully. The nine printed dependency reports list only propositional extensionality, classical choice and quotient soundness. [Abel.lean](Abel.lean) proves the scalar strip identity by polar coordinates and the fundamental theorem of calculus. Reflection and the vector-valued limit are explained in the paper. [StableReturns.lean](StableReturns.lean) assumes an abstract return and observation bound, and separately continuous realization, approximation and open-positive measures. The fluid estimates, actual spectral approximation and external hypotheses are outside these Lean proofs.

To run the separate symbolic audit from this directory, use Python with SymPy 1.14.0. The file [check-run.txt](check-run.txt) records the tested output.

```sh
python -m pip install sympy==1.14.0
python check.py
sha256sum -c SHA256SUMS
```

The audit uses free time-dependent quadratic polynomials in space to realize every derivative through the order used by the moving-frame identity. It compares Cartesian and angular integration for 16 polynomial rays with a symbolic cutoff and checks scale exponents and geometric budgets. Its transcript consistency test reads the log. Only the Lean invocations rerun the formal proofs. The checksum list uses the original file bytes, so disable automatic line-ending conversion when checking a Git checkout.

To rebuild the typeset paper, run `tectonic paper.tex` in a working copy. PDF metadata can change on rebuild.

## Next question

Can one derive the same no-slip return from a weaker hypothesis with only local control near the core and an explicit bound on the escaping tail? Proposition 3.1 currently needs small global rescaled defects. A useful first test is to replace the uniform global return by a local return together with a tail estimate stable under one rescaling. Independent review of the external input and the two transfers comes first.
