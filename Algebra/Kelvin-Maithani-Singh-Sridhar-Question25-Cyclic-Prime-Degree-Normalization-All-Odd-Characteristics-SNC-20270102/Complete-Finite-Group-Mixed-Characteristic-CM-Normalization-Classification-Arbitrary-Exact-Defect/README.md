# Complete finite-group classification of Cohen–Macaulay normalizations in mixed characteristic

**Status:** independently internally audited theorem; external review and priority provisional.

For every residue characteristic p>0 and every finite group G, the normalization of every regular local ring of mixed characteristic (0,p) in every G-Galois extension of its fraction field is Cohen–Macaulay **exactly** when G is abelian and its order is prime to p, or p=2 and G is cyclic of order two.

For **every negative group and every prescribed integer r≥1**, there is an example over every algebraically closed residue field of characteristic p whose normalization has exact module projective dimension r. At least one maximal localization has Cohen–Macaulay defect r and none over the base closed point has larger defect. The bases are excellent regular local rings essentially of finite type over suitable complete DVRs.

The wild constructions split a cyclotomic uniformizer into parameter primes. In odd residue characteristic, a cyclic degree-p Kummer field yields an exact coefficient filtration by product ideals, realizing arbitrary defect. In residue characteristic two, a mixed quadratic branch ideal produces cyclic-four, biquadratic, mixed cyclic and dihedral seed groups, each of arbitrary exact defect. In tame characteristic a unit-minor phase computation lifts the equal-characteristic proof over a Witt DVR. Exact subgroup transfer then gives every negative group, including nonsolvable groups.

Together with the earlier [complete equal-characteristic classification (immutable 1ca91b2d)](https://github.com/blakestone-x/math/commit/1ca91b2d5b2958127dc53cf968b928c54bdd14bc), this classifies the universal property in all characteristics. The wild counterexamples are on ramified bases; **no universal classification confined to unramified bases is claimed**. Earlier mixed-characteristic normalizations failing Cohen–Macaulayness are credited, including Koh and Katz in characteristic three, Sridhar's biquadratic examples in residue characteristic two, and Roberts's classical work.

Read [paper.pdf](paper.pdf), [paper.tex](paper.tex) and [VERIFICATION.md](VERIFICATION.md). The [derivative diagnostic](derivative-check.py) and [recorded output](derivative-check.log) are supplementary exact checks, not a substitute for the proof.
