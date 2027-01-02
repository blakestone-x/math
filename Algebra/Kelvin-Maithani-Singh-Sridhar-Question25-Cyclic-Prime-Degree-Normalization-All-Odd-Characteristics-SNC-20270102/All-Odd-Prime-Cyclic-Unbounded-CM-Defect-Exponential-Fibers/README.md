# Exact defect, Betti numbers, and square-zero fibers at every odd cyclic prime degree

**Strengthened revision of this companion.** The earlier all-odd lower-bound version is preserved at immutable commit [ec721519](https://github.com/blakestone-x/math/tree/ec7215197fdb8def3287975a609f998b666b5b4a/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/All-Odd-Prime-Cyclic-Unbounded-CM-Defect-Exponential-Fibers).

For every odd prime (p), every field of characteristic (p), and (rge1), the explicit cyclic degree-(p) normalization of a regular local ring of dimension (3r) has **exact depth (2r)**, hence exact Cohen–Macaulay defect (r). Its special fiber is (k) plus a square-zero ideal of dimension (sum_{d=1}^{p-1}d^r). The complete minimal Betti sequence is
- (eta_0=1+sum_{d=1}^{p-1}d^r);
- (eta_j=inom rjsum_{d=2}^{p-1}(d-1)^j d^{r-j}) for (1le jle r);
- zero thereafter.

The key new theorem identifies the top coefficient quotient in every degree (d<p) as the exact product of ideals (prod_i(x_i,y_i)^{d-1}). A primitive-polynomial argument proves necessity; integrated products of linear factors and simultaneous constant-congruence gluing give every lift. Graded Tor then determines all Betti numbers and a weight estimate proves the full square-zero special multiplication.

This replaces the preceding lower bound by exact all-prime formulas. It extends the earlier cubic exact result and retains unrestricted field scope. It does not classify every cyclic normalization or imply unbounded special-fiber Loewy length.

- [Seven-page paper](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact polynomial checks](check.py) | [recorded output](check.log)

Original source: [MSS Question 2.5](https://arxiv.org/html/2511.19800v3), Proc. AMS 154 (2026), 4667–4672, DOI [10.1090/proc/17803](https://doi.org/10.1090/proc/17803). See [the all-odd negative answer](https://github.com/blakestone-x/math/tree/80cb198821644e996c2cd2f147e0f202b26404fb/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102) and [the exact cubic companion](https://github.com/blakestone-x/math/tree/2b9a6f8ab9e9b8405199469d38f562b806859057/Algebra/Kelvin-Maithani-Singh-Sridhar-Question25-Cyclic-Prime-Degree-Normalization-All-Odd-Characteristics-SNC-20270102/Cyclic-Cubic-Unbounded-CM-Defect-Exact-Betti-Square-Zero-Fiber).
Internally audited; external priority and expert review remain provisional.

