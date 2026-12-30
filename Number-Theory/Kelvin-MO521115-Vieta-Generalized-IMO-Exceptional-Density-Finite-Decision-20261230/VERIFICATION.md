# Verification

Two independent nonauthor analytic reviews passed the exact arithmetic obstruction (all 2≤a≤n−2), unconditional upper sieve, finite Vieta decision, semigroup gap list, and full quotient-value characterization. Both independently derived the bounds and implemented separate arithmetic diagnostics. Source and earlier work checked: MO521115, source composite exclusion and reported 2,3,7,37 computational list; IMO n2; Vandervelde 2013 Theorem 1.1 for n3; Will Jagy MSE4554985 Oct 21 2022 prior Vieta product bound and bounded exceptions; standard upper-bound sieve Tao–Teräväinen JLMS 2022 Lemma 3.2. Claims are mathematical proof and independent arithmetic checking, not formalization or external peer acceptance.

Actual local replay completed successfully of all three unchanged scripts: author Python exhaustive dynamic square-sum check; independent referee JS explicit semigroup gaps and exhaustive sorted factors; second independent JS uses direct 3,8 membership and a first-witness search. Each covered the same 23 primes 5–97. All three found no exceptional quotient for 7 and 37; author and referee count 31 and 554 multiplicative patterns and 3 and 45 discriminant tests, respectively. Second checker counts 34 and 557 patterns because it also counts three skipped kP≤2 cases, and the same 3 and 45 tests. All other tested primes yield bad witnesses. Python and referee check substitutions exactly; JS arithmetic in this finite range is safe. No calculation through 10^8 is claimed here.

LaTeX compiled twice, resulting in a four-page PDF. Source SHA256 e5827762141424a1e8ef1290b060d2acf9591e43f9c35e80e8ac8b3e0490beaa. PDF SHA256 f8072d5584209719a6d043eaebac7f19c2b91ef3d9de9dad6141eacaf5bae666. No general classification of primes, no proven finiteness of good dimensions, and no polynomial-time algorithm claim.


Root repeated all three executable checker invocations, reproduced the same 23-prime results (n=7 and 37 no witness, all other tested primes witness), compiled twice and visually inspected all four pages. Bibliography underfull warnings only. The root's compiled PDF may differ in metadata; exact release SHA-256 values:
```
e5827762141424a1e8ef1290b060d2acf9591e43f9c35e80e8ac8b3e0490beaa  manuscript.tex
2a36ffd790616ef8ddae0f4953218799589a2cfacb4c94f3c62ed347b8c41eed  manuscript.pdf
1e92bd9df859cb46eeda254008356dbf1a8f59519b9197d116fd693f9aaa8513  author-checker.py
ee6b899b62f0ce458d7f5e6b90386b01ae8c58bd1a95619ec5bc2576030bbaed  referee-checker.js
63fa8d07d973c637008b7f6c948a9b4ee49ed2b4523293c5de45d07d901266fc  near-checker.js
```
