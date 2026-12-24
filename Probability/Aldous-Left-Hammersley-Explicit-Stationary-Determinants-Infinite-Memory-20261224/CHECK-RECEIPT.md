# Exact finite coefficient regression
Checked the constrained skew determinant numerator (7) against direct enumeration of every permutation of n=1,...,9 via independent patience LIS updates. All 409,113 permutations, 256 possible terminal birth histories (at m=n), exact BigInt determinant/factorial arithmetic; no mismatches. Added integrality assertion on determinant ratio. This checks coefficients but not a replacement for the general proof.
[
  {
    "n": 1,
    "permutations": 1,
    "histories": 1,
    "failures": 0
  },
  {
    "n": 2,
    "permutations": 2,
    "histories": 1,
    "failures": 0
  },
  {
    "n": 3,
    "permutations": 6,
    "histories": 2,
    "failures": 0
  },
  {
    "n": 4,
    "permutations": 24,
    "histories": 4,
    "failures": 0
  },
  {
    "n": 5,
    "permutations": 120,
    "histories": 8,
    "failures": 0
  },
  {
    "n": 6,
    "permutations": 720,
    "histories": 16,
    "failures": 0
  },
  {
    "n": 7,
    "permutations": 5040,
    "histories": 32,
    "failures": 0
  },
  {
    "n": 8,
    "permutations": 40320,
    "histories": 64,
    "failures": 0
  },
  {
    "n": 9,
    "permutations": 362880,
    "histories": 128,
    "failures": 0
  }
]