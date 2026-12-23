# All local distance-profile moments under finite offspring variance

**Status:** independently internally audited (PASS); not externally peer-reviewed or Lean-certified. Mathematical priority remains provisional.

**Full affirmative answer** to [Berzunza Ojeda and Janson, Problem 14.4](https://doi.org/10.1017/S0963548321000304). For critical nondegenerate finite-variance offspring law, the conditioned tree's ordered-pair distance profile Λ_n(i) obeys

E[Λ_n(i)^r] ≤ C_r i^r n^r exp(−c_r i²/n)

for every real r≥1, all positive integer distances i and admissible sizes n. Their extra (r+1)-st offspring moment is unnecessary. Large distances use their established Theorem 14.1(i); the new small-distance estimate contracts connected components of path unions into marked vertices and compensates high branching factorial moments via rank of the path-length constraints. This is not a claim about higher rooted level moments or separate Section 15 regularity questions.

[Proof PDF](Finite-Variance-Distance-Profile-Moments.pdf) · [LaTeX](Finite-Variance-Distance-Profile-Moments.tex) · [Internal audit](AUDIT.md)

Compile with pdflatex Finite-Variance-Distance-Profile-Moments.tex, twice for references.

