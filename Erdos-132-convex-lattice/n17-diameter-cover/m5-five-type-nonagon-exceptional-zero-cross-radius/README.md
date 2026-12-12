# Nonzero cross midpoints and radius/overlap bounds for the exceptional /9 chart

**Scope.** Consider exactly the exceptional four-dimensional /9 chart with projective direction exponents \(0,1,3,4,6\) modulo nine, and pair-factor word \(0121342013\). The ten endpoints have five unit diameter pairs, every other pair is strictly between zero and one in squared distance, at most seven distinct nondiameter values occur, and exactly five retained monic pair-factor types occur. The two internal coset types are distinct. This is the pure ten-endpoint chart; this note does not exclude the larger-radius region, another /9 chart, /6, or an N17 forest in general.

The central midpoint radii \(U,V\) have the following necessary properties. Put \(\omega=e^{-2\pi\mathrm i/3}\), \(R=\max(|U|,|V|)\).
\[
 V\ne\omega^jU\quad(j=0,1,2),\qquad
 R>\frac{\sqrt{\cos(\pi/9)}-\sqrt3/2}{\sqrt3}
   =0.0596703258127\ldots .
\]
Across the eight natural short/long distance strata there are at least seven repeated-label incidences (relative to the sum of the separate stratum cardinalities), and at least three distinct pairs of strata intersect. There are at least four intersecting pairs when \(R\le (1/\sqrt2-1/2)/\sqrt3\).

## Common center and distinct angle bands

Take \(z=e^{\pi\mathrm i/9}\) and \(\omega=z^{12}\). In diameter order \(A_0,B_0,A_1,B_1,A_2\) the selected rank-four real-linear atlas chart has midpoint equations
\[
\begin{array}{ll}
m_4-m_0=z^{15}(m_2-m_0),&m_4-m_1=z^{15}(m_3-m_0),\\
m_3-m_2=z^{12}(m_1-m_0),&m_4-m_2=z^{12}(m_2-m_0),\\
m_4-m_3=z^{12}(m_2-m_1).&
\end{array}
\]
Here \(z^{15}=1+\omega=-\omega^2\), and \(z^{12}=\omega\). Set \(m_0=0\). The first and third displayed constraints determine \(m_4,m_3\) freely from \(m_2,m_1\); the remaining ones follow. Taking \(m_2=(\omega-1)U\), \(m_1=V-U\) and translating by \(U\) gives the orbit midpoints \(A_i=\omega^iU\), \(B_j=\omega^jV\) for \(i=0,1,2\) and \(j=0,1\). Their corresponding oriented unit vectors are \(\omega^i,z\omega^j\). This description does not identify the two internal pair types.

The cross blocks reduce by rotation to \(A_i,B_0\), with midpoint displacements \(p_i=V-\omega^i U\). Their shorter projective angles are \(20^\circ,40^\circ,80^\circ\), respectively: the third unwrapped projective gap is \(100^\circ\), not a perpendicular angle. Inside either coset the shorter angle is \(60^\circ\). In a block of shorter angle \(\theta\), use acute direction representatives so the two long offsets have norm \(\cos(\theta/2)\) and the two short offsets have norm \(\sin(\theta/2)\). They are perpendicular offset directions. The four cross lengths come from the two signed norms with the common midpoint displacement. This gives six cross-coset strata (two at each acute angle, each with at most two values) and two internal strata (short and long, pooled over the cosets, each with at most four values).

## Exact check when one cross midpoint displacement is zero

On \(V=\omega^jU\), there are two constant nondiameter square values from the cross block with zero displacement. Every nonzero cross midpoint displacement is the difference of two distinct third roots of unity times \(U\), so its squared norm is \(3|U|^2\). The same is true of every internal midpoint displacement. Hence all sixteen remaining formal values share the quadratic term \(3|U|^2\), with an affine remainder over the coefficient field.

The companion uses \(K=\mathbb Q(t)\) with \(t=z+z^{-1}=2\cos(\pi/9)\) and actual modulus \(t^3-3t-1\). Write a complex position in the real coordinate basis \(1,z\), so its squared norm is \(a^2+t a b+b^2\). Multiplication is exact by \(z^2-tz+1=0\), and the physical embedding of \(K\) is the largest real root of its stated minimal polynomial. The checker builds all ten ordered cross blocks and all forty cross squares directly.

For each \(j\), choosing eight of the sixteen live squared forms forces a collision within them if there are only seven numerical values. The differences are affine, as checked exactly. Their nonconstant monic differences give 24 lines in each case; a nonzero constant difference cannot vanish. On each line either the exact formal slot data have fewer than five \(D_4\) block orbits (which cannot increase on specialization), or at least eight distinct squared forms still remain. Choose eight of those and enumerate their nonconstant pair differences, of degree at most two in the line parameter.

For a monic quadratic \(h^2+a h+b\), enumerate both real roots \((-a\pm\sqrt{a^2-4b})/2\) when real, using a double root once. Substitute exactly at each root into every squared form. For an expression \(A+B\sqrt D\) with coefficients in \(K\) and \(D\ge0\), compare signs by comparing \(A^2\) to \(B^2D\) when the summands have opposite signs. Signs in \(K\) use rational isolation of the largest real root and rational Horner evaluation. The forty label equality classes, the number of dihedral block types, and the strict \((0,1)\) physical length condition are all tested in the correct real embedding.

| \(j\) | First affine lines | Nonconstant line-polynomial occurrences | Real-root occurrences | Reject for too many labels | Reject for nonphysical length |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 0 | 24 | 529 | 597 | 566 | 31 |
| 1 | 24 | 474 | 474 | 464 | 10 |
| 2 | 24 | 500 | 592 | 564 | 28 |
| Total | 72 | 1,503 | 1,663 | 1,594 | 69 |

Exactly two line charts per row fail the formal type test before the quadratic-root stage. There is no residual. Thus all \(p_i\) are nonzero.

## What the two internal strata force

Write \(U=x+\mathrm i y\), \(V=z(X+\mathrm iY)\) in ordinary Cartesian coordinates relative to their own unit directions. The internal-short squares are \(1/4+3|U|^2\pm\sqrt3\,y\) and \(1/4+3|V|^2\pm\sqrt3\,Y\), while the internal-long squares are \(3/4+3|U|^2\pm3x\) and \(3/4+3|V|^2\pm3X\). The same-sign orbit chords imply
\[
 3|W\pm e/2|^2<1\quad\Longrightarrow\quad |W|^2+1/4<1/3,\qquad R<1/(2\sqrt3),
\]
with \(W=U,e=1\) or \(W=V,e=z\). The \(B\) coset has just two members, which still supply both same-sign chords.

Neither internal stratum can be monochromatic: its signed projection components would both vanish and its two radii would agree. The other projected components then have equal magnitude, so the internal blocks have identical unordered opposite short and long pairs. Since the slot dihedral group can swap either opposite pair independently, they give the same retained monic type, contradicting the distinct internal types.

In fact the two internal strata cannot both have exactly two values. If the midpoint radii agree, each two-set forces its two different signed-pair deviations to have the same magnitude in both cosets (a zero deviation would contribute the center in addition to the two split values). This again merges the internal types. If the radii differ, the signed pair centers differ. To obtain only two values in either stratum, at least one coset's pair must be unsplit, since two split pairs with two values in their union would have the same center. This means a zero relative coordinate in each stratum. The cases exhaust as follows:

* Both imaginary components vanish. Then one real component vanishes as well, and the remaining split long pair can absorb the other center only if \(3R^2=3R\), or \(R=1\).
* Both real components vanish. The corresponding short comparison forces \(3R^2=\sqrt3R\), or \(R=1/\sqrt3\).
* There is just one zero real and one zero imaginary component, both in the same coset. The other vector must have \(|\operatorname{Re}|=R^2,\ |\operatorname{Im}|=\sqrt3 R^2\) to match both unsplit centers, giving \(R=1/2\).
* The two zeros are in opposite cosets. Up to swapping them, the nonzero relative components are \(x,Y\), with \(3|x^2-Y^2|=3|x|=\sqrt3|Y|\). Hence \(|Y|=\sqrt3|x|\), \(|x|=1/2\), and \(R=\sqrt3/2\).

All four nonzero possibilities exceed the physical cap. The total of the two internal stratum cardinalities is therefore at least five.

## Radius and intersections

Since each \(p_i\ne0\), its two perpendicular offset directions cannot both have zero displacement projection. At least one signed cross pair splits, so the sum of the short and long cardinalities of each cross angle is at least three. Together with the internal sum of at least five, this gives a sum of at least 14 stratum cardinalities. A union of at most seven values must therefore have at least seven duplicate incidences. This sum-minus-union count is at most the sum of pairwise-intersection cardinalities: a value occurring in \(k\) strata contributes \(k-1\le\binom k2\). Only the one pair of internal strata can intersect in more than two distinct values, and even it intersects in at most four. Hence at least three different pairs intersect. If \(R\le(1/\sqrt2-1/2)/\sqrt3\), the two internal strata are disjoint: the internal short lengths are at most \(1/2+\sqrt3 R\le1/\sqrt2\), and every internal long square is \(>\cos(60^\circ)=1/2\). Thus at least four different pairs intersect in that radius range.

To obtain the strict radius floor, retain just four strata: both \(20^\circ\) cross strata and both internal strata. Their separately counted cardinalities sum to at least eight. Put \(T=(\sqrt{\cos20^\circ}-\sqrt3/2)/\sqrt3\). If \(R\le T\), all four are disjoint. Indeed \(0<T<3/50\); the \(20^\circ\) short lengths are at most \(\sin10^\circ+2R<1/2-\sqrt3R\), below the internal-short band. One may use the exact rational upper bounds \(\sin10^\circ<7/40\) and \(\sqrt3<7/4\) at \(R=3/50\). Internal short is below internal long since \(1/2+\sqrt3R<1/\sqrt2\), and internal long squares exceed \(1/2\) as above. Finally each internal long length is at most \(\sqrt3/2+\sqrt3R\le\sqrt{\cos20^\circ}\), whereas every \(20^\circ\) long length **strictly exceeds** this last value. In general this follows from the two long-offset upper bounds, which give \(|p|^2+2|\langle p,A\rangle|<1-|A|^2\), and hence each signed long square is \(>2|A|^2-1=\cos\theta\). This is strict even at \(R=T\).

Four disjoint strata with at least eight distinct values contradict the seven-value palette. Thus \(R>T\).

## Replay

Run the supplied Python file with SymPy 1.14. It reproduces the stated exact receipt and tests the reference-chart identities and the radical inequalities for the radius estimate. In the three coincident-midpoint charts its affine-line and quadratic-root branches use exact field arithmetic, not approximate distance clustering.
