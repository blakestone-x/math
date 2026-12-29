# A finite carry automaton for cycles of the reverse-half digit map

**Status:** independently internally audited theorem; not external peer review.

For every even base and fixed period k, a bounded finite carry graph decides whether an exact k-cycle exists across arbitrary digit lengths; any witness has at most 2·9^k·2^(τ(k)−1)+1 digits. Decimal periods 2–5 universally impossible; explicit verified witnesses for 6,7,16,22,99,388 in addition to source cycles 8,17,36. Does not decide whether infinitely many periods are forbidden or all odd bases.

[Zaid MO521056](https://mathoverflow.net/questions/521056/cycles-of-the-digit-reversal-map-fa-lfloor-a-2-rfloor-lfloor-reva-2) and MSE5160342; Young reverse-multiple trees and Sloane arXiv:1307.0453 Theorem 2.1 mirrored carry methods are prior and credited.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [verification](VERIFICATION.md) · [exact reproduction](check.js) · [output](check-output.txt).

Run `node check.js`. Finite tests supplement the analytic proofs.
