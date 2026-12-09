# All-oblique 3+3 square: both singleton diameters are axial–nonaxial with one common nonaxial shape

**Theorem.** In the square \(2+1+1\) midpoint residue of the 17-point Erdős–Pach question, the preceding reductions leave both singleton diameters oblique and square-anchor labels \(3+3\). If a counterexample remains there, both singleton diameters consist of one axial and one nonaxial endpoint, and the two nonaxial endpoints have the **same** major and unsigned minor. No configuration with two distinct nonaxial shapes and at least one axial endpoint survives the exact 72 + 162 template calculation below. This does not decide the same-shape axial–nonaxial branch.

The [all-nonaxial exclusion](../two-one-one-square-all-nonaxial-exclusion/README.md) requires at least one axial endpoint. Each oblique edge has at least one nonaxial endpoint; two axial endpoints in opposite ears would form a side-parallel edge. Thus there are one or two axial endpoints, and if exactly one, the other diameter has two nonaxial endpoints of distinct shapes (otherwise it would be parallel or centered at the square center). With two axial endpoints, one is in each pair. The [shape normal form](../two-one-one-square-all-nonaxial-exclusion/shape-normal-form.md) shows that any two distinct nonaxial shapes are of minors \(0<a<b<1\), with majors
\[
 X_a=b(2+\epsilon b)/(2a),\qquad X_b=X_a-\epsilon a,\qquad \epsilon\in\{\pm1\}.
\]
Also both complete anchor bands already come from these two shapes and have three levels apiece. An axial endpoint therefore must reuse one level in each band.

## Exact polynomial reduction

As in the all-nonaxial exclusion, put \(L=2a\), and use scaled majors \(A=L X_a=b(2+\epsilon b)\), \(B=L X_b=A-2\epsilon a^2\), scaled minors \(Y_1=L a,Y_2=L b\), and square vertices \((\pm L,\pm L)\). From the two shapes calculate the three distinct scaled near lengths \(n\) and the three distinct scaled far lengths \(f\) (these are squared lengths). A candidate axial endpoint's length pair must be one of the nine choices \((n,f)\); its signed ear is irrelevant to this check. Its scaled major must be \(W=(f-n)/(4L)\), which is a polynomial here (the code uses exact division). The axial square-distance equation is
\[
 G=(W-L)^2+L^2-n=0.
\]
If its mate uses shape \((M,Y)\in\{(A,Y_1),(B,Y_2)\}\), the required diameter equation is
\[
 D=(W+M)^2+Y^2-8L^2=0.
\]

**One axial endpoint.** The edge without it is mixed-shape and gives a third equation \(F=(A+B)^2+(Y_1-\eta Y_2)^2-8L^2=0\), for \(\eta=\pm1\). Project \(F=G=0\) and \(F=D=0\) by resultants in \(b\), and intersect their sets of monic factors in \(a\). This covers \(2\cdot2\cdot2\cdot9=72\) template choices (shape type, mixed-edge minor sign, axial-mate shape, axial labels). In each block of 18, 13 have no remaining factor and the others have two or three. In addition to the discarded \(a=0\), the only candidate polynomials are \(a\pm2\) and \(a^3\pm2a^2-3a\mp2\). The two linear factors have no root in \((0,1)\). The cubic \(a^3+2a^2-3a-2\) is negative throughout \([0,1]\), since \(a^3\le a,\ a^2\le a\). Only \(p=a^3-2a^2-3a+2\) can remain. For each of its two surviving template instances, compute the monic joint gcd of \(F,G,D\) after specializing in \(\mathbb Q[a]/(p)\). It is \(b+\epsilon(2+a-a^2)\); hence \(b\) is negative for \(\epsilon=1\) and \(>2\) for \(\epsilon=-1\). Neither satisfies \(a<b<1\). The checker gives the stated factor set and linear joint gcd using rational polynomials, and uses fresh Dummy field generators with checked moduli for the two quotient lifts.

**Two axial endpoints with distinct nonaxial mate shapes.** Choose one of nine label pairs for the axial mate of each shape, and independently the shape type sign (162 choices). The two \(G,D\) equation pairs generate respective resultants in \(b\); intersect their sets of candidate \(a\) factors. In each block of 81, 47 have none, 24 one, and 10 two. The only remaining factors are \(a\pm2,\ a^2-8\), none physical. This case needs no lift or cross-pair palette check.

All equations in this note are necessary for the actual diameters and square-anchor labels, which is sufficient for exclusion. No orientation of the mixed edge or axial ear counterpart beyond its relative minor sign enters these necessary equations. A common root necessarily zeros the appropriate projected resultant; if a resultant were identically zero, that single equation would provide no filtering information. The companion checker handles this conservatively and asserts no unresolved template. It runs on Python 3 / SymPy 1.14 with no floating-point arithmetic. The only square residue now consists of two congruent axial–nonaxial singletons with the same nonaxial shape.
