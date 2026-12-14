# 2775 sources and exact data

This is a standalone exclusion of the named 4835 incidence for a regular stationary ten-square network, without a curvature cap or total-perimeter hypothesis, and consequently for actual global minimizers. Other topologies and arbitrary BV competitors are outside the direct stationary statement. In particular the conclusion is not optimality of the currently best construction.

## Mathematical dependencies, exact public pins

* [2673: regularity and pressure for actual global rectangle minimizers](https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), file SHA-256 4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa. The regularity is only needed to apply the stationary result to global minimizers.
* [2681: Jordan geometric chambers for global minimizers](https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md), file SHA-256 31f2432ba6e2109e1476e9969d4ca3f1af0c734f8d6ecaa9273942669c5e8301. Only the Jordan assertion is needed.
* [2543: exact ten-square competitor](https://github.com/blakestone-x/math/blob/93a4c6484635a5d9f23fdc0275fa4405edb562f4/Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md), file SHA-256 c35409f9d4699910bb25e026b51665f4036cdb67391fe6ee9faa33859a2c72ec. Only \(L<4.229706\) is used.

The signed closed-walk inequality is proved in the manuscript from planar Brunn–Minkowski. For the closely related signed argument see [2634, §2](https://github.com/blakestone-x/math/blob/b93a6f29c9be4ef1848d31d450d5a4bf98768cc9/Square-Partitions/ten-square-three-zero-asymmetric-wulff-2634/README.md), file SHA-256 5511031066dfd555e7894566c171d0bd96a1ae905d17de7a26433f67b36bb04c. No collapse classification from that result, other topology exclusion, separate Wulff-relaxation barrier, held archive, or assertion of novelty priority is a proof input.

## Data and verification

The ten arrays in verify.py are ordinary decimal integer vertex coordinates from an exploratory supporting-body search. The search and any floating-point scores are not proof dependencies. Each hull, signed area, wall maximum and every cross-body squared-distance constraint is recomputed from these literal coordinates using integers. The angular and corner verifier uses only the Python standard library, fixed-scale integer intervals, rational Machin bounds, and integer square roots. It has no network access, external optimization library, binary asset or hidden method to obtain any coefficient. It does not require a numerical stationary embedding as a control.

All intervals are bounds over continuous angle/length domains. Read the proof with the verifier to check the coverage reduction and the signs, not only the printed result. Run:

    sha256sum -c SHA256SUMS
    python3 -IB verify.py | diff -u replay.txt -

Assertions must be enabled. No compilation is required. The indicated exploratory topology number is shorthand only; edge incidence and the marked wall word in theorem.md and verify.py specify the entire tested case.
