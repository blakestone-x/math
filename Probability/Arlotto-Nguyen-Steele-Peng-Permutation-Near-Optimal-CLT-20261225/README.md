# Online increasing subsequences of a uniform permutation: exact variance and universal near-optimal CLT

**Status:** Two separate internal mathematical checks passed; priority provisional; no external peer review or Lean certification.

This answers Arlotto–Nguyen–Steele's 2015 closing fluctuation question for the uniform random-permutation model. The CLT has variance coefficient √2/3 at n^(1/4) scale, for every policy with expected gap o(n^(1/4)); the Bellman optimal and two explicit rules have actual asymptotic variance √(2n)/3. A rare-abort example rules out universal variance convergence from initial O(1) gap alone. Peng–Steele's exact mean and summable Bellman test residual are prior, and explicitly credited.

- [Full proof](manuscript.md) · [PDF](paper.pdf)
- [First audit](audit-independent.md) · [Second reconstruction](audit-director.md)
- [Checksums](SHA256SUMS)
