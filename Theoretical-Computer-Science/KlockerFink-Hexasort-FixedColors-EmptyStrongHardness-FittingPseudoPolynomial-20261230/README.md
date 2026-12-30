# Fixed-color Hexasort: pseudo-polynomial Fitting versus strong Empty hardness

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Checker](verify.py) · [Output](checker.log)

Two complementary results. Fitting Hexasort with any fixed number of colors has an exact pseudo-polynomial algorithm on arbitrary graphs, ruling out the strong NP-hardness suggested in Klocker–Fink FUN2026 §4 unless P=NP. The count-and-threshold-clipped-mass state quotient on independent neighborhood types also handles either variant for a fixed-size vertex cover.

Empty Hexasort, in contrast, is strongly NP-complete with a single color on a matching, by a modular-marker 3-Partition reduction. Source weak hardness with one color/two edges, ordinary graph DP, matching easy case and 3-Partition antecedents are credited.

Neither result asserts unrestricted FPT in the number of colors alone or a Fitting one-color hardness theorem. Internally checked by independent research lanes; no external peer review or absolute priority guarantee.
