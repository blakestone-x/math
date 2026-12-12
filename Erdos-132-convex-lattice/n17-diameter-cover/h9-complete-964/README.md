# Reproducing batch 964

Run python3 verify-coverage.py first. The compact ledgers type78.json and type9.json contain the exact mask coverage and each relevant mixed counter; coverage.out gives the terminal summary.

1. Chamber-free precheck: node precheck.cjs TYPE 7000 for TYPE in 7, 8, 9. An interrupted subsearch is never a rejection.
2. Exact rank expansions: for all DM keys inside allCompletedHulls, run node rank-type78.cjs TYPE 550000 DM for types 7 and 8, or node rank-type9.cjs DM for type 9. The full type-7/8 ledger uses the longer completed reruns for masks 99 and 209. All other recorded smaller budgets suffice; replaying at the longer budget has the same completed leaves. Type 9 stores distinct words by mask and separate chamber leaf counts.
3. Algebra for types 7 and 8: python3 verify-gram.py (SymPy). 51 words have full cubic coefficient rank modulo 1009; 30 have a sign-definite single row and seven a checked sign-definite rational combination. This leaves precisely the two marked mixed certificates. No real point coordinates are taken modulo a prime.
4. For every listed (TYPE,K,DM) mixed row, run node projected-type78.cjs TYPE K DM for types 7 and 8, and node projected-type9.cjs 9 K DM for type 9. Compare database, FINAL, and terminal counters. Both programs use the unchanged sibling affine-eight.cjs; no projected job is interpreted as a proof on incomplete output.
