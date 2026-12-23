# Exact recognition and uniqueness of finite point-product decompositions

A deterministic polynomial-time algorithm in the number of explicitly listed points recognizes a linear Cartesian product over any field, with arbitrary factor cardinalities and singleton factors. It characterizes every allowable alternative direction by an additive-period condition and identifies all product decompositions as maximum-weight direction bases. The multiset of factor sizes is invariant. In characteristic zero the active axes are unique, even for unequal sizes. For equal nontrivial factor sizes in characteristic p, the theorem classifies all ambiguity by homothetic additive subgroups and their scalar fields, and counts active basis classes exactly. In particular, equal-size uniqueness holds whenever the size is not a power of p, strengthening Huang's prior p-coprime sufficient condition.

- [Paper (PDF)](paper.pdf) · [TeX source](paper.tex)
- [Primary-source literature comparison](prior-art.md)
- [Independent mathematical audit](audit.md) · [Complementary audit](audit-second.md)
- [Supplemental exhaustive prime-field checker](verify.py) · [Replay](replay.txt) · [SHA-256 manifest](SHA256SUMS)

The count and uniqueness refer to active directions only; choices of unused complements in a proper affine span need not be unique. This is not a polynomial-time algorithm in the size of a succinct polynomial-system input. Historical priority remains provisional; internal audits are not external peer review or Lean verification.
