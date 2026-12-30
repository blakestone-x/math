# A negative answer to the tiny zero-sum multiplicity-removal question

Mu–Qi–Yang's [arXiv:2612.46627v1](https://arxiv.org/abs/2612.46627) concludes by asking whether their Theorem 1.3 multiplicity hypothesis can be removed for all rank-two groups.

In C₂⊕C₆ the seven-term sequence

`(1,2) (1,5) (0,2)^2 (0,3) (1,0) (1,3)`

has no tiny zero-sum subsequence (nonempty, sum zero, cross number at most one), although every order-six element occurs at most once. The hypothesis would require at least two occurrences. The paper gives a short elementary proof by splitting according to the number of order-two terms.

This answers the explicit final inverse question negatively; it does not refute the authors' conditional theorem or the direct conjecture t(G)=η(G). In this group t(G)=η(G)=8 is already known from Fan et al., Integers 13 (2013), A52.

`checker.js` verifies all 127 positional subsequences exactly; the minimum zero-sum cross number is 7/6. The proof is independent of the enumeration.

The paper also proves that the counterexample is unique up to automorphism among length-seven tiny-free sequences violating the multiplicity assumption in this group. Writing the group as C₂²⊕C₃, every such sequence consists of all three nonzero order-two terms, two copies of a common nonzero order-three term, and two distinct order-six terms with that same C₃ component. Exactly six multisets, one orbit. This is not a classification of all extremizers.

`orbit-checker.js` checks all 5,500 eligible multisets and finds the six survivors. Both independent exact audits agree.

[Compiled manuscript](manuscript.pdf).
