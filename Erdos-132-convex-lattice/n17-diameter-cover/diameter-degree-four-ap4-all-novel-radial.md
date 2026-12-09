# AP4 symmetric true crossings with only novel arc incidences

**Scope.** Suppose a degree-four diameter star has equal angular gaps \(2u\) between its four neighbors, and the two endpoints \(P,Q\) of a true crossing each have four novel incidences to the anchors. In a set with at most eight distances, their common distance to the star center cannot be a novel label, \(S_1^{1/2}\), \(S_2^{1/2}\), or the diameter, if the set is to extend to seventeen points. Here \(S_j=4\sin^2(ju)\) are the three old squared short chord labels. The old radial label \(S_3\) is not excluded by this packet, nor are supports in which at least one arc incidence is old.

The four anchor rays are \(-3u,-u,u,3u\), \(0<u<\pi/18\). By the [monotone-incidence geometry](diameter-degree-four-structure.md), each witness's four arc incidences are distinct and monotone. Four old squared values (three short chords and the diameter) already occur, so the four novel values must be identical as sets for the two witnesses. Their lists are reverse to each other. Reflecting in the arc bisector reverses anchor order; three noncollinear anchors determine a point from its three squared distances. Thus the witnesses are reflections, and the diameter forces \(P=(h,-1/2)\), \(Q=(h,1/2)\), with \(h>0\).

The shared squared radius \(h^2+1/4\) lies in the palette. If it equals the novel incidence at angle \(\gamma\), then \(h=(1+\sin\gamma)/(2\cos\gamma)\). These are four rational families in \(t=\tan(u/2)\), because \(\sin u,\cos u\) and their triple-angle counterparts are rational in \(t\). The overinclusive interval \(0<t<9/100\) follows from \(\pi/36<11/126\) and \(\tan v\le v/(1-v^2/2)\).

For each family enumerate the \(8^3\) ordered squared distances to the first three anchors. Write \((C,-S),(c,-s),(c,s)\) for those anchors, where \(c=\cos u,s=\sin u,C=\cos3u,S=\sin3u\). If the assigned squared distances are \(a,b,d\), subtracting equations determines the sole candidate:
\[
y=(b-d)/(4s),\qquad
x=((a-b)/2-(S-s)y)/(c-C).
\]
The denominators are nonzero in the strict arc. First require the un-subtracted first anchor equation. If it is an identity in \(t\), use instead a reference vertex whose distance equals no palette label identically, and try all eight equality numerators there. If all references satisfy some label identically, retain the row as an overinclusive candidate. Otherwise factor the relevant numerator(s), keeping every factor with a real root in the rational phase interval by exact root counting. At each retained factor, test every reference distance by polynomial divisibility. Discard a factor if two distinct labels would coincide, because both witnesses have four novel distinct labels and the anchors supply all four distinct old ones. This gives overinclusive extension row counts \(0,0,1,0\) across the four rational families. A feasible phase has at most one extra point, not the ten required for seventeen.

The radial diameter is impossible because the original star has precisely four diameter neighbors. Also \(S_1<1/4\), and the [analytic \(S_2\) exclusion](diameter-degree-four-ap4-old-radial-s2.md) gives an anchor incidence strictly exceeding the diameter in that case. Thus the only remaining common radial possibility for this symmetric all-novel branch is old \(S_3\).

**Replay.** Python 3 and SymPy: run `python diameter-degree-four-ap4-all-novel-radial.py | diff -u diameter-degree-four-ap4-all-novel-radial-replay.txt -`. The checker counts necessary assignment rows, not completed point configurations.
