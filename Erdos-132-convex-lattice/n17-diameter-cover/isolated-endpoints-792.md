# Isolated-chord seam charge from the number of used endpoints

Keep the hypotheses and notation of [batch 791](isolated-seam-minimum-791.md) in the 17-point Erdős #132 residual: diameter 1, second-largest distance \(d\), minimum distance \(s\), exactly one nontrivial diameter tree on \(m+1\) vertices, \(7\le m\le10\), and at least one isolated \(d\)-chord. Let \(p,q\) be the numbers of **used** isolated endpoints in the two interbank gaps, counting no unused hull vertices. Write \(Q,H,A,B,\beta_s\) as in batch 791 and \(\sigma=2\arcsin(s/(2d))\).

**Theorem.** Every such configuration satisfies
\[
       AQ+BH+2\beta_s+(p+q-2)\sigma<\pi.
\]
Locally, two disjoint isolated \(d\)-chords have lifted angular separation at least \(2\sigma=4\arcsin(s/(2d))\). This is strictly larger than the previous disjoint charge \(2\arctan(s/d)\) because \(\arctan x<x<2\arcsin(x/2)\) for \(0<x\le1\).

## The stronger disjoint charge

The two chords cross by the strict double-normal argument of [batch 785](isolated-d-chord-seam-785.md). Put their crossing at the origin and write the endpoints as \(-au,(d-a)u\) and \(-bv,(d-b)v\), where \(u,v\) are unit vectors, relabeling so \(0<b\le a<d\). Write \(\delta\in(0,\pi)\) for their lifted angular separation, \(\theta=\delta/2\), \(r=a-b\), and \(x=a+b-d\).

Since the four endpoints are isolated, every pair among them has distance at most \(d\), never the diameter 1. In particular the crossed pair from \(-au\) to \((d-b)v\) has squared length
\[
 a^2+(d-b)^2+2a(d-b)\cos\delta
   =(d+r)^2\cos^2\theta+x^2\sin^2\theta\le d^2 .
\]
Hence \(r\cos\theta\le d(1-\cos\theta)\). The squared lengths of the two same-role pairs are \(r^2+4ab\sin^2\theta\) and \(r^2+4(d-a)(d-b)\sin^2\theta\), so their minimum is at most \(d^2\sin^2\theta+r^2\cos^2\theta\). Indeed the smaller of the products \(ab,(d-a)(d-b)\) is at most \((d^2-r^2)/4\), because the two sums of their factors are \(a+b\) and \(2d-a-b\). Therefore
\[
 s^2\le d^2\sin^2\theta+r^2\cos^2\theta
     \le d^2\bigl[\sin^2\theta+(1-\cos\theta)^2\bigr]
     =4d^2\sin^2(\theta/2).
\]
This proves the claimed local charge using the second-distance cap as well as the earlier crossing fact. The incident charge \(\sigma\) and the seam interval of length \(\pi-T-2\beta_s\) are unchanged from batch 791.

## From chords to endpoints

In counterclockwise hull order number only the used vertices within either gap. Write the chords as \(L_iR_j\), with \(L\) in the first gap and \(R\) in the second. As in batch 785 the chord index pairs form a monotone list under lexicographic order: both coordinates are weakly increasing. This is also the lifted angular order. To verify this, orient all vectors from \(L\) to \(R\) (or reverse all vectors together, which does not change pairwise determinants). For two disjoint chords in their monotone order, \(L_{i'}\) is strictly to the right of the first directed chord \(L_iR_j\), and \(R_{j'}\) is strictly to its left, by the cyclic order \(L_i,L_{i'},R_j,R_{j'}\). Hence the determinant of the first direction and the second direction is positive. If the chords share the initial endpoint, positivity follows from the orientation of the convex triangle \(L_i,R_j,R_{j'}\). If they share the terminal endpoint, it follows from the triangle \(L_i,L_{i'},R_j\): writing \(u=R_j-L_i\), the determinant \([u,R_j-L_{i'}]=[L_{i'}-L_i,u]\) is positive. All lifted directions lie in the interval of length \(<\pi\) from the previous seam argument; positive determinant thus means increasing angle.

Every step in the list increments at least one index, and any increased coordinate increments by exactly one: otherwise a used intermediate index would have to occur between the supposedly consecutive chords. A disjoint step increments both, and an incident step one. Thus the accumulated angular charge is \(((p-1)+(q-1))\sigma\). Comparing to the seam interval and using \(T>AQ+BH\) proves the result.

The same ordering shows that the isolated-chord graph is a forest. A step with one index increase adds one new endpoint to the current component; a step with two increases separates all earlier endpoints from all later endpoints and starts a new component. In particular, if the graph has \(c\) components and \(\ell\) edges, then the previous count \(J\) equals \(c-1\) and \(\ell=p+q-c\).

## An illustrative strict improvement

For the ten-edge tree with two disjoint isolated chords, take \(d=189/200=0.945\), \(s=253/1000=0.253\). Here \(\beta_s=\arccos(d-s^2/d)\). The batch 791 left side is approximately \(3.13115\), below \(\pi\), while the new left side is approximately \(3.14503\), above it. These inequalities can also use the following rational angle brackets (all in radians):
\[
\begin{array}{c|cc}
 &\text{lower}&\text{upper}\\
\arccos((1+d)/2)&.2350&.2351\\
\arccos d&.3332&.3333\\
\beta_s&.5006&.5007\\
\arctan(s/d)&.2615&.2616\\
\arcsin(s/(2d))&.1342&.1343
\end{array}
\]
Substitution gives the old left side \(<3.1316<223/71\) and the new one \(>3.1444>22/7\). The brackets follow by alternating Taylor bounds through degree 8 for cosine and degree 9 for sine at the displayed rational endpoints, and degree 13 for arctangent at \(s/d\). This is an exclusion of a parameter pair formerly admitted by these bounds, not a claim that the pair was geometrically realized.
