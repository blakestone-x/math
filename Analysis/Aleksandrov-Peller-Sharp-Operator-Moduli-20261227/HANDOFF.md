# Research handoff · 27 December 2026

**28 December 2026** · [Operator and trace class Lipschitz functions on the plane](Entropy/Plane/README.md). Proposed answers to [Aleksandrov–Peller §4](https://arxiv.org/pdf/2402.09843v1#page=7). One compactly supported real $C^1$ function is uniformly Lipschitz in every Schatten norm $1\le p\le2$ but fails the operator norm estimate on every disk about zero. Includes the sharp reverse inclusion, an exact two-symbol characterization, finite tests in Gohberg–Krein ideals and a local criterion for compact normals. [Manuscript](Entropy/Plane/paper.pdf) · [Internal reviews](Entropy/Plane/reviews/README.md) · [Fifteen supporting Lean results](Entropy/Plane/formal/README.md) · [Handoff](Entropy/Plane/HANDOFF.md)

[Sharp operator perturbation bounds on every compact Euclidean spectrum](Entropy/Plane/README.md). One Lipschitz function works at every scale and rank budget $N\ge2$ on every prescribed commuting selfadjoint tuple with that spectrum. The proposed sharp order is $h(1+\log\min\{N,P(E,h)\})$ in each fixed dimension. Includes ordinary perturbations of normal operators and sharp Schatten commutator ratios for $p\ge2$.

**28 December 2026** · [Quantum information and disturbance](Quantum/README.md) · [Sharp scalar compressions for three Hermitian matrices](Quantum/Variance/README.md) · [Research handoff](Quantum/HANDOFF.md)

[Statements, significance and navigation](README.md) · [PDF](paper.pdf) · [Source](paper.tex) · [Independent reports](reviews) · [Earlier program](../Morgenshtern-Candes-Sharp-Positive-Superresolution-20261226/FINDINGS.md)

## Status

The main open question targeted is the sharpness at a prescribed perturbation of the Aleksandrov–Peller logarithm. The manuscript proposes a full proof in Theorem 1. The key short argument for the Lipschitz case is in [tree.tex](tree.tex), independent of the general construction for higher differences. The unitary and normal operator sections can also be read separately. Treat all answers as proposed until specialist review. Consult [the searches and limitations](reviews/ap-priority-cmb.md) before making any priority statement.

## Reconstruction and stress tests

1. Start with binary words of depth n. Set $D_{xx}=\sum x_j32^{-j}$ and take the alternating sum of the prefix projection increments starting with a minus sign. The signed first differing bit gives mass between $1/2$ and 1 in each group in every row. Arbitrary nonnegative weights require summing the error over earlier bits for each later coefficient. Arguing that every single group still has the right sign would be wrong.
2. Solve the commutator equation off the diagonal using $X_{ij}=Y_{ij}/(\lambda_j-\lambda_i)$. The first commutator loses the diagonal and has norm at most two. Division costs at most twice the inverse separation in norm by Cauchy–Schwarz in each row and column. This estimate is essential at a prescribed scale. Taking just a derivative at zero would lose control of the scale.
3. For order p, localize polynomials of degree $p-1$ at nodes. A mixed difference with $p-1$ scalar steps exposes the function values on the tree. Use a finite grid identity to control it by pure differences. Check both [the reduction](higher.tex) and [the independent audit](reviews/ap-higher-audit.md). The factors in that reduction need not be uniform in p.
4. For the half-line endpoint, summing the triangular costs of all row groups loses the required bound. Keep older column groups as rectangles, then use orthogonality of the disjoint rows. For the normal problem take spectral annuli before division by $z-w$. The two proofs in [normal.tex](normal.tex) allow independent checks of the operator estimates. The unbounded case needs a domain argument.
5. For the disk use moving centers and two zero derivative conditions at every level. In the continuous derivative problem the dimension truncation retains the coarsest levels. In Theorem 1 it retains the finest. See [the audit](reviews/ap-analytic-cmb.md) for details.

## Next operations

* The [formal theorem](formal/LogScale.lean) now proves the Lipschitz lower bound with real orthogonal conjugations in exactly N coordinates, with all small dimensions and scales included. An extension to general moduli would need the weighted kernel lower bound, where individual divided differences can have either sign. Try induction on the coefficient basis, bounding negative terms by a geometric series.
* The higher-order size question now has a proposed solution in [Joint](Joint/README.md). For $p>1$ the binary lower bound alone can miss the answer by an unbounded factor. Read the [countervailing term](Joint/jlower.tex) and [mass estimate](Joint/jchains.tex) before attempting a Schatten input analogue. Start by giving the two endpoint test vectors their actual singular-value weights.
* The singular-value question led to [the sharp Lorentz theorem](ap-lorentz.tex), [the Cauchy test](Trace/README.md) and [the general differential-constraint result](Trace/Constraints/README.md). To test possible converses for restricted frequencies, begin with a symmetric union of long translated intervals in the integers, whose lengths diverge but are small compared to their centers. Compute the weak ideal norm on translates of Fejér kernels. The current tube criterion is sufficient. The estimate for a singular measure does not include an asymptotic.
* Check sources in the remaining original-language literature and recent preprints under the terminology of Schur multipliers, normal intertwining, operator Bernstein inequalities and Dini classes. The extension result may overlap work of Kissin, Shulman and Turowska. Reports in this directory record searches, internal checks and their limits.

Standing instructions in [AGENTS.md](../../AGENTS.md) authorize substantive dated mathematical checkpoints directly on main. Refresh main and preserve concurrent work, never force-push, and verify the remote files. No external correspondence, announcements or journal submissions are authorized.

[Entropy paper](Entropy/README.md) gives a sharp lower bound on every compact real spectrum. Its proof uses hierarchical gaps and the Hilbert transform on each path. The [joint spectrum manuscript](Entropy/Plane/README.md) now proposes the extension to every planar spectrum and beyond.
