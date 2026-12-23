# Disjoint cosets and diameter-two circulants

**Follow-up:** [Optimal large-diameter normalized growth rate](../Undirected-Circulants-Optimal-Large-Diameter-Rate-0408/README.md) and [greater diameter-three lower coefficient](../Undirected-Circulants-Cubic-Coupled-Lifts-0401/README.md), independently internally audited; original Lean theorems below unchanged.

23 December 2026 · [Two-page brief](brief.pdf) · [Decisions, failures and replay](decisions.md) · [Previous checkpoint](../2026-12-23/README.md)

## [Sun’s conjecture fails with 73 cosets](cosets/README.md)

**LEAN-VERIFIED** In a group of order 432, there are 73 disjoint left cosets whose subgroup indices have gcd 72 for **every** pair. The group is metabelian of exponent six. The [construction](cosets/paper.md) fits in four rectangles and a final block of twelve points. [Lean](cosets/lean/Counterexample.lean) proves the negation of the general-group conjecture.

**Correction.** The original screen missed [Ke Xiang’s earlier report](https://doi.org/10.5281/zenodo.24818450) of a 2,161-coset counterexample. Its parameters informed the search for this smaller witness. We have not established minimality. The integer question is separate.

**INFORMAL PROOF** An [argument through seven cosets](cosets/seven_proof.md) applies to arbitrary groups and all index patterns. [Internal review](cosets/break.md) found an incorrect inclusion in a draft. The revised argument handles that step by a different invariance proof. The next question is the least number of cosets for which the inequality can fail.

## [Beyond three eighths for undirected circulants](circulants/README.md)

**LEAN-VERIFIED** For every threshold there is a larger degree $d$ admitting a diameter-two circulant of order $n>2d^2/5$. This contradicts the $3/8$ coefficient suggested by [Lewis, p. 15](https://arxiv.org/pdf/1506.02844#page=15). The [construction](circulants/construction.md) expands a graph of order 130 using one primitive-root graph and nine families of delayed coefficients. [Lean](circulants/lean/Main.lean) checks the entire unbounded construction.

**INFORMAL PROOF** A [separate argument](circulants/parity.md) gives $\liminf CC(d,2)/d^2\ge\sqrt2-1$ over all degrees. [Internal review](circulants/parity-audit.md) found no gap. The next question is whether the counting upper coefficient $1/2$ can be attained in the undirected cyclic setting.

The two main results have [separate](cosets/lean-verification.txt) [compiler logs](circulants/lean-verification.txt). The linked problem pages compare the source statements with their formal versions. No external peer review or priority claim is implied.
