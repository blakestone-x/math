# Unbounded Cohen–Macaulay defect in cyclic cubic normalizations

Companion to [the all-odd-characteristic answer to Maithani–Singh–Sridhar Question 2.5](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102), #1389.

For every integer (rge1) and any field of characteristic three, a cyclic degree-three normalization of a regular local ring of dimension (3r) is constructed with **depth exactly (2r)**, hence Cohen–Macaulay defect (r). The normalization is finite, normal and local. Degree three is fixed while the defect grows arbitrarily large.

The paper determines the entire minimal free-resolution Betti sequence, and proves that the special fiber is (k) plus a square-zero ideal of dimension (1+2^r). The total fiber dimension is (2+2^r). Thus the large fiber arises from radical width rather than length.

The proof uses disjoint Artin–Schreier pole blocks, exact projection onto a product of ideals (prod_i(x_i,y_i)), explicitly lifted first relations, and the minimal tensor-product resolution. There are two independent locality arguments.

- [Six-page PDF](paper.pdf)
- [LaTeX](paper.tex)
- [Verification notes](VERIFICATION.md)
- [Exact diagnostic script](check.py) and [output](check.log)

The primary question is [arXiv:2511.19800v3, Question 2.5](https://arxiv.org/html/2511.19800v3). The source establishes unbounded defect for elementary abelian degree-(p^2) field extensions. Here it is obtained for cyclic cubic extensions. No assertion is made for unbounded defect in every fixed odd characteristic or in fixed base dimension. Internally audited; external review and priority provisional.

