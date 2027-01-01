# Generalized rounded-division greedy sequences

The rule starts at 1, takes ceil(x/a) if new, otherwise multiplies by b (fixed integers a,b≥2). The manuscript credits the 2016 qualitative ancestor-tree and irrational rotation argument, and proves three stronger statements:

- Multiplicatively independent pairs: explicit first coverage of 1 through N using a single continued-fraction denominator and logarithmic total rounding budget. Effective polynomial first coverage for every fixed pair follows from classical logarithmic-form bounds.
- Commensurate pairs a=d^u,b=d^v with gcd(u,v)=1: complete exact range {d^j:j≥0}, first u+v exponents a permutation of 0 through u+v−1, and exact from-start exponent shift recurrence e_(n+u+v)=e_n+u+v.
- In the irrational case, pre-multiplication endpoints have uniform fractional base-a logarithms, effective discrepancy, and Benford leading digits.

Read paper.tex. Run the exact finite diagnostic with `node checker.js` (no dependencies). See VERIFICATION.md for scope and independent checks. Mathematical proof is not contingent on the checker. Original source: [2016 Reddit question and qualitative solution](https://www.reddit.com/r/math/comments/44vvkb/proving_a_sequence_of_integers_reaches_every/), [OEIS A268642](https://oeis.org/A268642). No claim of new qualitative solution of the original special case, uniform exponent over varying pairs, Collatz resolution, or external referee acceptance.

