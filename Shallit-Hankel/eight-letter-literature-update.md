# Shallit Problem 43: the eight-letter preprint

**Literature update, 2026-12-08.** Cora Shallit and Jeffrey Shallit's [December 7 preprint](https://arxiv.org/abs/2612.10148) supplies an affirmative answer to the existence question in this repository's research queue: a single sequence on a finite alphabet of positive integers can have a nonzero Hankel determinant at every order and starting position.

[Theorem 2 of the preprint](https://arxiv.org/html/2612.10148v1) uses eight positive integers and a paperfolding construction. It proves nonvanishing modulo 9 for even shifts and modulo 49 for odd shifts, at every positive order. These are statements from the authors' proof, not new claims of this repository. They supersede the open status of unrestricted finite-integer existence; they do not establish that eight letters are necessary or that three or four integer letters suffice.

The [earlier integer-lift work](integer-lifts.md) is relevant to the smaller-alphabet question. Do not count this literature update as a result of that work.

## Composite-modulus consequence

Theorem 2 also directly refutes [Conjecture 45 in Jeffrey Shallit's Oberwolfach problem list](https://publications.mfo.de/bitstream/handle/mfo/3196/OWR_2010_37.pdf?isAllowed=y&sequence=1#page=40). If a determinant were zero modulo 441, it would be zero modulo both 9 and 49; the theorem rules this out at each shift using one of those two factors. Thus this word has no zero Hankel determinant modulo 441 (or modulo any multiple of 441). The claim concerns nonzero residues, not units. This is a corollary of the Shallits' construction, not an independent construction.
