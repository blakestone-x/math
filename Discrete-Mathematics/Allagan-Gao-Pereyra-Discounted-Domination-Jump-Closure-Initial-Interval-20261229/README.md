# Discounted-domination jump closure contains a full initial interval

**Status:** Complete proof of the stated source question for all fixed Δ≥3 and 0<λ<1; two independent internal mathematical audits. Not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

This answers the explicit §7 question in Allagan–Gao–Pereyra arXiv:2612.43533v1: the closure of the jump set contains [0,ε] for some ε>0 for every fixed degree Δ≥3 and discount λ∈(0,1). The source had isolated intervals accumulating near zero. The proof combines continuous response scaling, branching-tree boundary patterns with overlap, and a forcing construction whose bands cover all sufficiently small finite component minima. A separate paired-module construction handles even degree while retaining the required boundary inputs.

The source's Lemmas 6.2–6.3 and forcing methodology, and antecedent discounted domination definitions, are credited. The new contribution is the full initial interval rather than isolated intervals; no classification of the entire closure or sharp largest ε claimed.

Direct current primary, historical/24-month/90-day equivalent-term, own repo and live WRS checks on December 29, 2026 found no exact full initial interval result. Priority provisional.

Compile twice using pdfLaTeX. Source SHA-256 6e3eba2494fcd5146f25595016e8181d9d1a077adc450c68b70991397bb58957; PDF SHA-256 147cf3b35f4464f7b2605e71d95447f397e48232dc8d102c5a5bbfd44f754956. Five pages individually visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/TreeDecay/README.md). Literal finite comparison, leaf decay and interval overlap checked in two clean runs. Full forcing graph and closure theorem remain prose.
