# A large cocircular block cannot contain both endpoints of a unique diameter

**Lemma.** Suppose a finite planar set has at most nine positive distance values and its diameter D occurs exactly once, on AB. No cocircular subset of at least eleven points can contain both A and B. This is NOT a prohibition on cocircular subsets missing one of these endpoints.

Normalize a proposed circle and encode its s≥11 points by an angular set T in the additive circle group. A positive chord length corresponds to at most two nonzero signed angular differences, so |T−T|≤19. Let H be the stabilizer of T−T. It is finite because 0 belongs to the finite difference set and H is contained in that set. Every finite subgroup of the circle group is cyclic. Write t=|H| and let c be the number of H-cosets occupied by T.

By the finite-set version of Kneser's theorem,

    19 ≥ |T−T| ≥ 2|T+H|−|H| = (2c−1)t,     ct≥s≥11.

A primary research reference stating Kneser's theorem for finite subsets of arbitrary abelian groups is [Eliahou–Lecouvey, Theorem1.1](https://arxiv.org/pdf/0802.3523). Apply the theorem to T+H and −T+H to obtain the displayed strengthened form; their difference is T−T because H stabilizes it.

The positive integer possibilities are c=1 with11≤t≤19, or c=2,t=6. For c=3,4,5 the integer upper bounds on t are3,2,2, giving ct≤9,8,10. For6≤c≤10 one has t≤1 and ct≤10; c≥11 is impossible. Direct integer checking for1≤t,c≤19 gives the same short list. Thus:

* If c=1, the s points lie in a rotated regular t-gon,11≤t≤19. If t is even, at least t/2−(t−s)=s−t/2≥2 antipodal pairs remain. If t is odd, its longest-chord cycle has t edges, and deleting t−s vertices removes at most2(t−s) of them, leaving at least2s−t≥3 longest chords. In either case the largest distance of the block occurs more than once.
* If c=2,t=6, the block is eleven or twelve points in the union of two rotated regular hexagons. That union has six antipodal pairs, and removing at most one point leaves at least five. Again its largest distance occurs more than once.

Since BOTH A and B are in the block, its largest distance equals the global D. This contradicts uniqueness and proves the lemma.

## How the exact rank checker recognizes a block

A strictly convex quadrilateral with equal diagonals and one pair of equal opposite sides is a cyclic isosceles trapezoid (including rectangles). The code recognizes only exact rank equalities of this form. Two recognized circles sharing at least three strict hull vertices are the same circle, since those vertices are noncollinear. It merges such blocks transitively. Rejection occurs only when a resulting block has at least eleven vertices AND contains A AND B. No diameter endpoint is inferred merely from membership in some other circle.
