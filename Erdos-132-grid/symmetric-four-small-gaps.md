# Symmetric four-point anchor lines at small rational gap ratios

**Theorem (computer-assisted).** Let a planar set \(S\) have at least 17 points and at most eight distinct positive distances. Suppose a line contains exactly four points of \(S\), with consecutive gaps in proportion \(a:b:a\), where \(a,b\) are distinct positive coprime integers at most 6. Then \((a,b)=(1,2)\). In that case, after fixing the anchors at \(0,1,3,4\), there are 16 anchored sets of size 17 and one of size 18, and no larger sets. Each contains an equally spaced four-tuple of step 1. All use the squared spectrum \(1,3,4,7,9,12,13,16\), and exactly the last four squared lengths occur on at most \(|S|\) unordered pairs.

Among the 16 anchored sets of size 17, 14 have maximum collinearity 4 and two have maximum collinearity 5. The size-18 set has maximum collinearity 4. Each four-tuple of the given form in a set of at least 17 points is therefore either on a line containing a fifth point, or is in the already verified [four-equally-spaced case](four-equally-spaced-eight-distance.md). In either case this ratio range cannot occur in a 17-point counterexample to Erdős #132.

## Proof and certificate

Scale the anchor coordinates to \(A=(0,a,a+b,2a+b)\). The four squared distances on the anchor line are \(a^2,b^2,(a+b)^2,(2a+b)^2\). Since the line contains exactly four points, at least 13 points are off it.

For an off-line point write \(r_j\) for its squared distance to the anchor of coordinate \(A_j\). The identities
\[
a(r_j-r_0-A_j^2)=A_j(r_1-r_0-a^2),
\qquad j=2,3
\]
give the two affine equations. Conversely they give the profile
\[
x=(r_0-r_1+a^2)/(2a),\qquad h=r_0-x^2.
\]
It represents \((x,\pm\sqrt h)\) if \(h>0\). The four anchor squares occupy four of an increasing palette of eight entries, leaving four unknowns. Profile radii are ordered by \((x-A_j)^2\), with changes only at anchor pair midpoints and ties at the midpoints themselves. The verification enumerates all such order patterns and all compatible assignments of increasing palette entries. Reflection about the midpoint of the anchor segment reverses the radius tuple. Keep only the representative with \(r_0\ge r_3\); it gives at most four signed points under the two reflections, or two when \(r_0=r_3\).

The finite enumeration starts with each placement of the four known palette entries. It intersects the affine profile equations with rational reduced rows and discards flats that violate strict palette ordering by Fourier–Motzkin elimination. A profile either holds identically on a flat or imposes a proper child intersection. Any palette with 13 off-line vertices can be followed through these proper child intersections until its profiles all hold identically; there are at most four rank increases. A branch is pruned only if even the total compatible weight is less than 13. At a critical flat evaluate every profile with constant geometry, and allow the moving profiles all their signed vertices. For a completion to 13, a necessary condition is a large enough stationary subset whose squared lengths with the anchors use no more nonconstant colors than the palette has nonconstant entries. These pair lengths have exact integer-rational form \(A\pm\sqrt B\), and their distinctness is checked exactly.

Across the 22 coprime ordered gap pairs in range, exactly one critical flat survives this necessary stationary condition. It occurs at \((a,b)=(1,2)\), has full rank, and fixes the spectrum in the theorem. From the first two anchor radii the verifier then constructs the 22 signed off-line candidates, checks the other two radii, and enumerates all cliques of size at least 13 using only edges in the spectrum. For these cliques the scaled coordinates \((2x,2y/\sqrt3)\) are integers. Integer determinants check maximum collinearity; integer differences check the equally spaced quadruples; exact distance multiplicities check the four rare lengths.

**Replay:** Run [verify_symmetric_four_small_gaps.js](verify_symmetric_four_small_gaps.js) with Node.js 18 or newer. There are no dependencies. This verifies a finite, explicitly bounded set of ratios, not an interval: the symmetric family with arbitrary real \(b/a\) remains open here. Its centered profile equations are
\[
r_0+r_3-r_1-r_2=2(1+t),\qquad
t(r_0-r_3)=(t+2)(r_1-r_2),\qquad t=b/a,
\]
after scaling \(a\) to 1. These put the unspecified ratio into polynomial coefficients and suggest a separate parametric elimination, not an interpolation of the finite checks.
