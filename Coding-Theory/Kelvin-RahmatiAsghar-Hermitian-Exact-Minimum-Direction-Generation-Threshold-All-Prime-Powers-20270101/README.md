# Exact minimum-direction threshold for Hermitian code duals

Complete answer to the **generation and minimum-direction portion** of Rahmati-Asghar, [arXiv:2612.47795v1](https://arxiv.org/abs/2612.47795v1), Question 3.8. For a Hermitian one-point code with \(1\le d<s=p^r\), the exact minimum number of affine directions whose minimum-weight checks generate the entire dual is:

| Parameters | Minimum directions |
|---|---:|
| \(r\ge2,\ d<s-s/p\) | \(d+2\) |
| \(r\ge2,\ d=s-s/p\) | \(d+p+1\) |
| \(r\ge2,\ d>s-s/p\) | Impossible |
| Prime \(s\ge3,\ d\le s-2\) | \(d+2\) |
| Prime \(s\ge3,\ d=s-1\) | Impossible |
| \(s=2,d=1\) (prior) | 3 |

In every positive regime we exhibit an optimal finite-slope collection using consecutive powers of a primitive element, without the vertical direction. At the composite boundary, the exact minimum for a generating collection containing the vertical direction is \(d+p+2\). In every impossible regime an explicit function outside the one-point code satisfies the local degree condition in all affine directions.

A further result gives the exact rank of the union of one vertical and one finite direction at every degree. The optimal coordinate participation (column weight) asked separately in Question 3.8 is not determined; the previously established transitive minimum-weight basis theorem gives the upper bound \(2d+3\) in every generating regime. No arbitrary-choice assertion about minimum-size collections is made.

The lifting framework, good monomial constructions, and the previously established exact \(d=1\) classification are explicitly credited as prior.

See `paper.tex` and `paper.pdf`; the analytic proof and exact finite-field checkers are included.

