# Research log, checks and prior work

23 December 2026 · [Cubic theorem](README.md) · [Ordinary problem](ordinary.md) · [Proof guide](proof.md)

## Decisions and negative experiments

**FAILED** The goal was to improve $\sqrt2-1$ in the ordinary diameter-two problem. The [existing recurrence](../2026-12-23-parity/lean/ComparisonStrong.lean) has a fixed point there. Simply iterating it, or substituting $m=1$ in the [growing-multiplicity result](../2026-12-23-sharp-robust/README.md), does not give a stronger bound.

We tried to leave a whole subgroup of even targets for odd-plus-odd sums. In an outer cyclic label group of order $tw$, require the symmetric set $Y$ to have $b$ labels in every class modulo $t$. Require all residues outside class zero to be sums from different negation orbits. This relaxes the full task. A successful search would still need a construction for the missing class and for mixed sums.

To see the filter used in the programs, the size of $Y$ is $tb$. If a second set supported on the subgroup covered mixed sums perfectly at cost $w/b$, the putative ratio would be

$$\frac{2tw}{(tb+w/b)^2}=\frac{2u}{(1+u)^2},\qquad u=\frac{w}{tb^2}.$$

We tested only $u>\sqrt2-1$, using integer comparisons. This heuristic gives no general upper bound.

* [One label](search/one.py) fixes zero and chooses one lift of each pair of opposite classes, for odd $t$. It tests $(t,w)=(7,3),(9,4),(11,5),(13,6),(15,7)$. The [output](search/one.txt) contains no hit. The enumeration skips boxes with more than ten million choices.
* [Two labels](search/support.cpp) tests $6\le t\le10$ and $w\le2t$. The code chooses signed pairs in class order and handles the two self-inverse labels separately. It prunes when the remaining pairs cannot cover the missing sign classes. [Output](search/two.txt) records completed negative runs. A longer exploratory run for $t=11$ was stopped. No claim is made there.
* These are **FAILED** construction searches. No Lean theorem excludes these parameter ranges or any other approach. The earlier [single cyclic label search](../2026-12-23-parity/notes.md) used a different target condition.

**LEAN-VERIFIED** Switching to two parity classes suggested a use at diameter three. We sought an odd modulus with an efficient signed pattern, so either parity could be used in the doubled group. [The search](search/odd.cpp) at 16 labels returned [order 99](search/seed.txt). The search adapts the earlier [canonical enumeration](../2026-12-23-parity/search.cpp). Only the positive witness enters the proof. Its optimality and the historical origin of these eight representatives are unclaimed.

**PARTIAL** [Independent finite checks](audit.py) count 86 targets with one representation, ten with two and two with three in each parity of the order-198 model. Zero is absent when only distinct orbits are allowed. A direct test of the last joining step in a group of order 6,930 covered all targets. Replacing the odd set by another even set missed 3,465. The test also checked the nine modulus factors for 20 terms of one small progression. [Output](audit.txt). These small models isolate individual mechanisms and do not meet the final asymptotic estimates.

## Prior work checked again

The follow-up search used arXiv, DataCite and GitHub pull requests, including AI-assisted work available on 23 December 2026. Combinations included “circulant” with “degree-diameter”, “diameter three”, “diameter 3”, “fixed diameter”, “99/1024” and “0.09668”, as well as “symmetric cyclic”, “difference bases”, the eight representatives, and Lean and AI terms. For the ordinary question we also checked “diameter two”, “undirected circulants”, “asymptotic”, square-root and cyclic-basis terms. These searches have indexing, date and notation limitations. We found no matching or stronger undirected cubic coefficient in the results examined. **Priority is unconfirmed.**

| Work | Relevance |
| --- | --- |
| [Bevan, Erskine and Lewis](https://arxiv.org/abs/1506.04962), [Lewis](https://arxiv.org/abs/1506.02844), [Feria-Purón, Pérez-Rosés and Ryan](https://arxiv.org/abs/1503.07357) | Source definition, previous lower bounds and finite circulant constructions. The first paper gives $7/125$ through all large degrees at diameter three in preprint Theorem 8(a). |
| [Jia and Shen, lower bounds](https://arxiv.org/abs/2612.32407) and [second paper](https://arxiv.org/abs/2612.35261) | Directed bases, slopes, projections and the delayed-coordinate technique. The [earlier signed adaptation](../2026-12-23-frontiers/circulants/construction.md) describes the contribution of Cinna Davis with OpenAI Codex. |
| [Earlier repo construction](../Undirected-Circulants-Cubic-Coupled-Lifts-0401/README.md) | **INFORMAL PROOF** with an odd-order common kernel. Here the two parity sets live over a common even order and the projected witnesses have prescribed parity. |
| [CSLib Frontier 15698](https://github.com/cslib-community/cslib-frontier/pull/15698) | Public submission on symmetric cyclic triple bases, reporting $3/49$ and $255/4096$. |
| [Truth Mines 892](https://github.com/tomato414941/truth-mines/pull/892) | Public Lean submission on existence of the limit for every fixed diameter, with a characterization by signed templates. Its statement leaves the numerical value open. We prove the all-large-degree inequality directly. |
| [Truth Mines 879](https://github.com/tomato414941/truth-mines/pull/879) and [885](https://github.com/tomato414941/truth-mines/pull/885) | Counting constants for directed generators, where a jump and its reverse need not both be present. No inference from their constants to the same undirected constants is used. |

## Reproduction

The Lean toolchain is 4.36.0 with Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. [verify.sh](verify.sh) compiles into a fresh directory and [kernel.sh](kernel.sh) uses [Replay.lean](Replay.lean) to replay the local declarations. The code uses kernel reduction for the finite label test. No native decision procedure, placeholder or added axiom is needed. Read the [compiler](verification.txt) and [replay](kernel.txt) logs separately. Rebuild the PDF with ReportLab and the fonts listed in [brief.py](brief.py).

```sh
./verify.sh
./kernel.sh
python3 audit.py | cmp - audit.txt
python3 brief.py
cd search
work=$(mktemp -d)
g++ -std=c++17 -O3 odd.cpp -o "$work/odd"
"$work/odd" 16 16 | cmp - seed.txt
python3 one.py | cmp - one.txt
g++ -std=c++17 -O3 support.cpp -o "$work/support"
"$work/support" | cmp - two.txt
```

**Next question.** Can the two parity sets be built with kernel-size coefficient strictly larger than $99/256$ while keeping both projections onto? That would feed directly into the cubic construction. For the ordinary problem, test uneven class sizes and count only newly covered even residues before investing in a lift.
