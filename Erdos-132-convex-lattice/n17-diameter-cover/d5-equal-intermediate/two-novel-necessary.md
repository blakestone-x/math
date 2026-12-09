# Adjacent-equal intermediate gap: both distinct novel labels must be revealed

**Proposition.** In the five-chord degree-four short-arc setup with gaps \((a,a,z)\) and \(0<a<z<2a\), every true crossing in a set with at most eight distances reveals two distinct novel lengths among its eight incidences to the four anchors. This holds for zero, one or two extreme contacts. The reflected regime \((z,a,a)\) is equivalent. The other adjacent-equal gap intervals are separate.

The offsets are \(0,a,2a,\delta=2a+z<\pi/3\). The order of the five distinct old angles is
\[
 a<z<2a<a+z<\delta .
\]
Angles are assigned in the increasing near-to-far order at each endpoint; then the \(Q\)-list is reversed into anchor order. The crossing endpoint arc steps are \((a,a,z)\) at \(P\) and \((z,a,a)\) at \(Q\). Only the far tag may be unit; append it exactly when that endpoint contacts the far anchor.

## Exact strict profile cover

For all-old lists assign four old nonunit tags to a noncontacting endpoint, or three old ones before unit at a contacting endpoint. For exactly one distinct novel label \(n\), strict monotonicity means it occurs either once across both lists or once at each endpoint; insert it in all allowed nonunit slots. In the single-occurrence case both choices of revealing endpoint are included: the fixed orientation \((a,a,z)\) itself does not fix which endpoint reveals.

Use the [strict contraction and one-novel Fourier–Motzkin method](../d5-sum/README.md#2-exactly-one-distinct-novel-label-in-the-two-lists) with this changed old order. Nonunit consecutive steps have positive label increment smaller than their actual arc gap. For the final unit step, the preceding angle tag plus the final arc gap must exceed both \(\delta\) and \(n\) (for all-old, just \(\delta\)). The rotor condition applies for each actual contact separately, and to the opposite endpoint's old incidence whenever its assigned angle is no greater than the chord offset from its own near ray; offsets at \(Q\) are measured back from \(A_3\). The rotor test is usable even when that opposite endpoint has a second contact. Its near tag can be the novel tag itself. The all-old replay uses only contraction and radius spans, without rotor pruning.

Normalize \(x+y+z=1\) after eliminating \(n\). Here the open phase-ratio segment joins \((1/4,1/4,1/2)\) and \((1/3,1/3,1/3)\), corresponding to the excluded endpoints \(z=2a\) and \(z=a\). It encodes \(x=y=a>0,\ z>a,\ 2a>z\) exactly. Clip every strict linear inequality on this segment. Every shared pair of labels determines an angular span at each endpoint. Compare them by the inverse derivative monotonicity in radius, including the novel label if shared and the unit label if shared. Inspect the two strict radius signs and equality separately; if equality imposes a point on the ratio segment, retain it whenever all strict hypotheses hold.

## Geometric exclusion

At least two anchors retain two known assignments. If there are no contacts these old nonunit distances imply \(1<2\ell_\delta<2\delta\) by their triangles with \(P,Q\). If there is a contact, an earlier old nonunit label on that endpoint can be compared to the unit in total span at most \(\delta\), giving \(\pi/3<2\delta\). Thus \([1/2,22/21]\) covers the scale, and \(0<n<(44/21)\delta\) is a harmless necessary homogeneous refinement.

In diameter coordinates \(P=0,Q=1\) with the anchors above the line, reconstruct the first and last untouched anchors from their assigned squared radii. Rebuild \(VO,VA_i\) by the [signed clockwise formula](../d5-sum/README.md#3-directed-exact-geometry), and optionally cross-check with a redundant full-span enclosure using the novel angle interval for any missing extreme. Check every remaining assigned incidence and common novel box, the correct half-planes, the radial upper bounds and their ordering. For repeated novel at one anchor use the perpendicular-bisector equality there; at distinct anchors add the two horizontal equations so the common squared tag cancels, as in the linked formula. The tests are exact directed integer interval calculations on the two independent phases. No unknown radial label is forced into the seven-label palette, and no later-point count is used. These are seven-point support exclusions.

## Replay

| Number of occurrences of the sole novel label | Strict profiles | After rotor | Radius/span exclusions | Exact interval closures | Directed cells |
|---|---:|---:|---:|---:|---:|
| None | 3 | 3 (not applied) | 1 | 2 | 10 |
| One | 100 | 75 | 24 | 51 | 1,203 |
| Two (repeated at both endpoints) | 211 | 179 | 79 | 100 | 3,088 |

The depths are respectively 2, 8 and 10. Any unresolved check is a hard failure. The scripts are standard Python 3 with no external packages.

`python diameter-degree-four-d5-equal-intermediate-old.py | diff -u diameter-degree-four-d5-equal-intermediate-old-replay.txt -`

`python diameter-degree-four-d5-equal-intermediate-single-incidence.py | diff -u diameter-degree-four-d5-equal-intermediate-single-incidence-replay.txt -`

`python diameter-degree-four-d5-equal-intermediate-duplicate-novel.py | diff -u diameter-degree-four-d5-equal-intermediate-duplicate-novel-replay.txt -`
