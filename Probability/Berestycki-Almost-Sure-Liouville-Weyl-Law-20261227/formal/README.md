# Lean verification of the probabilistic implication

**27 December 2026** · [Lean source](WeylRate.lean) · [Build script](check.sh) · [Recorded verification](receipt.txt)

## Scope

The theorem **WeylRate.eventual_mean_to_pathwise** verifies the last implication in the proof of Theorem 1. It takes the power saving in mean absolute error as a hypothesis and proves a power saving along almost every sample for **all sufficiently large real parameters**. The construction of the random measure, the underlying Green operator, the annealed renewal estimate, the coupling, and the bound in mean are outside this Lean proof.

Let \(\mu\) be a finite measure, including the case of a probability law. Let \(C(\omega)\) be finite and nonnegative almost everywhere, and let \(N(\omega,x)\) be real valued and nondecreasing on \([1,\infty)\) on one full-measure set of samples. Assume that some deterministic \(d>0\) and \(M\ge0\) satisfy the following for every sufficiently large real \(x\). The absolute error is integrable and

\[
 \int |N(\omega,x)/x-C(\omega)|\,d\mu(\omega) \le M x^{-d}.
\]

Then there is a **deterministic** \(\delta>0\) such that for almost every \(\omega\) there is \(K(\omega)>0\) with both bounds

\[
 |N(\omega,x)/x-C(\omega)|\le K(\omega)x^{-\delta}, \qquad
 |N(\omega,x)-x C(\omega)|\le K(\omega)x^{1-\delta}
\]

for every sufficiently large real \(x\), with a threshold that may depend on the sample. This includes the counting-function application by taking the real coercion of the count and \(C=c_\gamma\mu_\gamma(D)\). The hypotheses do not require independence, continuity of the sample paths or joint measurability. Integrability of each absolute error explicitly accompanies its Bochner integral so a nonintegrable function cannot satisfy the mean hypothesis merely by mathlib's integral convention.

## Proof and quantifiers

* **WeylRate.MeanBound** packages the mean hypothesis for \(x\ge1\). The theorem **mean_to_pathwise** gives both bounds from that version. The final theorem **eventual_mean_to_pathwise** handles an arbitrary deterministic starting threshold by applying the former theorem to \(G(\omega,x)=N(\omega,T x)/T\), for a sufficiently large deterministic \(T\ge1\), and rescaling back.
* **grid_tail** uses Markov's inequality. For any integer \(k>0\) with \(kd\ge3\), the measure that the normalized error at \(n^k\) is at least \(1/n\) is at most \(M/n^2\). **summable_majorant** proves summability for \(n=j+2\) by telescoping. **ae_grid** applies mathlib's first Borel–Cantelli lemma to obtain a single full-measure event with this grid control eventually.
* **grid_gap** proves \(n((n+1)^k-n^k)\le3^kn^k\) by induction. **between_powers** uses both neighboring grid bounds and monotonicity of the count itself. It bounds the absolute normalized error at each point between consecutive powers by \((1+3^k(C+1))/n\). **interpolate** uses \(n=\lfloor x^{1/k}\rfloor\) and \(x^{1/k}\le2n\) for the required real-parameter estimate.
* **ae_power_saving** gives the explicit exponent \(1/k\) and constant \(2(1+3^k(C+1))\) under the mean hypothesis for \(x\ge1\). The proof of **mean_to_pathwise** chooses the integer \(k\) before passing to almost every sample. Compared with the paper's grid proof the threshold \(1/n\) is chosen directly. The exact value of the implied constant or the optimal exponent is not needed here.

## Reproduction and dependencies

Use a built mathlib4 checkout at commit 58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf with Lean 4.37.1. The imported mathlib modules are MeasureTheory.OuterMeasure.BorelCantelli, MeasureTheory.Integral.Bochner.Basic, Analysis.SpecialFunctions.Pow.Real and the FieldSimp, Linarith, GCongr, Positivity and Ring tactics. The proof uses ordinary real arithmetic, real powers, filters, the Lebesgue integral, Markov's inequality and first Borel–Cantelli.

In this directory run

~~~sh
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
~~~

The script checks the mathlib revision and Lean version, copies the source to a fresh temporary directory and compiles it with warnings treated as errors. It checks all nine theorem axiom reports against the expected lists and records the source SHA-256. Every list contains only propext, Classical.choice and Quot.sound. The receipt was produced on x86_64 Linux. The version line can differ on another platform. No proof is unfinished.
