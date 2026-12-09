# Five or six turn deficits on a diameter seven-cycle require a large angle

**Proposition.** If a planar set with at most eight distances contains a diameter seven-cycle with at least five distinct turn deficits, its largest deficit is strictly greater than \(\pi/5\). This holds already on the seven trunk points and imposes no size, degree, or multiplicity condition on the ambient set.

Normalize the diameter to one, and use the [canonical star order](diameter-odd-trunk-two-deficits.md#traversal-and-total-deficit). The ordinary convex boundary sides have squared lengths
\[
 S_a=2-2\cos a
\]
for the distinct turn deficits \(a\), all in \((0,\pi/3)\). The three-edge chords along the star traversal are exactly the chords of convex offset two (since \(3\cdot3\equiv2\bmod7\)). For consecutive deficits \(a,b\) their squares are
\[
 F(a,b)=3-2\cos a-2\cos b+2\cos(a+b).
\]
The function is strictly decreasing in each argument on \((0,\pi/3)^2\), by
\[
 \frac{\partial F}{\partial a}=-4\sin(b/2)\cos(a+b/2)<0
\]
and symmetry. No such chord is a diameter, because adding a chord to the odd diameter cycle would create an even diameter cycle.

Suppose the maximum deficit \(M\) is at most \(\pi/5\). Put \(\ell_a=2\sin(a/2)=\sqrt{S_a}\). For \(0<M\le\pi/5\) one has
\[
 2\cos M-1\ge\ell_M,
\]
with equality only at \(\pi/5\): on writing \(s=\sin(M/2)\) this is \(1-4s^2\ge2s\), valid for \(0<s\le(\sqrt5-1)/4\). If \(a,b\) are distinct deficits, then strict monotonicity gives \(F(a,b)>F(M,M)=(2\cos M-1)^2\ge S_M\). Thus a chord from any adjacency of different types spends a nonunit distance **strictly above** all boundary sides, even at the exact threshold \(M=\pi/5\).

Let \(d\) be the number of distinct types. Construct the simple graph on those \(d\) types, joining two different types if they occur consecutively in the cyclic deficit word. The graph is connected because the word visits all types. Color each edge by \(F(a,b)\). Each color is a matching by strict monotonicity of \(F(a,\cdot)\); there are at most \(7-d\) colors, after reserving \(d\) sides and the diameter. The [offset-maxima bound](diameter-odd-trunk-offset-maxima.md) already gives \(d\le6\). For \(d=6\), a single matching cannot connect six vertices. For \(d=5\), at most two matchings give maximum degree two. A connected graph with maximum degree two is a path or cycle; a five-cycle cannot have alternating colors on all its edges. Thus the graph is a four-edge path. Each path edge is a bridge and must be traversed at least twice by the closed walk given by the cyclic deficit word. That requires at least eight transitions, but the word has length seven. A transition from a type to itself uses an additional step and cannot affect this contradiction.

Therefore \(M>\pi/5\). The same counting gives necessary comparisons in the high-angle regime. Let \(N\) and \(P\) be the second- and third-largest distinct deficits. With five types at least one nonloop graph edge has \(F(a,b)\le S_M\); otherwise the same path contradiction applies, so monotonicity gives \(F(M,N)\le S_M\). With six types, a connected graph needs at least five edges, whereas its one possible color above \(S_M\) can have at most three edges. Thus at least two distinct nonloop pairs satisfy \(F(a,b)\le S_M\); after the pair \(\{M,N\}\), the next coordinatewise largest possible pair is \(\{M,P\}\). Hence \(F(M,P)\le S_M\). These are necessary inequalities, not exclusions of the high-angle configurations.
