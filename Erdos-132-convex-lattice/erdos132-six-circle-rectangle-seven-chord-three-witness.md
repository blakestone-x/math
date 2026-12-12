# Three off-circle points in the seven-color \(3\times2\) angular rectangle

The two-point generic bound for the angular rectangle cannot hold universally on its isolated ledger. The following nine-point configuration has three points outside its six-anchor circle, has exactly eight distances, and its angular generators are independent modulo roots of unity.

Use coordinates \((x,y)\) to mean \(x+i\sqrt{11}\,y\). Put
\[
 t=(-5/6,1/6),\qquad u=(-1/10,-3/10).
\]
Both have unit modulus. In the displayed order take the six anchors \(t^{-1},1,t,ut^{-1},u,ut\), and append
\[
 w_1=(-7/15,-1/15),\qquad
 w_2=(4/15,2/15),\qquad
 w_3=(-1/10,1/30).
\]
Their squared norms are respectively \(4/15,4/15,1/45\), so none lies on the anchor circle.

Normalize squared lengths by \(11/45\). The anchor palette is \(\{1,3,5,9,12,15,16\}\). The outsiders' six squared radii in anchor order are
\[
\begin{array}{c|rrrrrr}
w_1&1&9&3&5&3&9\\
w_2&9&3&5&3&9&1\\
w_3&4&5&3&3&5&4
\end{array}
\]
and their mutual squared lengths in order \(12,13,23\) are \(4,1,1\). Thus the **only new color is 4**, meaning actual squared distance \(44/45\). In particular two of the outsiders use no new color at the anchors, but their mutual edge uses the same new value as the third outsider's two radii.

The rational angular chart has \((a,b,c)=(-5/3,-1/5,19/15)\) and \(q=(-4/3)\). At any prime of \(\mathbb Q(\sqrt{-11})\) over 5, the trace \(t+t^{-1}=-5/3\) is integral while \(u+u^{-1}=-1/5\) is not. If the valuation of \(z\) is nonzero, the valuation of \(z+z^{-1}\) equals the negative of its absolute value. Thus this valuation is zero on \(t\) and nonzero on \(u\). In a multiplicative relation modulo roots of unity the \(u\)-exponent must vanish. The remaining \(t\)-exponent vanishes as well because \(t\)'s rational trace is nonintegral and hence cannot be the trace of a root of unity.

Run \(\texttt{python verify_six_circle_rectangle_seven_chord_three_witness.py}\) for all radius and length checks using rational arithmetic. This is a counterexample to a universal two-outsider bound only, not to the bound away from the exceptional ledger or to the original 17-point problem.
