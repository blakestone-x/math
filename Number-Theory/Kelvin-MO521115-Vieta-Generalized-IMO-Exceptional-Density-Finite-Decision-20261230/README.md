# Exceptional dimensions in the generalized IMO 1988 problem

For every fixed A>0, the count of dimensions n≤X in which every integer quotient is a sum of exactly n−1 positive squares is O_A(X/log^A X). The proof combines a minimal product-one obstruction at every 2≤a≤n−2 with a standard upper-bound sieve. A second theorem gives an exact finite decision procedure for each n≥5 and identifies the entire integer-value set.

The question [MO521115](https://mathoverflow.net/questions/521115/) already reports the list 2,3,7,37 below 10^8. We independently verify only the small range of primes 5–97 using the explicit finite decision. The full classification beyond 37 remains open. Earlier Vieta product bound: Will Jagy, [MSE4554985](https://math.stackexchange.com/questions/4554985/on-a-problem-of-sum-of-n-squares-generalized-imo-1988-p6), Oct 21 2022, nonnegative-square discussion. The standard sieve is Tao–Teräväinen, Lemma 3.2 (2022). No first result claim for these prior ingredients.

Build: pdflatex manuscript.tex twice. Replay: python author-checker.py; node referee-checker.js; node near-checker.js. The JavaScript diagnostics are scoped to their fixed small integer range. See VERIFICATION.md for counts and scope.
