# Verification and reproducibility

The mathematical torsion reduction, rank-four argument, determinant enumeration, Galois normalization, domain restrictions and finite-field checker were independently reconstructed by two reviewing workers. A separately compiled full replay reproduced all four output counts and survivor sets exactly. The original-domain orbit list was independently recomputed; the supplied Python script additionally proves every survivor satisfies the complex equation by integer reduction modulo Φ₂₄(T)=T⁸−T⁴+1. The seven-page manuscript was compiled twice without warnings and visually inspected.

## Reproduce

From this directory:

```sh
g++ -std=c++17 -O3 -Wall -Wextra checker.cpp -o checker
for N in 5880 6720 8400 10080; do
  ./checker "$N" > "sweep-$N.out"
done
python3 verify_survivors.py
```

The checker verifies the primitive direction determinants and prime fields and exact root orders internally. The entire sweep comprises 1,419,168,300 two-dimensional trials. Integer division verifies each of the eighteen distinct normalized survivors from every grid. Restoring Galois and geometric symmetries gives exactly twelve nontrivial tuples in the original domain. Neither floating-point trigonometry nor an assumed maximum denominator is involved. This is a computer-assisted finite enumeration following an analytic proof of completeness, not a Lean formalization.

## Source and priority scope

The source's literal two-part Q1 and strict angle domain were checked in the current v1 PDF. The question is a modern formulation inspired by an al-Battani computation, not a claim that al-Battani himself posed it. Known special slices and the classical Mann theorem are explicitly credited. Searches of the author's linked repository, the current research registry, the existing math repository, and targeted current and historical literature found no matching complete classification; this bounded search does not establish exhaustive bibliographic priority.

## Artifact integrity

    a7bc81a1d943420a6e98305108cac5c40bc501aad38e07df9f7f611184117ec4  manuscript.tex
    9bfa9776bf07cb987175eba0d69b4723169e19f41c08a2e20758f10f35f1dcfc  manuscript.pdf
    3aaffa3f2847bc0a1c5da5a5492f624c835b371190bb911bfb2d9bae349d0645  checker.cpp
    2b3274fbbeb83b3bd85575b867331d6b5380f78b269e410e111a6d92d8abf0fc  sweep-10080.out
    1a35b79205de0e8e8c8d26496625b2f882d958fa1eff5442b1f318a7a38f713b  sweep-5880.out
    8736989c5e0e02889b65b5575d430f7c3fb70a98ebd120af0194517150d18131  sweep-6720.out
    6bb9d498c5661cc5fed7e331e3d12d32b0d5f963fdbfde270d345a4226be16c1  sweep-8400.out
    a5c991d9a633bd3bebd3b252a567b265fa4e841cbceb81aed4206461a5c96afd  checker.out
    5a699bfe35529df898cc4f357a7ad8159f3a0b3dc910250aad9e4951862ccd78  verify_survivors.py
    3c21ab1f2c7fff3d16bd128d924220e014613c9bb2921af689cbeb2223564cad  verify-survivors.out
