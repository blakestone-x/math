# Spanning-tree congestion on cographs

**[Spanning-tree congestion on compact cographs and P₄-sparse graphs](P4-Sparse-Linear-20261231/Compact-Linear-20261231/Packed-20261231/Unified-20261231/README.md)** · 31 December 2026. Consolidated preprint, revised histogram construction, Lean proofs of packed matching and a conditional linear work bound. The complete solver-to-model proof remains open.

**[Packed spanning-tree congestion and the Lean path theorem](P4-Sparse-Linear-20261231/Compact-Linear-20261231/Packed-20261231/README.md)** · 31 December 2026. C++20 solver for compact cographs and P₄-sparse graphs, 45,120 exact comparisons in two configurations and a Lean proof of ordered matching on any fixed path. The word-RAM bound is a written argument.

**[Linear time on compact cotrees and P₄-sparse decompositions](P4-Sparse-Linear-20261231/Compact-Linear-20261231/README.md)** · 31 December 2026. Proposed O(n) word-RAM proof for minimum spanning-tree congestion and a witness, independent of edge count. Includes a reference solver, 45,120 exact checks and Lean lemmas. The packed time bound awaits independent review.

**[Lean 4.19 verification](P4-Sparse-Linear-20261231/Lean/README.md)** · The cograph classification and six-vertex regression have been machine-checked. The extension and running time remain written proofs.

**[Follow-up preprint](P4-Sparse-Linear-20261231/README.md)** · The extension to P₄-sparse graphs gives O(n + m) time on adjacency lists.

[Full manuscript (PDF)](Cograph-STC.pdf) · [LaTeX](Cograph-STC.tex) · [Cotree solver](cotree.py) · [Verification log](run.log)

**AI-assisted research preprint, 31 December 2026.** This work has not undergone independent peer review. It develops the six-vertex example in [the earlier manuscript, Section 2](https://github.com/blakestone-x/math/commit/f9b4ce52850bcdb924a3dcf20a99b48e1fc29163). All results here concern simple connected unweighted cographs.

## Results

- An optimal tree always has a representative of radius at most two. Optimizing over quasi-stars fails exactly for two independent hubs joined to a disconnected cograph H with no isolated vertices. In the two-hub case the true optimum is the order of H, while the best quasi-star adds the minimum degree inside H.
- For n at least six, put h = n − 2. The maximum additive error is floor(h/2) − 1. Section 8 characterizes every extremizer for both the additive error and the ratio.
- The algorithm shares work across potential centers by maintaining counts of available partners at each eligible degree threshold. On a reduced cotree it takes O(n log² n) time to test all quasi-star centers at a threshold at least the maximum degree and O(n log³ n) time to optimize and construct an unrestricted witness, with O(n) working space. Starting from adjacency lists adds O(n + m) preprocessing by the linear cotree construction cited in the paper. The Python implementation of the fast algorithm takes the cotree directly.

## Try the counterexample

Use Python 3.10 or later from this directory. A leaf is an empty tuple. Each internal tuple has at least two children. Labels alternate between join at the root and disjoint union at its children. For a singleton use one leaf. Vertex labels follow the leaves from left to right.

~~~python
from cotree import optimum
from solve import example, best_quasi

edge = ((), ())
tree = ((edge, edge), ((), ()))
load, edges = optimum(tree)
assert load == 4
assert best_quasi(example())[0] == 5
print(edges)
~~~

The adjacency-set interfaces in [solve.py](solve.py) and [baseline.py](baseline.py) implement the slower matching alternatives. They assume the cograph promise. The solver returns the optimum and one spanning tree.

## Reproduce the checks

Use Linux, GNU coreutils, Bash, g++ with C++17 support, and Python with assertions enabled. No external Python packages are needed.

~~~bash
sha256sum -c MANIFEST.sha256
python3 cotree.py
python3 test_matching.py
python3 stress.py
bash run.sh 13
~~~

For a shorter run use 9 in place of 13. The script splits the independent exponential check among six local processes. Its C++ verifier supports masks through order 16. The polynomial solvers have no such mask limit.

| Check | Scope | Result |
|---|---|---|
| Exact subset decision | 101,470 connected unlabeled cographs through order 13 | All returned optima certified |
| Explicit matching versus cotree | 143,552 graph-threshold combinations, 1,754,758 center decisions | All agreed |
| Strict quasi-star gap | Same small graph census | 3,585 graphs |
| Six-vertex enumeration | All 252 five-edge sets | 128 trees, 24 optima, 32 quasi-stars |
| Large witness checks | 8,192, 10,003 and 12,000 vertices | Valid trees and loads |

[verify.py](verify.py) generates reduced cotrees, compares three implementations, routes every graph edge on the returned trees and checks each center at the thresholds in Section 9. [exact.cpp](exact.cpp) reads the graph and candidate value, tests feasibility at that value and rules out one less for positive optima. It uses no structural or matching result from the paper. [stress.py](stress.py) checks edge membership using lowest common ancestors and computes the loads of three large quasi-star witnesses. Those three checks establish upper bounds only. Logs are in [run.log](run.log), [matching.log](matching.log) and [stress.log](stress.log). Build the paper with Tectonic from the TeX source.

## Review priorities

The main proof obligations are the mixed-branch comparison and center change in Sections 3–4, followed by the correctness of sampling the suffix minima in Sections 6–7. The compact follow-up above gives a proposed linear optimization algorithm. Its packing argument needs independent review.
