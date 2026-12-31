# Verification

Two independent mathematical cold reviews passed the constructive relative word-image theorem, normalization, matrix congruence identification and all stated finite subgroup series/exponent scopes. The reviewers separately reconstructed the orthogonality and depth construction, conjugacy formula and filtration calculations; the formal review also identified the older Farb–Dennis unfiltered exercise, which is credited in the paper. The inaccessible full Riehm paper is explicitly noted rather than treated as negative novelty evidence.

The proof is analytic and algebraic, not dependent on numerical or finite computations. An additional exact finite checker enumerates all projective argument pairs in each of the three stated finite models and compares the entire image set to the predicted subgroup.

Reproduce with an ordinary C++17 compiler:

    g++ -O3 -std=c++17 checker.cpp -o checker
    ./checker > replay.out
    diff -u checker.out replay.out

Expected results:
- p=3, h=2: 6 depth pairs, 68,850 argument pairs.
- p=3, h=3: 15 depth pairs, 50,463,891 argument pairs.
- p=5, h=2: 6 depth pairs, 10,253,750 argument pairs.

Total: 27 depth pairs and 60,786,491 ordered argument pairs, with exact full image equality in all cases. Integer modular computations are used, not floating point. This is finite corroboration rather than a proof of the all-depth theorem. No formal Lean or external peer-review status is claimed.

