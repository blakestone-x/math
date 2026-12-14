# Sources, cases and exact reproduction

The 2911 theorem is analytic; the exact diagnostic is optional and verifies algebra/controls rather than geometric admissibility. There is no dependency on an unpublished theorem, a ten-square topology census, or the separate chamber-offset Hessian packet.

- [2673 rectangle minimizer regularity](https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), theorem SHA-256 `4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa\). This is used only for the applicability sentence about global prescribed-area rectangle minimizers; the 2911 result assumes the explicitly stated regular stationary model.
- [Wacharin Wichiramala, The planar triple bubble problem](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf), University of Illinois at Urbana-Champaign PhD thesis, 2002, Proposition 4.8, checked 2026-12-14. This is prior work for the classical planar second variation and triple term; our rectangle derivation of its counterpart is direct.
- [Michael Hutchings, Frank Morgan, Manuel Ritoré and Antonio Ros, Proof of the double bubble conjecture](https://annals.math.princeton.edu/2002/155-2/p04), Ann. Math. 155 (2002), 459–489, Proposition 3.3. Related higher-dimensional second variation; not a premise for the new reduction.

Replay the analytic controls with one Python 3 standard-library process:

    set -e -o pipefail
    sha256sum -c 2911.sha256
    python3 -IB verify.py | diff -u replay.txt -

