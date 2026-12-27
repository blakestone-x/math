# Structural input for the polynomial estimate

The requested embedding holds for every complex JB*-triple. A single exceptional factor of type VI suffices, with no separability or rank restriction on the domain.

## Primary source checked

Yaakov Friedman and Bernard Russo, “The Gelfand–Naimark theorem for JB*-triples”, Duke Math. J. 53 (1986), no. 1, 139–148, [DOI 10.1215/S0012-7094-86-05308-1](https://doi.org/10.1215/S0012-7094-86-05308-1), **Corollary 1, p. 145**. I verified the formula against the scanned page in the [author-hosted original](https://www.math.uci.edu/~brusso/25FriedmanRussoDukeMJ1986.pdf), PDF page 7. Their notation C⁶ means the exceptional Cartan factor of type VI of complex dimension 27. The displayed target is B(H) ⊕ C(S,C⁶), with S the Stone–Čech compactification of a discrete set I. Since the range space V=C⁶ is finite dimensional, every bounded function I→V has relatively compact range, hence extends continuously to S. Density gives norm equality. Restriction gives the isometric triple isomorphism C(S,V)=ℓ∞(I,V) with pointwise product. The direct sum has the maximum norm.

Their Theorem 1 on the same page gives the ℓ∞ sum of all Cartan factors. The paragraph immediately below explicitly reduces factors I–IV to operator subtriples and V–VI to copies of VI. The type-V inclusion in VI is on pp. 140–141. The operator factors can be combined by block diagonal realization on a Hilbert direct sum, taking an off-diagonal block first for a rectangular operator space. These observations also prove the formulation directly from Theorem 1.

## Rank and exceptional summands

Hamhalter–Kalenda–Peralta, “Finite tripotents and finite JBW*-triples”, [arXiv:1911.08254v3](https://arxiv.org/abs/1911.08254v3), §§6.3–6.4, especially Remark 6.9 and formula (10), pp. 48–49, identify V=H₃(𝕆), its dimension 27, the three nonzero tripotent types and the type-V Peirce-one subtriple. The diagonal units are orthogonal minimal tripotents summing to the unit. Thus V has rank three by the finite minimal decomposition criterion recalled on p. 11 of Cabezas–Martín–Peralta, arXiv:2206.11621, immediately after their rank definitions.

One may instead check the upper bound directly using Remark 6.9. For a minimal tripotent e the Peirce dimensions are 1,16,10 for levels 2,1,0, so Tr L(e,e)=9. For the complementary rank-two tripotent this trace is 18, and for the unit it is 27. The remark says every nonzero tripotent is conjugate under a triple automorphism to one of these. Mutually orthogonal tripotents have tripotent sum with L(sum,sum) equal to the sum of their L(e,e). Its trace is at most 27, so there are at most three. Nonzero orthogonal elements yield nonzero orthogonal range tripotents by finite-dimensional spectral calculus. This proves the asserted rank and the same upper bound on the type-V subtriple.

For a separate JBW*-level check, the Horn–Neher decomposition is recorded in arXiv:1911.08254v3 formula (8), pp. 6–7, and in Hamhalter–Kalenda–Peralta–Pfitzner, [arXiv:1901.08056v2](https://arxiv.org/abs/1901.08056v2), formula (1) on p. 7. The continuous summands are operator subtriples. The factors A⊗V for abelian von Neumann A and finite-dimensional exceptional V are injective tensor products, identified with C(spec A,V), so evaluation into the product over the spectrum also works. The direct Friedman–Russo citation alone already covers arbitrary JBW*-triples as JB*-triples. It does not assert weak-star continuity of this embedding. An ℓ∞ over discrete copies need not encode the normal structure of a diffuse exceptional direct summand. Also no automatic norm-preserving extension of a polynomial across an arbitrary isometric embedding follows from the structural statement.

## Suggested citation sentence

By Friedman and Russo, Duke Math. J. 53 (1986), Corollary 1 on p. 145, we may realize E isometrically as a closed subtriple of B(H) ⊕∞ ℓ∞(I,V), where V is the exceptional type-VI Cartan factor. Indeed their C(βI,V) is ℓ∞(I,V) since V is finite-dimensional. The factor V has rank three, as follows from its unit being the sum of three orthogonal minimal tripotents (Hamhalter–Kalenda–Peralta, arXiv:1911.08254v3, Remark 6.9).
