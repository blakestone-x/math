# Exactly when interval digits can win in even-base modular addition

The earlier even-base proof left two residue classes unsettled. Both are now resolved. For any fixed even base b≥4, and for all sufficiently large addend counts n, an interval digit alphabet is optimal **unless** n−1 is q/2, q, or 3q/2 modulo 2q, where q=b². In all three excluded classes, every interval alphabet loses.

The proof for the two missing classes changes just one digit and compares the resulting alphabet or its translate against every interval, using a quantitative bound on cancellation of its leading Fourier term. Base four is fully classified for every n in the earlier packet. The new theorem does not identify all noninterval winners in larger bases, give a sharp cutoff, or concern ordinary column carries.

- [Theorem and proof](theorem.md)
- [Independent mathematical audit](independent-audit.md)
- Exact finite illustrations: run `node verify.js` with no dependencies.
