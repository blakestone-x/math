# Integral general robust maximum flow: strong NP-completeness at capacities 1 and 2

For every fixed failure budget Γ≥1, integral general subpath-model robust maximum flow is strongly NP-complete even for simple directed acyclic graphs with capacities in {1,2}. This resolves both source complexity questions (single failure and capacity at most two). The reduction from perfect (Γ+2)-dimensional matching uses dedicated terminal paths and exact robust endpoint-flow loss bounds. Unit capacities remain tractable by the existing result: capacity two is the precise threshold. Fixed-Γ membership proved, with source T=1 dynamic transfer credited. No variable-Γ unrestricted-capacity membership or simple arc-model hardness claim.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

**Status:** dual independent hard internal audits; provisional novelty.

**Lean coverage:** [Finite integral recovery and matching extraction](Lean/README.md), 14 independently compiled declarations. Graph assembly and NP-completeness remain prose.

**Variable failure budget companion:** [Matching-based polynomial verification](Variable-Failure-Budget/README.md), capacity≤2 remains strongly NP-complete when Γ is supplied as input.
