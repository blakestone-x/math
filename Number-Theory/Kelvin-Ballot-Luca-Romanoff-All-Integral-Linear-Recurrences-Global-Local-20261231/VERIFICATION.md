# Verification record

## Proven claims (internal independent analytical reviews)
- Global positive lower Romanoff density for all infinite-valued integral linear recurrences, including repeated, degenerate, zero roots and polynomial-only branches; converse for finite-valued sequences.
- Local uniform relative lower density cρ from any valid nonconstant branch, fixed positive/negative shift coefficients, arbitrary finite templates; coprime-prime finite trichotomy. The parity split is on sequence values a·v(k), not exponent parity.
- General nondegenerate repeated-root branch period-frequency series of Luca–Stănică (2014), using every-window determinant exclusion rather than assumed full-period averaging.
- Unrestricted local trichotomy for simple nonzero roots only; arbitrary signed cancellations rigorously handled by Evertse with all infinite places; covered case counts distinct values, not tuples.
- Explicit repeated-root dense covered examples disprove unconditional extension of the unrestricted local classification even with exponentially growing input branches and distinct indices.

Both the simple-root and repeated-root proofs were independently reconstructed by the coordinating reviewer and a second cold reviewer. Core mathematical checks: exact finite branch reduction and recurrence state cycle; Schlickewei–Schmidt Theorem 2.1 (2.3) with root 1 allowed; confluent basis rank from uniform zero bound; nontrivial reduced coefficient after shift; norm-product count of irregular primes and convergence of their reciprocals; partial-window bound; entire-row product for large orders; equal-value gaps treated separately by uniform multiplicity; Chen sieve denominator φ(M), not M, without a modulus-divides-gap assumption; Cauchy bound linear in ρ; finite exceptional primes and constants; signed distinct-value counting.

## Exact finite diagnostics
Run `node verify-simple.js` and `node verify-repeated.js`. Both were executed in V8 by the author and all assertions passed. These diagnostics do not establish the analytic asymptotics.

### Simple roots
- 85 modular recurrence-state systems and 1,345 direct value replays.
- 39,000 two-coordinate modular/template trichotomy comparisons: 5,006 covered, 4,924 transient/constant only, 29,070 durable.
- 235 exact generalized Vandermonde determinant charts, 21 irregular and 11,276 regular prime systems; 78,932 windows and 663,448 fiber assertions.
- Explicit transient-only f(e)=2^{e−1} in the even progression; constant-branch-only and durable examples.

Independent checker: 41,040 finite classifications, 40,752,102 pair tests; classes 6,582 / 7,554 / 26,904; 107 regular prime samples and 58,582 short windows.

### Repeated roots
- Nine polynomial-exponential positive real root families, primes ≤50,000; 511 exact Bareiss confluent determinants.
- 9 irregular and 46,178 regular prime systems; 323,246 short windows and 2,066,174 exact fiber assertions.
- 5,760 shifted-basis binomial identities, 896 value groups; explicit noninjective (k−5)² values at indices 3 and 7.
- 100 dense covered distinct-index cancellation examples.

Independent checker: 910 samples, 2,024 exact minors, 464,740 windows, 1,789,313 target residue assertions and 100 cancellation examples, all PASS. Reproduce additional independent diagnostics with `node verify-simple-independent.js` and `node verify-repeated-independent.js`.

## Source and priority gate
- Ballot–Luca Acta Arith. 161 (2013) 33–46, DOI 10.4064/aa161-1-3, direct Theorem 1 global simple nondegenerate, Lemma 10/15 determinant argument, Lemma 16/17 weighted series and row prior. PDF: https://www.impan.pl/shop/publication/transaction/download/product/82377
- Luca–Stănică JCNT 6(2) (2014), 39–44, direct Eq. (1.3), page 40 explanation of the nonsimple-root extension, and Theorem 1.1 specifically 2^n−n. PDF: https://faculty.nps.edu/pstanica/research/2014LucaStanicaJCNT.pdf
- Schlickewei–Schmidt Compositio Math. 120 (2000) 193–225, DOI 10.1023/A:1001719425893, exact Theorem 2.1 (2.3), physical page 3. Repeated roots permitted explicitly in (2.2), and (2.3) does not require strict nondegeneracy. The new proof uses this prior uniform zero result, not an unproved bound.
- Evertse Compositio Math. 53 (1984) Thm2 (13)–(14), all infinite places, and Chen et al. arXiv:2612.48630v1 Lemma3.1.
- Rolling 90-day and older searches included Ding–Verwee JNT DOI10.1016/j.jnt.2026.04.002, Radomskii arXiv2609.38207v1 and 2609.38408v1 and older Global Romanov type papers. No precise all-repeated-root global or local result located in inspected sources. Direct Ballot–Luca follow-up is the special repeated-root example named above; no new claim about it. Canonical exact main 78c73035cb6db37a3d3fc2e441fbca9901825d8b screened for overlap at selection; multiple proof registries remain incompletely searchable, so external priority is provisional.
- No Lean formalization, proof-assistant verification, external peer review, or exact natural-density proof is claimed.
