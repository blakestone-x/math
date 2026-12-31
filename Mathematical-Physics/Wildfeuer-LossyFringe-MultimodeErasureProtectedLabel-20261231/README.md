# Sharp lossy full-contrast fringes with an erasure-protected optical label

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Source and proof checks](VERIFICATION.md)

The [companion fringe-limit theorem](../Wildfeuer-LossyFullContrastFringe-SharpAsymptoticWidth-AncillaAssisted-20261231/) establishes a sharp improved asymptotic width with a noiseless retained number-label register.

Here the lossless register is removed when at least one arm has transmission above 50%, provided it can carry additional distinguishable optical modes. The number label is encoded into O(log N) single-photon dual-rail qubits, all sent through the same lossy arm and counted in the total optical budget.

Exact flagged-erasure decoding succeeds with probability tending to one. On failed decoding patterns the detector accepts rather than discards the outcome. The peak is therefore exactly full contrast at every finite photon number, with no postselection, and the sharp normalized width is unchanged asymptotically.

A complementary-pattern no-cloning argument also shows why this specific exact-recovery method cannot reach vanishing failure at or below 50% transmission.

This is a mathematical existence result with ideal encoder and output decoder, not a strict two-mode or experimental implementation claim.
