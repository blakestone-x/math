# Lean 4 formalized finite degree and rounding bounds

Formal proof for a literal finite bipartite edge set: degree-sum identities, min-degree-two and Euler rank imply each right degree ≤2r. For a quota-preserving selected subset with fractions z∈[0,1] and nonnegative values≤M, equality of transferred positive/negative mass gives discrepancy ≤M degree/2. Summation over components and a pairwise bound are verified.

Eight local declarations; 16 standard-only axiom reports across proof module and independent importer. Two pinned replays, no sorry/admit or nonstandard axioms. The LP extreme-point rank budget, integral flow existence, continuous necklace splitting and cut preservation remain prose proofs. The root replay used independently staged source and objects with installed pinned dependencies; not a public CI clean-checkout claim. Use `bash build.sh` with pinned Lean and dependencies in script.
