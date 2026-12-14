# Source pins, units and reproduction

2916 gives two strict local minima for the **same labeled incidences** in a \(C^1\) arc topology and proves both are not global minima. It makes no BV-local, changed-incidence, or optimal-ten-square claim. The nonlinear gauge/remainder proof is analytic; the interval checker establishes only spectral positivity of the finite linearized matrices at the actual embedded roots to which that proof applies.

- [2887 actual embedded stationary roots](https://github.com/blakestone-x/math/blob/5a9724c3d7825d750eb011e3fcda6cf3d6eebf4f/Square-Partitions/ten-square-two-local-length-roots-2887/theorem.md), literal theorem SHA-256 `acb3915913fa9a48dcf8a421f88197b351e10f45c17b5dea832b4202aad689ae`. Used for the two actual marked roots, their rational centers/tight enclosures, their lengths and comparison to Cox; no other stationary or local-minimum claim is imported.
- [2887 exact interval evaluator](https://github.com/blakestone-x/math/blob/5a9724c3d7825d750eb011e3fcda6cf3d6eebf4f/Square-Partitions/ten-square-two-local-length-roots-2887/verify.py), literal SHA-256 `99de3e6abb1f720dd3734b71776e9084731db771c6090f51e546f6cc2e8e3857`. The copied file `root2887.py` is byte-identical, used as a module without running its chart-file entry point. The new verifier uses its exact pressure/angle reconstruction and rational trigonometric evaluator, checks its hash before execution, and computes fresh strict shifted LDL pivots. The root-range premise is the published 2887 theorem and the bounds quoted in the new verifier, not a newly inferred root from the later stability test.
- [2911 full fixed-incidence second-variation reduction](https://github.com/blakestone-x/math/blob/f6e5098313b6222ca690ee9116a5f3eb731e0820/Square-Partitions/rectangle-full-finite-second-variation-2911/theorem.md), literal SHA-256 `b912e8d65fdeb0500aeb0cfa684596e1eb8110b38fb76349898506a4442b02f7`. Used for the exact edge quadratic forms, strict scalar Wirtinger remainder, and endpoint/flux constraints. The nonlinear passage to actual strict local minimality is proved separately here.

Exact unit convention: unit square, physical Cartesian endpoint displacements, wall-tip displacement along the positive axis on the corresponding side, independent coordinates equal to integrated normal flux on non-tree edges of the rooted incidence matrix. Count each internal interface once, omit walls. The interval LDL shift \(3/4\) is in these chosen coordinates only.

Cold replay in the packet folder, Python 3 standard library only:

    set -e -o pipefail
    sha256sum -c 2916.sha256
    python3 -IB verify.py | diff -u replay.txt -

The optional sole argument to `verify.py` is the path of the same hash-checked copied source, for exact streamed reproducibility. No novelty, priority, or external peer-review claim is made.
