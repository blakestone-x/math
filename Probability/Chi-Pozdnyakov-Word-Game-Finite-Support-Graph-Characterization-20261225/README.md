# Chi–Pozdnyakov word games: finite support-graph characterization

**Prior-art correction (25 December 2026): independent rediscovery.** Zixuan He, [WRS-P007278-v1, Dec10](https://doi.org/10.5281/zenodo.25068478), directly reviewed, already gives the full-support characterization (degree-one obstruction or equal simple-cycle counts of short words), equivalent to our four-obstruction refinement, and additionally handles prescribed initial support and more general stakes. No newly resolved global theorem is claimed. [Detailed attribution correction](PRIORITY-CORRECTION.md). The finite line-graph cut-descent lemma remains Lean kernel-checked, not an original priority claim.

**Status:** Candidate theorem; two independent internal mathematical reviews passed. External review and research priority remain unconfirmed. The one-step structural line-graph descent lemma is Lean kernel-checked; the full classification is not formally verified. [Scope](LEAN-SCOPE.md).

Candidate complete finite four-obstruction characterization of universal termination for full-support initial law (including stationarity), equivalently universal over initial laws. Polynomial graph checks, witnesses length ≤n+1. The original manuscript did not address restricted eligible words for a fixed non-full-support start; He’s earlier §5 Theorem 4 resolves that stronger prescribed-support variant with witness bound 3n. Finite checker corroborates small support witness cases, not a general proof.

- [Manuscript PDF](paper.pdf)
- [Exact reviewed LaTeX](paper.tex)
- [Audit 1](AUDIT-1.md) · [Audit 2](AUDIT-2.md)
- [SHA-256 manifest](SHA256SUMS)

The PDF is built from paper-layout.tex (typesetting-only adaptation). See manuscript and audits for proof and limitations.

[Independent small-support checker](small-checker.js) (finite test only).
