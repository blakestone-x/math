# Verification

## Scope
The final theorem uses the source's actual Luxemburg modular, namely the sum of finite powers **plus** a linear supremum on infinite exponents. An earlier attempted exact formula for mixed finite/infinite upper exponents was rejected by an independent reviewer and withdrawn. This manuscript contains the corrected four-block estimate, its sharper (C_q+2) bound, and a rigorous strict counterexample to the rejected formula. No invalid mixed-infinity monotonicity is used.

## Independent reviews
- A cold nonauthor review reconstructed all finite-exponent exact formulas, the pure-infinity case, the general four-block estimate, the endpoint summability proof and finite optimization formulas. It identified the mixed-infinity obstruction and supplied the exact strict (r=(3,infty)), (p=q=2) counterexample. The reviewer also independently obtained the sharper (C_q) comparison bound. Final repaired scope: PASS.
- A second independent root review checked the corrected strict counterexample and (C_q) bound directly, together with the remaining finite/endpoint proof. Final repaired scope: PASS.

No numerical tests or finite-sample inference are needed; all estimates and the counterexample are analytic. No Lean formalization or external peer review is claimed.

## Prior and nonduplication
Direct primary source: Marcos Bonich, Daniel Carando, Martín Mazzitelli, *On variable sequence-valued extensions of linear operators*, [arXiv:2612.47582v1](https://arxiv.org/abs/2612.47582), submitted 30 Dec 2026. The source's Theorem 3.2 gives qualitative bounded-exponent Fourier-type classification and Lemma 3.1 gives constant-exponent growth. Its modular immediately preceding Lemma 1.1 fixes the convention for the infinity term. These are credited. Classical scalar Hausdorff–Young sharpness, standard Banach-lattice mixed norm inequalities, and the earlier Lang–Nekvinda/Nekvinda embedding characterization remain prior. The exterior exact heterogeneous constants, explicit mixed universal/Fourier comparison, and endpoint scope are the new quantitative statements in this note.

Relevant current repository trees and recent/older source searches checked before selection found no matching result. This is internal evidence, not exhaustive priority certification.

Supplementary independent exact rational checker `verify.py` tests the strict mixed-infinity Fourier obstruction and the two strict-block endpoint ambiguities; run with Python 3. These corroborate the analytic counterexamples.
