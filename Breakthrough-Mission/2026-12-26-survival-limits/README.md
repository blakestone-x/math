# What can the survival of a system reveal about its starting conditions?

**Session 5 · 26 December 2026 · Proposed classification with internal adversarial review**

[Seven-page paper](classification.pdf) · [Editable LaTeX](classification.tex) · [Proof in Markdown](classification.md) · [Checks](check_limits.py) · [Transcript](checks.txt) · [Project status](../CURRENT.md)

At each step, pool the resources of several independent groups, charge one unit and keep whatever remains. At the critical starting balance, groups with unusually large resources can keep the system going. Do these rare events wash out after many steps? Can we tell from survival alone how large they were?

The proposed answer is unusually precise. Watch the **total probability of survival over windows of generations** at larger and larger scales. Whenever the rescaled window data converge, they determine an entire weighted distribution of starting sizes at those scales. Conversely, that distribution determines every limiting window with no mass on its endpoints. The unscaled starting law need not be recoverable.

## What becomes possible

* **Construct a prescribed collection of bursts.** Measure time in units of $N$ generations and multiply survival sums by $(m-1)^2 N$, where $m$ is the group size. If bursts at times $r_i>0$ have limiting masses $u_i$, the exact condition on the singular part is $\sum r_i u_i\le1$. A burst of mass $1/2$ at time 1 and another of mass $1/4$ at time 2 are possible together. Any increase of either with the other fixed is impossible. The proof gives a fixed starting law realizing the pair on a subsequence. A continuous background may accompany the bursts.
* **Go beyond isolated spikes.** An arbitrary positive singular measure $\omega$ on positive times is realizable as the entire singular part precisely when $\int x\,\omega(dx)\le1$. This includes distributions supported on zero-length sets with no atoms. See [Theorem 2 and its realization proof](classification.md#the-singular-component).
* **Realize all admissible limits with one law.** One fixed choice of starting probabilities exhibits every possible limiting survival measure along different subsequences. The family even encodes arbitrary two-sided binary sequences under repeated fourfold magnification, within the absolutely continuous limits alone. See [dilation and irregularity](classification.md#dilation-and-irregularity).
* **Recover the initial data.** The homeomorphism in [Theorem 1](classification.md#observable-and-result) identifies what can be recovered and which weights to use. Atoms at zero and infinity in that compactified distribution retain information about scales far smaller or larger than the observation scale.

The theorem is for a fixed deterministic arity and nonconstant critical nonnegative integer laws with finite tilted first moment. It concerns convergence against continuous tests supported away from zero and infinity. A single site's asymptotic can fail even when every such test converges. We give no claim about random arity, noninteger inputs, genealogy, or a complete one-site law without regularity.

## The key step

At short rescaled times the initial defect of a generating function can be read directly from the later defect by a two-sided inequality. Integrating in the frequency gives the boundary response of a canonical system, even for initial data with no power exponent. De Branges uniqueness recovers the entire time trajectory. In reverse, the survival measure determines that trajectory by a scalar differential equation with a boundary condition at infinity.

The second step is a measure identity, equation (7). A mass at location $x$ at time $v$ reaches zero at time $x+v$ if followed under drift. Combining two inputs with projected arrival times $r,w$ at time $v$ gives arrival time $r+w-v$. Integration over $v$ makes this contribution absolutely continuous. This leaves a uniquely identifiable singular component from the original inputs. Uniform domination and the singular initial time are treated separately in the proof.

## Correction and literature comparison

**The earlier binary power-law proof is not a priority claim.** Our [first checkpoint](../2026-12-26-stable-DR/README.md) missed two earlier, related public proof proposals posted on 17 December. [Xinglang Zhang and Zhiqing Cui, OpenRSI #2071](https://github.com/OpenRSI-Foundation/physics-commons/issues/2071) supplied [two-frequency entrance data](https://github.com/DelicateNorman/pc-open-questions-20261216/blob/1660232fb00ecf60ff0440f4e38b41d6294800f8/resample/entrance.md) and [inverse-string identification](https://github.com/DelicateNorman/pc-open-questions-20261216/blob/1660232fb00ecf60ff0440f4e38b41d6294800f8/resample/identify.md). [Bo Chen, §§3–4, especially §4.5 (12)–(13)](https://github.com/bochencs/pc90217-derrida-retaux-resampling-crossover/blob/ab5a842698f7d7a1a56f9a8c1f87859109c5c98f/PROOF.md) develops the argument, including the endpoint and local law. See the [maintainer qualification](https://github.com/OpenRSI-Foundation/physics-commons/issues/2294#issuecomment-8096507013). These drafts are related and do not constitute two independent validations.

* [Chen, Dagard, Derrida and Shi (41)–(50)](https://arxiv.org/pdf/2001.00853#page=12) and [Chen, Hu and Shi (1.5)](https://arxiv.org/pdf/2108.05610#page=4) give the original binary prediction for power tails. [Chen and Shi, Theorem 1.1](https://arxiv.org/pdf/2006.06140#page=3) establishes product order for exponents strictly between two and four. The defect estimate uses [Chen et al. (29), Lemma 7](https://arxiv.org/pdf/1705.04787#page=16).
* [Aïdékon, Chen, Hu and Shi, Conjecture 1.2 and Theorem 1.3](https://arxiv.org/pdf/2612.25036#page=4) distinguish a pointwise constant from order bounds under stronger exponential integrability. [Kortchemski, version 2](https://hexagonmath.org/2612.02330v2) treats a finite tilted third moment. [Generalized DR processes, Theorem 5.5](https://arxiv.org/pdf/2411.12189#page=26) studies weak process convergence under a rescaling of discrete dynamics. The observable here is survival in a fixed recursion.
* The separate [probability project at a7c9bdf](https://github.com/blakestone-x/math/tree/a7c9bdf929c89e8640f378ff9b4c14dda13d7df4/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226) already gives proposed results for the lattice criterion, product regular variation and the converse, including a marginal analysis. We stopped treating those as separate targets. Our classification concerns every subsequential time measure, including non-self-similar ones.
* [Menon and Pego, Theorems 2.2–2.8 and §§9–10](https://arxiv.org/pdf/nlin/0609026#page=11) are a close structural precedent for inverse parametrization, universal orbits and dilation in solvable Smoluchowski coagulation. Their three kernels and observation of cluster distributions differ from the discrete loss mechanism here. We credit this precedent for interpreting the result. [Eckhardt, Kostenko and Teschl, §2.1, Theorem 2.2 and Lemma 2.6](https://arxiv.org/pdf/1412.0277#page=4) supply the external inverse theorem.

Renewed searches covered primary papers, recent preprints, OpenRSI issues, linked proof repositories and concurrent main. Terms included discrete critical survival, scaling attractor, subsequential and log-periodic limits, arbitrary laws, compactification, singular measures, inverse strings, spikes and regular variation. We found no equivalent classification or sharp singular-measure realization for this recursion. Search coverage is incomplete. No worldwide priority or external peer review is asserted.

## Verification and limits of evidence

Two mathematical reviewers independently attacked the initial identification and the singular component during development. Two further AI reviews examined the assembled proof, one starting from the statement and another focusing on the inverse theorem and measure identity. They checked the terminal case of bounded product, the left endpoint of the drift equation, the missing first moment at infinity, nonuniform behavior at time zero and the universal construction. The separate review of the full singular realization also covered infinite mass near zero. The text incorporates clarifications on the excluded constant input, right limits, integrability and the meaning of periodicity. No unresolved proof gap was identified in these internal checks.

A separate end-to-end review of the first paper covered the centered nonlinear error, spectral sign, terminal boundary, lattice ties and counterexamples. Three transcription errors were repaired in the assembled source and PDF, including a missing opening bracket on the measure space, a stray bracket on a link and a corrupted little-oh term. We also corrected the estimate cited for summing the lattice bound. The [original revision](https://github.com/blakestone-x/math/tree/129380c045c73209e4020146051b8f5c60f654e8/Breakthrough-Mission/2026-12-26-stable-DR) is retained in history.

Run the commands below from this directory. The new check uses Python 3.12 and SymPy 1.14. The earlier scripts also use mpmath, NumPy and SciPy. Both LaTeX sources compile with pdfLaTeX and standard TeX Live packages.

~~~sh
python3 check_limits.py | diff -u checks.txt -
pdflatex -halt-on-error classification.tex
pdflatex -halt-on-error classification.tex
cd ../2026-12-26-stable-DR
python3 check_lattice.py
python3 check_scaling.py
OPENBLAS_NUM_THREADS=1 python3 experiment.py
pdflatex -halt-on-error paper.tex
pdflatex -halt-on-error paper.tex
~~~

The new program computes 72 exact rational tests using ordinary probability convolution, checks the shifted measure equation, the canonical sign and both endpoint formulas symbolically, then bounds a burst by inclusion-exclusion. For the last diagnostic alone we vary the initial law with $K$. A critical input on $\{0,K\}$ has positive probability $1/(1+(aK-1)m^K)$. Below generation $K$, survival is exactly the union of the events that one of the leaves was positive. This checks the normalization independently. The fixed-law construction in the proof supplies sharpness for the actual theorem.

The earlier rerun matched the saved output exactly, including 504 positive-site recursions, 240 exact transform cases and 16 high-precision comparisons. Both manuscripts were compiled twice and the rendered output inspected. No finite computation is used to infer a limit. Lean and Lake were unavailable here, so there is no formal coverage or axiom audit of these analytical proofs.

A further research question is whether one can reconstruct the weighted initial law stably from finitely many noisy time windows. The homeomorphism gives qualitative continuity in the stated topologies. It gives no error rate for such finite data.
