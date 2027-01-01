# Verification

## Mathematical status
Two independent internal mathematical reviewers reconstructed the central-kernel splitting, binary orientation criterion, residue-word parity, path counting, and the ordinary short-hook threshold proof. The latter includes the only exceptional corner-wrap case (3,2,1), k=6 via the explicit six-cycle of commuting corners. Source Theorem 1.3(3b),(4) and Definition 2.13 are external hypotheses; this packet does not reprove them. The signed group statement does not claim full geometric monodromy.

## Reproducible exact tests
Run `node checker.js`. The checker is dependency-free, uses BigInt for all path counts, builds the weak-order core graph from explicit addable corners, computes transposition counts by forward/backward paths, and identifies fixed-tableau failures. It separately enumerates words only for the four affine fixed-tableau failures and tests the forced common-orientation constraints directly by traversal. The ordinary nonhook test covers 206 self-transpose shapes of sizes 6 through 32, giving 178 symmetric and 28 alternating projected groups, with no fixed-tableau failures. Affine tests cover k=3..10 and g=7..20, with four k=6 fixed-tableau failures, each independently refuted as a proper signed-kernel orientation by the finite word graph. The mathematical statements do not depend upon the test range.

## Prior/source gate
Latest direct primary GLPV v1, 30 December 2026, exact Theorem 1.3, Definition 2.13, Section 2.6, and Eq. 2.6; companion Larson–Vogt arXiv:2612.47565v1 same date credited. Older primary Liao–Rybnikov arXiv:2506.16561v1 (Theorems A/B, Section 8) treats the uncolored cactus action and ordinary parity discussion. Carmichael alternating group presentation credited with exact modern Equation (3.1) in Guralnick–Kantor–Kassabov–Lubotzky. Lapointe–Morse standard core bijection credited. Rolling 90-day and older exact keyword searches found no matching colored signed-kernel refinement; absence of a match is not proof of priority. Canonical current repository overlap check found no existing matching source ID/author theorem before work. 

Direct GKKL PDF title: *Presentations of finite simple groups: a computational approach*, JEMS 13 (2011), 391–458, Eq. (3.1), DOI 10.4171/JEMS/257. Geometric monodromy conclusions retain the primary source's characteristic-zero convention; the finite combinatorial arguments do not depend on a base field.

