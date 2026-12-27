# 27 December 2026 · quadratic domination

[Statement and comparison](README.md) · [Paper](paper.pdf) · [Editable source](paper.tex) · [Little Grothendieck project](Constants/HANDOFF.md)

The main estimates are proposed paper proofs. Theorems 9, 11 and 12 and Proposition 10 give sharp orders of degree growth in the complex setting. Search both the summability and strong-star literature before claiming originality. Read the comparisons in [the ordered-product audit](reviews/ordered-analysis.md) and [the C(K) audit](reviews/second-review.md). The archived 2013 manuscript is the version tested.

## How to resume

* For the complex theorem use the norming-sequence argument in [jb.tex](jb.tex) and [clipping.tex](clipping.tex), then the numerical radius lemma in [thin.tex](thin.tex) and [ordered.tex](ordered.tex). Keep the seminorms before enlarging to states when summing over low inputs. Differentiate the expected composition at the identity. Bounding individual derivatives before averaging loses control. Neither normality of the representation nor extension of a polynomial to all bounded operators is needed.
* The precise real upper order remains open here. On a real maximum cube, polynomials can concentrate at coordinate vectors at scale n² by [the Chebyshev construction](real.tex). Full complexification costs an exponential factor. Try a bounded random perturbation of zero with first derivative in the selection rate equal to the sum of prescribed readings. A trigonometric candidate takes sine of a sum of random signed increments arcsin(hᵢ), pointwise. The Poisson law leads to Fourier decay rates as high as n². A degree bound of n on the selection rate is unjustified. Markov at zero does give the right answer when each point is in a uniformly bounded number of supports, using deletion of overlaps as in [dimension.tex](dimension.tex).
* [Theorem 4](nets.tex) uses independent time indices before taking weak-star limits. A single joint weak-star limit would leave a gap. [Problem 4.3](problem43.tex) needs only the earlier sequential result. Investigate replacing holomorphy for the alternative equation by the one-variable maximum principle on minimal summands.

## Verification and publication

Build with `latexmk -pdf -halt-on-error paper.tex`. Run `python3 -B verify.py | diff -u checks.txt -` for exact rational tests of two orders of conditioning on noncommuting matrices, signed stars and Walsh blocks. [Lean instructions](formal/README.md) specify the five axiom checks and their limits. The dimension bound and real lower example are later arguments to recheck. The repository authorization for substantive dated mathematical checkpoints on main remains in effect. Refresh first, preserve concurrent work, never force-push and verify publication.
