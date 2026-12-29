# Independent verification and prior-art comparison

Two workers reconstructed the product determinant argument from Gilman's primary source before inspecting the author proof. Both passed the normalization, contrast multiplicities, bounded sign interaction, Pfaffian lower, and uniform aspect limits.

- **Cold audit 1:** derived the interaction loss at most 11/64 and a uniform O(1) maximum using Fourier fourth moments for random regular circulants. Independently joined the row and column triangle-score vectors and used exact signed-subset determinants to reproduce all 148 labeled Eulerian orientations. Explicitly separated product from global extrema.
- **Cold audit 2:** independently derived the same rates and the tighter error bounds proved in the manuscript. Used commuting cyclic shift matrices to establish the exact fourth-moment identity without Fourier analysis. Independently parent-counted all nine roots for the 96 and 144 witnesses, and checked the fixed-side limits.

## Reproducible exact checks
The author performed exact BigInt determinant/resultant comparisons at ten odd size pairs and an independent Python Fraction oracle. The attached Python checker was re-executed by the director on Python 3.12.16: ten exact cofactors matched their frozen values; the complete 148-orientation histogram matched; exact fourth-moment averages over all sign assignments for odd k=3,5,...,19 matched 3k(k−1)(k−2). These checks substantiate the examples and algebra, not the unbounded theorem by themselves.

## Sources and limitations
- Pico Gilman, [Ratios of Bounds on Arborescences](https://arxiv.org/abs/2612.00800), v1 dated 1 Dec 2026, §2.
- Bandekar–Csikvári–Mascuch–Tárkányi–Telekes–Tóthmérész, [Extremal Number of Arborescences](https://doi.org/10.37236/13517), EJC 32(4), 2025, [arXiv](https://arxiv.org/html/2409.17893), Lemma 3.1. The single-factor determinant minimum is known.
- Liu–Xu, [arXiv:2610.25886](https://arxiv.org/abs/2610.25886), Oct 2026, related individual tournament / planar results; not an exact matching Cartesian product theorem in scoped search.
- [Repository prior](../Gilman-Cartesian-Complete-Graphs-Arborescence-Extrema-20261228/README.md): full-class order and narrow-aspect sharp constants, balanced global constant unresolved.

Two scoped prior-art searches found no matching simultaneous product-class rate. No comprehensive priority or original named-conjecture resolution claim. Neither the finite enumeration nor this product theorem settles unrestricted balanced Eulerian extrema. No actual Lean compilation or external peer review.
