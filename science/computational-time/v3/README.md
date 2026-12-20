# Time from interventions

Research release 03 • 19 December 2026 • For independent review

Start with **Time-from-interventions.pdf**. For the central claim read Chapters 1, 2, 3 and 4 of **Depth-and-geometry-proofs.pdf**. Chapter 2, Section 7 also evaluates a symmetric-cone integral asked about in a 2021 problem list on noncommutative probability, using a classical beta integral. The other chapters are supporting or independent research notes. Each chapter uses its own notation, references and equation numbers. No file from an earlier release is required.

## The most consequential claim

Within the class of finite-dimensional proper convex cone orders of a given dimension, the Lorentz cone uniquely minimizes the supremum over order intervals of the probability that an independent uniform sample forms a chain. This holds for each fixed sample size of at least two. The one-bit intervention model makes this probability the chance of needing all available serial rounds at any error below one half. For two sites in four dimensions, the best possible supremum is 0.10.

Read **scan.md** for the short proof from the moment comparison in **tip.md**. The key step equates an exponentially weighted average of full-window chain probabilities to a constant divided by a predecessor moment in a planar cap. The sharp Riesz–Sobolev inequality is an external mathematical input. All external citations in the chapters refer to prior results or background. They do not certify the new arguments.

There is no proof here that nature optimizes the statistic, that the dimension is necessarily four, or that subjective passage or an arrow of time follows from computation. A latent dependency order and a model of permissible intervention are assumed. Uniform reflection is an exact obstruction to determining an absolute arrow from these undirected costs alone. The clock theorem counts rounds, while the laboratory model gives other work for free.

## Chapter map

| Chapter | Source | Subject |
|---|---|---|
| 1 | bridge.md | What undirected parallelism reveals and what it cannot reveal |
| 2 | scan.md | Extremal theorem, counterexample and scan test |
| 3 | processes.md | One-bit simulation, exact rank law and convergence |
| 4 | tip.md | Predecessor moments, shape and variable density |
| 5 | tip_checks.md | Optimal power in the stability estimate |
| 6 | tip_empirical.md | Finite bias and correction in homogeneous cones |
| 7 | three.md | A controlled experiment with an accessible section |
| 8 | chainrigidity.md | A separate characterization from a single uniform window |
| 9 | overlap.md | Relative variance of overlapping chain counts |
| 10 | extrapolation.md | High-order estimation and finite controls |
| 11 | finiteclock.md | Stopping times, affine recovery and dimension |
| 12 | depthshape.md | Background on longest paths and a four-event test, carried forward from release 02 |
| 13 | depth.md | Flagged links, qubit relays and quantum simulation |
| 14 | curvature.md | Density, conformal clocks and feedback circuits |
| 15 | pairlaw.md | Identifying a restricted family of Einstein diamonds |
| 16 | counts.md | Shared records and count statistics |
| 17 | gateaudit.md | Three coordinates under reversible interaction |
| 18 | realtype.md | Weaker control hypotheses |
| 19 | structure.md | Quantum subsystems and local frames |
| 20 | qudits.md | Pair operations on a connected graph |
| 21 | highdim.md | Higher-dimensional quantum sites |

The last five mathematical notes are a separate candidate contribution to quantum foundations. They address restricted formulations. See particularly the scope and recent related work in qudits.md. No priority claim or external peer review is implied.

## Verification

The included log was generated on Linux using Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0, mpmath 1.3.0 and g++ 14.2.0. Use these commands from the extracted directory. Existing numerical dependencies suffice. There is no network step.

~~~sh
sha256sum -c SHA256SUMS --quiet
python3 verify.py
python3 verify.py --full
~~~

The first Python command runs the 15 Python checks and validates recorded numerical output. The full command also compiles and runs five C++17 programs in a temporary directory. Both checks rerun the seeded stopping simulation. Full mode additionally regenerates both chain and path data. Recorded CSV comparisons are byte for byte. Other compilers or numerical libraries can change floating-point last digits and random sampling. Inspect such differences before interpreting a failed byte comparison. Keep assertions enabled. The scripts do not regenerate the typeset PDFs.

- **orientation_check.py** receives the undirected graph only for inference. The hidden direction is used to score predictions.
- **scan_check.py** verifies cap identities, the exact square-cone example and the inversion of two finite empirical maxima. The cutoff of 40 deliberately exposes selection bias.
- **tip_sample.cpp** compares cap membership, population ranks and empirical ranks on the same synthetic orders. Its 96 independent replicates per setting use a fixed retained size. These are illustrations of finite bias, not a convergence study at growing retained size.
- **process_check.py** independently compares adaptive simulation to the finite formulas on small examples. The proof of convergence is analytic.
- **chains.cpp** generates chains.csv. Each row gives a chain length and floating-point count for one sample. **chain_sample_check.py** computes the exact finite comparisons reported in Chapter 10. **overlap_sample.cpp** separately uses checked integer counts for one 65,536-site sample through length 16. **midpoint_check.cpp** uses the same sample, so its conclusions are not independent replications.
- **finiteclock_check.py** generates finiteclock.csv from the stopping experiment. The interval estimates use new observations with a stopping rule. They do not correct an old raw height ratio retrospectively.
- **packing.cpp** produces packing.csv with 132 numerical lower bounds on optimal error across 33 sampled qubit orders. It forms the cover graph, proposes a budget of 25%, 50%, 75% or 90% of the measured height rounded down with a minimum of one, and seeks up to 48 edge-disjoint paths with one more vertex than the budget. At each stage dynamic programming selects a path of largest survival among remaining edges. For M fully active paths the schedule cost is at least 4 to the power M. The Poisson-binomial distribution of M and the relaxed optimization in Chapter 13 yield a conservative bound. It is neither an estimate of the true optimum nor an empirical proof of its limit. The sampled order uses floating-point comparisons.
- **verification.txt** preserves all reported diagnostics and failures of finite approximations. Passing the tests verifies particular computations. It does not machine-check the proofs.

The archive includes the Markdown source of the mathematical chapters, the overview text, both rendered PDFs, numerical code and results, and SHA256SUMS. All numerical data are synthetic.
