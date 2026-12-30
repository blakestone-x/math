# Two-term reducibility asymptotics for cubic polynomials with arbitrary fixed positive coefficient gaps

AI-assisted independent research manuscript. [TeX](manuscript.tex) · [PDF](manuscript.pdf) · [Verification](VERIFICATION.md).

For each fixed triple of positive integers $A,B,C$, let $N(X)$ count pairs of positive integers $a,d$ with $\gcd(a,d)=1$, $d\le X$, and
$$ax^3+(a+Ad)x^2+(a+(A+B)d)x+a+(A+B+C)d$$
reducible over the rationals. Then
$$N(X)=C_0X^{2/3}+C_1X^{1/2}+O_{A,B,C}(X^{1/3}\log(2X)),$$
where $C_0>0$ and **$C_1<0$ for every fixed positive gap triple**. Both are explicit using the homogeneous resultant, congruence classes, a one-variable integral and Hurwitz zeta values.

With equal gaps $A=B=C=1$, the earlier leading term is recovered and the secondary coefficient is
$$
C_1=\frac{3\sqrt2-2}{4-\sqrt2}\frac{\zeta(1/2)}{\zeta(3/2)}<0.
$$
This establishes the sharp order of the old $O(X^{1/2})$ error. The all-gap proof deals with multiple rational roots by bounding the off-diagonal equality divisor of the rational-root map (a curve of bidegree $(2,2)$). This is necessary for genuinely nonmonotone gap ratios. It then isolates the cusp singularity in a residue-class lattice count and restores primitivity by Möbius inversion.

## Prior and scope

- T. Newton and H. Kakuma, [Reducibility Multiplicities of Cubic Polynomials with Arithmetic-Progression Coefficients and Symmetric Gaps](https://arxiv.org/abs/2612.41619), v1 December 25, 2026: Theorem 2 equal-gap parametrization and Theorem 7 leading term with $O(X^{1/2})$ error, plus the symmetric-gap results in Section 9, are prior.
- C. L. Stewart and S. Y. Xiao, [On the representation of integers by binary forms](https://arxiv.org/abs/1605.03427), Math. Ann. 375 (2019), give general prior results on essentially unique representations. The collision curve here concerns equality of rational values, with both numerator and denominator fixed after reduction.
- D. R. Heath-Brown, [The density of rational points in curves and surfaces](https://arxiv.org/abs/math/0405392), Ann. Math. 155 (2002), supplies an alternative weaker power-saving collision bound; the main theorem uses classical low-genus height estimates.

No claim is made for growing gaps, the equal-gap question of multiplicity at least six, or unbounded multiplicity. The result concerns distinct coprime $(a,d)$ pairs (equivalent to polynomial primitivity when $\gcd(A,B,C)=1$).

Two independent internal analytic reviews passed. See [Verification](VERIFICATION.md) for finite supplemental checks and reproduction details. The bounded priority search was refreshed December 30, 2026; no exact equivalent result was found in examined items. No external peer review or formal kernel verification is claimed.

