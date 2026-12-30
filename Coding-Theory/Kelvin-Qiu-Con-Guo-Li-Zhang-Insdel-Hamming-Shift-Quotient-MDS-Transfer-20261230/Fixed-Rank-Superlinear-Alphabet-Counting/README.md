# Arbitrary linear insdel codes: fixed-rank alphabet lower bound

For any linear [n,k] code over a field of size q with LCS between distinct words at most L<n, the strongest finite inequality is
`q^k B_(L+1)(s q/(q+s−1)) ≤ (q)_(L+1)`,
where s is the number of distinct generator columns, s≥ceil(n/(L−k+2)), and B denotes linearly interpolated binomial coefficients. The argument combines exact collision averaging, Jensen's inequality, and a disjoint packing of ordered subsequences with distinct symbols.

For fixed k≥2 and L≥k, this implies q≥(1−o(1))(s^(L+1)/(L+1)!)^(1/(L+1−k)), giving a superlinear field-size lower bound at any fixed absolute defect from the ordinary or strict half-Singleton threshold.

**Prior credit and scope:** [Con–Shpilka–Tamo](https://arxiv.org/abs/2107.05699) already proved the exponent (2k−1)/(k−1) for Reed–Solomon codes using subsequence packing. [Qiu–Zhu–Li–Ling](https://arxiv.org/abs/2611.21275v1), Theorem 9 and Corollary 8, already prove that optimal ordinary rank-two codes of length at least six are Reed–Solomon, with stronger bound q≥binom(n,3)+2. The present contribution is the arbitrary-generator collision estimate, ordinary rank at least three and strict/no-one rank at least two, including repeated columns and bounded absolute defect. It neither resolves the entire [Con–Guo–Li–Zhang](https://doi.org/10.4230/LIPIcs.ICALP.2025.60) field-size question nor gives exact values of the nonbinary N_q(k), N*_q(k) in [Qiu–Zhu–Sun–Li](https://arxiv.org/abs/2612.46678v1).

This is an analytically verified same-source companion, not a new source count. No numerical or formal-proof claim.

