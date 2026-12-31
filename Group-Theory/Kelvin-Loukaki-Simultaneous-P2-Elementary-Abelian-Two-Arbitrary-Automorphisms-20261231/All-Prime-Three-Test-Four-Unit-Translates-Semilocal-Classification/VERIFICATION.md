# Verification

Independent nonauthor checks passed the binary base, Schur pivot, all-prime nonlinear obstruction, ternary finite bases, finite primary-group consequences, and semilocal criterion. The binary proof was checked analytically by two nonauthors (including direct source checks); the full all-prime and ring scope received two independent mathematical reviews. No external referee acceptance or formal Lean compilation is asserted.

## Executable certificates

Run these files using Node.js:

```sh
node check-binary-four-shifts.js
node check-binary-independent-walsh.js
node check-ternary-2x2.js
node check-ternary-2x2-independent-det.js
node check-ternary-3x3.js
node check-ternary-3x3-independent-eisenstein.js
```

Each prints a terminal count summary and throws on a failed target. The original 3×3 ternary marking check can take longer than its independent Fourier-convolution counterpart. These are exact exhaustive tests, not random samples.

| Certificate | Actual terminal coverage | Minimum / checks |
|---|---:|---|
| Binary marking | 327,680 orbit members; 158 orbits; 20,160 invertibles | 5,818 selected B; 117,290,880 marks; maximum 130 per orbit |
| Binary independent Walsh | 10,354,688 orbit-target counts | by rank: 1,568, 64, 64, 64, 256 |
| Ternary 2×2 direct | 91,881 triples; 48 invertibles | minimum 3; sum 940,800 |
| Ternary 2×2 independent determinant | same 91,881 triples | minimum 3; sum 940,800 |
| Ternary 3×3 marking | 19,683 A₂ matrices for each of four ranks; orbit counts 5,19,67,39; 11,232 invertibles | 336,825,216 marks; max witnesses 496,496,328,295 |
| Ternary 3×3 independent Eisenstein transform | 78,732 orbit members; 1,869,885 orbit-target counts; subgroup orbits 4,15,37,39 | minima by rank 3,456; 1,350; 1,350; 1,755 |

The independent binary and ternary transform implementations use different encodings and independently test invertibility by action on every nonzero vector. Their subgroup generators are verified by explicit matrix multiplication. The ternary transform uses exact integer pairs in Z[ω], not floating-point approximations of complex roots of unity. Intermediate magnitudes are within binary64's exact integer range. The smaller ternary orbit counts come from additional explicitly verified stabilizer generators, and still cover every matrix.

The four-translate property is invariant under simultaneous translation and invertible left and right multiplication. The finite certificates test every rank-normalized representative and every last shift. The analytic Schur pivot then proves all larger dimensions without extrapolation.

## Source and scope

- [Loukaki v2](https://arxiv.org/abs/2610.21600v2) defines the simultaneous-mapping problem. Earlier exact [two-test ProofXiv v3](https://proofxiv.org/papers/80eb8758-525d-4841-88e5-04bc53b45707) and [asymptotic projection-matching work](https://proofxiv.org/papers/6ffc96dd-1bef-4cdd-9d64-cb43ff4b7073) are credited, not duplicated. No independently trusted verification of those manuscripts is asserted.
- [MathOverflow 495323](https://mathoverflow.net/questions/495323/) states the broader matrix-covering conjecture. Smolensky's upper bound and Handelman's September 2026 report of an earlier unverified computational positive claim are credited.
- [Handelman v2](https://arxiv.org/pdf/2511.17383v2) directly supplies the prior ternary assertion (Corollary A.7, p. 27), finite-field and radical/product mechanisms (Lemma A.2, Proposition A.6, Proposition B.3), linear rank-one obstruction (Lemma A.16), and the prior three-translate Artinian criterion (Corollary A.9). Appendix C, p. 49, identifies the uncertain binary four-translate case. The ternary d=3 certificate verifies the earlier ternary assertion, not a new first positive result.
- The semilocal ring criterion is a consequence of the binary result and these prior mechanisms. It is not claimed for nonsemilocal rings.

No first-assertion claim, unrestricted d-shift resolution, arbitrary mixed-group nonlinear converse, or higher-rank exact P_k threshold is made.

Root compiled and visually inspected all six pages. PDF SHA-256 `155c68a3ffdce83a3f09e46b821de60870e440fee4b36bfad4d132c8370b29ce`. All six raw checkers were executed by the root; each independently returned the stated PASS/positive counts.
