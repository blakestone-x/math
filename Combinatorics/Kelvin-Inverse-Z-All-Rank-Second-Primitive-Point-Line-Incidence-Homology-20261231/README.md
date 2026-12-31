# Point–line incidence locality and canonical inverse-Z primitive modules

**Scope:** every finite matroid of rank ≥4, arbitrary finite automorphism group. The second primitive equivariant inverse-Z coefficient difference is realized by the sole homology of a canonical augmented rank-selected incidence-kernel complex. This is a companion to earlier all-rank scalar/equivariant unimodality results and inverse KLS categorifications. We claim neither the first canonical primitive model in any possible sense nor a new unimodality or log-concavity result.

## Results

1. **Sharp locality.** The point–line incidence map is surjective in rank at least three over characteristic zero. In rank at least five, the sum of incidence kernels on hyperplanes surjects onto the global kernel. Hence all dependencies are generated in rank-four flat restrictions; rank four is sharp on the Boolean rank-four matroid.
2. **Canonical all-rank module.** For (M) of rank (r\ge4), attach the kernel (K_F) of the point–line incidence map of each flat (F) to each chain of proper flats of ranks ≥4, using the minimum flat as coefficient. Use zero-extension on the zeroth face and identity maps on other faces, with augmentation to (K_M). This complex has no homology except in degree (r-5); the character of that module is exactly ([t^2]Y_M^W-[t]Y_M^W). The key is a relative homology argument restoring rank-three flats and lifting their upper-interval cycles along surjective rank-three point–line incidence maps. The cases (r=4,5) recover the global incidence kernel and the kernel of the hyperplane-kernel sum map, respectively.
3. No claim for coefficient degrees beyond the second primitive increment, log-concavity, multiplication or a canonical graded Lefschetz action.

## Files and reproduction

- `paper.tex`: self-contained LaTeX manuscript and references.
- `verify_scalar.py`: exact scalar coefficient comparison on 391 sampled rank-five linear matroids over F2/F3/F5.
- `verify_equivariant.py`: 600 fixed-flat recursive character tests in ranks four and five, for identity, transpositions, double transpositions and 3-cycles.
- `verify_cold.py`: independently authored reviewer script, 169 fixed-lattice character comparisons.
- `verify_all_ranks.py`: 10 independent higher-rank top-homology rank checks in ranks five through seven using sparse exact elimination modulo 1009. The script checks Euler-characteristic top dimensions of point/line complexes as well as surjectivity on top cycles. Because rank selection is shellable, these exact modular rank verifications also certify rational surjectivity for each fixture.

Run each script with Python 3 (standard library only). Expected output:

```
$ python3 verify_scalar.py
rank-five sampled tests: 391 minimum observed first Turan determinant: 15
$ python3 verify_equivariant.py
exact character comparisons by field: {2: 300, 3: 300} negative nonidentity character differences observed: 61
$ python3 verify_cold.py
U5,5 32 7
U5,6 58 11
U5,7 100 15
GF2(1, 2, 4, 8, 16, 3, 12) 50 72
GF2(1, 2, 4, 8, 16, 3, 7) 52 16
GF2(1, 2, 4, 8, 16, 3, 5, 6) 60 48
PASS 169
$ python3 verify_all_ranks.py
uniform 5 5 5 15 20 15
uniform 5 7 35 133 189 133
uniform 6 6 30 36 45 36
uniform 6 7 105 182 231 182
uniform 6 8 280 568 728 568
uniform 7 7 210 70 84 70
uniform 7 8 840 440 532 440
binary 5 (3, 7, 12) 11 47 71 47
binary 6 (3, 7, 12) 82 143 191 143
binary 7 (3, 7, 12) 634 319 399 319
PASS 10 exact top rank surjectivity tests
```

The scalar determinant is a finite observation only, not a log-concavity claim. Negative nonidentity traces are consistent with honest representations. These checks supplement the universal proof. The proof passed internal independent mathematical review; not external peer review.

## Attribution and prior art

- Gao–Ruan–Xie, [arXiv:2507.01332](https://arxiv.org/abs/2507.01332), JCTA 224, 106220: scalar inverse Z, conjectures 1.4/1.5 and sparse paving case.
- Gao–Li–Xie, [arXiv:2601.17314](https://arxiv.org/abs/2601.17314): equivariant definition (1) and palindromicity, Proposition 2.2.
- Proudfoot, [doi:10.5802/alco.174](https://doi.org/10.5802/alco.174): equivariant incidence algebra; Braden–Ferroni–Matherne–Nepal, [arXiv:2510.01086v2](https://arxiv.org/abs/2510.01086v2): scalar inverse KL/Z characterization.
- **Rethlas presented a proof of scalar unimodality in all ranks**, 11 September 2026 ([immutable source](https://github.com/frenzymath/Rethlas_results/blob/895e3d12ba02224c9d8ba8d52882184c77afc8af/AlgComb/MatroidKazhdanLusztig/inverse_z_unimodal.pdf)). **Evidence Press presented a proof of equivariant unimodality**, 6 November 2026 ([doi:10.5281/zenodo.23995561](https://doi.org/10.5281/zenodo.23995561), [release page](https://evidencepress.org/releases/equivariant-inverse-z-unimodality/)), crediting Rethlas, with a primitive coefficient identity and a noncanonical sl2 action. Both are credited as public candidate proofs, not independently refereed acceptances.
- **Coron**, [doi:10.1093/imrn/rnaf009](https://doi.org/10.1093/imrn/rnaf009), [arXiv:2402.09905v3](https://arxiv.org/abs/2402.09905), Definition 5.4 and Theorem 5.8, earlier truncated-bar operadic models for inverse KLS polynomials. Combined with the prior primitive truncation formula they suggest alternative primitive realizations. The present result gives the distinct elementary point–line coefficient complex and canonically defined homology, not first existence of a primitive model in all senses.
- Classical rank-selected geometric lattice shellability: Björner (Trans. AMS 260 (1980), 159–183, rank selection Theorem 4.1); Baclawski (J. Algebra 63 (1980), 226–258). Recent Hersh–Sundaram [arXiv:2604.06479v3](https://arxiv.org/abs/2604.06479) proves general ribbon bases for rank-selected geometric lattice homology and Whitney homology. We use classical homology concentration and a relative long exact sequence, not a new shellability or basis assertion.
- Recent related log-concavity work includes [Nistal (Nov 26), rank ≤4](https://conjectures.nist.al/results/inverse-z-rank-four/), Iansen (all paving), [Correia (Dec 17), modular proper flats](https://aixiv.online/abs/2612.06881), and [Schubr (Dec 24), short circuits and free extensions](https://research.luminaryoddities.org/LO-2026-0510). Targeted searches for all-rank rank-selected incidence-kernel homology and primitive inverse-Z canonical models did not locate the exact incidence construction; historical priority remains provisional.
