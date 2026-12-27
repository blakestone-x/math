# Full Siegl Conjecture 7.10: powerful tableaux for two clique paths

**Status:** full internally independently audited proof of the source's explicit Conjecture 7.10, external priority provisional. Earlier general e-positivity and Tom two-clique formula are prior, not claimed here; no general K-chain conjecture resolution.

For arbitrary end-clique sizes and any number of intermediate 2-cliques, the actual chromatic quasisymmetric function has precisely the powerful-tableau coefficient formula. The proof classifies rows, computes the exact first-cut polynomial and terminal split, then matches them to a color transfer identity and prior two-clique base. Also gives scoped strong lower bound and nonzero equivalence for this class. Sixty-four exact coefficient tests additionally corroborate proof.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original conjecture](https://arxiv.org/abs/2509.02841)

## Complete K-chain boundary

[All K-chains classification](All-K-Chains-Classification.md) · [Audit A](Classification-Audit-A.md) · [Audit B](Classification-Audit-B.md). Powerful-tableau equality for every elementary shape holds iff every internal clique has size 2. Any internal clique of size≥3 gives an explicit distinct strict-slot witness in shape (n−2,2), hence coefficient overcount at q=1 of at least the sum of internal excess sizes. Positive direction uses the audited Conj7.10 proof; source non-slotting coefficient prior credited. No general e-positivity claim.

[Actual Lean all-composition negative witness](Formal-StrictSlot/), 40 independently replayed declarations. Source generating-function bridge remains prose.
