# Verification

The analytic result is an explicit square-zero species compression criterion for the prime term of the already established general Artinian relative-rank theorem. Two independent nonauthor reviews checked the projective normal form, arbitrary bimodule compression converse, rank formula and oriented-cycle case. Both passed. The diagnostic is independent of the general proof.

## Exact diagnostic

Run `g++ -std=c++17 -O3 checker-species.cpp -o checker-species && ./checker-species`.

Actual recorded output:
```
vertices=1 rings=2 elements=6 nonunit_products=5 prime_elements=1 prime_orbits=1 mandatory_projections=1 generated=6 PASS
vertices=2 rings=16 elements=324 nonunit_products=5625 prime_elements=63 prime_orbits=25 mandatory_projections=16 generated=324 PASS
vertices=3 rings=512 elements=157464 nonunit_products=95703125 prime_elements=27999 prime_orbits=3387 mandatory_projections=768 generated=157464 PASS
```
This covers all 530 directed arrow-support patterns with at most one arrow per ordered pair on one to three vertices over F2, loops included. For the regular module, all 157,794 elements and 95,708,755 ordered nonunit products are checked. Prime status by direct products matches compression; explicit unit double cosets and generation closure are verified. This test does not cover all rings or higher-dimensional projectives; those are addressed by the proof.

## Scope and prior

Aird 2612.24475v1 and Hivert et al. 10.1016/j.jsc.2024.102415 treat integer-ring relative generation, Dobbs–Irick 10.1216/rmjm/1181069410 finite commutative ring multiplicative monoids, and Deng–Du math/0307256 classical species representation theory. The general Artinian prime-plus-corner criterion and the one-vertex twisted classification are explicitly credited and not repeated as new contributions. This is the explicit multivertex square-zero compression test.


Root independently replayed the supplied exact checker and obtained every expected count. Four-page PDF compiled twice by author, SHA matched, and visually inspected. External review and absolute priority pending.
