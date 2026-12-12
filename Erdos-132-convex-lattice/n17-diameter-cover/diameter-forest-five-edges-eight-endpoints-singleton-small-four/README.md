# Singleton special support with a small and a four-label alternative

**Theorem.** Let eight distinct planar points have diameter one and diameter graph \(P_4+2K_2\). A *support* of a pair of matching edges is the set of nonunit squared labels among the four cross pairs. The special pair is the two outer edges of the \(P_4\). Suppose its support is a singleton and that the only two other supports are \(U,T\), where \(1\le |U|\le2\) and \(|T|=4\). No such geometry exists. For seven or eight endpoint distances this lies in the three-successively-introducing branch, not the earlier two-support cases. For example it excludes disjoint size profiles \((1,1,4)\) and \((1,2,4)\), with respectively seven and eight endpoint distances. Overlap among the supports is permitted. The proof uses no ambient frequency assumption and does not exclude other three-introducing profiles.

## 1. A fixed special arc and one angle per other support

In the [forest staircase direction order](../diameter-forest-staircase/README.md), let the two turning gaps of the \(P_4\) be \(\alpha,\beta\in(0,\pi/3)\), and set \(h=\alpha+\beta\). The two outer matching axes are adjacent in projective order, with no other axis on their \(h\)-arc. The three nonunit squares of the path are the two gap squares \(2-2\cos\alpha,2-2\cos\beta\) and the squared other cross chord. Being equal, they have a common value \(s\); the gaps are equal and the other cross chord gives \(s=(1-s)^2\). Its only solution in \((0,1)\) is \(s=(3-\sqrt5)/2\). Hence \(\alpha=\beta=\pi/5\) and \(h=2\pi/5\).

The [strict cross-square and determinant audit](../diameter-forest-five-edges-eight-endpoints-rank/README.md) makes every \(T\)-pair have the same shorter projective angle: distinct four-label determinant placements differ by a product of two nonzero label differences and the strictly negative cross sum minus three. We need the analogous property for the small support \(U\).

An ordinary singleton support consists of squared radius \(1/2\), with shorter angle \(\pi/2\). Indeed its determinant polynomial is \(2-4x\) and its angle numerator is zero. Thus the special singleton label \(s\) is not reused on an ordinary edge. For an ordinary two-label support \(\{x,y\}\), write the cross squares as \((a,b,c,d)=(|A-P|^2,|B-P|^2,|A-Q|^2,|B-Q|^2)\) and \(J=a+d-b-c\). The four possible types and necessary factors are:

| Type | Physical factor | \(\lvert J\rvert\) |
|---|---|---|
| \(x\) repeated three times | \(R_x=(1-x)^2-xy\) | \(\lvert x-y\rvert\) |
| \(y\) repeated three times | \(R_y=(1-y)^2-xy\) | \(\lvert x-y\rvert\) |
| two adjacent repeats | \(D=(x-y)^2-2(x+y)+2\) | \(0\) |
| two opposite repeats | \(O=x+y-1\) | \(2\lvert x-y\rvert\) |

The remaining affine determinant factors have strict sign in the open unit box. The checker verifies the determinant and cosine identities on all 14 arrays. Their four types are pairwise incompatible at fixed different labels: \(R_x-R_y=(x-y)(x+y-2)\), and \(D=R_x+R_y\). On \(O=0\), \(D=(x-y)^2\) and the triple factors reduce to \((1-x)(1-2x)\) and \(x(2x-1)\), none zero for distinct \(x,y\in(0,1)\). Hence every \(U\)-pair has the same type and shorter angle.

The two ordinary angles for \(U,T\) differ, since otherwise a direction with three ordinary neighbors would have three distinct axes at one fixed shorter distance on the projective circle. All four axes are distinct: the support points of a diameter direction determine its two endpoints.

## 2. Exact angle charts

Work in units of \(\pi\). The special axes are \(0,2/5\), so relabel the other axes as \(p,q\) with \(2/5<p<q<1\). The five ordinary pair differences in order \(01,02,12,13,23\) are \(p,q,q-p,p-2/5,q-2/5\). Assign each pair to \(U\) or \(T\) using both, and use the difference or its complement in 1 as its shorter angle. These are \(30\cdot32=960\) systems of exact rational linear equations in \(p,q\) and the two named angles. Reject inconsistent systems and retain only the open axis order and two different angles in \((0,1/2]\). Every consistent system is an isolated solution, and precisely four pass:

| \(15p,15q\) | \(15\,\angle U/\pi,15\,\angle T/\pi\) | \(U\)-pairs |
|---|---|---|
| \(7,14\) | \(1,7\) | \(02,13\) |
| \(7,14\) | \(7,1\) | \(01,12,23\) |
| \(9,12\) | \(3,6\) | \(02,12,13\) |
| \(9,12\) | \(6,3\) | \(01,23\) |

No \(U\)-angle is \(\pi/2\), so an ordinary \(U\) singleton and the two-adjacent-repeat case are impossible. In every row the \(U\)-edges together with the special pair connect all four dimers.

## 3. Endpoint reconstruction in a canonical cyclotomic quotient

For a fixed \(U\)-angle \(\theta\) write \(c=\cos\theta>0\), so the angle numerator has magnitude \(2c\). In an opposite-repeat type \(x+y=1\) and the unsigned numerator is \(2|x-y|\), giving the unordered labels \((1+c)/2,(1-c)/2\). In a triple-repeat type, name its repeated label \(x\). Then \(y=x\pm2c\) and \(R_x=0\) give \(x=1/(2\pm2c)\) with the same sign. Keep only different labels in \((0,1)\). The four rows give seven retained angle/type choices in all.

Let \(Z=e^{i\pi/15}\). All unit orientations and labels just listed belong to
\[
K=\mathbb Q[Z]/(Z^8+Z^7-Z^5-Z^4-Z^3+Z+1).
\]
The modulus is \(\Phi_{30}\); elements are canonical degree-at-most-seven rational remainders, and division uses polynomial inversion checked modulo this explicit modulus. Conjugation is the substitution \(Z\mapsto Z^{-1}\). Signs of real elements are checked in the correct embedding: if \(C=Z+Z^{-1}\), then \(C^4+C^3-4C^2-4C+1=0\), with \(C\) in \((19/10,2)\). The polynomial is strictly increasing on this interval. Isolate its root by an exact rational bracket and use the recurrence \(P_0=2,P_1=C,P_{j+1}=CP_j-P_{j-1}\) for \(P_j=Z^j+Z^{-j}\) to evaluate real signs with exact rational bounds. No decimal point coordinates or algebraic-number symbol sharing enters the test.

Normalize the first matching edge to endpoints \(0,1\). The other two points of the \(P_4\) are \(1-Z^3,1-Z^3+Z^6\), since its signed consecutive steps are \(1,-Z^3,Z^6\). The four dimer directions are \(1,Z^{15p},Z^{15q},Z^6\). Starting with the two located matching edges, walk along the \(U\)-edges to locate the other two. For known unit direction \(u\) and a new direction \(v\), enumerate all assignments \((a,b,c,d)\) of the retained \(U\)-type. These must satisfy \(b+c-a-d=2\operatorname{Re}(\bar u v)\). If \(z\) is the unknown midpoint displacement, its two projections are
\[
A=(a+c-b-d)/4,\qquad B=(c+d-a-b)/4 .
\]
The unique possibility is \(z=2(Av-Bu)/(\bar u v-u\bar v)\), with nonzero denominator because the axes are distinct. Check the assigned cross squares exactly and every already positioned ordinary cross pair against \((0,1)\). Every already positioned \(U\)-array must match one allowed assignment. All matched edges have unit length by construction.

Six of the seven runs give no positioned endpoint tuple. The remaining run (the \(U\)-angle \(\pi/15\), opposite-repeat type) gives one tuple. Its three \(T\)-arrays have respectively four, three, and four distinct labels, and yield two different sets. They cannot realize a common four-label support. Thus no run is admissible.

## Replay

Run `python3 verify.py | diff -u replay.txt -` with SymPy 1.14. The rational linear systems, cyclotomic remainder coefficient vectors, polynomial inverses, and radius comparisons are exact. The terminal receipt certifies only the stated three-support subclass.
