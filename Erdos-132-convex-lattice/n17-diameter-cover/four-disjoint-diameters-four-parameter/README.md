# Four disjoint diameters: a four-parameter bound for the endpoint geometry

**Proposition.** Consider eight labeled endpoints of four disjoint unit diameters in the plane, with all other pairwise distances strictly below one. Suppose their nonunit distances take six or seven different values. Modulo similarities, the semialgebraic family of such configurations has dimension at most four. The same bound then applies to the whole 17-point counterexample branch with exactly four diameter edges, by the [seven-distance endpoint bound](../diameter-forest-eight-endpoint-spectrum/README.md) and finite completion over fixed endpoints. No seven- or eight-distance geometry is claimed excluded.

This improves the nine degrees of freedom of the normalized generic unit matching. All label inequalities below involve **squared** lengths. The exact supplementary computation is a 15-profile factor audit for the determinant of a single pair of diameter segments.

## 1. A pair of diameter segments

For two unit segments \(AB\) and \(PQ\), put
\[
a=|A-P|^2,\quad b=|B-P|^2,\quad c=|A-Q|^2,\quad d=|B-Q|^2.
\]
All four values belong to \((0,1)\). Twice the Gram matrix of \(B-A,P-A,Q-A\) is
\[
G=\begin{pmatrix}
2&1+a-b&1+c-d\\
1+a-b&2a&a+c-1\\
1+c-d&a+c-1&2c
\end{pmatrix}.
\]
Let \(F=-\det(G)/2\). Planarity requires \(F=0\). Also \(J=a+d-b-c=-2(B-A)\cdot(Q-P)\), so \(|J|/2\) is the cosine of the shorter angle between the unoriented directions of the two segments.

The exact factor audit checks all 15 patterns of equalities on the ordered entries \((a,b,c,d)\); after relabeling the variables within each support it checks 75 assignments. For each assignment \(F\) has exactly one irreducible factor, up to scalar, that is not discarded by the strict-sign test. Here the discarded factors are affine of strict sign at every interior point of the unit box: all corner values have the same weak sign and at least one has strict sign, so every interior value is a strictly positive weighted combination of those corner values. Denote the retained monic factor by \(f\). In particular \(f=0\) is necessary, even if it has no feasible zero for some other reason.

The audit proves three properties.

1. **All labels present.** The variables on which \(f\) depends are exactly the labels used among the four cross pairs.
2. **Finite-fiber variable choice.** The leading coefficient of \(f\) as a polynomial in any one of its variables has strict sign for all other labels in \((0,1)\). It is therefore possible to solve for any such label with only finitely many outcomes once the others are fixed.
3. **Associated factors give equal unoriented angle.** When two assignments have the same monic factor as a polynomial in the same named labels, their two expressions for \(J^2\) agree modulo \(f\), so the two angles agree on the relation \(f=0\). Also, whenever \(J\) is not identically zero, at least one \(2\times2\) minor of the gradients of \(f,J\) is a nonzero polynomial. The two types with linear \(f\), up to relabeling, are \(x-1/2\) (all four radii equal and \(J=0\)) and \(x+y-1\) (with \(J=\pm2(x-y)\)).

The checker uses exact factorization over \(\mathbb Q\), affine evaluations at the box corners for each sign test, and exact polynomial division for the equality of the \(J^2\)'s. The monic factor group counts according to support sizes \(1,2,3,4\) are respectively \(1,4,6,3\).

## 2. Counting independent constraints on the label geometry

Fix one complete equality pattern of all nonunit distances. Let \(k\in\{6,7\}\) be the number of used nonunit squared labels. For each of the six unordered pairs of diameter segments, take its factor \(f\) and its variable support \(S\), a subset of at most four labels. The union of these six supports is all \(k\) labels, since every nonunit pair joins vertices on two different diameter segments.

Call a list of supports successively introducing if each has a label outside the union of all preceding ones. For a list of length \(r\), choose one introduced variable from each. Later chosen variables do not occur in earlier relations. Thus for the remaining \(k-r\) variables fixed, each equation in turn gives finitely many possibilities for its chosen variable, by property 2. Therefore any such list gives dimension at most \(k-r\).

There are at least two distinct supports, as \(k>4\); one can choose a two-element successively introducing list. This proves the target at \(k=6\). For \(k=7\), a three-element list likewise suffices. If none exists, the union of any two distinct supports must already be the full seven labels: order those two so the second introduces a label, and otherwise add a third introducing a label outside their union. Complements of distinct supports are then pairwise disjoint, each of size at least three. There are exactly two distinct supports \(S,T\).

If two factors on one support, say \(S\), are nonassociated, they are distinct irreducible rational polynomials. Their joint zero set on \(S\) has dimension at most \(|S|-2\) (two relatively prime polynomials have no common hypersurface component). Fixing those labels, the factor on \(T\) still gives finitely many values of any chosen variable from \(T\setminus S\), after the other private variables are fixed. This gives a total dimension at most \((|S|-2)+(7-|S|-1)=4\).

Otherwise there are exactly two factor types, one for each support. By property 3 the six shorter angles among the four projected diameter directions take at most two values. Distinct diameter segments have distinct projected directions: the direction of a unit diameter fixes its unique maximum and minimum support points. Four distinct directions cannot all have the same shorter angular distance, since a fixed position on the projective circle has at most two other positions at any one angular distance.

Write \(0<\alpha<\beta\le\pi/2\) for the resulting two values on the projective circle of circumference \(\pi\). The four cyclic gaps sum to \(\pi\). If one gap exceeds \(\pi/2\), the other three gaps have sum \(S<\pi/2\) and are strictly shorter than the distance \(S\) between their extreme endpoints. They must all equal \(\alpha\), forcing \(S=3\alpha=\beta\), while a two-gap distance is \(2\alpha\), a contradiction. Thus all four gaps are themselves \(\alpha\) or \(\beta\). Each diagonal angular distance is a sum of two consecutive gaps (choosing its shorter route), at least \(2\alpha>\alpha\), so equals \(\beta\). That route must consist of two \(\alpha\)'s, for a \(\beta\) summand gives a larger sum, hence \(\beta=2\alpha\). Combining with the four-gap sum gives a finite list of possible \(\alpha,\beta\).

At least one factor type consequently has a fixed nonzero shorter-angle cosine. On its support \(S\) the factor equation \(f=0\) combines with \(J=\pm2\cos(\text{angle})\) for finitely many constants. This is a nonconstant linear equation. The two polynomials have no common component even over \(\mathbb C\). In fact write \(f\) in rational linear coordinates with \(J\) as the first coordinate. If \(f\) vanishes on one hyperplane \(J=c\), all its coefficients, when expanded in the other coordinates, vanish at \(c\). If \(c\) is transcendental, all those coefficients are zero polynomials, impossible. Otherwise the minimal polynomial of \(c\) divides every coefficient, hence divides \(f\) when composed with \(J\). Irreducibility of \(f\) over \(\mathbb Q\) would make \(f\) a univariate polynomial in \(J\), contradicting the nonzero gradient minor. Thus the dimension on \(S\) again drops by two. The support \(T\) supplies one private-variable constraint as above. This completes the bound of four.

In fact the last, exactly-two-factor-types branch has dimension at most three. Both supports have size at least three, so both expressions for \(J\) are nonzero polynomials; even a perpendicular angle imposes the nonconstant linear condition \(J=0\). If the two supports are disjoint, the two factor-plus-angle constraints on each support are independent of those on the other, giving dimension at most \(7-4=3\). Otherwise both supports have size four and share just one label. Fix that common label and the finitely many signed angle cosines. For each support, eliminate one of its private labels by its linear angle equality; the remaining all-distinct cubic equation, in two private variables, is nonzero at every common-label value and angle value. This is because after the substitution it has a coefficient \(1\) or \(-1\) independent of those fixed parameters, which the checker verifies for each choice of the common label. That gives at most one dimension of private labels on each side, plus one for the common label. The bound of four is retained for the overall proposition.

## 3. Coordinates and scope

Normalize a fixed diameter to \((0,0),(1,0)\). Given the squared labels and their assignment to pairs, every remaining diameter endpoint has at most two positions, as it is the intersection of two specified circles centered at these fixed distinct anchors. Thus the normalized coordinate space has finite fibers over the label space. The dimension bounds above apply to every equality pattern and hence to their finite union.

In the 17-point branch at most one common distance is absent from these endpoints, and the nine off-endpoint points are isolated. The fixed-anchor finite completion from the endpoint-spectrum packet makes each full configuration an element of a finite pool over its endpoint geometry. The proposition bounds its continuous parameters but does not identify or exclude the surviving endpoint charts.

**Replay.** Run `python verify.py | diff -u replay.txt -` with SymPy 1.14 for the exact factor audit.
