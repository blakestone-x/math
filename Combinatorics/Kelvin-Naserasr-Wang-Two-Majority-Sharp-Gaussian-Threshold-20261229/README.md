# Sharp Gaussian threshold for the two-majority Kneser construction

**Status:** complete theorem for the explicit family, passed two independent internal analytic audits and exact rational certificates. Not externally peer reviewed.

The source [Naserasr–Wang, arXiv:2612.42004v1](https://arxiv.org/html/2612.42004v1), §7.3, predicts a threshold near 0.515415 for its two-majority construction H_a(k,s). We establish its exact Gaussian critical-window profile and unique scalar minimizer, rigorously certify 0.515414<c*<0.515416, and prove the sharp restricted threshold, including microscopic a and all-large-s regimes. The numerical prediction is prior, the full uniform comparison is the new scoped result. It does not use the source's forthcoming large-s cutoff proof. Identifying all actual optimal one-majority color classes still invokes the source's announced characterization (proof forthcoming); the unrestricted actual threshold remains conditional on Conjecture 4.

- [Full manuscript](manuscript.pdf) ([TeX](manuscript.tex))
- [Audit 1](audit-1.md), [audit 2](audit-2.md), [large-s extension audit](audit-3.md)
- `node checker.js`: exact rational normal bracket and 19,607 BigInt count comparisons, reproduced independently on the same inputs. Two additional analytic reviews and independent rational sign checks cover the extension. Finite tests supplement the proof rather than establishing the asymptotic.

No claim of full Conjecture 4 or established priority.

