# Optimal-order maximum degree of additive hypercube spanners

The paper proves an explicit two-additive spanning subgraph of the binary n-cube with maximum degree at most (2 ln 6 + o(1)) n/ln n. Combined with the known lower order (and a self-contained optimized ball-counting lower bound), this closes the documented ln ln n factor in the maximum-degree bound:

**Δ₂,∞(n) = Θ(n/ln n).**

The same order holds for every fixed additive detour K ≥ 2, including every fixed positive even detour.

## Mechanism

Reserve a small Hamming-syndrome control block and partition the remaining coordinates into t balanced data blocks. Map each data string to its t block parities. For each starting parity and each ternary block-difference type (zero, positive odd, positive even), assign one syndrome to a simple quotient-cube path: odd blocks first, positive even blocks second, with a reverse traversal of the even segment. Lifting a quotient edge allows every actual coordinate in its corresponding block. Even when a quotient edge is traversed repeatedly, each actual differing coordinate is flipped exactly once. Only accessing and leaving the selected syndrome costs extra distance (at most two flips). Every parity path has degree at most two; only 6^t types are required.

## Prior and scope

Arizumi–Hamburger–Kostochka, [JGT 57 (2008) 55–64](https://doi.org/10.1002/jgt.20281), [full text](https://kostochk.web.illinois.edu/docs/2008/jgt07ah.pdf), Theorem 1 and Sections 2–3, established the lower order and the older O(n ln ln n/ln n) upper bound. Nenadov–Sawhney–Sudakov–Wagner, [EJC 27(3) P3.3](https://doi.org/10.37236/9074), [arXiv:1910.09868v1](https://arxiv.org/abs/1910.09868v1), Theorem 1.3 and Section 3, obtained iterated-log improvements for larger fixed detours. The standard Hamming selector, block-parity projection (NSSW Lemma 4, arXiv Lemma 2.1, used there to lift nearly-perfect codes), and ball-counting lower mechanism are credited to these sources. The parity-quotient path replacement is the upper-bound contribution. This is a closure of the documented maximum-degree order gap, not a determination of the exact leading coefficient, the unrelated minimum-edge count, or optimization for growing detour.

The exact finite theorem is proved in paper.tex. The companion runnable JavaScript checker verifies 1,118,480 parity routing cases, 8,276,760 individual lifted flips, 271,452 macrovertex degree checks, and 87,380 syndrome-pair checks. See VERIFICATION.md. These are diagnostics rather than the infinite proof.

## All-alphabet Hamming graphs companion

The [standalone companion](qary-README.md) extends the optimal order to every fixed alphabet size (including composite q), with explicit constants, proof and exact diagnostics. [PDF](qary-companion.pdf) · [TeX](qary-companion.tex) · [verification](qary-VERIFICATION.md).

## General Cartesian-product companion

The [general theorem](product-README.md) proves the same asymptotically optimal maximum-degree order uniformly for Cartesian products of arbitrary nontrivial connected finite graphs of bounded factor degree, with no bound on their sizes or diameters. [PDF](product-companion.pdf) · [TeX](product-companion.tex) · [verification](product-VERIFICATION.md).

## Compressed routing catalogs

The [compression companion](compression-README.md) improves the constructive limsup constants using disjoint translated itineraries, and proves the restricted binary degree-two catalog exponential base is sharp. No unrestricted leading coefficient claim. [PDF](compression-companion.pdf) · [TeX](compression-companion.tex) · [verification](compression-VERIFICATION.md).

## Mixed-fault tolerance and machine-checked components

The [fault-tolerant companion](fault-tolerant-README.md) proves f+1 pairwise internally vertex- and edge-disjoint routes of length at most original cube distance +2, retaining optimal maximum-degree order for fixed f (also f≤n^(1−ε)). This addresses the published NSSW fault-tolerance direction in the maximum-degree regime. [PDF](fault-tolerant-paper.pdf) · [TeX](fault-tolerant-paper.tex) · [verification](fault-tolerant-VERIFICATION.md).

[Lean 4 verification](Lean-VERIFICATION.md) of eleven key line-incidence, clone-majority and cyclic-prefix statements is reproducible using the pinned official toolchain. This verifies components of the analytic theorems, not the full graph construction.

## Mixed-fault tolerance for all bounded-degree Cartesian factors

The [new companion](product-fault-README.md) extends mixed vertex/edge fault tolerance to Cartesian products of arbitrary nontrivial connected finite bounded-degree factor graphs, including nonbipartite and multistep factors. The original-distance +2 guarantee holds with f+1 disjoint paths and compressed-catalog upper constants. Optimal order persists for fixed f and f≤n^(1−ε). [PDF](product-fault-paper.pdf) · [TeX](product-fault-paper.tex) · [verification](product-fault-VERIFICATION.md).

The [product Lean verification](Lean-Product-VERIFICATION.md) adds nine verified local control and direct-route repair components, for twenty reported component declarations across the family. No end-to-end Lean proof of the graph theorem is asserted.

## Binary control-syndrome coverage in Lean

[Six additional compiled Lean declarations](Lean-Syndrome-VERIFICATION.md) verify the finite binary syndrome-control step for every dimension, including zero. They cover the explicit column count, nonzero-column membership, XOR update and radius-one target reach. Together with the earlier components, 26 named declarations have been checked; this is not an end-to-end formalization of the graph theorem.

## Translate-catalog packing in Lean

[Fourteen additional compiled Lean components](Lean-Translate-VERIFICATION.md) establish the finite greedy packing bound for the translate-compression mechanism, including arbitrary binary and modular q-ary shifts. The cumulative reported named declarations are now 40; no full graph theorem formalization is claimed.
