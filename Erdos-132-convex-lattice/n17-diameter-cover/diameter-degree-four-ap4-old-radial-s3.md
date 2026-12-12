# AP4 symmetric all-novel crossing: close the remaining radial label S3

This completes the radial split in the [symmetric all-novel crossing packet](diameter-degree-four-ap4-all-novel-radial.md). In a 17-point degree-four case with four equally spaced anchor rays, every true crossing has at least one old arc incidence. Crossings with a mixture of old and novel incidences are not excluded.

The only remaining radial label was \(h^2+1/4=S_3\), where \(P=(h,-1/2)\), \(Q=(h,1/2)\), \(h>0\), and \(S_3=4\sin^2(3u)\). Write \(t=\tan(u/2)\) and \(H=S_3-1/4\) as a rational function of \(t\). Represent distances in \(\mathbb Q(t)[h]/(h^2-H)\) as \(A(t)+B(t)h\). The checker verifies an odd irreducible valuation of \(H\), so the norm \(A^2-HB^2\) vanishes identically only for the zero element.

For the \(8^3=512\) assignments to three noncollinear anchors, use the same two linear differences as in the other radial cases. The first full squared incidence must vanish after subtracting its assigned value. Take its norm to get a necessary polynomial equation in \(t\). If it is identically zero, use a reference with no palette difference identically zero, and try its eight possibilities. If no such reference exists, retain the row as overinclusive. For each irreducible factor with a real root in \(0<t<9/100\), reduce all incidences and palette values modulo the factor. Require one common \(h\) satisfying all reference tests: a difference with zero coefficient of \(h\) is impossible or unconstraining; otherwise its candidate quotient \(-A/B\) must square to \(H\), and the quotients from different references must coincide by exact cross multiplication. The other embedding and the overinclusive phase interval can only increase the number of candidate rows.

Reject every retained factor on which \(S_3=1\), because the short anchor arc has span strictly less than \(\pi/3\). This rejection is by polynomial divisibility, not numerical phase estimates. Of 367 phase-factor trials, 64 are removed by this condition and **zero** compatible extension rows survive. Thus the old radial case cannot add even one point. Together with the other radial cases, this rules out an AP4 true crossing with eight novel arc incidences at seventeen points.

**Replay.** Python 3 and SymPy:
`python diameter-degree-four-ap4-old-radial-s3.py | diff -u diameter-degree-four-ap4-old-radial-s3-replay.txt -`.
