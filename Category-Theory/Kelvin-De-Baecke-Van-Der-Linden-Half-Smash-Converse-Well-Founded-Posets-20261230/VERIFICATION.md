# Verification

**Status:** Two independent nonauthor analytical reviews passed. The result is a conventional mathematical proof, not a formal Lean proof or an external referee report.

## Exact claim and source
The proof answers the converse question in De Baecke–Van der Linden, [arXiv:2612.46780v1](https://arxiv.org/html/2612.46780v1), Final Remark 6(6), dated December 29, 2026 (HTML lines 1142–1145). Definition 1.4 and Lemma 1.5 fix the half-smash hom universal property and its relation to the actual half-smash product. Corollaries 3.4–3.5 establish the source's sufficient condition, which is not challenged here. The counterexample satisfies finite completeness, and even has a pointed variant.

## Independent checks
- Root mathematical review: verified finite completeness via coordinatewise descending sequences and induced equalizers; discrete internal group identification using inversion and translations; explicit coinduction right adjoint; forced representing order from finite pointed probes; infinite-order obstruction by successively deleting minimal elements; and actual wedge half-smash products for a discrete domain. PASS.
- Independent cold referee: independently reconstructed the finite-limit and internal-group category proof, full finite/infinite classification, the two finite universality probes, the simplified descending-upset construction, and the actual half-smash product quotient for the discrete counterexample. PASS.
- No numerical checker is necessary. There are no computational or formal-verification counts to report.

The two technical arguments are elementary and fully reproducible by reading the manuscript: group coinduction is verified by explicit inverse adjunction maps, and the nonexistence of the representer follows from an explicit decreasing sequence of monotone functions. The final presentation uses minimal-point deletion rather than the alternative infinite-Ramsey argument in the working proof.

## Prior-art and scope
Ordinary groups are classically LACC, as is shown directly by the standard coinduction adjunction. Pointwise ordered function posets and currying in ordinary posets are also classical. The new scoped statement is their separation in a finitely complete well-founded ambient category, together with the exact finite-domain classification.

Before the proof, target searches for the exact source title, half-smash exponentiability/converse, well-founded posets, and current proof registries returned the source and classical adjacent material, but no exact answer to the converse was located. On the then-current canonical main revision 2b994c58c67c203f861b59543e1febb505062dc5, exact source ID, De Baecke, and half-smash searches returned no match; the additional Van der Linden search returned unrelated material. Priority is provisional, not an assertion of exhaustive literature clearance. External peer review is pending.

The paper makes no claim about stronger regular/semi-abelian ambient hypotheses, nor the separate Final Remark 6(7).

Root independently compiled the 4-page manuscript twice with pdfLaTeX and inspected the page render. One sub-point overfull box did not affect legibility.
