# Exact cyclic prime-degree normalization and division-order fibers over a fixed regular threefold

For every odd prime (p=2h+1), infinite field of characteristic (p), and integer (sge4), the base is always (C=k[X,Y,Z]_{(X,Y,Z)}). This paper constructs a cyclic degree-(p) normalization of exact depth two, with minimal Betti numbers
[
eta_0=1+sh^2+h,qquadeta_1=sh^2-h,
]
and its exact entire special fiber is (koplus k^{sh^2+h}) with square-zero maximal ideal. Thus fiber width is unbounded at fixed prime extension degree and fixed base dimension.

The key new result identifies every top coefficient quotient of the dependent-pencil normalization as a symbolic power of a planar star configuration ideal. A quadratic lift of the full star product, primitive-polynomial shifted conditions, and simultaneous congruence gluing solve the entire coefficient filtration. Graded Tor gives the exact Betti numbers and a weight argument gives the square-zero multiplication.

**Same smooth affine center, division orders.** For (sge p+2) the residue Galois action is trivial. The associated cyclic division order is a finite affine prime PI domain of PI degree (p) over exactly the same smooth affine center (k[X,Y,Z]). Its central fiber is
[
(koplus V)otimes k[u]/(u^p),qquad dim V=sh^2+h.
]
The successive radical layers have dimensions (1), (p-1) copies of (1+dim V), and final (dim V). The reduced characteristic law is ((T-lambda)^p) for scalar residue (lambda), and actual and trace centers agree. Width is unbounded; Loewy length is (p+1), not unbounded.

The cubic case also works at (s=3), with exact Betti ranks (s+2,s-1), fiber (koplus k^{s+1}), and division-order Loewy length four for all (sge3). The higher-prime (s=3) lower-bound cases are retained without claiming the same exact Betti sequence there.

- [Complete twelve-page proof](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [General exact diagnostics](check.py) | [output](check.log)
- [Independent full quadratic-lift congruence solver](check_quadratic.py) | [output](check_quadratic.log)

This is a single integrated extension of [the all-odd negative answer to MSS Question 2.5](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102) and the [exact disjoint-block theorem](https://github.com/blakestone-x/math/tree/46c80e69a65bbc9ae0c49d61fb45b06d394fd5c3/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/All-Odd-Prime-Cyclic-Unbounded-CM-Defect-Exponential-Fibers), where the regular-base dimension grows. Here dimension three and cyclic degree remain fixed. The source and classical star theory are credited. Internally audited; external priority and expert review provisional.

