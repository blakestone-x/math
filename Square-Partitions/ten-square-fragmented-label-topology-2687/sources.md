# Sources and replay for 2687

The theorem is analytic; the grid parity proof in Section 2 is for arbitrary mesh. The exact Fraction checker tests the numerical constants and 74,954 small-grid colorings as a diagnostic only. Run `python3 -IB verify.py` and compare stdout to replay.txt.

Immutable mathematical inputs (file bytes fetched and SHA-256 checked):

- regularity: commit c32173aeb4c5503249be19f01f0e4fd1abed245f, Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md, SHA-256 4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa.
- fragmentation: commit 93a4c6484635a5d9f23fdc0275fa4405edb562f4, Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md, SHA-256 c35409f9d4699910bb25e026b51665f4036cdb67391fe6ee9faa33859a2c72ec.
- wallcut: commit 265818666028b388ebe713c6e9c32ae335ab0211, Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md, SHA-256 97d6b3cba266daac8afb611467b9da0f17b7cb8cb5ccca358d7fcf0d961abc15.
- identity: commit 9930c3408129eaf91ab5c6560c908d98debe597d, Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md, SHA-256 a9823b787b6ddea5f22926f984606244e3783a8dc9739431150b3b17a4b1f3c9.
- holes: commit 7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6, Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md, SHA-256 31f2432ba6e2109e1476e9969d4ca3f1af0c734f8d6ecaa9273942669c5e8301.

The first two tools in the theorem (scalable graph components, and direct wall-edge cycles) do not use the ten-square results. The resulting topological count concerns actual minimizers, without setting a bound on the diameter of arbitrary signed or discontinuous embeddings.

Bibliographic context: S. J. Cox and E. Flikkema, The Minimal Perimeter for N Confined Deformable Bubbles of Equal Area, Electron. J. Combin. 17 (2010), R45, doi:10.37236/317. It treats numerical candidates with connected regions and is not a mathematical dependency.
