# The (3,3) Φ10 periodic support chart is impossible at N17

## Scope

This closes only the **periodic chart** left by the [(3,3) finite reduction](../forest-seven-edge-three-plus-three-finite/README.md), not its 1,654 finite-core charts. The ambient Erdős–Pach #132 residual has 17 points, at most eight distance values, and a subcubic diameter forest with \(m\le10\). The chart is the seven-edge connected support of staircase word \(\mathrm{LRRLLR}\) with exceptional gap \(\beta\) at zero-based indices \((0,2,4)\), and
\[
\eta=e^{i\pi/5},\quad z=e^{i\alpha},\quad w=\eta z^{-1}=e^{i\beta},
\qquad 0<\alpha<\pi/5,\quad z^2\ne\eta.
\]
The last inequality excludes equal gaps. The eight endpoints of the selected unit tree are strict convex-hull vertices and no three are collinear. At most three of the nine exterior points can have a unit distance to one of the anchors, because each such point uses a different diameter edge outside the selected tree. Thus at least six points outside the tree must have only nonunit distances to the anchors.

## Low-degree guards in the true coefficient quotient

Work over \(K=\mathbb Q(\eta)\) with \(\eta^4-\eta^3+\eta^2-\eta+1=0\). The checker uses a fresh algebraic generator with an explicit monic integral defining polynomial and asserts its modulus, as well as the representation of \(\eta\); this is not a reused symbolic algebraic-field constructor. Write \(A=2P\) and \(B=2\overline P\) for an anchor represented in doubled complex coordinates. The 4-times-squared distance of \((A,B)\) and \((A',B')\) is \((A-A')(B-B')\).

In this chart the unit prefixes alternate \(\eta^j\) at even indices and \(\eta^{j+1}/z\) at odd indices. Hence every anchor \(A\) has Laurent exponents in \([-1,0]\) and every \(B\) in \([0,1]\). The symbolic palette has eight distinct labels, including unit; analytically this remains true unless one of their pairwise differences (including zero) vanishes. Those differences are all included below.

Take the same triple of anchors \((1,2,3)\) as in the published finite reduction. With \(T=2X,S=2\bar X\) as unknown coordinates and assigned radii \(l_i\) measured in four times squared distance, subtract the first metric equation from the other two:
\[
(B_0-B_i)T+(A_0-A_i)S=l_i-l_0-A_iB_i+A_0B_0,\qquad i=1,2.
\]
If \(\delta\) is this determinant and the two Cramer numerators are \(Y,Z\), a necessary first-radius equation is
\[
G=(Y-A_0\delta)(Z-B_0\delta)-l_0\delta^2=0 .
\]
Here \(\delta\) has exponents in \([-1,1]\). The two Cramer numerators lie in \([-2,1]\) and \([-1,2]\) respectively, so \(G\) has exponents in \([-3,3]\). A nonzero guard becomes an ordinary polynomial of degree at most six after multiplication by a Laurent unit. All actual phases have \(z\ne0\).

If the phase has no palette collision, every radius to every exterior point without unit contact belongs to the seven observed nonunit labels. There are \(7^3=343\) ordered triples of assigned radii. For 341 triples the guard \(G\) is nonzero, witnessed by evaluation at the same modular sample \((p,\eta,z)=(101,6,18)\). The two remaining recipes have guard identically zero, and the checker verifies directly by polynomial identities that one gives an anchor identically. The other supplies at most one exterior point at any nondegenerate phase. Since each of the six required exterior points needs a **different** recipe (the support triple is noncollinear), at least five guarded recipes have \(G=0\). Factor each nonzero guard in \(K[z]\), counting an irreducible factor once per recipe. At a common algebraic phase such a factor must occur in at least five recipes, with recipe multiplicity across different triples counted even for identical guard polynomials.

The exact factor checker reconstructs each factorization, verifies 292 distinct irreducible factors and 825 incidences, and retains 24 factors occurring at least five times. It unions these with every nonconstant factor of all 36 formal palette or zero differences (21 factors), and of the actual Laurent determinant (two factors). There are 25 factors in the union. This separately covers all palette collisions and all potential zeros of the recipe determinant; the latter cannot in fact be physical because the anchors are strict hull vertices. No extra denominator beyond \(z\) enters the Laurent expressions.

## Exact physical-root filter

For any retained monic irreducible \(f\), form the conjugate reciprocal \(f^*(z)\) by \(\eta\mapsto\eta^{-1}\), \(z\mapsto z^{-1}\), clearing the reversed power of \(z\), and make it monic. At a unit root of \(f\), this polynomial also vanishes, so irreducibility implies \(f=f^*\). Six factors fail this test. Two factors force the angular endpoints \(z=1,\eta\); one more forces \(z^2=\eta\), forbidden because the two gaps are distinct.

For the other sixteen factors make the exact Cayley substitution
\[
s=\eta-\eta^{-1},\qquad z=\frac{1+su}{1-su},\qquad
0<u<\frac{1}{2+\eta+\eta^{-1}}.
\]
Indeed \(su=i\tan(\alpha/2)\); at \(\alpha=\pi/5\) the upper endpoint is \(\tan(\pi/10)/(2\sin(\pi/5))=1/(2+\eta+\eta^{-1})\). Multiply the substituted polynomial by \((1-su)^{\deg f}\), and intersect the real and scaled imaginary parts by a polynomial gcd. The coefficients of both parts are in the real subfield \(\mathbb Q(H)\), \(H=\eta+\eta^{-1}=(1+\sqrt5)/2\). The checker takes Sturm variations at the exact endpoints; for each \(A+BH\), the sign is the sign of \((2A+B)+B\sqrt5\), using only rational comparison of signs and squares. The endpoint polynomial values are nonzero after the endpoint factors have been treated separately.

This leaves exactly two irreducible quadratic factors with one interior root each, neither belonging to the palette or determinant collision sets:
\[
\begin{aligned}
f_1(z)&=z^2-\frac{4\eta^3+2\eta^2+2\eta+4}{5}z+\eta^3,\\
f_2(z)&=z^2+\frac{6\eta^3-2\eta^2-2\eta-4}{5}z+\eta^{-1}.
\end{aligned}
\]
For reproducibility their monic Cayley gcds are \(u^2-(2+10H)u/19+(9H-2)/95\) and \(u^2+(10-6H)u+(11H-18)/5\), respectively. In either remaining phase all eight core labels are present.

## Exact completion of both phases

Write \(f=z^2+Bz+C\). We use the explicit quadratic tower \(K[z]/(f)\) for each factor. For an independent irreducibility check, at the simple root \(\eta=42\) of the defining quartic modulo 131, the two discriminants \(B^2-4C\) are respectively 47 and 122, both nonzero nonsquares. Hensel lifting gives an embedding of \(K\) into \(\mathbb Q_{131}\); if the discriminant were a square in \(K\), its square root would be a \(131\)-adic unit and have a square residue. So the quadratic tower is a field. Every complex embedding corresponding to a physical phase uses the same abstract anchor geometry and assigned radius equations.

The checker computes the anchor coordinates and all observed widths exactly in this tower using the quadratic multiplication rule and \(z^{-1}=(-B-z)/C\), whose product with \(z\) is verified. It then tests the following two residue maps:
 
| Factor | \((p,\eta_0,z_0)\) | Anchor triple | Linear determinant | Nonunit four-times-squared residue labels | Surviving exterior recipes |
|---|---|---|---:|---|---:|
| \(f_1\) | \((101,6,11)\) | \((0,1,2)\) | 79 | 17, 36, 44, 54, 75, 83, 86 | 1 |
| \(f_2\) | \((101,6,48)\) | \((0,1,2)\) | 58 | 6, 17, 26, 60, 73, 81, 83 | 1 |

The relevant quartic and quadratic equations, nonzero reciprocal denominators, all rational denominators of reduced coefficients, pairwise distinct observed and zero residues, and each triple determinant are checked. Thus every allowed physical point gives one of the 343 exact radius recipes on the chosen triple and reduces to a point satisfying that recipe and having known nonunit radii to all eight anchors. There is exactly one surviving recipe in either completion; no assertion of injectivity of arbitrary real point residues is needed because a fixed recipe itself gives a unique point. This is incompatible with six distinct required outside points. The periodic chart is therefore excluded.

## Replay

Run `python verify.py` with Python 3.12 and SymPy 1.14. All polynomial factorizations and their reconstruction, real signs, and completions are exact. Results for the other (3,3) finite-core charts are not part of this packet.
