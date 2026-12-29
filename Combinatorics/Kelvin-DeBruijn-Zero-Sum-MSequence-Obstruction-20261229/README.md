# A zero-sum obstruction for binary de Bruijn sequences derived from primitive recurrences

**Status:** independently internally audited theorem; not external peer review.

For every n≥2 no XOR zero-sum triple can consist of three binary de Bruijn sequences obtained by the classical primitive recurrence plus one zero insertion, allowing different primitive polynomials and arbitrary cyclic shifts. Analytic n≥6, finite exact remaining four orders. This rules out that construction only; general nonlinear MO existence remains unresolved.

[Tony Lee MathOverflow #519977](https://mathoverflow.net/questions/519977/zero-sum-triples-of-binary-de-bruijn-sequences), Dec25; source positive examples for n5 and n6 compatible. Golomb, Sawada–Williams–Wong, Musthofa et al. modified de Bruijn prior credited.

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [verification](VERIFICATION.md) · [exact reproduction](check.py) · [output](check-output.txt).

Run `python check.py`. Finite checks corroborate rather than replace the proofs.
