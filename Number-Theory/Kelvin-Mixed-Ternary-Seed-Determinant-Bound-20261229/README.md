# Mixed ternary-balanced seed determinant bound

**Internally independently audited auxiliary structural lemma. Not a Green27 asymptotic solution.**

For p>3 prime and weakly ternary-balanced C⊂F_p, m=|C|, b the number of midpoint-certifiable vertices, a mixed directed certificate matrix bounds p by 3^(m−b)2^b/D (strictly less), D=3 if b<m else2. Therefore a seed with near-optimal leading size log_3 p+O(log p/loglog p) has o(m) midpoint-certifiable points.

- [Proof, strict refinement, current source caveats](proof.md)
- [Exact determinant verification](verify.js) · [actual output](verification.txt)

Pure-midpoint bounds and matrix-tree theory are prior. The result restricts auxiliary seeds, not arbitrary no-unique-sum sets beyond the known logarithmic bound. Later reported asymptotic results are not independently adjudicated.
