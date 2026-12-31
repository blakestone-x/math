# Verification

- Full analytic proof independently reviewed by two nonauthor reviewers, including an independently reconstructed rotation/path count and exact arithmetic witness. Neither external peer review nor proof-assistant certification is claimed.
- Classical rooted bipartite map enumeration explicitly credited to Tutte and Schaeffer; the source's BDG+JS bijection in §2.1–2.2 directly yields the denominator.
- Source §6.1 states precisely the cover relation and stochastic-dominance direction that the exhibited one-cover example contradicts.
- The raw C++20 enumerator uses fixed face permutation π and all n! black rotations σ, white rotation σ⁻¹π, genus-zero cycle count and connectivity. It counts diameters exactly. For n≤11, stdout reports 55 no-digon profiles, 26,258,019 fixed-permutation planar maps, 2,600 CDF comparisons, no finite-order failure; this is a corroborative restricted scan, not a minimality assertion.
- The separate Python script independently checks each raw histogram's predicted total and maximal-diameter count, the two larger counterexample ratios via integer arithmetic, and the monotone pair-threshold cross-products.

Reproduce in this directory:
```sh
g++ -O3 -std=c++20 check.cpp -o check
./check 11 > check.out
python3 verify-endpoint.py
```
Expected exact outputs are included as check.out and verify-endpoint.out.
- Complete pair-threshold classification and digon reduction independently cold checked; exact adjacent-integer binomial cross-products and monotonic ratio argument reproduced.
- Local C++ and Python checkers ran successfully. Local PDF build was blocked by an unavailable TeX format in this environment; the release coordinator checks the compiled PDF separately.
- The integrated bottom-endpoint formula and strict stochastic incomparability were also independently cold checked. The additional verify-bottom.py reads the raw fixed-permutation histograms and checks all 55 exact bottom probabilities and corrections (including all five all-quadrangle profiles), with exact output verify-bottom.out. Run it after the preceding checker.

