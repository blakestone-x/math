# Verification

The analytic proofs were independently reconstructed by nonauthor reviewers. The exact count theorem applies to partial polarities with an arbitrary domain and every finite field. The gain graph is an exact field-operation algorithm, not an exponential calibration search. Binary isomorphism means ambient projective linear isomorphism (same convention as the source); no abstract graph-isomorphism claim. No assertion of a new geometric hole threshold, q-Fano-plane result, absolute priority, external referee acceptance, or full proof-assistant verification.

## Run the exact supplementary checks

```sh
node extension-checker.js > extension-replay.txt
node burnside-checker.js > burnside-replay.txt
node orbit-checker.js > orbit-replay.txt
diff -u extension-output.txt extension-replay.txt
diff -u burnside-output.txt burnside-replay.txt
diff -u orbit-output.txt orbit-replay.txt
```

All scripts are dependency-free JS. The all-field check runs 120 fixtures each for n=4 and q=2,3,4,5 (480 fixtures total), comparing the formula with direct enumeration of all nonsingular alternating forms modulo scalars. It performs 524,400 form consistency tests, 99,973 explicit calibration tuple checks and 470 gain-graph normalization count checks. GF(4) is implemented as F2[t]/(t²+t+1). It uses deterministic generated fixtures, not exhaustive enumeration of all partial maps. Exact extendable/nonextendable and count histograms preserved in the output.

The Burnside check completely enumerates Sp_d(2) for d=2,4,6 by listing all ordered symplectic bases; 6,720,1,451,520 matrices respectively (1,452,246 total). Every nonzero-vector permutation, cycle exponent and integer sum is computed exactly. Counts excluding the zero orbit: 1; 31; and 99,517,736,159 in the three dimensions respectively. The last number is evaluated by the Burnside sum, not individual Boolean function enumeration.

The direct orbit check gauges all Boolean functions to zero on a standard basis and exhausts the 2 and 2048 quotient masks for d=2,4. It repeatedly applies actual symplectic transvections and normalizes, records each canonical minimum mask and orbit size, and obtains the same number of orbits as the full-group Burnside calculation, proving the finite orbit partition is exact. This independently reproduces the table in the paper. Neither checker is claimed to formalize the general analytic proof.

## Prior

Kiermaier arXiv:2612.50408v1 Lemma 4.1, Theorems 3.6 and 4.2, Proposition 4.3 (the binary hyperplane parametrization, and explicit statement that isomorphism classification is not attempted), Example 3.4 (ambient PGL convention), and Corollary 3.3 are credited. Kurz arXiv:2611.30333v1 Lemmas 5.3,6.1 already reconstruct binary alternating restrictions in q-Fano hyperplane sections. The present new results are the arbitrary-domain exact extension count and gain-graph algorithm, followed by the exact orbit model, finite counts, automorphism groups and asymptotic in the binary extremal family. Older linear algebra, Burnside and symplectic-basis enumeration are standard tools.

Three independent mathematical reviews and root passed the exact theorem, and two nonauthor final fidelity reviews passed. Root independently reran all three Node checkers; all outputs match byte-for-byte. Corrected wording to even underlying vector dimension, as already stated in the theorem; notation macro only.

Release gate: current primary source and rolling Oct 3–Jan 1 + older, related full canonical manuscript where applicable, current actual category trees and latest commit scopes checked. PDFs compiled twice and all 8 pages rendered and inspected. No absolute priority assertion.
