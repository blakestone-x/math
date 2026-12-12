# The last 43 nonlinear finite-core charts of the seven-edge (3,3) family

The exact verifier rejects all 43 OPEN rows of the
[resultant and exterior certificate](../forest-seven-edge-three-plus-three-resultant-exterior/README.md).
Together the certificates now exclude all 1,103 nonlinear finite first-factor
rows of this (3,3) family. This is **not** a claim about the separate periodic
curve, other gap families, or the whole seventeen-point Erdős–Pach problem.

The 43 targets are the marked word, the zero-based positions of the second
angle, and the monic irreducible first factor, taken from the prior transcript
with SHA-256
`6b04a7d699bb7397fbdb11dcb64b7afede30d9ce102a24e1344f20c6b4c651d7`.
The verifier regenerates the words, label polynomials and eligible factors
for each target. The attached transcript lists all 43 certified exclusions.

## Exact core checks

As in the predecessor, choose nine distinct normal forms of the cleared
squared distances modulo the first factor, and use each possible second
collision of those representatives. The two exact resultants cover all
coordinate pairs. Reciprocal irreducible factors yield a finite collection
of exactly isolated traces in \((1,2)\). The traces determine the two
upper-half-plane phases. In addition to the previous interval tests:

- The exact \(60^\circ\) aperture boundary is excluded using
  \(\mu^2-\lambda\mu+\lambda^2-3=0\) for \(\lambda=2\cos\alpha\),
  \(\mu=2\cos\beta\). For the fixed trace \(\lambda\), the relevant root
  of the quadratic is \(\cos\alpha+\sqrt3\sin\alpha\).
  Exact resultant divisibility ensures at least one of its two roots
  belongs to the second trace polynomial. Either the polynomial's
  remainder vanishes identically over the first trace field (both roots),
  or outward interval evaluation proves the other root is not one.
  A unique compatible trace isolator then identifies the relevant root.
- A zero squared distance or an extra unit pair is impossible for the
  eight distinct anchors of the ambient diameter forest. These exact
  equalities are certified by a norm bound rather than approximate
  matching. If the primitive phase polynomials have respective leading
  coefficients \(A,B>0\) in absolute value and degrees \(d,e\), and
  the cleared integer polynomial under test has bidegree \((I,J)\),
  then \(A^I B^J P(z,w)\) is an algebraic integer. Use Cauchy bounds
  on every conjugate of \(z,w\) to bound its conjugates in magnitude by
  \(M\ge1\). A nonzero value has magnitude at least
  \(1/(A^I B^J M^{de-1})\), since the compositum degree is at most \(de\)
  and the norm is a nonzero integer. An outward enclosure with absolute
  upper bound below this threshold proves exact zero. Floating-point Newton
  iteration only proposes a finer bracket: exact signs and containment in
  the old unique-root isolator certify the bracket before use.

## When all eight colors are known

With seven separated nonunit anchor distances and the unit, there are no
unseen colors. A nonsingular triple yields at most one point for each of
\(8^3\) squared-radius assignments. Check the unsubtracted first circle
and compatibility with all other anchor distances; a recipe forced to be
an anchor is not exterior. Each surviving recipe represents at most one
point at fixed phases. Form a compatibility graph for pairs of recipes and
charge a unit edge only when the corresponding distance is forced to the
unit by disjointness from all other colors. The nine exterior points must
give a clique of nine recipes with at most three additional unit edges
in total: seven of the at most ten unit edges were used by the support.
Counting all explicitly forced unit contacts to the anchors and between the
recipes gives a sound lower bound on that cost.

## When only five or six nonunit colors are certified

Let \(H\in\{1,2\}\) be the number of colors left unaccounted for after
including the unit. At least six exterior points are unit-free to the
anchors. For any one of these points, look at \(3+2H\) fixed anchors.
Either three distances come from the known nonunit palette, or at least
\(2H+1\) come from at most \(H\) other colors; three of those must be equal.
In the former case enumerate all known-radius assignments on triples,
checking the first circle. In the latter case the point is a circumcenter
of an anchor triple. All triple equations use nonzero determinant intervals;
if that cannot be certified, the test declines to reject the phase.

Cover the candidate locations by boxes, grouping by taking enclosing hulls,
without interpreting overlap as equality. Test two hypothetically distinct
locations against the anchors. At most two anchors can see equal radii
from the two locations, because the equality locus is a line and no three
anchors are collinear. For each choice of two exceptions, intervals covering
the two radii to each other anchor require two distinct values, while
single-distance intervals require one. Weighted scheduling of disjoint
intervals gives a rigorous lower bound on the number of distinct values;
a bound above eight in every exception pattern rejects the two locations.
When testing an exterior candidate against an anchor, omit that anchor from
the equal-radius test. Its known unit contacts to other anchors can be used
as unequal radii because the exterior candidate is unit-free.

A second pair obstruction is available when seven realized squared distances
are separated by more than \(2\epsilon\) and corresponding radii differ
by at most \(\epsilon\) at seven or more anchors. Every unequal pair
would have to use the sole eighth color and the same uniquely nearby
known color. Each order of that pair of fixed radii is possible at at
most two distinct anchors, by the intersection of two circles.
Together with at most two equal-radius anchors this admits no more than
six, a contradiction. The seven separated intervals may include the mutual
distance of the hypothetical pair. Thus the pair tests can certify at most
one exterior point per box by testing it against itself as well as pairwise
incompatibility between boxes. The test requires a six-clique of compatible
boxes and rejects the phase if none exists.

All interval comparisons are conservative. Failure to separate enclosures
does not certify equality. The companion script uses SymPy for exact
resultants and root isolation, with mpmath only to propose brackets
that are subsequently checked in exact arithmetic.
