# Exact leading constants for every fixed Rajchgot defect pair

For all fixed i,j, the coefficient count is asymptotic to n^i 2^n/(2·4^i i!) times the sum of 2^(−number of distinct part sizes) over partitions of j. The dominant pole at 1/2 has exact order i+1, and the leading constants separate as A_(i,j)=4^(−i)A_(0,j). Their exact zero-I generating function is (1/2) product over positive ℓ of (1−t^ℓ/2)/(1−t^ℓ). Also an exact finite-prefix product formula for the full V_(0,j) series. This follows the independently cleared full rationality result #1073 and uses the source insertion lemma. No growing-parameter asymptotic, exact pole-at-one or external acceptance claim.

Build paper.tex twice with pdflatex; run node checker.js. Exact verification of 21 leading coefficients and full zero-I numerator samples is supplementary to the analytic proof.


[Proof PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
