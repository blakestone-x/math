# Moving colors on symmetric four-anchor palette flats

**Structural reduction.** Consider a 17-point planar set with at most eight distances, no five collinear points, and symmetric anchor gaps \(1:t:1\). Exclude \(t=1\) and the 14 real ratios specified below. Fix its palette and the radius tuples of its 13 off-line points. In the affine flat of palettes satisfying these tuples at this \(t\), at most one palette coordinate can be nonconstant. If one does move, all 13 off-line profiles remain stationary. Thus the nonfinite branch reduces to 13 stationary vertices and at most one additional pair-distance color.

This controls the nonfinite geometry part of the [finite algebraic candidate reduction](symmetric-four-finite-algebraic.md); it does not by itself enumerate the global exceptional ratios.

## A small explicit exception set

Write the known squares as \(1,t^2,(1+t)^2,(2+t)^2\). On the right half-plane, the possible **noncentral** radius rank patterns are
\[
(3,1,0,2),\ (2,1,0,1),\ (3,2,0,1),\ (2,1,0,0),\ (3,2,1,0).
\]
Place the four known squares and at most one new square into these ranks. The two affine equations in the [real-tail proof](symmetric-four-real-tails.md) either fix the new square with a polynomial condition on \(t\), or are identically compatible. The companion verifier checks all assignments with the proper order of known colors on the two sides of 1. Every identically compatible template has height zero (and new square zero). For all other templates a common polynomial factor must vanish. The following factors each have exactly one root in the indicated interval; together they contain the exceptional ratios:
 
| Range | Possible factors |
|---|---|
| \(0<t<1\) | \(t^3+2t^2-t-1,\ t^2+3t-1,\ t^2+t-1,\ 2t-1,\ t^3+4t^2+3t-1\) |
| \(t>1\) | \(t^3+t^2-2t-3,\ t^2-t-1,\ t-3,\ t^2-2,\ t^2-t-3,\ t-4,\ t-2,\ t^3+t^2-2t-1,\ t^2+t-3\) |

Consequently, outside this list every noncentral off-line profile uses at least two non-anchor colors. Likewise a centered profile using only known colors requires two of the known squares to differ by \(1+t\); this gives only \(t=2\) and the positive root of \(t^2+t-1\), both already listed.

## Palette directions

Let \(v\) be a direction along the affine flat of the realized radius tuples. Only the four unknown colors can have nonzero coordinates in \(v\). Let \(k\) count those nonzero coordinates. The strict ordering of the actual palette allows infinitesimal motions along any such direction. In a moving profile the derivatives of its four squared radii are
\[
\dot r_j=\dot r_0-2\dot x\,A_j,\qquad A=(0,1,1+t,2+t).
\]
If \(\dot x=0\), the four radii all come from a single equal-slope class of palette colors, with nonzero slope for a moving profile. If \(\dot x\ne0\), their four derivatives are distinct, with consecutive gaps in proportion \(1:t:1\) when sorted. Fixing their slope levels and which nonzero-slope palette entries are used fixes at least two anchor radii, hence fixes the point's horizontal coordinate and squared height, up to horizontal reflection. The two signs of the height add the other reflection. Thus each such choice gives at most one orbit of at most four points, even if a zero-slope color has not yet been specified. A stationary profile relative to \(v\) uses only zero-slope colors.

- **\(k=1\).** There are only two slope values, so \(\dot x=0\). A moving point would have to use just one palette entry for all four anchor distances, impossible.
- **\(k=2\).** There are at most three slope values, so \(\dot x=0\). A moving profile can use two colors only if both have the same nonzero slope. Four collinear anchors admit a two-color radius profile only when it is centered. The two moving entries give at most one such centered profile, with its two signs.
- **\(k=3\).** There is only one unknown zero-slope color, so stationary profiles are centered, yielding at most four actual points. If the nonzero slopes are all different, the only possible nonconstant horizontal choice uses all three nonzero levels and the zero level. This gives at most one moving orbit, with four points, and no constant-horizontal moving profile. Otherwise \(\dot x=0\) for moving profiles. There is at most one repeated nonzero-slope class, with at most three colors. The calculation below bounds such a class by four points. Thus \(k=3\) gives at most eight off-line points.
- **\(k=4\).** There are no stationary profiles, since all four zero-slope colors are known. For multiplicities \(3+1\) or \(2+2\) among the nonzero slope classes, \(\dot x=0\) for all moving profiles and the at-most-three-color calculation below gives at most four points total. For multiplicities \(2+1+1\), at most two moving nonconstant-horizontal orbits arise, by choosing one of the two entries at the repeated level. A constant-horizontal profile can only be centered, using the two entries at that level, so there are at most ten points. For four distinct nonzero levels, take the five slope values including zero. At most two four-subsets of these values have successive gaps \(1:t:1\), up to a common scale, as checked below. Thus at most eight points arise. Finally, if all four nonzero slopes are the same, all moving profiles use those four palette colors; the four-color calculation below bounds their count by twelve.

None of \(k=3,4\) can support the needed 13 off-line points. If at least three palette coordinates were nonconstant on the flat, some direction would be nonzero in at least three of them: avoid the union of their coordinate hyperplanes in the direction space. Use a direction moving all nonconstant colors. The case \(k=2\) is then excluded by the six-color check below, and \(k=1\) leaves every profile stationary.

## Three small slope-class checks

1. **At most three colors.** A centered orbit requires a pair of colors differing by \(t+1\). Among three entries there are at most two such pairs, giving at most four centered points. A noncentral orbit using three colors must occur at one of the two tied midpoints to the right of the center. Its increasing radius gaps are either \((t,t+2)\) or \((t(t+1),2(t+1))\), obtained by subtracting \((x-A_j)^2\) at those midpoints. These two lists cannot be equal for \(t>0\). Neither three-color set supports a centered orbit at \(t\ne1\): none of its internal differences equals \(t+1\). Thus at most four points use that class. For two colors, only one centered orbit is possible.
2. **Four colors in one class.** For a noncentral profile with four distinct radii, the largest radius \(r_0\) is fixed by the chosen four colors, and \(r_0+r_3-r_1-r_2=2(1+t)\) determines \(r_3\); at most one such orbit exists. Each tied midpoint type occurs at most once: a three-point pattern with unequal successive gaps cannot have two distinct translates overlapping in two points. The second tied midpoint has equal gaps only at \(t=2\), already excluded. If only one tied type occurs, there are at most eight noncentral points plus at most four centered points. If both tied types occur, their three-color subpatterns share two of the four colors. Their only common positive internal difference is \(2(t+1)\), unless \(t=\sqrt2\) or \(2\), both excluded. This common difference is the whole span of the first triple and the last gap of the second. Up to translation, the four palette entries must then be
   \[
    0,\quad a,\quad a+t,\quad a+2(t+1),\qquad a=t(t+1).
   \]
   None of their internal differences equals \(t+1\) unless \(t=1\) or \(t^2+t-1=0\). Thus both tied types allow no centered points and there are at most twelve noncentral points.
3. **Five distinct slope values.** Write their successive positive gaps \(a,b,c,d\). Omitting the first value or the second requires respectively \(b=d\) or \(a+b=d\) for a symmetric four-subset, so these options are incompatible. Omitting the fourth or the fifth gives respectively \(a=c+d\) or \(a=c\), also incompatible. Omitting the middle requires \(a=d\); it cannot coexist with omitting the second or fourth, by positivity. With omitting the first it would give \(a=b=d\), with required middle-to-side ratios \(c/a\) and \((b+c)/a\), unequal. With omitting the fifth similarly \(a=c=d\) gives unequal ratios \(b/a\) and \((b+c)/a\). Hence at most two four-subsets have the given symmetric ratio.

## Elimination of exactly two moving colors

With two moving colors, all noncentral profiles are stationary. There are at most four centered points, because all centered points lie on one line and no five points are collinear. Hence at least nine noncentral points must use the stationary palette, and at least three distinct noncentral reflection orbits are needed.

The stationary palette has exactly six colors. Every noncentral radius tuple must use both of its unknown colors outside the 14 exceptional ratios, by the single-unknown check. For each of the 15 placements of the four known anchor squares on each side of \(t=1\), assign the two unknown squares to every eligible noncentral rank pattern. The two affine equations uniquely determine both unknown colors as rational functions of \(t\). The verifier checks that the \(2\times2\) pivot determinants have no positive root. Group identical pairs of functions; a triple of radius tuples is possible either in an identical group of size at least three, or where both entries of a pair of groups agree. For each earliest participating group, the verifier computes common numerator factors of both function differences against subsequent groups and tallies their tuple multiplicities. A factor is retained only if this tally plus the first group's multiplicity is at least three.

There are 390 tuple appearances per side and respectively 382 and 374 order-specific pairs of distinct formal values. No generic group has size three. The only candidate ratios for a triple are the roots of \(2t-1,t^2+t-1\) in \((0,1)\) and of \(t^2-t-1,t^2-t-3,t-2,t-4\) in \((1,\infty)\). All six are among the same 14 exceptions already stated. Hence two nonconstant entries are impossible on the remaining ratios.

**Replay:** [verify_symmetric_single_unknown_profiles.py](verify_symmetric_single_unknown_profiles.py) checks the 14-factor table, including all identically compatible templates. [verify_symmetric_two_stationary_colors.py](verify_symmetric_two_stationary_colors.py) checks the six-color elimination. Both use exact SymPy rational-polynomial arithmetic. The direction and slope-class checks are elementary.
