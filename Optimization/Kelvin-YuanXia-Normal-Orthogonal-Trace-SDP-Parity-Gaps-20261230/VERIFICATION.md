# Verification

Two independent mathematical reviews passed all normal-SDP, commuting-tuple, paired-singular, and two-type parity claims. They independently reconstructed both Gram constraints, rank-two realification, scaling of repeated spectral assignments, simultaneous joint eigenspaces, prefix-square bounds, cosine–sine structure and ordinary and SDP extrema including empty blocks and boundaries. These are internal analytical audits, not external peer review.

Exact diagnostic files to retain under these public names (rename when collecting the packet):
- `parity-exact-checker.py`: 1,526 exact constructed orthogonal witnesses and 89,943 explicit assignment permutations. Independently replayed unmodified with the same counts, no failures (SHA256 f103468f06007d7305598e282d368b141578922adf62f4491a60d489bdfb799b); overlapping replay counts are not added.
- `rank-two-lift-independent-checker.py`: 156 complex spectral assignments in four exact normal instances (dimensions 3,3,4,5), checking both real Kraus Gram identities, objectives, realification orthogonality and doubled values.
- `parity-householder-independent-checker.py`: 545 rational Householder orthogonal matrices, dimensions 1–9, even block sizes, rational centers and skew parameters; exact objective range bounds passed.

The finite checks do not replace the analytic proof or assert unrestricted optimization by enumeration.

Primary source [arXiv:2612.46844v1](https://arxiv.org/html/2612.46844v1), equations (1), (9)–(12), Lemma 2.2, Theorems 3.2 and 4.3. Older [Hadley–Rendl–Wolkowicz, LAA 167 (1992), 53–64](https://doi.org/10.1016/0024-3795(92)90338-B), Sections 2–3, direct publisher title and primary PDF checked. The classical normal-unitary spectral assignment, Birkhoff, realification, real normal canonical and cosine–sine decomposition are credited. Rolling 90-day and older equivalent searches found no matching combined theorem; this is not exhaustive priority certification. No claim of general rank-one normal SDP exactness or an all-normal ordinary optimization algorithm.