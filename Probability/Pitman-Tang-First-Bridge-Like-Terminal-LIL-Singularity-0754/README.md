# First Slepian bridge: mutually singular to Brownian bridge

Both parts of Pitman–Tang, EJP20 (2015), Question 1.2, p.2 are answered negatively. The first Brownian unit window with zero endpoint increment is not a standard Brownian bridge, and ordinary bridge law is not absolutely continuous with respect to this first-window law. In fact the two laws are mutually singular: the first-window path has terminal law-of-iterated-logarithm upper/lower amplitudes of 1 and 1/√2 in a sign-dependent order, while a standard Brownian bridge has both amplitudes 1.

The mechanism is reversal of the first local Slepian zero, which produces a signed BES(3) bridge germ in one orthogonal Brownian coordinate and an independent ordinary Brownian germ in the other. The proof uses classical first-passage reversal and multidimensional Brownian LIL with explicit sign and normalization. This does not say a Brownian bridge cannot be embedded by some other shift; the original paper's Theorem 1.3 already proves that it can. Internal independent exact audit passed, not external peer review.

- [Proof PDF](paper.pdf)
- [TeX source](paper.tex)
- [Audit](AUDIT.md)
- [Prior art](PRIOR-ART.md)
