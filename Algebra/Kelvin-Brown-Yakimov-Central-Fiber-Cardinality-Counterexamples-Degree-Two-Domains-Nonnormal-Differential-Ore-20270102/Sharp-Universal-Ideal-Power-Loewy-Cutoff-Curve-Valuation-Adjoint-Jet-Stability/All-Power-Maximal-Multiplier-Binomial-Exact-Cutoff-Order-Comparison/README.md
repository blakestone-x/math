# Exact binomial Loewy cutoffs with higher maximal-ideal multipliers

For I=(x^a,y^(aM)+x*y^((a-1)M)), a,M≥2, over any field, the least l with m^l⊂bar(I) equals aM. For every n≥1,r≥0, the exact least s with m^s⊂m^r I^n is
s = n*l+(a-1)*(M-1)+max(r,a-1).

This family shows that the universal pure-power answer for higher maximal-ideal multipliers fails in general, with an additional delay that is unbounded. It is not asserted to attain the universal worst-case cutoff for r>1. Classical adjoint theory yields an order-sensitive general surface upper bound; the homogeneous/leading-form basepoint-free subclass has the pure-power bound in every dimension. These are credited classical consequences, not a new adjoint identity.

Read paper.tex or the compiled paper.pdf. Run `python3 check.py` (SymPy installed) to reproduce the 288 independent exact finite-field Groebner tests. The finite computation does not replace the all-field weighted-span theorem. See VERIFICATION.md for scope, provenance and priority limitations.
