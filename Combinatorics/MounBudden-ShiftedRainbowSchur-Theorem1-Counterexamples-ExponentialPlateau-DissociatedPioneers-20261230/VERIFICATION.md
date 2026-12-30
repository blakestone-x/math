# Verification and scope

## Mathematical review

Two independent review passes reconstructed and accepted the complete mathematical proof, including the translated interval, explicit counterexample, reflection-period dichotomy, both lower colorings, upper threshold doubling, pair-sum and signed subset-sum arguments, fixed-cardinality counting and variance inequality. The finite folding reduction and exhaustive canonical search were separately reviewed and accepted by both.

The manuscript compiled twice without warnings or errors; all six PDF pages were rendered and visually inspected.

## Finite certificate

Build and replay with a C++17 compiler:

```sh
g++ -std=c++17 -O3 check.cpp -o check
for a in 3 4 5; do
    ./check "$a" > "replay$a.log"
    diff -u "rainbowfold$a.log" "replay$a.log"
done
```

The five columns are a, last first-occurrence candidate z, folded hypergraph edge count, exact recursive node count, and whether a feasible coloring exists. Every feasibility flag is zero. Independent clean rebuild and replay reproduced all 64 cases and all three logs exactly, with 68,639,266 recursive nodes.

- check.cpp SHA256: c2389af1d697beb647fa128493ceb3403fc232ab828318454423c1f4dfe32123
- rainbowfold3.log SHA256: 2169eee0e69cc9f56030b2dd946cb9498e2de1c8dba1d6a6387cf395280323ab
- rainbowfold4.log SHA256: 7041565b8cbc08552606a3f481e7e44729cea4db9499051b2bfe18256804f628
- rainbowfold5.log SHA256: c68aa0460444c0bbe4aa8680bcf2ef30ed2d2a3a429d4cee37204fd6be87fb1a

The search excludes the necessary folded-coloring condition only for a=3,4,5 and 4a≤z<2^(a+1). Extension to all interval lengths at those shifts follows from the mathematical doubling theorem, not extrapolation from the search. The general counterexample, bounds, and exponential transition do not depend on computation.

## Source and literature

- Actual [arXiv:2612.43204v1](https://arxiv.org/html/2612.43204v1), Theorem 1 and its proof (lines 96–169): exact claimed formula for each c≥1 and n≥c+3. The counterexample concerns that literal statement, not the independent higher-arity or weakened results.
- Current direct repository and live research-index source/topic checks returned no matching packet. Focused recent and historical searches returned no matching correction, exponential transition, or dissociated first-occurrence mechanism.
- Prior unshifted formulas of Budden (2020) and Fallon et al. ([arXiv:1901.08613](https://arxiv.org/abs/1901.08613)), and the classical Erdős–Moser distinct-subset-sum variance argument (see Dubroff–Fox–Xu [arXiv:2006.12988](https://arxiv.org/abs/2006.12988)) are credited. No novelty is claimed for these classical inputs.
