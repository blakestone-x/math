# Verification and source scope

## Mathematical audits
Two independent mathematical reconstructions (coordinator and prior-art lane) passed the exact main theorem and weighted extension before manuscript integration. The audits checked the conditional rank expectation, binary-encoded bounds, unique majority decoding, final filters, complement counting, multiple-label extension, and the exact private-clique/ETH transfer. Both also independently checked the weighted product inequality, conditional integral, rational arithmetic bounds, isolated and zero-allowance cases, and uniqueness of weighted decoding.

## Primary sources and priority screen
- Chen, Hsieh, H.-O. Le, V.B. Le and Peng, Algorithmica 83 (2021), 1238–1255, [DOI](https://doi.org/10.1007/s00453-020-00782-8), [primary PDF](https://link.springer.com/content/pdf/10.1007/s00453-020-00782-8.pdf). The conclusion, PDF p.17, leaves the threshold $n/4-c'$ and larger fixed denominators open. Theorem 1 supplies the private-clique reduction and ETH transfer. The source's other general exact algorithms are credited; the present bound is not a polynomial algorithm for arbitrary sublinear degree.
- Ackerman, Ben-Zwi and Wolfovitz, TCS 411 (2010), 4017–4022, [DOI](https://doi.org/10.1016/j.tcs.2010.08.021), [author PDF](https://math.haifa.ac.il/ackerman/publications/CombTSS-TCS.pdf), Section 3 equation (1): random-order seed bound and deterministic conditional expectation. This method is prior; contribution here is the exact cut-label decoding and weighted-cap extension by a product surrogate.
- Gomes and Sau, Algorithmica 83 (2021), 1677–1706, [DOI](https://doi.org/10.1007/s00453-021-00798-8), general d-Cut complexity. Recent ESA2025.110 faster general exponential algorithm is different from inverse-minimum-degree parameterization.
- Current and historical focused searches including exact source DOI/title, Matching Cut and d-Cut inverse-degree, majority seeds, target set selection/contagious sets, and weighted local failure caps found no matching theorem. Direct own-repository exact source and live WRS registry (14,045 records) checks were clear. Weighted target-set literature uses other objectives and was screened separately. No assertion of first target-set bound, new private-clique construction, novel general d-Cut problem, or optimal weighted constant.

## Exact diagnostics
Run \`node verify.js\` to compare exact decoded colorings against brute force for every labeled simple graph of orders 1 through 6, four uniform allowances and one heterogeneous allowance per graph: 33,867 graphs; 169,335 instances; 10,655,090 brute colorings. All pass, including the deterministic seed bound.

Run \`python3 verify-weighted.py\` for 600 fixed-seed small instances with exact rational positive edge weights and rational vertex allowances. It independently multiplies the integral polynomial and checks conditional-expectation nonincrease, seed cardinality, and decoded solution families against all 12,600 brute colorings. All pass. These finite checks supplement the general proofs.

The integrated five-page manuscript was built with two successful LaTeX passes, no box or reference warnings, and every rendered page was visually inspected.
