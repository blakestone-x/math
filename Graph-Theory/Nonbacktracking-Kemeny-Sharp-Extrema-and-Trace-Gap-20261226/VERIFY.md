# Verification record

**26 December 2026.** The [manuscript](paper.pdf) contains the arguments for unbounded graph orders and the entire probability interval. The computations test ingredients and examples. The chart uses the analytic curves. Its pixels play no role in the proof.

## Independent internal reviews

Three additional AI agents investigated the electrical and stochastic formulation, the extremal network argument, and prior work and independent checks. They received the same graph conventions and later reviewed proposed proofs. These are internal reviews, with overlapping hypotheses and communication between rounds. They do not constitute external refereeing.

| Record | Tests and concerns |
|---|---|
| [Arc and target review](electric-audit.md) | Signs in the elimination, target boundary conditions, zero resistances, equality and the cycle inverse |
| [Resistance and stability review](resistance-audit.md) | Shortest-cycle switches, small blocks, bridge contacts, changes of degree, stability and lifting |
| [Tree review](leverage-audit.md) | Single-vertex core, loops, parallel bundles, through-flow bound and square-root loss |
| [Binary construction](binary-audit.md) | Improvement over the single-hub bound and double counting of descendant mass |
| [Interpolation review](phase-audit.md) | Independent rational majorants for the entire interval, junction costs and ties |
| [Spectral review](spectral-audit.md) | Alternative isolation via resolvents, reversal pairing and controls sufficient for the cubic theorem |
| [Target sets and memory budgets](design-audit.md) | Grounded flow scaling, exact nine-vertex counterexample and an allocation formula conditional on the flows |

Some notes retain alternate estimates. For example the spectral review gives $20n^2$ via a global energy estimate. Section 7 of the manuscript uses the second reviewer's sharper local estimate $8n^2$ and the real symmetric Schur complement. The phase review uses a separate bound in one small case. The [primary script](phase.py) reproduces the paper's table.

## Reproduce the calculations

Run from this directory in a clean Python 3.12 environment. [Recorded output](checks.txt) uses Python 3.12.14 and the versions in [requirements.txt](requirements.txt). The scripts use no remote inputs. [nauty](https://pallini.di.uniroma1.it/) 2.8.9 supplied `geng` for the optional exhaustive order-eight tests.

```bash
python3 -m pip install -r requirements.txt
bash verify.sh
# Include the larger graph sweeps in the same run.
GENG=/absolute/path/to/geng bash verify.sh
```

| Script | Method and observed coverage |
|---|---|
| [blocks.py](blocks.py) | Integer Bareiss minors after short contraction. Atlas through seven, 583 connected graphs of minimum degree two including cycles, 11,693 pairs, 10,789 augmented block pairs. The six equalities were exactly the pairs in $K_4$. Separately 7,123 biconnected graphs of order eight, 199,444 pairs. Also exact series tests through 30 four-cliques. |
| [audit_leverage.py](audit_leverage.py) | Independent rational tree probabilities from weighted tree counts before and after deletion. All 12,246 admissible labeled graphs through six and 8,019 unlabelled graphs through eight. Minimum variance surplus $1/3$ after subtracting the vertex weights, attained from order six in these tests. |
| [check_walk.py](check_walk.py) | Direct rational arc inverse, killed chain and constrained electrical solves. 78 noncycle trials, 467 targets, plus five separate cycle checks. The edge comparison counter is diagnostic only. |
| [partial.py](partial.py) | Rational matrix identities on the full centered input space. Across selected examples and the atlas, 256 graph and parameter trials with 1,564 target solves. |
| [design.py](design.py) | Killed arc chains against grounded incidence systems with free target divergences. 252 target and parameter trials and ten allocation checks. |
| [phase.py](phase.py) and [check_phase.py](check_phase.py) | Two rational evaluations of the supporting bounds. The smallest slack over the listed corners is $1/900$. The primary script checks the cleared polynomial identities at more points than their degrees, then brackets the roots by rational bisection. |
| [spectral.py](spectral.py) | **Floating point.** 93 graph examples at six probabilities, 558 cases. Direct singular and eigenvalue solves, a generalized eigenvalue check of the reversal estimate and block norms. Results can vary slightly by numerical library. |

The independent graph lists overlap. Counts in different rows should not be added to infer a number of distinct graphs. In particular the order-eight block sweep covers biconnected graphs, and the order-eight tree sweep covers connected simple noncycles of minimum degree two.

## Reproduce the manuscript and Lean checks

* [build.sh](build.sh) uses pdfLaTeX twice, TikZ, the standalone class and Poppler. It also builds both PNGs from the same TikZ sources. Run `bash build.sh`. The reference build used pdfTeX 1.40.26. For the document alone run `pdflatex paper.tex` twice.
* [Lean replay](lean/README.md) gives the pinned commands and the precise scope of the 17 reported results. [Axiom output](lean/replay.txt) includes only `propext`, `Classical.choice` and `Quot.sound`, or a subset.
* Check the distributed files with `sha256sum -c SHA256SUMS` before rebuilding. Other tool versions or build directories may give different PDF bytes.
