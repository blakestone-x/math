# Verification and scope

The exact mathematical note (17,710 bytes) passed two independent cold proof
reconstructions, by the root review and the discovery lane. The latter
checked the original source's Lemma 8 (arXiv HTML lines 359--370), the exact
Question 1 (lines 482--484), canonical twin cap, locality, marker insertion,
window witness span, component representations, and implicit logspace
implementation. The proof is analytic, not a finite computer search.

A separate priority review confirmed the actual single-version 2026 primary
source, GD2026.15, with one-sided FPT only and literal two-sided XP/XNLP-hardness
question. Focused current and historical searches found the source and
Kobayashi--Okada--Wolff, *Recognizing 2-Layer and Outer k-Planar Graphs*
(SoCG 2025.65), which proves XP and XNLP-completeness for ordinary per-edge
crossing-count k-planarity rather than k-matching-planarity. It is credited
as closely analogous prior work; no novelty is claimed for generic window
dynamic programming. The independent reviewer also checked the live research
registry (14,045 records) and exact source/title/author/DOI searches, with
no matching result, and the research repository before this packet. This
is a provisional priority assessment, not a universal novelty guarantee.
The source twin and locality lemmas are explicitly credited.

The included Python diagnostic implements the compressed window state for
small artificial values of ell and compares against independent exhaustive
full layer orders under the same distant-row condition. It also exercises
state forgetting along explicit path instances; it is not an exhaustive
proof of general locality or space complexity. Formalization in Lean is not
claimed, and independent external expert review remains pending.

Diagnostic: 1,637 cases, 1,042 positive and 595 negative; 68,477 accepted
local transitions, including 180 row-dropping transitions. All comparisons
agreed. No forgotten-marker gap arose in these small examples; the actual
gap case is covered by the independent mathematical extension lemma.
