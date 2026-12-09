# A three-label special support and a four-label alternative are impossible in \(P_4+2K_2\)

**Theorem.** Let eight distinct planar points have diameter one and diameter graph \(P_4+2K_2\). Partition them into the four edges of the unique diameter perfect matching. For each of the six pairs of matching edges, its *support* is the set of nonunit squared labels among its four cross pairs. Suppose there are exactly two distinct supports, with the special pair (the two outer edges of \(P_4\)) using support \(S\) of size three and the alternative \(T\) of size four. This is impossible, whether or not \(S\) and \(T\) overlap.

**Application.** This excludes the whole no-three-introducing subfamily with eight endpoint distances from the [five-edge forest dimension theorem](../diameter-forest-five-edges-eight-endpoints-rank/README.md), and the portion of its seven-distance no-three-introducing subfamily with supports of sizes three and four. A list is successively introducing if each support has a label outside the preceding union. In the eight-distance case, if there is no three-term list, any two distinct supports cover all seven nonunit labels, so their complements are pairwise disjoint. The special support uses at most three and any other support at most four labels. Hence there are exactly two supports, of sizes three and four, disjoint in this case. Other support patterns and the whole seventeen-point problem remain open. The proof is local to the eight endpoints and uses no ambient frequency hypothesis.

## The special and ordinary supports

The special pair of matching edges contains the middle path edge as its one cross diameter, so the other three cross labels are the three distinct entries of \(S\). Each of the other five pairs is ordinary and may have support \(S\) or \(T\). Both supports occur. By the strict cross-square sum and all-distinct cubic difference identities of the dimension theorem, every pair with support \(T\) has the same shorter angle on the projective direction circle of circumference \(\pi\).

By the [diameter-forest staircase](../diameter-forest-staircase/README.md), the three diameters of the \(P_4\) have consecutive ordered directions \(0,\alpha,\alpha+\beta=h\) inside their component, with \(0<\alpha,\beta<\pi/3\). Equivalently the arc of length \(h\) from the first to the third axis contains the middle diameter but neither other matching axis. Indeed the two subarcs are the incident direction arcs of the two degree-two vertices, and an unrelated diameter cannot occur there: a direction inside an incident arc has that vertex as a unique support endpoint. Thus the two special axes are adjacent among the four matching axes and \(h\) is the empty arc between them.

The three labels on \(S\) are
\[
x=2-2\cos\alpha,\quad y=2-2\cos\beta,\quad
z=3-2\cos\alpha-2\cos\beta+2\cos h.
\]
They are distinct, and \(J_C=1+z-x-y=2\cos h\). The unit edges of the path have vectors \(u_0,-u_\alpha,u_h\), where \(u_\gamma=(\cos\gamma,\sin\gamma)\). The other chords satisfy \(1-z=2\sqrt{xy}\cos(h/2)>\sqrt{xy}\).

## Ordinary reuse of \(S\) has angle strictly above \(60^\circ\)

An ordinary pair on \(S\) uses one label twice. In the two-by-two cross array call its repeat *adjacent* if the two entries share a row or column, and *opposite* otherwise. The six types, formed by choosing the repeated label and the placement type, give at most six Gram factors and squared cosine numerators. The verifier checks all 36 ordered assignments against these six representatives.

An adjacent repeat gives \(|J|=|p-q|<1\), where \(p,q\) are the other two labels. For an opposite repeat of \(z\), the pair determinant forces \((1-z)^2=xy\), contrary to the strict chord identity above. For an opposite repeat of \(x\), the determinant gives \((1-x)^2=yz\); the \(y\)-repeat is symmetric. Write \(U=\sqrt y\), \(V=\sqrt z\). Then \(x=1-UV\), and the cosine numerator up to sign is \(2x-y-z=2-(U+V)^2\). The triangle with sides \(1,U,V\) gives \(U+V>1\). Also \(\sqrt{x}\ge\sqrt{1-V}\), so \(1-V^2>U\sqrt{x}\) gives
\[
U+V<V+(1+V)\sqrt{1-V}<5/3<\sqrt3.
\]
For the middle inequality put \(s=\sqrt{1-V}\). The difference from \(5/3\) is \(2/3-2s+s^2+s^3=1/24-(s-1/2)/4+(s-1/2)^2(s+2)>0\); the last quadratic is positive already with \(s+2\) replaced by \(2\). Hence \(|J|<1\) for an opposite repeat as well. In every remaining case the shorter angle is strictly larger than \(\pi/3\).

There is a second restriction: if an ordinary pair reuses \(S\), then the special arc \(h\) itself is strictly larger than \(\pi/3\). To see it, set \(t=\tan(\alpha/2),v=\tan(\beta/2)\), with \(0<t,v<1/\sqrt3\). Each ordinary Gram factor substitutes to a rational polynomial. The remaining numerator is of total degree eight after discarding nonzero factors \(3t^2-1,3v^2-1\) or
\[
1+t^2v^2-3t^2-3v^2+8tv=(1-3t^2)(1-3v^2)+8tv(1-tv)>0
\]
where applicable. The three representative numerators correspond to adjacent \(x\), opposite \(x\), and adjacent \(z\); exchanging \(x,y\) exchanges \(t,v\). If \(h\le\pi/3\), then \(A=\sqrt3t,B=\sqrt3v>0\) and \(A+B<1\), by the tangent addition formula. In \(A,B,C=1-A-B\), the degree-eight homogeneous polynomial replaces each monomial \(c\,t^iv^j\) by \(c\,3^{-(i+j)/2}A^i B^j(A+B+C)^{8-i-j}\). All exponents \(i+j\) are even. The verifier checks that in each representative all nonzero coefficients have a single sign, with respectively 44, 41, 43 such coefficients. The numerator cannot vanish on this simplex. In particular, when \(S\) is reused the shorter angle of the special pair also exceeds \(\pi/3\), since \(h<2\pi/3\).

## The number of \(T\)-pairs

View the axes as four vertices of a complete graph, marking edges of type \(T\). At a fixed shorter angle there are at most two neighbors on the projective circle, so the \(T\)-graph has maximum degree two and at most four edges. If it has four, it is a cycle; the four distinct equally spaced steps force angle \(\pi/4\) and put the special axes on a nonadjacent diagonal, impossible. If it is a triangle plus isolated vertex, the triangle is equally spaced at \(\pi/3\). The fourth direction has two ordinary \(S\)-edges to that triangle. It cannot lie at distance strictly more than \(\pi/3\) from two locations \(\pi/3\) apart: each wide-angle region is an open arc of width \(\pi/3\) centered at the antipode of its reference, and the two arcs are disjoint.

If there is only one \(T\)-pair, the four ordinary \(S\)-pairs form a four-cycle, because all their angles exceed \(\pi/3\) and a triangle of such distances cannot occur on the circle. The special axes are at opposite corners of the cycle and have a common wide-angle neighbor. The same open-arc argument forces their angle to be less than \(\pi/3\), a contradiction.

It remains to rule out three \(T\)-pairs forming a path and two \(T\)-pairs.

## The three-edge \(T\) path

Along the path the four axes have successive increments \(\theta\) with a consistent sign, since reversing a step would revisit an axis. The nonpath pairs have separations given by two two-step chords and the end-to-end chord. At least one two-step chord is ordinary \(S\) and hence has shorter angle above \(\pi/3\), forcing \(\pi/6<\theta<\pi/3\). The four directions \(0,\theta,2\theta,3\theta\) thus occur in cyclic order. A two-step chord cannot be special because its axes are not adjacent. The special pair is end-to-end and its empty arc is \(h=\pi-3\theta<\pi/2\). If \(g\) is the shorter angle of a two-step ordinary \(S\)-pair then \(\cos(2h)=\pm\cos(3g)\). Thus its cosine numerator \(J\) and its Gram factor satisfy
\[
J_C^2-2=\pm(J^3-3J).
\]
There are six phase systems after interchanging \(x,y\) as needed. Rational projection and exact rational boxes leave one possible parameter box after imposing \(h<\pi/2\):
\[
10^{12}t\in[460300137702,460300137703],\quad
10^{12}v\in[274930877095,274930877096].
\]

In that box recover the outside two dimers from the \(S\)-pairs with the two special dimers. Normalize the first to \((0,0),(1,0)\), construct the \(P_4\) by its three signed unit vectors, and orient the last dimer in the direction \(e^{-3i\theta}\), opposite to \(u_h\). The two intermediate directions are \(e^{-i\theta},e^{-2i\theta}\). Check both signs \(\cos(2\theta)=\pm J/2\); then \(\cos\theta,\sin\theta\) are positive half-angle square roots. Comparing the calculated end direction with the oriented last dimer is necessary.

For fixed oriented dimers \(u,w\) with midpoint displacement \(p\), and assigned squared cross radii \(a,b,c,d\) in the order \(AP^2,BP^2,AQ^2,BQ^2\), one has
\[
p\cdot u=(a+c-b-d)/4,\qquad p\cdot w=(c+d-a-b)/4.
\]
The angle is nonparallel, so solving this two-by-two linear system fixes the new midpoint. Enumerate the 36 \(S\)-assignments for each of the two ordinary \(S\)-pairs. One sign fails the end-direction guard; the other leaves two midpoint candidates each. For the four combinations compare the four cross squares of each successive \(T\)-pair to those of the first, allowing every permutation. None passes even these interval-overlap tests.

## Two \(T\)-pairs

The three ordinary \(S\)-pairs use either at least two of the five surviving factor types or one common type. In the former case test all ten pairs of distinct factors in \(t,v\). They are coprime and no rational projection box passes both equalities with \(h>\pi/3\).

If all three ordinary \(S\)-pairs use one factor, their angles coincide. Their graph has maximum degree two; it cannot have a triangle because the shared angle is strictly above \(\pi/3\). Thus it is a path with common step \(\theta\in(\pi/3,\pi/2)\). Along the path the axes are \(0,\theta,2\theta,3\theta\bmod\pi\). Both two-step chords now have shorter angle \(\pi-2\theta<\pi/3\), so cannot be special. The special pair is again the path ends, with empty arc \(h=3\theta-\pi\in(\pi/3,\pi/2)\); the other arc contains both interior axes. This gives the six final phase systems
\[
J_C=\pm(J^3-3J).
\]
None has a physical box. All possible numbers of \(T\)-pairs have therefore been excluded.

## Exact replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The three rational substitutions clear only powers of \(1+t^2,1+v^2\). For each paired system the checker obtains nonzero resultants in both variables, isolates all candidate roots using exact rational endpoints, and takes the Cartesian product of the two lists. The cap \(577351/10^6>1/\sqrt3\) covers the physical interval; factors at zero or \(1/\sqrt3\), when encountered, are omitted explicitly. Directed interval evaluations of both equations and the strict cosine bounds only discard impossible boxes. The optional square roots in midpoint recovery have outward rational bounds from integer square roots. The receipt records all 22 paired systems, the one residual coordinate box and the exact completion failure. No numerical root isolation or general host census is used.
