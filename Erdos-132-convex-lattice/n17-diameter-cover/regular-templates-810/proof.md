# A six-vertex convex cap excludes both remaining equal-turn templates

**Result.** In a putative 17-point counterexample to Erdős #132 with 15 strict hull vertices, one ten-edge diameter tree, and an isolated second-distance chord, the forced five-edge chain cannot have equal turns. This is not an exclusion of unequal turns or a solution of #132.

## Common setup

[Batch 803](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md) numbers the hull vertices cyclically. The chain sites \(P_0,\dots,P_5\) have physical indices \(9,1,8,0,7,14\). Sites \(P_1,P_2,P_3,P_4\) are diameter-isolated, and chain edges have second-largest length \(d\), below diameter \(D\). There are at most eight length labels: nine would require at least \(8\cdot18+1>136\) pairs. [Batch 809](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/equal-turn-809/proof.md) leaves just two equal-turn templates: six consecutive star sites of a regular \(N\)-gon, \(N=7\) or \(9\). Orient and label the regular polygon so that \(P_j\) has residue \(j(N-1)/2\bmod N\). Let \(s_k\) denote its \(k\)-step chord, \(1\le k\le (N-1)/2\), so the \(s_k\) strictly increase and the largest is \(d\).

Put \(A=P_0\), \(B=P_5\), \(U=P_2\), \(V=P_3\). On the actual hull the order is
\[
 U,\ A,\ X_1,\ X_2,\ X_3,\ X_4,\ B,\ V
\]
consecutively, where the \(X_i\) have physical indices 10 through 13. Orient horizontal \(AB\) left to right, with the \(X_i\) above it (all other hull vertices are below it). They lie in the **open** triangle \(ABQ\), where \(Q\) is the intersection of the continued lines \(UA\) and \(VB\). Indeed these are hull support lines, and no third strict hull vertex can lie on either: a third collinear point makes one of the three nonextreme. In particular \(Q\) cannot be one of the \(X_i\); it would make \(A\) lie between \(U\) and \(Q\). Also none lies on \(AB\). The supporting halfplanes on the side of the opposite endpoint cut out precisely the triangle above \(AB\).

The successive radial residues \(U,A,B,V\) are \(6,0,1,2\) for \(N=7\), and \(8,0,2,3\) for \(N=9\). Thus both base angles of the enclosing triangle equal \(2\pi/7\) in the heptagon template and \(\pi/3\) in the nonagon template (the chord direction changes by half the sum of the two adjacent central angles). They do not exceed \(\pi/3\), so \(AQ=BQ\le AB\). The closed triangle has diameter \(AB\); a distance with an endpoint in its interior is strictly less than \(AB\). Consequently \(AB\) is the **unique diameter** of the strict convex hexagon \(A,X_1,X_2,X_3,X_4,B\). [Altman, “On a problem of P. Erdős” (1963), Lemma 2, p. 151](https://doi.org/10.1080/00029890.1963.11990057) gives at least \(h-1\) distances in an \(h\)-gon with a strictly longest side. Here this gives **at least four distinct lengths strictly below \(AB\)**. Equivalently use batch 803's Lemma 1 descent from its near-full diagonal.

## Heptagon

Normalize \(AB=s_1=1\); the four known lengths are \(1,s_2,s_3=d,D\). Along with the four subunit lengths these consume the eight-label budget. There is no label in \((1,s_2)\). Write \(A=(0,0)\), \(B=(1,0)\), \(c=\cos(2\pi/7)>1/2\), \(w=\sin(2\pi/7)>0\). Then
\[
 U=(-c,-w),\quad V=(1+c,-w),\quad Q=(1/2,w/(2c)).
\]
For any \(X=(x,y)\) in the open triangle, \(x,y>0\), so \(|UX|^2=1+2(cx+wy)+x^2+y^2>1\). On the other hand
\[
 |UA|=1,\quad |UB|=\sqrt{2+2c}=s_2,\quad |UQ|=1+\frac1{2c}=s_2 .
\]
For the last equality put \(z=2c\); \(z^3+z^2-2z-1=0\) follows from the symmetric sum of seventh roots of unity, and \((1+1/z)^2-(2+z)=-(z^3+z^2-2z-1)/z^2=0\). Positivity gives the unsquared equality. The positive barycentric weight of \(A\) in \(X\) gives \(|UX|<s_2\) by convexity of the norm. This forbidden length excludes the heptagon.

## Nonagon

Here \(AB=s_2\). The five already known lengths are \(s_1,s_2,s_3,s_4=d,D\), with all four circular steps represented among the six anchor sites. Of the four distinct cap distances below \(s_2\), at most one is in this known list, namely \(s_1\). This consumes the entire eight-label budget. In particular the **only** labels above \(s_2\) and below \(D\) are \(s_3,d\).

Let \(R=P_1\) and \(L=P_4\). Their residues are \(4\) and \(7=-2\bmod9\). In the base coordinate frame \(A=(0,0)\), \(B=(b,0)\), \(b=s_2\),
\[
 L=(-b\cos(4\pi/9),-b\sin(4\pi/9)),\qquad
 R=(b+b\cos(4\pi/9),-b\sin(4\pi/9)).
\]
Indeed the directed equal two-step chords from residue \(-2\) to 0, 0 to 2 and 2 to 4 turn clockwise by \(4\pi/9<\pi/2\). For \(0<x<b,\ y>0\), both \(|LX|>|LA|=b\) and \(|RX|>|RB|=b\) by the coordinate differences. Both are below \(D\) since \(L,R\) are diameter-isolated. Thus each \(X_i\) gives a pair \((|LX_i|,|RX_i|)\in\{s_3,d\}^2\). Each fixed ordered pair of radii gives at most one point above \(AB\): subtraction of squared distances fixes \(x\), then distance to \(L\) fixes the positive value \(y-L_y\). The four distinct \(X_i\) must therefore realize all four pairs. But the two equal-radius pairs put two distinct \(X_i\) on the perpendicular bisector \(x=b/2\). The lower of these lies in the triangle formed by \(A,B\) and the upper one, so cannot be a strict hull vertex. This excludes the nonagon.

No ambient point census or seven-distance-set classification is used. The exact companion checks indexing, chord labels, rational angle ranges, the heptagon identity, and the palette counts. The convexity and circle-intersection arguments above are analytic.

[Independent nonagon interval certificate](nonagon-interval-audit.md).

[Exact cap geometry and palette checker](verify.py) · [Replay](replay.txt).
