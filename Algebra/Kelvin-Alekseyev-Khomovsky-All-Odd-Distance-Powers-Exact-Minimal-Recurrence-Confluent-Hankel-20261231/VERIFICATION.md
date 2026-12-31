# Verification

## Mathematical and source checks

Two independent cold mathematical reviews passed the complete proof: valuation separation of product labels, full and complementary centered confluent Hankel minors, exact negative reciprocal product, unique leading repeated-index selection and sign preservation across the two maximizing repeated multiplicities. The final argument is characteristic zero; the exact order is generic in the diagonal parameter, not asserted at every specialization.

Primary source [arXiv:2612.47447v1](https://arxiv.org/html/2612.47447v1), Section 4.6, Theorem 4.17 equations (53)–(54) and Section 8, proves the upper bound and explicitly asks about all higher odd powers. Earlier [arXiv:2611.40011v1](https://arxiv.org/html/2611.40011v1), Theorem 5.15 formula (122), likewise gives the bound and exact cases 1,3,5, with the higher-power equality open. The Q-system Hankel formula of Di Francesco–Kedem and the existing symmetric Toeplitz spectral reductions are credited. The repository's earlier moving-coordinate similarity and Catalan quotient results are distinct; the present theorem is autonomous and concerns this specific odd distance family only.

## Exact computational supplement

Compile and run:

```sh
g++ -O3 -std=c++17 check.cpp -o check
./check
```

At diagonal (x=17) modulo the prime (1,000,000,007), the checker computes direct initial shifted original determinants, uses the source's normalized fundamental recurrence, then forms middle Hankel determinants and computes exact Berlekamp–Massey orders. All 45 direct principal comparisons pass. All 15,829 modular sequence terms produce the expected orders:

```text
p=1 expected=5 exact_BM=5 terms=41 original_checks=9
p=3 expected=41 exact_BM=41 terms=113 original_checks=9
p=5 expected=257 exact_BM=257 terms=545 original_checks=9
p=7 expected=1337 exact_BM=1337 terms=2705 original_checks=9
p=9 expected=6197 exact_BM=6197 terms=12425 original_checks=9
```

The checker is supporting finite corroboration, with no claim of general characteristic-positive minimality. The mathematical proof, not finite testing, establishes every odd power.
