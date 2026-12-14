# Scope, inputs and replay

On 2026-12-14 the full text of [2897](https://github.com/blakestone-x/math/blob/6e96fa5e687f76463a7d6c3a63ad413f2e9c1d42/Erdos-132-convex-lattice/matched-boundary-true-cut-budget-2897/theorem.md) was checked at that commit, theorem SHA-256 `6f793aa230abf9c42b50fa75c26dbce0704ed2bfd759c33a2f24982690f48fdb`. Its application reduces the one-occupied two-component case to a list including the two order-six rows here. Its matching and defect statements are used only for their original supported list and stated scale; the induced subgraph in §2 does not replace the actual configuration. The three-pin obstruction reconstructs the common-turn circle and chord formula directly, without assuming that a fourth seam is present.

Run `sha256sum -c 2903.sha256`, then `python3 -IB verify.py | diff -u replay.txt -` with standard Python 3.9+ and assertions enabled. The analytic proof handles arbitrary contact geometry in scope. The script enumerates the complete nine masks in §2 and certifies the strict distances in §3 over the whole closed scalar interval. The latter uses exact fractions with directed radicals.

No conclusion is drawn for retained order five, zero occupied jumps or arbitrary planar sets. No external review, novelty priority or formal verification is claimed.
