# Sources and reproducibility

The 2909 mathematical proof is analytic. No numerical search, topology census, unpublished proof, or previous stability result is a premise. The checker is a diagnostic of the two forms of the triple algebra, the actual fragmented example, and rational guard inequalities for the exact Cox stationary control. It does not prove the variation argument or a square partition optimum.

## Immutable public inputs

- [2673 rectangle minimizer regularity and finite topology](https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), literal theorem SHA-256 `4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa`. Used only for the applicability sentence about each global prescribed-area rectangle minimizer. The Hessian theorem assumes the stated regular stationary network; it does not reprove regularity.
- [2544 Cox stationary competitor](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/README.md), literal README SHA-256 `d8dcbf48fab4a1032c10beb61dc739189b2e1a7458871add0f25c4f3faf95e7b`. Companion [verify.py](https://github.com/blakestone-x/math/blob/f6fe5f51a93f36440f939bb8e3c7853792a5ead6/Square-Partitions/ten-square-stationary-circular-competitor-2544/verify.py) SHA-256 `5f198e176a949a0ba9e4359a5c519a042c87d7b5c987d49baef796291038ddf6`. It certifies the parameter box from which the six needed center coordinates and the common outward radius `10^-31` are quoted in the diagnostic; its abstract incidence and exact pressure assignments are read from the README. Used only for the negative-edge-weight control, not for an optimum, uniqueness or stability premise.
- [Wacharin Wichiramala, The planar triple bubble problem](https://www2.math.sc.chula.ac.th/~wacharin/old/maths/thesisss.pdf), PhD thesis, University of Illinois at Urbana-Champaign, 2002, Proposition 4.8 and Lemma 4.21/Theorem 4.24, source read 2026-12-14. It supplies antecedent credit for the whole-plane interior-edge Hessian and negative-character method. The free-wall proof above is direct and makes no novelty or priority claim.

Cold replay from this exact folder:

    set -e -o pipefail
    sha256sum -c 2909.sha256
    python3 -IB verify.py | diff -u replay.txt -

