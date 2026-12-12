# A fourth-largest chord and an angular bound in the fifteen-hull isolated path

Use the physical indexing and longest-side descent of [803](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/altman-isolated-chords-803.md) and the normalized partial sums from [805](https://github.com/blakestone-x/math/blob/c6d06885ac795b33fe43a94983fe48a1e1929f59/Erdos-132-convex-lattice/n17-diameter-cover/isolated-path-algebraic-805.md). Scope: one ten-edge diameter tree, 15 strict hull vertices, and an isolated second-distance chord in a putative 17-point counterexample to Erdős #132. Write \(D>d=1>t\) for the three largest distances and \(u,v\in(0,\pi/3)\) for the alternating supplementary turns. The two-step chords are \(8,9\) inside the internal cap described below and \(1,0\), not one of the three isolated second-distance chords in 803; both are strictly shorter than \(d\). As their lengths are \(2\sin(u/2),2\sin(v/2)\), this gives \(0<u,v<\pi/3\) and \(p=u+v\in(0,2\pi/3)\).

**A length-order theorem.** The endpoint chord \(C=|P_0P_5|\) is the fourth-largest distance for every such shape, with or without other chain-length collisions. Indeed physical sites 7 through 14 and then 0 make a convex nine-vertex cap whose separating side \(7,0\) has maximum \(d\) and is an isolated chord. Each pair in the seven internal sites 8 through 14 is strictly shorter than \(d\): it is disjoint from and does not cross the side of maximum length, and disjoint tied diameters of a convex polygon must cross. The subcap on 8 through 14 therefore has maximum side \(8,14=P_2P_5\) of length \(t\). Its near-full diagonal \(9,14=P_0P_5\) has length \(C\le t\). If \(C<t\), the longest-side descent from [Altman (1963), Lemma 1](https://doi.org/10.1080/00029890.1963.11990057), reversing the orientation if necessary, gives five distinct distances at most \(C\): the span-five diagonal drops its index span by one, strictly decreasing in length, down to a side. The three additional lengths \(t,d,D\) exhaust the eight-label limit. Thus there is no length in \((C,t)\), and \(C\) ranks fourth from the top.

**Coordinates and strictness.** With \(z=e^{iu}\) and \(\rho=e^{ip}\), consecutive chain vectors are \(1,-z,\rho,-z\rho,\rho^2\). Set \(H=(1-z)/(1-\rho)\). The even sites \(P_{2j}=H-H\rho^j\) and the odd sites \(P_{2j+1}=H+(1-H)\rho^j\) are congruent rotations about \(H\), with respective radii \(r=\sin(u/2)/\sin(p/2)\), \(s=\sin(v/2)/\sin(p/2)\). Indeed \(H=r e^{-iv/2}\), \(1-H=s e^{iu/2}\). Thus for the two four-step chords \(A=|P_0P_4|,\ B=|P_1P_5|\),
\[
 A=2r\sin p,\qquad B=2s\sin p,\qquad
 C^2=r^2+s^2+2rs\cos(5p/2),\qquad t^2=r^2+s^2+2rs\cos(3p/2).
\]
Both \(A,B\) touch a diameter-isolated anchor, so \(\max(A,B)\le1\). But \(\max(r,s)\ge\sin(p/4)/\sin(p/2)=1/(2\cos(p/4))\). Hence \(\sin p\le\cos(p/4)\), which in \(0<p<2\pi/3\) gives \(p\le2\pi/5\): use the sine-difference formula or compare \(p\) with \(\pi/2-p/4\) and \(\pi/2+p/4\). Equality forces \(r=s\). In particular \(p<\pi/2\), and \(t^2-C^2=4rs\sin(2p)\sin(p/2)>0\). This proves the claimed strictness \(C<t\) without assuming seven distinct labels.

**The seven-distinct bound and collision alternatives.** If the seven chain labels are distinct then both \(A,B<t\), since they are neither \(d\) nor \(t\). Hence \(\max(A,B)<C\). Write \(R=\max(r,s)\) and \(q=\min(r,s)/R\le1\). Convexity of a quadratic gives
\[
 C^2/R^2=1+q^2+2q\cos(5p/2)
 \ \le\ \max\{1,4\cos^2(5p/4)\}.
\]
For \(2\pi/9\le p<\pi/2\), \(|5p/4-\pi/2|\le p\), so \(|\cos(5p/4)|\le\sin p\); also \(1<4\sin^2p\). It follows that \(C\le2R\sin p=\max(A,B)\), a contradiction. Therefore
\[
                            u+v<2\pi/9 .
\]
For unequal turns \(q<1\), strict convexity gives a strict upper bound by the maximum of the endpoint values. Consequently for **any** asymmetric shape with \(p\ge2\pi/9\), even allowing all palette collisions, \(\max(A,B)>C\) and hence \(\max(A,B)\in\{t,d\}\). Replacing the \(5p/2\) cosine with \(3p/2\) in the same argument, when \(2\pi/7\le p<\pi/2\) the inequality \(|3p/4-\pi/2|\le p\) gives \(t<2R\sin p\). Thus every asymmetric shape with \(p\ge2\pi/7\) must have \(\max(A,B)=d\). These tests alone do not exclude every uneven shape.
