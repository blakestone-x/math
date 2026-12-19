# Exact Stern–Brocot formula for the whole four-mark generator law

December 19, 2026 UTC. Independently cold-audited. For primitive uniformly chosen \((0,p,q,b)\), \(0<p<q<b\), write \(p_n\) for the limiting probability of exactly \(n\) minimal defining equations of the projective monomial curve as the degree \(b\) tends to infinity. Existence for every coefficient field and along all integer degrees was proved in [3835](../fixed-degree-monomial-curve-betti-law-3835/theorem.md). Here every \(p_n\) is given explicitly by a finite sum of elementary Stern–Brocot cell volumes. For \(n\ge5\), \(\zeta(2)p_n\) is a rational linear combination of logarithms of positive rational numbers. There is no rational intercept in this range. For \(n=4\) there is the intercept \(-1/2\) from [the first two atoms and median](../exact-four-equation-density-3853/theorem.md), and \(p_2=0,\ p_3=1/(2\zeta(2))\) as in [3830](../four-mark-cohen-macaulay-density-3830/theorem.md). For example
\[
\begin{aligned}
\zeta(2)p_6&=\tfrac{68}{45}\log2-\tfrac{27}{20}\log3+\tfrac{13}{36}\log5,\\
\zeta(2)p_7&=-\tfrac{86}{63}\log2+\tfrac{27}{140}\log3+\tfrac1{252}\log5+\tfrac{13}{30}\log7.
\end{aligned}
\]
These are exact individual probabilities, not finite-degree rates or large-\(n\) asymptotics.

## Chains of quadrangles

Use the generic four-mark Haar model and the integer-to-real sign transfer in 3853. In this model the dual tree of syzygy triangles has one edge per syzygy quadrangle and a sample with \(G=n\) equations has \(n-3\) quadrangles. The cited integer theory is [Peeva–Sturmfels](https://doi.org/10.1007/PL00004645) and [Hà–Morales](https://doi.org/10.1080/00927870701353662), especially Lemmas 1.14 and 2.4 and Definition 1.12. At the generic Haar point all sign tests are strict. Local finite generator-label bounds and full-support joint equidistribution from 3835 let us recover this finite graph from arbitrarily close integral degree samples.

A normalized quadrangle chooses a determinant-one basis whose first inner row is in quadrant I and second inner row in quadrant II, uniquely as in 3853. Let the absolute first-to-second ratios in the same-sign row pair be \(0<h<s\) and in the mixed-sign pair \(0<k<t\), with
\[
 h=\frac{s v-t}{1+v},\quad k=\frac{t-s u}{1+u},
 \qquad u=xz/y,\quad v=(1-x)z/(1-y),\quad z=b_1/d_1.
\]
Here the two inner rows of the basis matrix are \((a_1,b_1),(-c_1,d_1)\) with positive entries \(a_1,b_1,c_1,d_1\), and \(s=a_1/b_1,\ t=c_1/d_1\). The neighboring pairs in the triangle of the sum come from the two mixed-sign ratios: both below 1 or both above 1 give exactly one neighbor, and straddling 1 gives none. In the other triangle, flip the second direction to obtain the same rule for the same-sign pair. Thus at most one new quadrangle is adjacent across each triangle. The dual tree has maximum degree 2: a vertex of degree 3 would give two adjacent quadrangles across the same triangle for its incident edge. Hence for \(G\ge4\) the quadrangle graph is a path (a singleton for \(G=4\)).

For completeness, the four-quadrant criterion uses a unimodular pair. Conversely given such a pair with all four sectors occupied, translate its four corners by the negatives of the four coordinate minima. Every integer pair outside the unit square is excluded by the row with the appropriate signs: choose positive sign for a coordinate below 0, negative sign above 1, and the minimizing sign in a coordinate at 0 or 1. The corners omit distinct rows, so they give exactly the four-point syzygy fiber. In the opposite direction, a generic four-point contributing fiber has four exposed vertices at distinct coordinate minima and no additional lattice points in its convex hull. Pick's theorem gives normalized area 1; after placing a primitive diagonal at \((0,0),(1,0)\), the other points are \((a,1),(b,-1)\). The crossing of the diagonals forces \(0<(a+b)/2<1\), so \(a+b=1\), i.e. a unimodular parallelogram. Its four coordinate minima force the four occupied sectors. This explains the sign criterion directly; the dual tree and its adjacency still use the cited resolution.

At a leaf where the first pair straddles 1, follow the only possible continuing edge driven by \((k,t)\). For a basis denoted by \(U,V\), when both ratios are below 1 use \((U,U+V)\); the continuing ratios become \(r/(1-r)\), and the other pair goes below 1 and gives the back edge. When both are above 1 use \((U+V,V)\); the continuing ratios become \(r-1\), and the other pair goes above 1 and gives the back edge. In both cases the continuing pair stays mixed-sign and the normalized inner rows stay in their quadrants. When the two new ratios straddle 1, stop. Thus the number of moves along the path is the number of common initial steps under the map
\[
 r\mapsto r/(1-r)\quad(0<r<1),\qquad
 r\mapsto r-1\quad(r>1),
\]
before the first split. No step skips several continued-fraction digits. A ratio hitting 1 means that some form vanishes on a nonzero lattice label, a null event.

For \(n\ge5\) the path has two different leaves. The reflection swapping the axes of the Haar lattice and \((x,y)\mapsto(1-y,1-x)\), followed by flipping the first basis vector to restore positive determinant, exchanges the pairs \((h,s),(k,t)\). The two types of leaves therefore have equal *integrated* counts. Counting only leaves where the first pair straddles 1 has expectation \(p_n\), since all leaves have expectation \(2p_n\) on this event. No per-path equality of the two types is required. For \(n=4\) the single isolated quadrangle is already counted once by imposing both straddles.

## Formula for each atom

A depth-zero cylinder is \([0,1,\infty]\). For a depth-\(j\) cylinder \([L,M,U]\) take the two children \([L,\mathrm{med}(L,M),M]\) and \([M,\mathrm{med}(M,U),U]\), with mediant \((a+c)/(b+d)\) for \(a/b,c/d\) (use \(0/1,1/0\) at the ends). This recursion follows by taking the inverse branches \(r/(1+r)\) and \(r+1\), whose determinant-one integer matrices preserve the mediant of neighboring reduced fractions. Depth exactly \(j\) means \(L<k<M<t<U\) in exactly one depth-\(j\) cylinder: each shared branch lies on one side until the ratios split at the middle. To get \(G=n\), there are \(n-3\) quadrangles, hence \(j=n-4\) moves.

Fix a chosen depth-\(j\) cylinder. Let \(X=1/s,\ Y=1/t,\ w=X+Y\). The normalized first pair straddles when \(0<X<1,\ 0<h<1\). The second requires \(1/U<Y<1/M,\ L<k<M\). Put
\[
 A_K=(1-KY)/(1+KX),\quad B=(1+Y)/(1-X),\qquad
 J(a,b)=\int_0^1\log(ay+b(1-y))\,dy,\quad
 \Phi(A,B)=J(A,B)-J(A,1)-J(1,B).
\]
Then the exact formula is
\[
 \boxed{\displaystyle
 \zeta(2)\,p_n
  =\sum_{[L,M,U]\ \mathrm{at\ depth}\ n-4}
       \int_0^1\int_{1/U}^{1/M}
        \frac{\Phi(A_M,B)-\Phi(A_L,B)}{(X+Y)^2}\,dY\,dX.}
\]
Indeed the inner variables \(u,v\), divided by \(t/s\), range over \((A_M,A_L)\times(1,B)\). In the Haar density from 3853, the ordered-weight density 2 cancels the \(1/2\) in the raw matrix measure, changing \((x,z)\) to \((u,v)\) contributes the Jacobian \(y(1-y)/z\), and integration over the rectangle uses \(-\partial_u\partial_v\log(yu+(1-y)v)\). This gives the displayed difference of \(\Phi\)'s. The outer change of variables sends \(ds\,dt/(s+t)^2\) to \(dX\,dY/(X+Y)^2\). The basis integral unfolds unique quarter-turn normalized basis representatives, counted by the leaf rule above. Thus the finite sum has \(2^{n-4}\) terms and gives the entire pointwise law.

## Elementary evaluation

For \(K>0\), the identity
\[
 \Phi(A_K,B)=1
  +\frac{(1-KY)(1+KX)\log A_K}{K(K+1)w}
  -\frac{K(1+Y)(1-X)\log B}{(K+1)w}
\]
follows from \(J(a,b)=(a\log a-b\log b)/(a-b)-1\); for \(K=0\) the left side is zero. After dividing by \(w^2\), group the constant term with the two logs with weights \(1/(K+1)\), \(K/(K+1)\). The substitutions \((a,b)=(1+KX,1-KY)\) and \((a,b)=(1+Y,1-X)\) then give those same weights times integrals of
\[
 T(a,b)=\frac1{(a-b)^2}+\frac{ab\log(b/a)}{(a-b)^3}
\]
over two rational rectangles in \(a\ge1\ge b\ge0\). The cancellation makes \(T\) locally \(O((a-b)^{-1})\) at the only touching corner \(a=b=1\), hence integrable there. For \(A\le B'\) and \(0\le d\le1\), the rectangle \([A,B']\times[0,d]\) integrates to \(V(A,d)-V(B',d)\), where
\[
 V(a,d)=\frac{d^2}{2(a-d)}\log(d/a)
        +\bigl((a+d)/2-1\bigr)\log(1-d/a),\qquad V(a,0)=0,\quad V(1,1)=-1/2 .
\]
Integration in \(b\) with \(r=b/a\) gives
\((1/a)\,r/(1-r)+(r^2\log r/(1-r)^2-r/(1-r)-\log(1-r))/2\) at \(r=d/a\); differentiating \(-V(a,d)\) with respect to \(a\) is exactly this value. The given corner value is its continuous one-sided limit. Four corners handle rectangles with nonzero lower \(b\)-bound. These operations produce rational coefficients of logs of positive rationals; the only rational constant is the possible \(-1/2\) at the touching corner.

For a cylinder not touching \(Y=0\), no corner \(a=b=1\) occurs. Only the rightmost cylinder touches \(Y=0\), and for depth \(j\ge1\) its lower endpoint \(L\) is positive. Thus in \(\Phi(A_M,B)-\Phi(A_L,B)\) both terms' corner constants occur with total weight 1 and cancel. At depth 0 the second term is zero and the intercept \(-1/2\) remains. This proves the pure-log claim for \(n\ge5\).

Run **node check-atoms.cjs** for exact rational identities through \(p_{10}\), comparing the one-sided leaf sum with a two-sided anchored sum. In the latter, impose a pair of cylinders with depths \(i,j-i\), write both row-ratio constraints as an alternating four-\(\Phi\) rectangle, and divide by \(n-3\) since each of the \(n-3\) quadrangles is counted. For two thresholds \(K,H>0\) replace \(B\) by \((1+HY)/(1-HX)\); the same substitutions yield the two rectangle weights \(H/(K+H)\), \(K/(K+H)\). Zero threshold makes that \(\Phi\) vanish. The algebraic checker uses prime-factorization only to compare the exact rational log coefficients; no numerical fitting is used.

[Roberts's 2015 abstract](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) predicted the distribution and specifically drew attention to Hilbert-basis segments and continued fractions. [Li–Roberts's later table](https://siddhartha-gadgil.github.io/DeptWeb/slides/2021-07-PatilFest/slides-Roberts.pdf) gives numerical evidence. A targeted search found those antecedents, not the exact all-atom evaluation; no priority claim is asserted. The proof treats fixed \(n\); it gives neither a sharper tail than [3842](../sharp-unconditional-generator-tail-3842/theorem.md) nor a new degreewise error estimate.
