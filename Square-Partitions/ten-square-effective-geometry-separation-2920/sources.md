# Sources and reproduction

The 2920 geometric proof is analytic. All comparisons use relative interior perimeter and fixed ten area constraints through the stated one-sided exact-volume profile bound. The tiny separation scale incorporates all original graph edges even with fragmented labels; there is no topology or global optimizer identification.

- [2673](https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), theorem SHA-256 `4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa`: finite actual regular network with stationary curvature convention, genuinely interior edges and perpendicular wall tips.
- [2700](https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md), theorem SHA-256 `65929e826a2da88a7079627574a3784382966d9eec9d5f1f969eaa515127339c`: all-minimizer pressure oscillation <10.68, so all curvature magnitudes <11.
- [2708](https://github.com/blakestone-x/math/blob/fb4f52214f0788adbebec1c0d6297ba30e7271a5/Square-Partitions/ten-square-near-mass-penalty-fragment-floor-2708/theorem.md), theorem SHA-256 `3fd135b2a3697294afe02d87f1c32e5e91ed6dec797e147fde7435a364cae303`: area >.000195 for every actual chamber, including fragments.
- [2716](https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Square-Partitions/ten-square-one-sided-mass-topology-2716/theorem.md), theorem SHA-256 `93a861839c558f35c2d5b96b8fdd7f3ec2b583d26984b3c62daa772450167923`: at most 25 true interfaces and the 14.6 one-sided mass penalty on the .0018 tube.
- [2668](https://github.com/blakestone-x/math/blob/a2b6d30119edbfdf4f3b58a02fe6c9e77c42640b/Square-Partitions/ten-square-strict-bv-local-2668/theorem.md), theorem SHA-256 `63f155e436e73d8b9ba42ff3b71660e99413d0a595d934721d634c2e5c92362c`: antecedent for tilewise free-wall reflection and the nonnegative grid-trace charge; the present use has an explicit penalty obtained from 2716, not from a local Cox minimality conclusion.

The exact inert checker verifies the rational constants, radial-bin exponent and strict saved-perimeter margin only. It does not substitute for any topology or clipping argument. Cold reproduction:

    set -e -o pipefail
    sha256sum -c 2920.sha256
    python3 -IB verify.py | diff -u replay.txt -

No novelty, sharpness or priority claim is made.
