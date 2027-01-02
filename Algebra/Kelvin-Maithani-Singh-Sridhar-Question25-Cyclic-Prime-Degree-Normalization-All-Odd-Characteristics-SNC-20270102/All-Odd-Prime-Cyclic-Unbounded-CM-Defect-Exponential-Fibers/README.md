# Unbounded Cohen–Macaulay defect at every fixed odd prime degree

Companion to [the all-odd-characteristic answer to Maithani–Singh–Sridhar Question 2.5](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102) (#1389) and [the exact cubic multiblock theorem](https://github.com/blakestone-x/math/tree/2b9a6f8ab9e9b8405199469d38f562b806859057/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/Cyclic-Cubic-Unbounded-CM-Defect-Exact-Betti-Square-Zero-Fiber).

For every odd prime (p), every field of characteristic (p), and every integer (rge2), this paper constructs a cyclic degree-(p) field extension of a regular local ring of dimension (3r). Its local finite normal normalization has depth at most (2r), hence **Cohen–Macaulay defect at least (r)**. The special fiber has dimension at least (2+2^r). Both quantities are unbounded with the extension degree fixed.

A formal (z)-degree-two coefficient summand over a smaller polynomial ring realizes a disjoint-block product ideal. Nonvanishing Tor gives the defect lower bound; a separate graded projection gives the exponential special-fiber lower bound. These are lower bounds for (p>3), not an exact Betti sequence or full square-zero multiplication assertion. The previous cubic paper proves exact results for (p=3).

- [Five-page manuscript](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact diagnostic script](check.py) and [output](check.log)

Primary source [MSS Question 2.5](https://arxiv.org/html/2511.19800v3), Proc. AMS 154 (2026), 4667–4672, DOI [10.1090/proc/17803](https://doi.org/10.1090/proc/17803). Their elementary abelian degree-(p^2) construction is credited. The cyclic prime-degree extension is distinct. Internally audited; external priority and expert review remain provisional.

