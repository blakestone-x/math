# Mathematical and source verification

## Exact scope

The result for arbitrary degree membership tables shaves (\Omega(n/\log n)) from the exponent but does not assert a fixed-base saving for arbitrary sets. A fixed-base deterministic count holds for bounded unions of intervals and arithmetic intervals (a common modulus per vertex, possibly input-dependent), and for bounded-arity Boolean combinations of dense additive predicates. Partial extrema in the variable-endpoint result are randomized; no deterministic partial or arbitrary binary top-threshold weight theorem is claimed.

## Primary antecedents

- Fomin et al. IPL 109 (2009), 795–798: actual [author PDF](https://fedorvf.github.io/articles/2009/2009c.pdf), p.798 lines 383–401. The open question asks constant-base exact algorithms for arbitrary degree lists; singleton and related residue/small-cardinality cases are earlier. Fomin et al., Algorithmica 61 (2011), 252–273, gives further restricted branching cases.
- Chan, [author manuscript](https://tmc.web.engr.illinois.edu/high_ors3_17.pdf), Section 3, Theorem 3.1 and lines 1067–1185: ordinary dominance rank-block recursion and deterministic variable-dimensional exponent saving (1/O(\log c)) for (d=c\log N). The new recursion is its multiple-endpoint extension with independent boundary ownership and conservative optimization.
- Alman–Chan–Williams, [arXiv:1608.04355v1](https://arxiv.org/abs/1608.04355), Theorem 1.4: exact randomized Hamming nearest/farthest in the stated (c\log N) range. Their deterministic Remark 3 is not used for variable-interval optimization.
- Impagliazzo–Lovett–Paturi–Schneider, [arXiv:1401.5512v2](https://arxiv.org/abs/1401.5512), Theorem 1.1 and Conclusion line 115: dense 0–1 ILP with a linear number of inequalities is prior; the question about general depth-two threshold circuits with a linear number of gates is explicit. The present result settles the unweighted/bounded top threshold case by randomized exact maximum satisfiability. Impagliazzo–Paturi–Schneider [FOCS 2013](https://arxiv.org/abs/1212.4548) is prior for linear wire count.
- Adjacent earlier subexhaustive circuit algorithms: Williams, [Theory of Computing 14(17), 2018](https://doi.org/10.4086/toc.2018.v014a017); Tamaki, [2025 chapter](https://doi.org/10.1007/978-981-96-0668-9_20); Kabanets–Koroth–Lu–Myrisiotis–Oliveira [CCC 2020.15](https://doi.org/10.4230/LIPIcs.CCC.2020.15). They are cited for different size and exponent guarantees.
- Greilhuber–Marx [ESA 2026.97](https://doi.org/10.4230/LIPIcs.ESA.2026.97), Definition 1.4, supplies the partial generalized domination definition; their result concerns treewidth, not the vertex-count exponent here.

## Diagnostic

Run `node verify.js`. It tests the recursive boundary decomposition against direct pair evaluation on generated closed/open interval lists, repeated endpoints and data values, and arbitrary nonmonotone Boolean functions of bounded-arity atom subsets. Counts and min/max are compared exactly. See [verification.log](verification.log). The checker uses direct terminal enumeration rather than implementing the cited fast-search algorithms, so verifies the recursion identity rather than benchmark timing or all input instances.
