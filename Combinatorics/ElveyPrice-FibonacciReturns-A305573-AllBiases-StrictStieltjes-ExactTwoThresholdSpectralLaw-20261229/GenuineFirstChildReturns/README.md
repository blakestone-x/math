# Genuine first-child returns: exact Stieltjes threshold

For the absolute-value random Fibonacci walk started at either (1,2) or (2,1), the return probabilities at times 3n form a Hamburger (and Stieltjes) moment sequence exactly when p(1−p)≤1/9. The fair labeled counts begin 1,2,11,66,403,2480,15348,95446; their leading Hankel determinant of order seven is −246751836. This is not the previous result on arrivals from the root (1,1), which has a different sequence and order-two negative witness.

- [PDF](manuscript.pdf) and [TeX](manuscript.tex)
- [Independent exact replay](verify.py), [output](verification.log), [verification scope](VERIFICATION.md)

Hare–Saunders root enumeration, Raney transforms and the earlier root-return and root-arrival manuscripts are credited. The theorem concerns only these two starting pairs, and is not an additional resolution of the named A305573 root moment question. AI assistance was used; no external peer review or Lean proof is claimed. Priority remains provisional.


[Actual Lean finite recurrence and determinant core](lean/README.md): 61 declarations, independent module/importer 122 standard-only-or-fewer axiom reports. Analytic moment representation remains audited prose.
