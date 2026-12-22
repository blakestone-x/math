# Riis's arithmetic-coin question: the octic coin

**Status:** Complete strict total-order theorem for the k=8 coin. All author exact computational gates passed, and a separate mathematical and certificate-logic audit passed. External review remains outstanding; the auditor did not independently rerun the expensive full census.

If the coin satisfies p=(1−p)^8, distinct binary pattern border profiles are strictly ordered in independent waiting races with half-credit for ties. There are no strict directed cycles of any length. This closes the octic case of Riis's Question 1 in Section 14 (arXiv:2612.33153v1), not the full classification of all arithmetic coins. The proof combines exact low-scale and finite residual certificates with an infinite algebraic norm estimate.

[Full proof manuscript](Riis-Octic-Arithmetic-Coin-Strict-Order-Review-2255.pdf). Prior source kernel and finite profile-generation method are credited. The exact author pooled census consisted of 8,959 profiles, 952,124 direct certified signs and 39,175,237 safe skips, with a transitive degree multiset. The exact same-scale certificate passed scales 55–134; the proof uses 55–129 and analytic/finite residual separation from 130 onward.

## Reproduction

From this directory, with Python 3, NumPy and SymPy installed, run without optimization (assertions enabled):

- `python riis-k8-exact-constants-root-norm-130-games-2246.py`
- `python riis-k8-small-run-ties-games-2245.py`
- `python riis-k8-finite-residual-targets-130-149-games-2246.py`
- `python riis-k8-finite-residual-targets-150-1399-games-2245.py`
- `python riis-k8-finite-rank-census-games-2245.py 134 55`
- `python riis-k8-pooled-census-parallel-games-2245.py`

The last two runs can be expensive; the finite sign certificate uses exact integer/rational inequalities, not floating-point decisions. See the manuscript, author replay receipt and independent audit receipt for scope and the separate infinite tail proof.
