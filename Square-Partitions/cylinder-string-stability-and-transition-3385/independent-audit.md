# Independent internal audit: cylinder strings and loss of product optimality

**Date:** 2026-12-17. **Decision: PASS** for the exact two files below and the scope stated there. This is an independent AI mathematical audit, not external peer review or formal verification.

| File | SHA-256 |
|:--|:--|
| `theorem.md` | `77e5bebffd885e29602c209e4b0acd76aa5c6a3c07b3a342eb9a448764aff442` |
| `verify.py` | `88df762d4f350d9b44114a21c5cc81361cfc7ca00cea145c849fd7b27abecbe3` |

## Analytic checks

* **BV reduction.** After stretching the circle and dividing by its circumference, the normal integrand is \(\sqrt{|\nu_h|^2+b^{-2}\nu_t^2}\). Rationalization gives the coefficient in (2), including \(b<1\). In the product limit the horizontal lower bound and perimeter upper bound squeeze unweighted total variation. Lower semicontinuity for individual chambers then gives their separate strict convergence in BV. For three labels, the signed combination of the three variation measures in §1 recovers twice the specified pairwise measure. No mutual absolute continuity of time projections with respect to Lebesgue measure at finite index is needed.
* **Primitive estimate.** Mixed circle fibers have at least two jumps, yielding the stated uniform area range. For \(W_j>0\), the mean-zero primitives divided by \(\sqrt{W_j}\) have uniformly bounded derivative in \(L^2\), hence are uniformly bounded and equicontinuous. The squared differences of their components are thus a precompact family of tests for weak convergence, justifying \(o(W_j)\) in (3). Periodic Wirtinger, integration by parts against the time-projected derivatives and Cauchy–Schwarz give the factor \(4\pi^2\) in (4). The \(W_j=0\) case and moving volumes are covered separately by slicing and the strict Hessian margin.
* **Chain chart.** The strict phase extends analytically across the equal smaller areas by the sign exchange in \(\delta\). The threshold \(m>.06320\) and convexity give the stated smaller rectangle. Independently differentiating the two pressure formulas and \(\arctan(tx/h)\) recovers the four entries of \(P\) and both angle derivatives; symbolic simplification gave zero differences. The positive trace and determinant tests in (7) follow by multiplying by the positive determinant and \(R^{3/2}\) factors. The off-diagonal intersection requires symmetry only at the strict-phase points being tested.
* **Transition.** The pinned phase diagram and the strict chain radial derivative give (8), including continuation at the finite sequence of transition points. At \(b=1\) the orthogonal quotient has sides \(A,1\), also for a sheared base. For \(A<1\) the smaller quotient score is strict by radial comparison near the original pair; for \(A\ge1\) the transverse chain is a genuine nonproduct competitor. Concavity in \(b^{-2}\) gives continuity and the needed one-sided derivatives. Compactness and the moving-parameter local result force a nonproduct at the first loss of global product optimality. Its strictly negative derivative in \(b\) supplies a strictly negative upper bound for the right derivative of the minimum.
* **Cube.** The quotient by a primitive symmetry of length \(c\) has area \(1/c\) and systole \(\ell\) satisfying \(d=(c\ell)^2\in\mathbb N\). Both ranges \(c/d<1\) and \(c/d\ge1\) exclude \(c>1\) by (8). If all minimizers at the target pair have a continuous symmetry, moving-volume compactness and the local theorem imply equality with the base profile in a neighborhood. The indefinite Hessian at nearby distinct strict pairs contradicts local concavity. This is a conditional symmetry obstruction, **not** a disproof of cubic concavity or a claim that cylinder strings minimize globally on the cube.

## Exact arithmetic and source checks

Literal replay with Python 3.12.16, isolated mode, bytecode disabled, assertions enabled, exited 0:

```
PASS: 2054 rectangles, maximum depth 17
```

The checker uses outward integer interval arithmetic, not floating-point sampling. I checked signs of outward quotients, square roots, Machin and alternating arctangent remainders, the power series recurrence, the positive tail majorant, coverage of closed child rectangles and the area-only discard. I also obtained a corroborating replay of a modified checker using a \(10^{-27}\) grid, series through index 32, direct unexpanded pressure derivatives, averaging rather than intersecting mixed-entry enclosures, the opposite bisection tie convention and the stronger test \(B=19\): 7,087 accepted rectangles, maximum depth 21. This variant is not needed for the stated certificate.

The four references pinned by commit in the manuscript were read directly. Their source-text SHA-256 values were:

| Reference | SHA-256 |
|:--|:--|
| [R] | `9b93d72f530fa8f15450ecb34501e0c3e665cbe46cb57b4f8b6d650ae3146b41` |
| [T] | `a157590c78257743c67719a24eaea06315d43e635e13ba286d0b503e571ebf41` |
| [N] | `e90c47a9cca2bf783d41a5cf883a4f5bda442522237c9e043f77e8a31a6b9e7c` |
| [S] | `5fb3ec45a691565f85c2bc2ef3920975e12255f16384bf3541705b004450ed95` |

I checked the local partition-structure reference via the cited restatement (Theorem 3.1), and cylinder-string terminology and Conjecture 3.7 in the original three-torus paper. The conclusions here are limited to the strict chain phase and hypotheses in the audited files.
