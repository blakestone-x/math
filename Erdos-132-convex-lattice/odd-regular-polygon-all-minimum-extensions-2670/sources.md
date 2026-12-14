# Inputs, comparison and exact reproduction

## Inputs and context

* [2662, *Adding one point to an odd regular polygon: the sharp number of distances*](https://github.com/blakestone-x/math/blob/e1fcd47f7632026654abe26b417c91c038499f00/Erdos-132-convex-lattice/odd-regular-polygon-one-extra-site-2662/theorem.md) supplies the lower bound, all one-point minimizers and the one-point diameter filter. The problem here is to decide which minimizers may be combined, with no restriction on the number or positions of the attempted additions. We are counting distinct distances, not their multiplicities.
* For the standard cyclotomic facts, including the full integer ring, see e.g. [M. Baake, P. Gritzmann, C. Huck, B. Langfeld and K. Lord, *Discrete Tomography of Planar Model Sets*, Propositions 1 and 2(a) and Remark 3](https://arxiv.org/pdf/math/0609393#page=6). The conductors here need not be prime or squarefree.
* We use the classical mean-square method for cyclotomic integers. In particular the coefficient identity (3) is the Cassels identity, including the zero coefficients: compare [F. Calegari, S. Morrison and N. Snyder, *Cyclotomic integers, fusion categories, and subfactors*, §§5–6, especially §6.4 (1)](https://arxiv.org/pdf/1004.0665#page=19). We derive the identities used here. We apply them to two roots simultaneously with both their sum and product prescribed; we do not import a classification of small cyclotomic integers.
* A different completion problem, [J. Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, Theorem 2.1 and Corollary 2.2](https://arxiv.org/pdf/2611.38615v1#page=2), concerns subsets of a regular polygon and completion on its circumcircle. Here the full regular polygon is given and arbitrary new planar sites are allowed.

Literature check 2026-12-14. No priority claim, external peer review or formal verification is asserted.

## Reproduction

Use standard-library Python 3.10 or later, with assertions enabled:

```sh
python3 -B verify.py > check.txt
cmp check.txt replay.txt
```

This run is part of the proof. There are two independent, bounded, exact computations.

1. **Cyclotomic square gate, §2.** The conductor after descent divides $5005$. There are fifteen possible normalized nonzero output indices (proper positive divisors of 5005) and 2503 input indices including zero. The script uses one prime with all primitive roots of order 5005 in its residue field. For every pair it checks whether the discriminant belongs to the complete set of squares, including zero, at every primitive image. A single nonsquare rejects a pair. The script asserts the surviving inputs equal the singleton output index separately for each output, not just equality of the total count.
2. **Order gates, §5.** Integer coefficient rows are formed in increasing powers of $U$. The determinant uses the permutation formula, with sign from inversions, on matrices of size three or six. At $T=2$ the nonzero evaluations certify that the three polynomials are nonzero. The totient sieve covers every positive integer through $6400$. The eligible odd orders are exhausted with the stated restriction for each polynomial. The verifier finds a prime and an element of the required order for each exclusion, and tests the determinant directly at the reduced trace, subtracting one only for $A,B$. The replay gives the witness triples so one need not repeat the search. Search limits are not assumptions: failure to find a witness for any required order would stop the run. Orders 5 for $B$ and 9 for $C$ are expressly left to the algebra in §4.

Primality uses trial division through the integer square root. Exact order $n$ is checked by $w^n=1$ and distinctness of the first $n$ powers. All computations are in integers or prime fields. There are no floating-point distance comparisons.
