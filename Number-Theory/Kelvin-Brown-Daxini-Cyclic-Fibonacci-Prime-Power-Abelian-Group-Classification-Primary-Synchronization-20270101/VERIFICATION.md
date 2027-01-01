# Verification

## Mathematical scope

The theorem uses exact integer matrix powers for the recurrence and orbit decomposition into prime-to-p phases. It distinguishes primitive scalar and generating group pairs from the stronger scalar unit-coprime notion, explicitly includes hypothetical Wall–Sun–Sun plateaux, and treats two and five by separate exact matrix identities. The composite result assumes every primary component has rank two (equal radicals) and its obstruction proof uses a unique maximal p-adic period contribution.

The analytic proof was reconstructed independently by nonauthor reviewers; all published scopes passed. Finite diagnostics are supplementary and not used to extrapolate the theorem.

## Reproduce

Run with Python 3, no third-party modules:

```sh
python3 checker.py > checker-replay.txt
diff -u checker-output.txt checker-replay.txt
```

Actual output: 25,343 scalar seed fixtures, 1,701 primary rank-two seed fixtures, 472 composite seed fixtures across eleven composite groups; all checks passed. Scalar ranges are specified by the code; for larger moduli the test uses representative seeds from reductions mod p, and rank-two fixtures use one representative high projective line paired with an independent low seed. The composite test exhausts the selected product of representative local seeds, not all arbitrary lifts. The checker determines cyclicity directly by comparing the successor associated to each repeated value; it compares against the theoretical criteria. No Wall–Sun–Sun prime is known and none is tested.

## Prior and limits

Brown et al. arXiv:2612.51022v1, Definitions 1.1/1.4, Lemmas 2.4–2.5, Theorems 2.6–2.7 (maximal scalar unit-coprime lifts), Lemma 2.8 (scalar CRT and rescue examples), Lemma 3.1 (universal-zero prime set credited to Alfred), Theorem 4.5, Theorem 5.2 and Example 5.9 are explicitly credited. The adjacent residue density and interpolation methods of Rowland–Yassawi (DOI 10.1016/j.indag.2016.11.019) and Bragman–Rowland (DOI 10.1007/s40993-025-00667-1) are cited. The contribution gives the higher-primary generating-pair classification and exact synchronized equal-radical composite criterion, not a discovery of matrix periods or all scalar maximal lifts. No general unequal-radical, infinite-prime, nonabelian, or absolute priority assertion.

The final TeX, README and verification notes passed two independent nonauthor mathematical fidelity checks.

Release gate, 2027-01-01 12:07 UTC: latest primary arXiv abstract directly checked (v1 unchanged); focused Oct 3–Jan 1 and earlier literature reviewed; live canonical main 1a2bd910de3af87b51f09f9566591b9e17152013 recent actual commits and untruncated relevant category trees checked. The search does not certify absolute priority. PDF compiled twice; all 8 rendered pages inspected.
Root independently reran the dependency-free checker; output matched the stored output byte-for-byte. Separate nonauthor exhaustive diagnostics checked 157,134 primary and 1,139,328 composite generating seeds with no discrepancy (in-call, not the supplied checker).
