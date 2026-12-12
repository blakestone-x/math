# Square with two oblique diameter singletons: a two-label anchor band is impossible

**Theorem.** In the 17-point Erdős–Pach setting, suppose the diameter graph is exactly four disjoint edges with midpoint partition \(2+1+1\), and the four endpoints at the paired midpoint form a square. Then, in a counterexample, both singleton diameters must be oblique relative to the square, and the distances from their four endpoints to the square must determine **exactly three near and three far squared labels**. Here near means \(<4\) and far means \(>4\) after normalizing the square to \((\pm1,\pm1)\), whose squared diameter is 8. The all-oblique \(3+3\) residue is not claimed to be empty.

The [side-parallel result](../two-one-one-square-one-side-parallel-complete/README.md) already excludes a side-parallel singleton, so only the oblique case is addressed here. A counterexample has at most eight total squared levels, because its \(136-4=132\) nondiameter pairs must give at least 18 realizations of every nondiameter level. The side and diameter levels 4 and 8 leave room for at most six near/far levels.

## 1. Reduce a band of size at most two to two congruent axial–nonaxial diameters

We use the prior note's square-ear geometry: every diameter endpoint is extreme; a singleton endpoint is in some square ear (e.g. the east ear \(x>1,|y|<1\)); each singleton connects opposite ears. Write \(X>1\) for the major coordinate and \(Y\in[0,1)\) for the unsigned minor. The near and far square distances are respectively
\[
 (X-1)^2+(1\pm Y)^2,\qquad (X+1)^2+(1\pm Y)^2.
\]
They are in the strict near and far bands because the farthest square distance is \(<8\), the near maximum is smaller than it by \(4X>4\), and the far minimum exceeds 4. The two bands have the same pair gap \(4Y\), with a singleton value when \(Y=0\).

A one-label band makes every endpoint axial, contradicting oblique diameters. If a band has exactly two labels, every nonaxial endpoint uses that same full pair. Thus all nonaxial endpoints have the same \(X,Y\), since the gap determines \(Y\) and the mean determines \(X>1\). A diameter with two such nonaxial endpoints would either be side-parallel (equal signed minors) or have midpoint zero (opposite signed minors). Two axial endpoints are side-parallel too. Therefore each of our two singletons has exactly one axial and one nonaxial endpoint, and both axial majors equal \(A=\sqrt{8-Y^2}-X>1\). The axial singleton square distance in the fixed band is necessarily one of the two old values there.

The other band has exactly three labels: two from the nonaxial endpoints and one from the axial endpoints. Indeed a nonaxial endpoint cannot use both singleton labels of an axial endpoint: subtracting the two squared level equations gives either the same major and minor \(0\) or \(2\), or a minor magnitude equal to the axial major \(>1\), as in the prior note. Thus exactly seven levels are already used by square side/diameter and square-to-singleton distances, all pairwise distinct.

## 2. The two opposite-ear pairs cannot be the same

If the two diameters are in the same opposite-ear pair, their two axial endpoints must lie in opposite ears (otherwise they coincide). In coordinates with this ear direction horizontal, they are \((A,0),(-A,0)\). Hence \(A\le r=\sqrt2\) by their cross-distance. If the two remaining nonaxial endpoints have opposite signed minors, then their cross-distance gives \(\sqrt{X^2+Y^2}\le r\); but
\[
 (A+X)^2+Y^2 < (A+\sqrt{X^2+Y^2})^2\le8,
\]
contradicting their singleton diameter equations. If the nonaxial endpoints instead have the same signed minor, their cross-distance gives \(X\le r\) as well. Put \(S=A+X=\sqrt{8-Y^2}=2r-\delta\), where \(\delta=Y^2/(2r+\sqrt{8-Y^2})<Y^2/5\). Since \(A,X\le r\), \(|A-X|\le\delta\). Equality of the axial label and one nonaxial label in the fixed band \(b=\pm1\) (near \(b=-1\)) would imply
\[
 (A-X)(S+2b)=Y^2+2qY
\]
for \(q=\pm1\). The left side has magnitude \(<5\delta<Y^2<Y\), while the right side has magnitude at least \(2Y-Y^2>Y\); impossible.

Thus the two singleton diameters use different ear directions. Up to square symmetries their endpoints are
\[
 (A,0),\ (-X,h_1Y),\quad (0,A),\ (h_2Y,-X),\qquad h_1,h_2\in\{\pm1\}.
\]
Exchanging coordinates exchanges \(h_1,h_2\) up to relabeling the two edges, so keep the three unordered sign pairs.

## 3. Exact one-parameter sign and palette replay

Parameterize \(S^2+Y^2=8,\ S>0,\ 0<Y<1\) by \(z=Y/(2r+S)\). Necessarily \(0<z<1/5\), since \(2r+\sqrt7>5\). In \(K(z)\) for \(K=\mathbb Q(\sqrt2)\) use
\[
 S=\frac{2r(1-z^2)}{1+z^2},\quad
 Y=\frac{4rz}{1+z^2},\quad
 A=\frac{S+D}{2},\quad X=\frac{S-D}{2},\quad
 D=\frac{Y(Y+2q)}{S+2b}.
\]
The last equation is exactly the fixed-band label equality just derived. All denominators in this presentation are nonzero for every admissible \(z\), since \(S>\sqrt7>2\). The 12 sign profiles are the two choices of \(b\), two choices of \(q\), and three unordered sign pairs \((h_1,h_2)\). The seven old levels consist of 4, 8, the four nonaxial square-distance levels, and the axial label in its other band. The four squared distances across these two diameter edges are
\[
 2A^2,\quad (A-h_2Y)^2+X^2,\quad (A-h_1Y)^2+X^2,\quad
 (X+h_1Y)^2+(X+h_2Y)^2.
\]

For every sign profile, the checker finds at least two distinct cross expressions \(C_0,C_1\) in the rational-function field that are not any of the old levels. In a physical configuration the seven old levels are distinct. Hence a palette of at most eight forces \(C_0=C_1\) or one of \(C_0,C_1\) to equal some old level. Factor the nonzero numerators of the 15 indicated comparisons over \(K\), discarding the factor \(z\), and deduplicate monic factors within the profile. This gives 162 factor/profile instances. None of these comparisons is a rational-function identity by the choice of \(C_0,C_1\).

For an irreducible factor \(p\), reduce the seven old and four crossing expressions to \(K[z]/(p)\) by polynomial inverses of their denominators modulo \(p\). A denominator divisible by \(p\) cannot vanish at a genuine admissible point, so such factors have no admissible interpretation. For every other factor, equality of residues is **equivalent** to equality at any real root of \(p\) with the intended real embedding \(r=\sqrt2>0\), because evaluation gives an injective field map. Thus a reduced palette of size \(>8\) is impossible. Of 86 factor/profile instances passing that filter, 78 have an inadmissible identity: an old label collapses, or a cross-distance is zero or the diameter. The four stipulated diameter edges are already accounted for, so a cross-distance realizing the diameter is forbidden.

The final eight instances are rejected by exact interval subdivision on \([0,1/5]\), simultaneously enforcing \(p(z)=0,\ Y<1,\ A>1,\ X>1\) and each of the old nonbase and crossing squared distances strictly below 8. A guard rational function has the sign of the product of its numerator and denominator where defined. On a closed interval, a polynomial of degree \(d\) is expanded in the Bernstein basis after an affine substitution to \([0,1]\). For monomial coefficients \(a_j\) after that substitution, the coefficients are \(\sum_{j=0}^i a_j \binom{i}{j}/\binom{d}{j}\). Their common strict sign certifies the corresponding sign everywhere. Sign on \(K\) is decided exactly from \(a+b\sqrt2\), comparing \(a^2\) and \(2b^2\) if their signs oppose. Each subdivided box is rejected either by a nonzero sign for \(p\) or by a strictly negative necessary guard; the replay returns no surviving box before the preset depth 12. All operators here are exact over \(K\), not floating-point root approximations. The only SymPy algebraic-field constructor is the single fixed \(K=\mathbb Q(\sqrt2)\); actual variable-factor quotient arithmetic uses explicit remainders and inverses, not a reused symbolic or algebraic constructor.

This excludes a two-level band, and together with the preceding exclusions leaves exactly \(3+3\) near/far labels for the all-oblique square. To replay, run the companion Python 3 script with SymPy 1.14 and compare its per-profile and aggregate output. This does not enumerate full 17-point extensions.
