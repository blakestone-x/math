# The global two-probe maximum at matched heat

**19 December 2026 · Proposed computer-assisted theorem**

[One-page brief](brief.pdf) · [Paper](optimum.md) ([PDF](optimum.pdf)) · [Optimal routing](../2026-12-19-local/frontier.md) · [Local inequality](../2026-12-19-basin/larger.md)

The maximum reciprocal power with two individually balanced Fermi probes is **0.37038077406153** to the displayed precision. This is a **17.08064625%** improvement over the direct maximum. The hot and cold temperatures are 2 and 1, each terminal has one mode, and the heat budget is the direct maximum-power heat $Q_*=1.520925068455\ldots$. The same optimum holds at equality and under the cap. It is unique in bias, probe states and transmission probabilities almost everywhere, up to particle-hole reflection and relabeling. Phases can vary. Every state with absolute power loss at most $10^{-8}$ lies within Euclidean distance $0.001$ of the optimum in the five state coordinates after those symmetries.

The upper bound includes arbitrary probe potentials, arbitrary positive temperatures and measurable reciprocal probabilities with incident sums at most one. It closes the gap to the [previous ceiling](../2026-12-19-three-probe-separation/separation.md). The optimum uses full swaps with eight routing changes, including a return to both lead contacts at high energy. Finite passive rational filters approach it with the [sharp determinant degree and delay costs](../2026-12-19-heat-cost/README.md) and [location tradeoffs](../2026-12-19-locations/README.md) previously obtained in a local state box. Those asymptotic results now hold globally.

## Proof and replay

| Region | Method | Certificate |
|---|---|---|
| All biases and unbounded probe parameters outside (3) | High-bias exclusion, binary cuts and affine prices | [Verifier](verify.cpp), [prices](prices.txt), [trees](trees.txt), [log](replay.log) |
| Compact box (3) | One-sided interpolation at 32 state vertices per priced box | [Verifier](middle.cpp), [choices](choices.txt), [log](middle.log) |
| Radius 0.010 around the optimum | Local quadratic power loss | [Larger cube](../2026-12-19-basin/larger.md) |
| Exact center | Existence, balance, unique optimal swaps | [Local theorem](../2026-12-19-local/frontier.md) |

For the two new checks, use Python 3.11 or newer, GNU C++17 with signed 128-bit integers and UBSan, assertions enabled, and the sibling [contact enclosures](../2026-12-19-contacts/README.md). Run from this directory. Each check takes several minutes on a single CPU. The scripts compile temporary executables, require no optimization packages, and recompute the integer bounds from the supplied data.

~~~sh
python3 -B replay.py
python3 -B middle.py
~~~

The [exterior driver](replay.py) covers all 240 bias panels and the unbounded tail. The [middle driver](middle.py) verifies a grid of 86,017 Fermi values and two primitives, then checks 60,596 priced boxes and 1,357 local boxes. The arithmetic ledger is in section 5. Both trees can be checked independently of their discovery searches. For the remaining inputs, follow the replay guides for the [local optimum](../2026-12-19-local/README.md) and [larger cube](../2026-12-19-basin/README.md), including the radius 0.010 check.

The optional [quadrature comparison](quadrature.py) requires SciPy. It independently integrates the maximum of the three unpruned pairings. The samples include the vertex giving the largest total bound, with the interpolation charge omitted in both evaluations. The [output](quadrature.log) has no role in the proof. To reproduce it and rebuild the paper with Pandoc and pdfLaTeX, run

~~~sh
OPENBLAS_NUM_THREADS=1 python3 -B quadrature.py
pandoc optimum.md --pdf-engine=pdflatex -o optimum.pdf
~~~

## Discovery and scope

The exterior search refined the earlier 0.37530 tree. The middle search used a numerical affine price seed and a short quasi-Newton minimization of the integrated reward at box centers. It rounded candidate prices, checked the vertices and split failed boxes along a coordinate with high weighted squared width. Neither a local optimizer nor numerical quadrature is needed to accept the resulting certificates.

This is an AI-assisted mathematical proposal for independent review. The ideal model includes no leak or control cost. The proof concerns one specified temperature pair and heat budget and makes no fabrication or stability claim.

## Additional audits

The [stress replay](stress.py) removes both shortcuts for pruning the matchings and doubles the error allowances for primitive integration, chords and crossing slivers. The [integer output](stress.log) from this variant tests 1,165,649,089 chords and still puts the maximum outside the local cube below 0.370380761. This is a check on the shortcuts and sensitivity to error margins, using the same subdivision and arithmetic method.

The [precision check](precise.py) refines the direct heat with 107 bisections and evaluates the stationary Lagrangian at the supplied decimal center. At the exact root its gradient vanishes. Taylor's theorem therefore bounds the difference by half the sum of absolute Hessian entries over the root box times the squared coordinate radius. The [output](precise.log) encloses $P_0$ strictly between 0.370380774061530942713074135615765 and 0.370380774061530942713074135615766. These digits describe the ideal model.

~~~sh
python3 -B precise.py
python3 -B stress.py
~~~

Use pdfLaTeX on the [brief source](brief.tex) to rebuild it.
