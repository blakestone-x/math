# Batch 3211: parity-stable full-leg boundary rows

A nonauthor internal mathematical audit and exact computational replay are complete. This is not external peer review.

- Role theorem: any order with an original path of at least eight vertices, a bare companion edge, no cuts/pins/selectors, all original switches and legs marked, and exactly one actual selected side per jump. At original delta < p the third distance is rare.
- High-deficit corollary: any order, a long retained path and bare companion, no cuts or selectors, delta >= p/sqrt(3). The original unit ledger forces the role theorem's full markings and lack of pins. Equality is covered. No unsaturated low-deficit, cuts, or unrestricted claim.
- All L=7..22 base edge counts have 52,488 literal labeled masks each and max cost/excess 16/0. The 21<->23 and 22<->24 regressions independently compare all labeled candidate sets. The interval-of-indices proof extends them to every larger length, not a numerical extrapolation.
- No dependency on 3208, 3209 or 3210. Eleven exact public antecedents pinned by Git blob and raw SHA.
- Replay: sha256sum -c 3211.sha256; python3 -IB rows-base.py | diff -u base-replay.txt -; python3 -IB rows-transport.py | diff -u transport-replay.txt -.
