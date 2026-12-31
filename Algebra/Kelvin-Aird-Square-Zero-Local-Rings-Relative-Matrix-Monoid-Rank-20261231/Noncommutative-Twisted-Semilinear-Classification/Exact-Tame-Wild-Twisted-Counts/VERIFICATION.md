# Verification

Two independent nonauthor analytic reviews reconstructed the twisted count theorem, including the two-arrow semilinear central quotient, all orbit-stabilizer estimates and the separate d=1 dominant-profile case in the wild count. Both passed. This is independent analytical review, not external peer review or formal proof verification.

## Exact diagnostic

Compile with `g++ -O3 -std=c++17 checker-twisted.cpp -o checker-twisted && ./checker-twisted`.

Actual output, where 0 means identity and 1 means the nontrivial Frobenius on F4 (third twist ignored for e2):
```
e=2 twists=010 all=65536 stable=10800 orbits=1 stabilizers 3:1 PASS
e=3 twists=001 all=16777216 stable=11147760 orbits=373 stabilizers 1:332 3:35 15:6 PASS
e=3 twists=000 all=16777216 stable=11158560 orbits=1134 stabilizers 3:1008 15:126 PASS
```

All 33,619,968 coefficient tuples at s=2 are covered. The checker tests expansion on every F4-projective line, enumerates the GL_2(F4)×GL_2(F4) orbits, checks their stabilizer-size identity and coverage, and verifies the e2 prediction. It does not enumerate full-ring matrix products, nor is it used for the proof or asymptotic.

## Prior and scope

Aird arXiv:2612.24475v1 and Hivert et al. concern integer quotient rings. The preceding pinned noncommutative classification supplies the prime-coset rank formula. Exact semilinear similarity classes are prior: Dempwolff Forum Math. 2010 Thm2.10 and Lavrauw–Sheekey arXiv:1201.2528v1 Thms10,16,17 and Cor3. General quiver stable counts and arithmetic are prior Reineke math/0505389 and Mozgovoy–Reineke 0708.1259; Frobenius species descent and enumeration are prior Deng–Du math/0307256. Recent and older targeted searches and current repository gate found no exact relative-rank count beyond the explicitly credited predecessor. No claim of priority over general species theory.

Integration root: refreshed primary and recent/older overlap checks; manuscript compiled twice and all rendered pages inspected. Root reran exact C++ diagnostic: e2 mixed 65536 tuples, 10800 stable, 1 orbit; e3 mixed 16777216, 11147760 stable, 373 orbits; e3 untwisted 16777216, 11158560 stable, 1134 orbits, all exact PASS.
