# Exact leading constants for every fixed Rajchgot defect pair

For all fixed i,j, the coefficient count is asymptotic to n^i 2^n/(2·4^i i!) times the sum of 2^(−number of distinct part sizes) over partitions of j. The dominant pole at 1/2 has exact order i+1, and the leading constants separate as A_(i,j)=4^(−i)A_(0,j). Their exact zero-I generating function is (1/2) product over positive ℓ of (1−t^ℓ/2)/(1−t^ℓ). Also an exact finite-prefix product formula for the full V_(0,j) series. This follows the independently cleared full rationality result #1073 and uses the source insertion lemma. The exact reduced denominator is (1−2x)^(i+1)(1−x)^j (normalized at zero). For j≥1 the pole-at-one coefficient is negative, and its opposite equals [z^i] A(z) P(z)^(j−1), where P(z)=∏(1−z^k)^−1 and A(z)=∏_{r≥1}(1−z^r/∏_{k≥r}(1−z^k))^−1. For fixed i this is a polynomial in j of degree i, leading coefficient 1/i!; for fixed j it has an exact simple-pole exponential asymptotic in i. These are Laurent-coefficient results of the rational continuation, not growing-parameter asymptotics of the original count. Classical q-Bell and q-binomial identities credited; no external acceptance claim.

Build paper.tex twice with pdflatex; run node checker.js, python3 second_pole_witness.py and python3 second_pole_coefficients.py. Exact verification of 21 leading coefficients and full zero-I numerator samples is supplementary to the analytic proof.


[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)

