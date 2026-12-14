# Sources and reproducibility for 2700

Run `python3 -IB verify.py` and compare exact stdout to replay.txt. The verifier uses only the Python standard library and rational/integer arithmetic. It verifies all pressure caps, the finite pressure bootstrap and its final strict comparison, every corner count through nine, each debit branch/endpoint/full-area constraint, and the fractional comparisons. The analytic topological and geometric reductions in theorem.md supply the coverage; no numerical optimization, fitted pressures or uncertified root values enter.

Immutable mathematical inputs (file bytes fetched and SHA-256 compared):

- regularity: commit c32173aeb4c5503249be19f01f0e4fd1abed245f, Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md, SHA-256 4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa.
- Jordan chambers: commit 7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6, Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md, SHA-256 31f2432ba6e2109e1476e9969d4ca3f1af0c734f8d6ecaa9273942669c5e8301.
- spanning exclusion and construction: commit 93a4c6484635a5d9f23fdc0275fa4405edb562f4, Square-Partitions/ten-equal-area-square-fragmentation-and-construction-2543/theorem.md, SHA-256 c35409f9d4699910bb25e026b51665f4036cdb67391fe6ee9faa33859a2c72ec.
- relative signed cut: commit 265818666028b388ebe713c6e9c32ae335ab0211, Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md, SHA-256 97d6b3cba266daac8afb611467b9da0f17b7cb8cb5ccca358d7fcf0d961abc15.
- gradient identity: commit 9930c3408129eaf91ab5c6560c908d98debe597d, Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md, SHA-256 a9823b787b6ddea5f22926f984606244e3783a8dc9739431150b3b17a4b1f3c9.
- fragmented-label topology v2: commit 614efed68997b2c738e212abdee188a6379c511f, Square-Partitions/ten-square-fragmented-label-topology-2687/theorem.md, SHA-256 8a73ad71146c5edc53d447901e4e95fc3d47b753104e8a52231c13ec13b7a54b.
- one-wall component: commit 664b3fbefc0f47755ebf591cf1e520d9d1c17d3c, Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md, SHA-256 6d442f54808d8bdcd1fb7d72ca9e739c7c8fe46793a1fe6a1c0ae2bf4e46852b.

No dependency on the repeated-geometric-adjacency theorem. The result is for actual global minimizers of ten equal square regions, allowing label fragmentation. It is not an optimum value, a classification of all minimizers, a Cox matching result, or a novelty/priority claim.
