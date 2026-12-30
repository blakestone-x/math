# Verification and scope

## Primary and adjacent results

- Chakrabarty–Liao, [ESA 2026 Article 150 full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol388-esa2026/html/LIPIcs.ESA.2026.150/LIPIcs.ESA.2026.150.html), [arXiv:2607.01216](https://arxiv.org/abs/2607.01216): Results 2–3 and Theorems 17–18 establish near-linear small-cut query bounds for bounded even-sized edges, and a subquadratic bound for linear hypergraphs. Immediately before the references, the paper explains that replacing general odd hyperedges by cut-equivalent even edges would extend Result 2. The present work addresses the small-cut query consequence using a different output representation. The source's Appendix A odd-edge reconstruction obstruction is not contradicted.
- Nagamochi–Ibaraki basis/forest peeling is a predecessor to the repeated connectivity certificate idea, as already noted in the source's Lemma 16. Ordinary sparse hypergraph certificate theory, basic Boolean Fourier identities, Vandermonde constructions and Gaussian elimination are credited. No first generic Fourier or linear-basis method is claimed.
- The distinct CUT-to-ADD query simulation question is treated in the later arXiv:2610.17581 work; we do not address it.

## Exact theorem scope

Bounded rank; nonnegative integer weights or a known positive lower bound on positive weights; exact CUT oracle. The certificate preserves *all* cuts of cost at most the threshold and rejects cuts above it, but is a positive parity-cost list, not necessarily a hypergraph. The query algorithm is deterministic. Postprocessing is polynomial for fixed rank and threshold, not asserted FPT in those parameters.

## Proof and diagnostic checks

Independent mathematical audits checked the positive Fourier coefficients, difference identity, maximal-support extraction, Vandermonde masks, active/zero perpendicular-basis invariant, basis-layer preservation, bit complexity and threshold minimization by binary systems.

Run node verify.js for the finite exact regression. It tests all labeled simple hypergraphs on 2–4 vertices for thresholds 0–2, and a fixed-seed collection of weighted mixed-rank instances on 5–8 vertices. For each it checks the complete mask detection property, full extracted coefficients against direct edge sums, active-basis and residual annihilator invariants, certificate size and all-cut exact threshold preservation. Reference results appear in verification.log. This is a diagnostic, not an exhaustive verification of the universal theorem.
