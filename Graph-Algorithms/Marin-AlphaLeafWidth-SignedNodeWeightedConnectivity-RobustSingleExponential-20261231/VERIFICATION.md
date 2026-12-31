# Verification

The theorem is a mathematical construction using Marin's structural Lemmas 6.2–6.3 and the recursion of Theorem 6.9, classical rank-based partition representation, and the node-weighted terminal-subset algorithm of Buchanan–Wang–Butenko. The source's complete-table interface in Lemma 6.3 uses only success or obstruction, so exact exterior-query data are an opaque valid replacement. No claim is made to the earlier global-independence parameter result, to generic rank compression, or to arbitrary edge weights.

The independent diagnostic uses exhaustive connected-set enumeration in place of the standard Steiner terminal-subset routine. It compares each rank family against complete brute-force optimum queries, validates witnesses including actual partition coarsening and signed prices, tests two-region glue/forget, and checks the signed exceptional contraction. Run Python 3:

```
python verify.py
```

The fixed-seed results are in verification.log. They are regression checks, not a proof of the asymptotic theorem.
