# Lean: finite context-free parse skeletons and group-valued sandwich decomposition

Exact source: [Benso–Worrell paper](https://github.com/blakestone-x/math/blob/c3283c94642e4bcc6f1ded2f0fad1221f4cc178a/Theoretical-Computer-Science/BensoWorrell-ContextFreeMatrixZariskiClosure-InvertibleLetters-QuantumIntersectionDecidability-20261231/paper.md), 34261 bytes, Git blob `7cdf9a13665ab2186618ccfe3ee5b97f9d8502b9`, SHA-256 `04e09ca9ddcefd1b012ff316522ba2aaea0da8836b6a950a541e9c0e780afc02`.

## Exact formal scope

The main result is the full finite parse-skeleton language and group-image decomposition from §5, with explicit arbitrary context-free grammar syntax, nullable and unit productions, and independent contexts at each nonterminal node.

* `Trees.lean`: literal terminal/nonterminal rose trees, grammar production relation on ordered lists of mixed symbols, validity, terminal yield and ancestor-forbidden no-repeat condition.
* `Contexts.lean`: single-hole partial trees, exact plug validity and yield, context composition. `Benso.cycle_comp` (line 81) proves the correlated composition (u,v)(u',v')=(uu',v'v), including empty contexts.
* `Extract.lean`: well-founded deepest-label extraction, preserving valid side branches, root/hole labels, retained subtree labels and size. `Benso.root_cut` (47) proves the exact cycle removal for each root.
* `Skeleton.lean`: `Benso.prune` (25), `reconstruct` (65), and `skeleton_language` (94). Every complete valid parse is reproduced by a valid no-repeat skeleton decorated by independently chosen genuine partial-tree cycle contexts. Conversely, every such decoration reconstructs a valid complete parse of the same yield.
* `Finite.lean`: `Benso.finite_skeletons` (79) proves finiteness of the actual skeleton family for finite nonterminal/terminal alphabets and bounded production arity.
* `GroupImage.lean`: `Benso.pairImage` is an actual Submonoid of G×G formed by (eval u, (eval v)^−1). `ValueDecorates` defines literal sandwich multiplication with independent choices of context pair at each nonterminal. `Benso.group_image_exact` (76) proves exactly the image union in source equation (5) for an arbitrary group G, thus in particular GL_d over any field.
* `Derivations.lean`: literal sentential-form rewrite relation and reflexive transitive closure. `Benso.language_iff_derives` (89) proves the equivalence of terminal parse-tree and sentential derivation definitions. `context_derives` (110) verifies every partial-tree context induces its literal one-hole derivation. `derived_group_image_exact` (129) states the exact group-image theorem directly for sentential derivation language.

The converse conversion of arbitrary one-hole sentential derivations into partial trees, the effective marked-language construction, linear-span polynomial oracle, Zariski/Euclidean closure algorithms, ascending-chain theorem and quantum decision corollary are not formalized. In the formal theorem context pairs are represented by genuine valid single-hole partial parse trees; all complete word derivations are covered.

## Reproduce

Lean 4.30.0-rc1 and Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with imports built. Set MATHLIB_ROOT and LEAN_BIN to the pinned checkout and binary and run ./build.sh. The script checks exact source hashes, compiles in a fresh temporary directory, compares 68 named declaration reports from source and fresh-import contexts, and rejects nonstandard axioms or warnings. No overlay needed.
