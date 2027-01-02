# Complete finite abelian Galois-group classification for Cohen–Macaulay normalizations

**Status:** complete internally audited theorem; external review and priority remain provisional.

For a prime p and finite abelian group G, every normalization of an equal-characteristic-p regular local ring in a G-Galois extension is Cohen–Macaulay **if and only if** p does not divide |G|, or p=2 and G is cyclic of order two. In every other case, over any algebraically closed field of characteristic p, every prescribed positive integer r occurs as the exact projective-dimension defect of a finite normalization of a regular polynomial local ring. At least one maximal localization has Cohen–Macaulay defect exactly r and none above the base maximal ideal has greater defect.

The proof constructs characteristic-two cyclic-four, elementary-four and mixed quadratic–tame examples; uses a finite free Artin–Schreier–Witt normalization step to reach all higher cyclic p-power degrees; and uses independent finite étale factors to cover the entire finite abelian classification.

This extends [Maithani–Singh–Sridhar, Question 2.5](https://arxiv.org/html/2511.19800v3) ([published DOI](https://doi.org/10.1090/proc/17803)), and explicitly credits the positive cases and prior elementary abelian counterexamples. The earlier negative answer for odd primes is [revision 80cb1988](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102); the arbitrary-defect odd-prime input is [revision 46c80e69](https://github.com/blakestone-x/math/tree/46c80e69a65bbc9ae0c49d61fb45b06d394fd5c3/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/All-Odd-Prime-Cyclic-Unbounded-CM-Defect-Exponential-Fibers).

See [paper.pdf](paper.pdf) for the proof, [paper.tex](paper.tex) for the source and [VERIFICATION.md](VERIFICATION.md) for audit, scope and build details. This is an equal-positive-characteristic result; mixed characteristic is not claimed.
