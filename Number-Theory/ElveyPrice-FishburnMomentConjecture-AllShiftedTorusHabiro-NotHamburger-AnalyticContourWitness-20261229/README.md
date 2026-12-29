# Fishburn numbers are not Hamburger or Stieltjes moments

[Six-page manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact finite witness](verify.py) · [Reproduction output](verification.txt)

Negative answer to the ordinary Fishburn moment property listed as an open question in Andrew Elvey Price's [Permutation Patterns 2023 slides, p.75](https://2023.permutationpatterns.com/p/elvey_price.pdf#page=75). More generally the theorem gives an analytic obstruction for the stated order-one Euler product kernels, including all normalized shifted torus Habiro X families and Chicharro Gordo's normalized positive coprime torus-knot family. Their radial and factorial-weighted moments have explicit positive determinate representations, but the ordinary coefficient sequences admit no positive measure on the real line, so some finite leading Hankel matrix fails positive semidefiniteness. No index is claimed.

The proof uses a Gamma-mixture representation and analytic continuation to contradict the Stieltjes-transform sign in the upper half-plane, then the classical Schmüdgen moment-determinacy theorem. Source strange identities, Euler product positivity, classical determinacy and prior work are credited. No claim for the order-zero G family, reciprocal substitutions or arbitrary knots.

Two independent mathematical audits reviewed the analytic proof, and independently checked the stronger Hamburger consequence. The optional exact rational witness was independently reproduced; run `python verify.py` using Python 3 standard library. The all-parameter proof is analytic, not dependent on a numerical experiment. AI assistance disclosed; no Lean or external peer-review claim, priority provisional.

- [Every finite tail and no finite repair](AllFiniteShifts/README.md): a separately dual-audited three-page companion extends the Hamburger obstruction to every shifted sequence and every finite modification.
