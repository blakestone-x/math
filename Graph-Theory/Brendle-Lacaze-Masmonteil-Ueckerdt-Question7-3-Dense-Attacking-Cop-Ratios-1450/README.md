# Dense ratios of attacking and ordinary cop numbers (Question 7.3)

**Status:** candidate full answer, independently mathematically audited. Human peer review and exhaustive priority verification pending.

For every real (u\in[1,2]), finite connected simple graphs exist in a sequence with ordinary cop number tending to infinity and attacking cop number divided by ordinary cop number tending to (u). Consequently the closure is exactly [1,2]. This answers Question 7.3 of [Brendle–Lacaze-Masmonteil–Ueckerdt, arXiv:2612.35905v1](https://arxiv.org/abs/2612.35905), not Questions 7.1 or 7.2 or exact realization of every rational ratio.

The proof combines the source's endpoint examples, strong-product and spreading bounds with an additive-error bound for one-vertex amalgamations. A static pair at the articulation carefully handles projected attacks. All source results are credited, including the original Bonato et al. interval bound. No novelty claim on endpoint constructions.

- [Paper PDF](paper.pdf), [source](paper.tex)
- [Prior-art gate](prior-art.md)
- [Complementary audit 1](audit-1.md), [audit 2](audit-2.md)
- Checksums: `sha256sum -c SHA256SUMS`.

The four-page PDF was compiled from the frozen source and visually checked. Local compiler was invoked with a math-bullet glyph substitution for an unavailable text symbol; no proof/source change. Ordinary standard LaTeX can compile the source as-is.
