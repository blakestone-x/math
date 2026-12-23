# Verification, prior work and research decisions

23 December 2026 · [Theorem](README.md) · [Mixed failures](mixed.md) · [Proof](proof.md) · [Previous research log](../2026-12-23-parity/notes.md)

## Scope and labels

**LEAN-VERIFIED** The sharp statement concerns a growing robustness requirement at diameter two. We chose it because the [previous parity recurrence](../2026-12-23-parity/lean/ComparisonStrong.lean) has a verified ceiling of $\sqrt2-1$, whereas the ratio for $2m$ common neighbors can in principle approach $1/2$. The proof starts from multiple representations and treats inverse-pair conflicts algebraically. No change to the status of earlier work is intended.

**PARTIAL** For fixed $m$ this gives a quantitative lower bound. It leaves the exact coefficient undetermined in general, in particular for the ordinary problem with one short route required. The limit does not cover multiplicity proportional to degree. The factorial in the proof gives very large sufficient thresholds. The result is a continuation of the [circulant research track](../2026-12-23/README.md), without a claim of three independent citations for the newly separated parameters $r,j$.

## Reproduction

From this directory, with Git, elan, Lean 4.36.0 and standard shell tools, run

```sh
set -e
mkdir -p .replay
./verify.sh > .replay/fresh.log
python3 audit.py .replay/fresh.log
./kernel.sh
```

* [`verify.sh`](verify.sh) pins Mathlib to `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. It accepts a local checkout at that revision as its first argument. It builds in a fresh directory under `.replay/` with the earlier repository proofs listed explicitly. Keep the parent directory structure. The [transcript](verification.txt) has 58 local modules, including 16 in this release, and 65 axiom reports. The only foundational axioms reported are `propext`, `Classical.choice` and `Quot.sound`. The proof uses no `sorry`, added axiom or native decision procedure.
* [`Replay.lean`](Replay.lean) loads the external dependencies into an environment without the local modules, rejects local axiom declarations, then replays all 728 local declarations through Lean's kernel. [`kernel.sh`](kernel.sh) checks all 58 module names from the transcript and looks for six final theorems in the resulting environment. [Replay log](kernel.txt). This uses the same Lean kernel.
* The arithmetic and theorem statements are formalized. The notation in the papers, the translations from their terminology and the assessment of priority remain matters for human review. See the [source comparison](README.md) and [mixed-failure comparison](mixed.md).
* [`audit.py`](audit.py) checks the transcript for unexpected axioms, compares the two full theorem excerpts with their Lean sources, scans all local modules for proof placeholders, and reruns both Python tests. With no argument it uses the saved transcript. Run Python with assertions enabled.
* The small tests use the Python standard library. [`brief.py`](brief.py) builds the PDF using Python, ReportLab and Open Sans and Noto Serif fonts. Rebuild it with `python3 brief.py`.

## Refutation attempts

**FAILED** Reducing the horizontal window to a small multiple of the modulus without controlling the slope differences can miss targets. The [pilot](pilot.py) varies the exponent of the vertical shift in nine small tests. In the fifth-power runs the count of targets with fewer than $n-6$ usable labels was 468, 2,272 and 1,520. In all 7,864 inverse collisions in those runs the elimination identity held, with at most four labels per carry tuple. The cubic trial reached six labels in one group. These experiments motivated checking the leading coefficient symbolically. [Raw output](pilot.txt)

**FAILED** In the [outage experiment](outages.py), four deliberately undersized product constructions missed entire targets before any failures. All the minimizing labels in those four runs were quarter turns. A jump from a repair rectangle would need a second jump with label zero or a half-turn to reach those layers, and those labels were omitted. The line coverage lemma is essential. The proof uses $p-q$ divisible by the slope differences and a wider interval before taking the large-degree limit.

**PARTIAL** The other four toy constructions passed all tested deletions. In the order-924, degree-168 example there were four common neighbors in the worst case before deletion and two in the worst case over all 84 single-type failures. In the order-420, degree-132 example the corresponding minima were eight, six and four through all 2,145 two-type deletions. The bitset calculation is checked against direct enumeration before failures. [Raw output](outages.txt). These small cases do not meet all the asymptotic construction hypotheses. Neither script enters the proof.

## Decisions that changed the bound

* The first bound allowed seven integer carries in each of four places. Centering only the horizontal coordinate and using $2a\ne0$ for the label gives $2,2,3,3$ choices. The maximum number of bad labels falls from 9,604 to 144.
* A separate repair for each exceptional label initially cost $6Rp$. Putting the rectangles on a quarter-turn and choosing the sign of the second jump according to the target reduces that to $4Rp$. We only need each step position to avoid its own negatives. This permits $R^2\ge2k$.
* Choosing $n$ proportional to the requested $m$ inside a factorial construction gives a degree threshold depending on $m$. To keep the conclusion uniform, freeze $k$ after choosing the desired coefficient, then take a full cyclic preimage. The rounding overhead is at most $k$ units of multiplicity.
* The upper bound counts *unordered* two-step representations when a generator pair can fail. The direct edge corresponds to the representation with one zero. Omitting that possibility would give the wrong source comparison.

## Prior-work check

Searches on 23 December 2026 included a repeat after deriving the two-budget formula. We checked arXiv, DataCite, Crossref and public GitHub pull requests, including AI-assisted projects. Queries combined “circulant” or “Cayley” with “fault diameter”, “wide diameter”, “inverse pairs”, “generator pairs”, “common neighbors”, “diameter two”, “vertex-disjoint”, “degree diameter”, “robust circulants”, “asymptotically” and “disjoint paths”. We also checked “difference bases” with “multiplicity” and “symmetric difference bases”. OpenAlex and Semantic Scholar returned HTTP 429 on the repeat queries. The search was incomplete.

| Work | Relevance to this claim |
| --- | --- |
| [Repository source, definition and counting argument](../Robust-Circulants-Disjoint-Paths-0415/Robust-Undirected-Circulants-Disjoint-Short-Paths-Exact-Exponential-Rate-Review-0415.tex) | Defines the three extremal functions and gives the counting comparison and large-diameter rate. We specialize the definitions to diameter two. |
| [Ishii, Kawamura, Kobayashi and Makino, Discrete Applied Mathematics 327 (2023), 96–100](https://doi.org/10.1016/j.dam.2022.12.007) | Broader motivation for the path condition. The bibliographic record and the repository's discussion were used. The external paper's concluding question is not quoted here. |
| [Lewis](https://arxiv.org/abs/1506.02844) and [Bevan, Erskine and Lewis](https://arxiv.org/abs/1506.04962) | Background on ordinary diameter-two bounds and the arbitrary-degree problem. |
| [Jia and Shen, cyclic bases](https://arxiv.org/abs/2612.32407) and [deletion problem](https://arxiv.org/abs/2612.35261) | Directed cyclic bases. The second paper credits AI-assisted work. Signed generators and their global deletion are additional constraints here. |
| [Truth Mines 892](https://github.com/tomato414941/truth-mines/pull/892) and [Solved Conjectures 51](https://github.com/vincentkoc/solved-conjectures/pull/51) | Public Lean submissions on exact-degree limits. The latter explicitly describes symmetric rectangular lifts, exceptional layers and involution padding. No priority is claimed for those tools. |
| [Co-degree conditions for fault-tolerant mutual-visibility problems](https://arxiv.org/abs/2612.20000) | Considers disjoint shortest paths for specified sets of endpoints and restrictions on their interior vertices. The present problem concerns maximum order and global generator failures. |
| [Previous parity and robust bounds](../2026-12-23-parity/robust.md) | Already prove the normalized lower coefficient $\sqrt2-1$ for every positive multiplicity with a common threshold. The new argument uses that project's preimage and padding code and the earlier [centered congruence solver](../2026-12-23-exact-degrees/circulants/lean/Increments.lean). |

We found no matching two-budget asymptotic in the accessible results. **External priority remains unconfirmed.** The conclusion about the maximum order does not require a novelty assumption.

## Next experiment

The construction uses $O(\sqrt m)$ extra labels' worth of jumps for the two exceptional targets in the first coordinate. Can translations with several slopes per label cover those targets within the ordinary lines? The first test should count which quarter-turn targets lose all routes when one removes the rectangles and changes just a few slopes. A lower overhead would improve the fixed-multiplicity bound and move the first strict improvement closer to $m=1$.
