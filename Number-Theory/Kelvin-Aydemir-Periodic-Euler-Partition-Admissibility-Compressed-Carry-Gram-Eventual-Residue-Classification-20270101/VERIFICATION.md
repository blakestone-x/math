# Verification

Proof: mixed divisor/chain Möbius inversion and pole gate; normalized cyclotomic layers; bounded carries; common-digit signed first and Gram moments; exact integer binary energy including periodic tail; arithmetic-progression summation with finite differences; polynomial bit bounds and coefficient access. Parameter theorem: fixed-residue polynomial transfers, degree/exception bound and uniform threshold. Both independent mathematical reviews passed the strongest theorem (core and appended parameter theorem). Final artifact fidelity checked separately.

Core exact author V8/BigInt checker, node checker.js:
```
{"fixtures":397,"poleRejected":123,"poleFiniteWitness":123,"accepted":229,"grammarChecks":13306,"firstChecks":1538,"transitionChecks":68493,"membershipChecks":1117,"largeFixtures":3,"status":"PASS"}
```
Direct coefficient expansion checks moments, classification and coefficient access on small fixtures. All pole rejects have direct finite bad coefficients. Three large-base tests use an independent digit characterization. Source Remark 5.1's four-column array at M=216 accepted as stated.

Residue polynomial checker, node checker-residue.js:
```
{"tables":42,"pole":7,"progressions":49,"interpolationEvaluations":295,"zeroPolynomials":43,"nonzeroPolynomials":6,"nonzeroValues":37,"status":"PASS"}
```
Tests high finite differences at two further evaluations; reuses the core algorithm. Counts are separate diagnostics, not necessarily disjoint fixtures. No Lean claim.

Direct prior: Aydemir v1 Eq (1.3), Section 2 polynomial gate, Theorems 1.2–1.3, Proposition 5.1, Example 4.1, Corollary 4.4, Remark 5.1; Stanley Thm3.1/Cor4.1 and Section 4. Exact current source/category/index/archive, rolling recent and older literature, formal proof registries and direct WRS full-text index queries revealed no equivalent compressed all-height algorithm or eventual residue theorem. Bounded prior gate is not absolute priority.

Root compiled twice, rendered all seven pages, and independently executed both JavaScript exact checkers; outputs byte-matched both frozen receipts. TeX SHA-256 `8f4c0a1b0d5d52e7af2ddb4e4161c39ac0eec6bcb78ae6adcc9476eb572707cb`; PDF SHA-256 `cd72e40681109c661f1e13277f4d31eac5b0bbddbcb05d3997f9bce5321e6a24`.
