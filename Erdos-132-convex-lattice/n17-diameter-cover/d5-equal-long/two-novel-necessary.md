# Adjacent-equal five-chord arc, long last gap: two distinct novel reveals are necessary

**Proposition.** In the degree-four short-arc setup with gaps \((a,a,z)\), \(z>2a>0\), any true crossing in a seventeen-point set with at most eight distances has a novel incidence at **each** endpoint, and the union of its two anchor lists reveals **both distinct** novel lengths. The reflected regime \((z,a,a)\) is equivalent. This does not exclude the remaining both-novel support, nor the other two adjacent-equal five-chord regimes \(z<a\) and \(a<z<2a\).

The arc offsets are \(0,a,2a,2a+z\). In angleified order the five old nonunit labels are \(a,2a,z,a+z,\delta=2a+z<\pi/3\). \(P\)'s near-to-far arc gaps are \((a,a,z)\); \(Q\)'s are \((z,a,a)\). The only possible increment \(<a\) between increasing distinct old labels is \(2a\) to \(z\), and even that is allowed only when \(z<3a\).

## 1. Neither endpoint can be all old

An all-old \(P\), whether contacting or not, has two consecutive early nonunit changes across the two gaps \(a,a\). Strict angular contraction requires both changes to be \(<a\), impossible because there is at most one such old pair. An all-old noncontact \(Q\) has the same problem in its last two changes. If an all-old \(Q\) contacts, the middle change must be \(2a\) to \(z\), the only old increase \(<a\). Its last change then goes from \(z\) to the unit label across gap \(a\). This is impossible because the aperture gives \(\pi/3-z>2a\). Thus each endpoint reveals a novel label.

## 2. The same novel label cannot account for both reveals

Suppose only one distinct novel label \(n\) occurs. It occurs exactly once in each list by strict monotonicity. Use all four contact flags, fill each near-to-far list from an increasing old selection with \(n\) inserted once, and append the unit tag if contacting. The exact [one-variable profile method](../d5-sum/README.md#2-exactly-one-distinct-novel-label-in-the-two-lists) applies verbatim with the appropriate angular ratio line: after normalizing \(x+y+z=1\), it is the strict interval between \((0,0,1)\) and \((1/4,1/4,1/2)\). These endpoints express \(a>0\) and \(z>2a\), not a symmetry assumption. Enforce contraction, the unit rotor constraints on the opposite endpoint, and shared-span sign comparisons for both strict radius signs and equality, including the novel label as shared. The aperture or an unchanged anchor gives the safe scale cover \([1/2,22/21]\): with a contact, there is a preceding old nonunit tag and the final unit, forcing \(\pi/3<2\delta\); without contacts, at least two untouched anchors have two old nonunit assignments, forcing \(1<2\ell_\delta<2\delta\).

Use diameter coordinates \(P=0,Q=1\), reconstructing the clockwise arc from the first and last of the untouched anchors by the [signed two-anchor formula](../d5-sum/README.md#3-directed-exact-geometry). An alternate enclosure may use the full span with a projected novel interval at a missing extreme. Check assigned old incidences, a common novel box, orientation sides, and the radius order. The same-anchor perpendicular-bisector condition and the distinct-anchor horizontal sum use the exact formulas in that linked proof. None of these support tests presumes that the distance palette is already complete.

## 3. The only boundary size refinement used

The gate applies to the equal-radius profile
\[
 p=(a+z,n,\delta,\pi/3),\qquad q=(\delta,n,a+z,2a).
\]
Assume its cell has \(a\le10^{-3}\) and the squared old \(S_z,S_{a+z},S_\delta\) all in \(267949/10^6\pm1/200\). The novel \(n\) is between \(a+z\) and \(\delta\), so its squared label lies in the same medium band. Write \(r=OP=OQ<1\). Since \(QA_3=\ell_{2a}\), the radial label satisfies \(r\ge1-\ell_{2a}\ge0.998\). It is different from every known old nonunit label and from the first novel label, and it is not unit. Therefore it is the still missing eighth length, and its square lies within \(1/200\) of \(1\).

The only short lengths are now \(\ell_a,\ell_{2a}\le0.002\). Short adjacency is an equivalence relation since twice this upper short bound is below the medium band. In each class, the scaled squared labels divided by \(\ell_a^2\) are \(1\) and \(4\cos^2(a/2)\), within \(1/50\) of \(1\) and \(4\). The [64-pattern robust binary Gram certificate](../diameter-degree-four-d6-zero-contact-sole-reveal.md#3-additional-directed-boundary-gates) excludes four points in a class. Among distinct class representatives, the [two-band medium/high Gram certificate](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries) excludes six, since the only available squared labels are in the stated medium band or within \(1/200\) of \(1\). Both exact certificates are included in the standalone replay. At most five classes of at most three points give at most fifteen in the set.

## Replay

| Extreme contacts | Raw strict profiles | After rotor | Radius/span exclusions | Exact closures |
|---|---:|---:|---:|---:|
| Zero | 24 | 24 | 6 | 18 |
| One | 17 | 2 | 0 | 2 |
| Two | 5 | 5 | 5 | 0 |
| Total | 46 | 31 | 11 | 20 |

The 20 exact interval profiles take 20 radius covers, including 15 equality covers, and 1,182 directed cells at maximum depth 21. The boundary size gate closes ten cells. The script uses Python 3 with no external packages; any unresolved limit is a hard failure.

`python diameter-degree-four-d5-equal-long-duplicate-novel.py | diff -u diameter-degree-four-d5-equal-long-duplicate-novel-replay.txt -`
