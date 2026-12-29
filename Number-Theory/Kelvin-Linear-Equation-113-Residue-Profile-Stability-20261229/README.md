# All-depth conditional sharpness and local stability for the residue-profile problem of x+y=3z

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For the residue-profile optimization on every power-of-three modulus from [Randjelović–Shao–Xu–Zhang–Zhou, arXiv:2609.06975v1](https://arxiv.org/abs/2609.06975), we establish a global upper bound by 5/13 plus an explicit squared local imbalance excess. Under selected balance inequalities on congruent triples, the exact maximum is 5/13, uniquely attained in this balance class by the modulus-three profile with masses (9,2,2)/13 distributed uniformly over the three residue classes.

We also prove a dimension-uniform quantitative **local** quadratic stability estimate: at q=3N, when the profile is sufficiently close in sup norm to this optimizer, the deficit is at least (N/6) times the squared Euclidean distance. This includes the prior exact modulus-three optimizer.

No unrestricted higher-modulus upper bound or unique global optimizer: profiles supported in a subgroup preserve the objective, and the imbalance excess need not be small globally. Two independent audits passed. Run `node checker.js` and `node independent-checker.js`. The full source conjecture remains open.