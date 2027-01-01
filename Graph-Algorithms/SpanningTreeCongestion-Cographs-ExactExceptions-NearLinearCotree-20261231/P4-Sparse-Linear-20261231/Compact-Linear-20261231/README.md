# Spanning-tree congestion in linear time on compact decompositions

**[Spanning-tree congestion on compact cographs and P₄-sparse graphs](Packed-20261231/Unified-20261231/README.md)** · 31 December 2026. Consolidated preprint, revised histogram construction, Lean proofs of packed matching and a conditional linear work bound. The complete solver-to-model proof remains open.

**[Packed spanning-tree congestion and the Lean path theorem](Packed-20261231/README.md)** · 31 December 2026. C++20 solver for compact cographs and P₄-sparse graphs, 45,120 exact comparisons in two configurations and a Lean proof of ordered matching on any fixed path. The word-RAM bound is a written argument.

**31 December 2026** · [15-page manuscript](Compact-STC.pdf) · [Source](Compact-STC.tex) · [Reference decisions](marked.py) · [Tests](run.log)

## Claim and dependencies

The manuscript gives a proposed proof of deterministic **O(n) time and O(n) words** to find the minimum congestion and construct a spanning tree on a reduced cotree or a compact P₄-sparse decomposition with n named vertices. The cost is independent of the edge count. The model is a uniform word RAM with logarithmic word size. All lookup tables are constructed within the bound. A witness has n − 1 edges.

The argument uses the structural results of the [cograph paper](../../Cograph-STC.pdf) and [spider extension](../P4-Sparse-STC.pdf). The cograph classification has a [Lean proof](../Lean/README.md). The extension and the new algorithmic complexity bound are written proofs awaiting independent review. This AI-assisted release makes no claim about observed linear scaling in Python.

## How to audit the proof

1. Sections 2–4 replace outside partners with marked entries of the current degree histogram. A white entry represents one unit of matching capacity. In particular, a union must discharge all demands from its excluded side before later offers arrive.
2. Section 5 shows that a hidden interval of costs can be summarized by the number of fills and the net change. A prefix formula recovers the interior after a whole sequence of operations.
3. Sections 6–8 round degrees in small subtrees while retaining the order of joins and unions. The error bound allows a constant number of searches at every finer scale.
4. Sections 9–13 account for variable-width scans, short lookup tables, boundary work and the sum over all light descents. The decision bound at scale g is O(1 + n/w + n log(2g)/g), where w is the bit length of the input order up to rounding. The distinction between mass and bucket count is important.
5. Sections 13–15 recover actual tree edges and document failures of two tempting simplifications. The eight-vertex example defeats ignoring supply arrival times. The 27-vertex example defeats selecting a largest union component.

## Reproduction

Keep this folder directly inside the parent P₄-sparse project. The code imports its decomposition, witness, matching, generation and routing routines. Use Python 3.10+ with assertions enabled, Bash, GNU coreutils and g++ with C++17.

~~~bash
sha256sum -c MANIFEST.sha256
python3 marked.py
bash run.sh 12
~~~

Use 9 for a shorter census. The exponential verifier uses six processes. The script includes 1,000 seeded random decompositions, 77 complete tripartite graphs and the two shortcut regressions. All 45,120 connected P₄-sparse representatives through order 12 were checked against the older solver and a separate unrestricted subset DP at the returned value and one less for positive values. The witness loads were measured by routing. Through order 10 the tests also make 156,790 rounded comparisons to explicit matching. [audit.py](audit.py) tests gap restriction, saturation and the two light-child formulas.

The reference uses ordinary lists, recursive traversal, an initial power of two near n and an existing witness routine. The direct root cases are shared with the previous solver. It tests the rounded mathematical decisions without machine-word packing, and can reach Python recursion limits on deep inputs. The test census compares with a separate unrestricted lower bound. It does not certify a worst-case time bound.

## Formal scope

With Lean 4.19.0 on PATH run `bash check-lean.sh`. The standard library suffices. [Colors.lean](Colors.lean) checks the normalization equivalence, bucket bounds and tail identities under their stated hypotheses. [Gap.lean](Gap.lean) checks the prefix update algebra, composition and restriction, pair error and bracket arithmetic. The axiom lists in [colors.log](colors.log) and [gap.log](gap.log) contain only standard Lean axioms. These files leave the complete algorithm and complexity proof to mathematical review.

The linked C++ follow-up implements the projections and lifts, with counters for table activity, boundary visits and packed scans. Review of the accounting and formal verification of the memory representation remain open. In particular, a single unpacked loop over all light-side vertices at each precision would lose the claimed bound.
