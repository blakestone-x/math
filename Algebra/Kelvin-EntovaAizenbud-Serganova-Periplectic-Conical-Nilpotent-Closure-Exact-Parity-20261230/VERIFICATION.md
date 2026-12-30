# Verification

The two independent analytic audits both passed:
1. Exact source hypotheses and closure-overline conjecture on p. 24 (direct PDF inspection), and source Lemma 3.6.2, Proposition 3.5.5, Corollary 3.5.7 and Table 1.
2. Height lower bound for every component; dimensions of skew-rank strata and symplectic nilpotent fibers; strict dimension loss of all lower ranks and nonregular top-rank fibers.
3. Determinant Schur complement and irreducibility of both residual varieties; algebraic surjection from an irreducible product to the open regular locus; global irreducibility.
4. Generic odd and even Jordan types; closure strictness for odd n and denseness of conical points for even n.
5. Exact odd closure dimension D−1: the independent scalar Schur coordinate E' cuts a nonempty codimension-one family throughout the top-rank regular base; it is conical by type (2n−2,1,1). Two independent analytic audits passed this addendum.

The retained independent checker uses exact SymPy arithmetic and ranks of powers. Actual execution passed 10 dimensions, n=3 through 12, with rank B=n−1 and rank C=n−1 (odd) or n−2 (even); BC blocks (n−1,1) throughout; full odd-operator block sizes (2n−2,2) or (2n−2,1,1) as claimed. The extended checker also passed five additional odd-dimensional codimension-one conical witnesses with rank B=n−2 and full Jordan type (2n−2,1,1). SHA-256: 351787e204ab57e19530f5058ddb9e061c6fb0ed7d815b54bdc95675d3c8d506.

These concrete examples are not evidence of the global closure claim on their own; the analytic all-strata argument is essential. The source equations and individual Jordan criteria, n=3 strict closure and dimension, and n=4 pointwise equality are prior. Searches of recent and older literature and the repository did not identify a matching all-n closure parity theorem; priority is provisional. No external peer review or formal proof assistant verification is claimed.

Additional exact author witness checker `author_checker.py` SHA256 8eca25a01219f9739589611cd3e4dbf468fd8f211c5adc9cb564be463266c327 was independently replayed on the publication computer, PASS 24 rational matrix pairs and 720 exact rank-of-power checks. This supplements, not replaces, the analytic proof.
