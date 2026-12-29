# Residue cardinality does not guarantee ultrametric universality

**Status:** Complete negative answer to Ishiki's Question 6.2, strengthened to an exact classification of the parameter choices guaranteeing universality for every admissible complete field. Two independent internal mathematical reviews; no external or formal review claimed.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification record](VERIFICATION.md)

The guarantee holds exactly when the residue field is countable or the real value group is discrete. For every other parameter choice there is a complete field that fails already at cardinality aleph-one. The obstruction is finite digit support below a bounded exponent, even when the residue field is uncountable. The mixed-characteristic proof covers arbitrary imperfect residue fields by completion of a twisted group algebra over a classical Cohen ring.

This classifies guarantees over all fields with fixed parameters, not universality of individual fields. Ishiki's separable theorem, ordinary and p-adic Levi-Civita models, the Cohen-ring theorem and standard valued algebra constructions are credited. The adjacent Question 6.1 is explicitly identified as a consequence of Megrelishvili–Shlossberg's 2016 theorem, not a novel result.


[Actual Lean binary obstruction](lean/README.md): 22 declarations, independent module/importer44 standard-only-or-fewer reports. Field existence and positive guarantee prose.
