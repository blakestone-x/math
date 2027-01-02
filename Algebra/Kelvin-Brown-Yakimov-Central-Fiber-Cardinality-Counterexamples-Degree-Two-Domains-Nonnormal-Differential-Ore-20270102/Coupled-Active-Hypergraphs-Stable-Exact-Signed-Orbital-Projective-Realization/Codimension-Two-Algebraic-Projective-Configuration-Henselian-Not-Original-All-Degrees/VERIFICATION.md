# Verification

Frozen proof note: 16,766 bytes, independently authored Kelvin lane; parent mathematical PASS. Final staged TeX: 14,633 bytes. Dual independent cold audits and final-source review pending at staging. No external acceptance is asserted.

## Exact computational diagnostics

Executed the standalone JavaScript under the V8 tool runtime on January 2, 2027, using exact finite-field arithmetic and BigInt rationals. Results:
- 49 translation-versus-cross-ratio projective matrix comparisons in GF(4), GF(9), GF(5), GF(7), GF(11), GF(13);
- 181 admissible translations moving one or more points out of finite constant sets, confirming explicit finite examples of the stabilizer separation;
- 1,542 coefficient checks for the truncated Artin–Schreier root identity through degree 256;
- 41 exact rational quadratic-root coefficients and 41 reflection checks.
All passed. Reproduction: `node diagnostics.js`. These are diagnostics only; the full proof uses the exact Möbius orbit and stabilizer argument over k, not finite enumeration.

## Proof gates

Simple-root parameter is algebraic and locally étale; no original-center descent assumed. Reflexive hull and defect annihilator descend via finite dual and annihilator base change. Local finite generic support algebra has residue field embedded in k((z)), then locality after extension implies purely inseparable residue; the derivative argument excludes every nontrivial such element. Thus its nilradical and the degree-q determinant pencil descend without dividing by n. Arbitrary generic Brauer class of a hypothetical original-center order is allowed. Fixed scalar maps, one-variable support, every n≥7, no broader claim.

Live main inspected at 86a65b7e025c2cbb001e3ed6db6022f649f80d15; predecessor pins cited in paper. Rolling Oct 4 2026–Jan 2 2027 plus older web searches covered PI-order completion, henselization, algebraic configuration/cross-ratio Galois descent; no exact competing order-family separation found, not proof of priority. Corrected Poonen author PDF directly checked. Classical local algebras and field-of-moduli necessity explicitly credited. No GitHub writes or LaTeX compilation by author lane; root handles final immutable package.

Final integrator receipt: two cold audits (fidelity and MSS) plus root PASS; two independent final fidelity audits (fidelity, surface) PASS on exact 14,633-byte source. Final typography only: split two displays to cure overfull lines, no theorem change. Source SHA256 a324502f20dacfadffeed58c872d40443a58fde5512c83a09b065a01cdc4dfd3, PDF 2faedd288ea18a02afc382ad4d1908d775e7c72aac5f5e54e86eb981875acb3a. Seven pages compiled and visually inspected; only underfull bibliography lines. Root Node replay byte-identical. Repeat rolling/historical gate found field-of-moduli and pencil antecedents only, external priority not claimed.
