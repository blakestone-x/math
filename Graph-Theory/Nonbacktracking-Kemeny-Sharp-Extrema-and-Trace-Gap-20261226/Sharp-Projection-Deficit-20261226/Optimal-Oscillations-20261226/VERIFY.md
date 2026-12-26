# Reproduction and adversarial review

**26 December 2026.** The [paper](paper.pdf) is a proposed proof. The analytic parts, finite certificates, independent diagnostics and Lean statements have separate scopes. All reviewers were AI agents within the research session. There has been no external peer review.

## Run from this directory

```sh
sha256sum --quiet -c SHA256SUMS
./verify.sh
./build.sh
```

The arithmetic checks use Python 3.10 or newer. This run used Python 3.12.14 and SymPy 1.14.0. Only `audit_block.py` requires SymPy. Assertions must be enabled. The verifier runs the 11 programs below, compares each transcript to the file with the same stem and extension `.txt`, and regenerates the coordinates in [curve.tex](curve.tex) with [plot.py](plot.py). Last digits of diagnostic floating-point displays may be platform dependent. Certificate decisions use integer or rational arithmetic. The build needs pdfLaTeX, TikZ, Latin Modern, microtype, standalone, the other packages named in [paper.tex](paper.tex), and Poppler. It runs two passes, rejects warnings and overfull boxes, then renders the plot independently for the README.

The formal check is separate. See [Lean instructions](lean/README.md) and [the successful axiom report](lean/replay.txt). Eighteen component statements are checked. The classification, limit and graph reduction as a whole are outside Lean.

## Inputs

The graph theorem uses the earlier [sharp-deficit paper](../paper.pdf) at commit [ac253a72](https://github.com/blakestone-x/math/commit/ac253a724e9a5ea00ba2f33e2adf8cceed839a65). [Section 2](inputs.tex) lists the inputs, including the exceptional-degree bound in the proof of its stability theorem. Its [terminal certificate and reviews](../VERIFY.md) are prior work. They are not rerun by the new verifier. The uniform terminal theorem and general junction-price results do not require the graph stability theorem. The generalized Huffman theorem is credited to [Goubko](https://arxiv.org/abs/1502.01216v2). A separate proof for the weights in this problem is included in [the fixed-degree review](reviews/ties.md).

## Exact calculations used in the proof

| Program and transcript | What it checks |
|---|---|
| [degree_envelope.py](degree_envelope.py) · [results](degree_envelope.txt) | Partitions of 43, integer quadratic differences on each closed cell, domination by endpoint and vertex tests, dyadic witnesses and the mean-plan identity. |
| [independent_envelope.py](independent_envelope.py) · [results](independent_envelope.txt) | Separate prefix recursion, symbolic midpoint masses, binary insertion, Bernstein sign tests. It covers all 63,261 plans on 45 cells by 65 closed subintervals. It checks 29 quadratic irrational switches, one triple, integer derivative jumps and both extrema. No project table or code is imported. |
| [range_certificate.py](range_certificate.py) · [results](range_certificate.txt) | A second enclosure of the extrema, using the 25 plans, midpoint and tangent estimates and a different logarithm series. |
| [density.py](density.py) · [results](density.txt) | Recomputes the independent envelope, derives primitive polynomials in the phase coordinate and bisects each isolating interval 88 times. Bounds the logarithmic densities to width $10^{-20}$ and the two extreme proportions to width $10^{-16}$. |
| [rounding.py](rounding.py) · [results](rounding.txt) | Interval arithmetic with 45 slots, 24 terms and a $9/1000$ error per limiting score for the omitted binary cross term. All 912 endpoint differences exceed $1/50$. |
| [independent_rounding.py](independent_rounding.py) · [results](independent_rounding.txt) | A separate implementation in $\mathbb Q(\sqrt6)$, 720 slots and 20 terms. Twelve same-count margins exceed $0.04$ and 900 shifted-count margins exceed $0.15$ after the analytical tail deductions. The [fresh report](reviews/fresh.md) gives a third calculation using six runs of outputs. |

The enumeration is exhaustive because a plan is a sorted list of degrees with $\sum(d-2)=43$. Every switch certificate covers a **closed** subinterval. Testing only dyadic sample points would miss the profile that ties at $48+16\sqrt6$. The 912 comparisons apply to an asymptotic score on an explicit family of orders. Affinity in the bounded offset reduces the check to its endpoints. They are not a test of just 912 graphs.

## Supporting checks

| Program and transcript | Independent diagnostic |
|---|---|
| [audit_block.py](audit_block.py) · [results](audit_block.txt) | Rational slack at the two-star estimate, symbolic cancellation for the symmetric inequality, and the three degree residues for the replacement. |
| [phase.py](phase.py) · [results](phase.txt) | A split dynamic program checks the equal-leaf optimum at 13 chosen sizes. The fast formula checks the doubling rule and profile at 958 sizes, including two very large integers. |
| [audit_ties.py](audit_ties.py) · [results](audit_ties.txt) | Enumeration of all 205,003 unlabelled trees on 2 through 18 vertices. All 915 fixed degree classes have one minimizing shape. The program compares full triangle-family lists for graph orders 6 through 22, directly solves the rational hitting and centered arc equations on 45 graphs through order 25, and checks 572 heap computations against the compressed search. |
| [audit_forest.py](audit_forest.py) · [results](audit_forest.txt) | Checks all sorted prefix sums and the squared-error lower bound on 205,002 trees in the walk model and on 1,853 reduced trees with unit leaf weights. The two-vertex case is omitted here. |
| [witness.py](witness.py) · [results](witness.txt) | Replays all 25 ordinary witnesses at scale $2^{25}$ and 11 orders from the rare-profile sequence through scale $2^{80}$. Each search compares 1,066 exact rational costs. |

These examples do not give a first order of validity for the global result. The two search modes of [optimum.py](optimum.py) are documented in the [README](README.md).

## Review trail

* [Component estimate](reviews/collapse.md), [replacement construction](reviews/replacement.md) and [adversarial check](reviews/independent.md) include the failed single-junction bound, the restoration of paths after suppressing zero resistances, and the proof that changing a bounded number of blocks changes the surviving bridge sum by $o(1)$.
* [Uniform phase](reviews/oscillation.md) and [independent envelope](reviews/independent_envelope.md) document two calculations with different recursions, comparisons and logarithm enclosures. [Frequency review](reviews/density.md) verifies the counting and arithmetic consequences.
* [Rounding error](reviews/error.md) also develops narrower window bounds. The paper uses the simpler radius 20. [Extra-profile comparison](reviews/extra-proof.md) and [consequences](reviews/consequences.md) document the additional profile and its frequency.
* [Fixed degrees](reviews/ties.md) checks the equality case, gives a separate proof via a forest and explains the arithmetic complexity. [General prices](reviews/general.md) checks the new network-design theorem and proves uniqueness for the critical example by a perturbation.
* The [fresh overall referee](reviews/fresh.md) checked the reductions and margins independently of their authors. In response we made the fixed-count cancellation explicitly a statement about limiting scores. The finite difference contributes $O(\log T/T)$ on the scaled comparison. The referee took the earlier draft and exhaustive envelope as inputs. The later frequency refinement was checked separately.

Review notes record intermediate versions, sometimes with alternative constants or notation. The manuscript and the executable certificates state the final claims.
