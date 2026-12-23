# Exact expansion of ultimately bipartite subtraction games: + family

For odd a ≥ 3 and k ≥ 1, put B=2ka. The game S={a,B+1,B+a} has eventual nim-period 2, exact preperiod (a−1)(B+1), and full expansion E={a,3a,…,(2k+1)a}∪{B+1}. Every subtraction ruleset giving the same nim sequence is exactly a superset of S within E; there are 2^(k−1) such sets.

**Scope:** Exact two-parameter extension, internally audited mathematical proof; not the first disproof of Ho's conjecture, not independent external peer review, and not Lean formalization. LuminaBench's earlier a=3 minus-family result is credited. Ho's k=1 plus preperiod theorem is prior art. Novelty remains provisional.

This proof uses the minus-family companion result in [the adjacent package](../Ho-Ultimately-Bipartite-Full-Expansion-0204/proof.tex).

## Reproduction
Run `python3 checker.py` for exact integer regression; the uniform symbolic proof is in `proof.tex` and does not rely on finite experiments. Author and independent internal verification receipts are included.


[Compiled proof PDF](proof.pdf).
