# Complementary maximum-site leaves with an old spoke are impossible

Let a planar set have at least 17 points, diameter one, and at most eight distances. Suppose its subcubic diameter graph has vertex-cover number at least four and has a symmetric nonregular five-cycle in the **minimum fixed-deficit half** with leafless fixed site. Two nonaxial maximum-site leaves cannot have complementary orientation and an old spoke-gap label.

Together with [no-old complementary exclusion](../c5-symmetric-minimum-complementary-no-old-spokes/README.md), this rules out all complementary positions of the nonaxial maximum-site leaves. It does not rule out true mirror mates or disjoint gap pairs.

## 1. Two one-parameter phases

Use the [symmetric trunk coordinates and angle notation](../c5-symmetric-minimum-nonaxial-maximum-pair-atlas.md), with \(0<T<T_*=(\sqrt5-1)/4\), \(2\theta<\gamma<\beta\), and \(D_0<D_c<B<1\). Complementary means that the two maximum-site leaves \(M,N\) have position angles \(x,y\) with \(x+y=\beta\) measured from the common ordinary spoke; the unordered gap pair at either one is \(\{x,y\}\). Their old gap can be only \(2\theta\) or \(\gamma\). Reflect the trunk if necessary so that \(x\) is that angle. At least one middle-site leaf \(G\) must exist, since \(X_0,X_2,X_3\) otherwise cover every diameter edge, but there is no fixed-leaf reflection now relating its two possible sites.

Put \(K=S_y=2-2\cos y\), \(R_x=R(x),R_y=R(y),L_x=L(x),L_y=L(y)\) and \(D=|M-N|^2\). Besides the four old labels, only \(K,R_x,R_y,L_x,L_y,D\) can occur. Use the [identities for this symmetric half](../c5-symmetric-minimum-complementary-no-old-spokes/README.md):
\[
 \gamma=\pi/2-\theta-\beta,\qquad L(\gamma)=D_c,\qquad
 R(\beta-2\theta)=B .
\]
For \(x=\gamma\) there is one more exact identity, \(D=R_x\). Indeed complementary angles give \(D=3+2k-2(\cos x+\cos y)\); expanding \(\cos y=\cos(\beta-x)\) and using \(D_c=2-2\cos x\) reduces \(D-R_x\) to \(2[k-\sin(\theta+x)]=0\). Therefore the two candidate lists are
\[
 \begin{array}{ll}
 x=\gamma: & (D_0,D_c,B,1,K,R_x,R_y,L_y),\\
 x=2\theta: & (D_0,D_c,B,1,K,R_x,L_x,L_y,D).
 \end{array}
\]

## 2. The \(x=\gamma\) chart

For a complete palette of eight labels, the middle leaf's two positive spoke gaps must both have squares below \(D_c\). The only possible sources are \(D_0,K,L_y\), since both \(R\)-values exceed \(D_c\). Form each candidate angle pair, require their product to match the angle \(\gamma\), test the leaf at both middle sites, and require its squares to the seven references in the palette. The compact full-palette cover \(T\in[.001,.308]\) uses 245 directed cells at depth at most 12. The two endpoint shells instead exclude the angle sums by exact jets, as described below.

For the lower-palette cases, the only remaining coincidences on the compact interval are localized in three rational brackets:
\[
\begin{array}{c|l|c}
\text{bracket}&\text{possible equalities}&\text{number of labels there}\\\hline
(.11840642,.11840646) & R_y=L_y & 7\\
(.15138780,.15138784) & K=D_0,\ R_x=B & 6\\
(.17797473,.17797477) & L_y=B & 7 .
\end{array}
\]
In the middle row either equality forces \(y=2\theta\), and they then occur together. Each bracket contains a unique phase: \(K\) decreases and \(D_0\) increases; \(L_y-B\) increases because \(y=\beta-\gamma\) decreases, \(L\) decreases in its angle, and its partial \(T\)-derivative \(2[(k/w)\sin y-(1-\cos y)]\) is positive for \(0<y<\beta\) (use \(k/w>\tan(\beta/2)=w/(1+k)\)). The derivative of \(R_y-L_y\) is strictly negative on its bracket by exact directed evaluation. The verifier checks opposite endpoint signs and exhausts all other compact pair comparisons (4925 cells, depth 26); its jets show no other coincidence in either endpoint shell.

For each exceptional palette, at most two labels are unknown. Of the squares from \(G\) to \(X_0,X_2,X_3\), some is known or two coincide, so generate \(G\) by a circle-line intersection at each allowed middle host. A coincident ordinary root can be removed only when its exact generating equality and tangent sign verify the root, not when a numerical interval is close to an endpoint. Check all eight references, the diameter, and the new-label budget. A complete palette allows only circle intersections about the unit-separated \(X_2,X_3\) as additional points; test their squares to all references. At most eight extra slots contradict 17 points. All three whole brackets are rejected for both hosts, with no further refinement.

## 3. The \(x=2\theta\) chart

The nine-label candidate list must have a coincidence. The compact exact atlas (10623 cells, depth 26) localizes all coincidences into these five brackets, with only the listed possibilities:
\[
\begin{array}{c|l}
(.12008230,.12008234)&K=R_x\\
(.15138780,.15138784)&K=D_c,\ L_y=D_c,\ D=B,\ K=L_y\\
(.17250409,.17250413)&R_x=L_x\\
(.19816925,.19816929)&K=D_0,\ R_x=B,\ L_x=L_y\\
(.21570191,.21570196)&L_y=B.
\end{array}
\]
For the first, third and fifth, removing the required coincident entry leaves the complete eight-label palette. A direct middle angle-pair test, as in the full \(\gamma\)-palette case, rejects both hosts across the entire bracket.

The second bracket reduces to the previous \(\gamma\) chart by swapping \(x,y\): \(K=D_c\), \(L_y=D_c\) or \(K=L_y\) each implies \(y=\gamma\). At that same phase \(D=B\), by the previous identity \(D=R_y\) and \(R(\beta-2\theta)=B\). The verifier checks a strictly positive derivative for \(D-B\) on this bracket, so that equality brings no further phase. In the fourth bracket, \(K=D_0,\ R_x=B,\ L_x=L_y\) each implies \(x=y\), by angle monotonicity, the identity for \(R=B\), or strict decrease of \(L\), respectively. Both leaves are then axial, outside the current nonaxial case (and already excluded by the [axial-pair result](../c5-symmetric-minimum-maximum-site-axial-pair/README.md)). The endpoint shells have no coincidence among these nine labels, completing this chart.

## 4. Endpoint certificates and replay

At the lower shell \(T\in[0,.001]\) use exact fourth-order Taylor coefficients over \(\mathbb Q(\cos(\pi/12))\), with \(16c^4-16c^2+1=0\); at the upper shell \(T\in[.308,T_*]\) use \(\mathbb Q(\cos(\pi/10))\), with \(16c^4-20c^2+5=0\). The ordinary angles are evaluated as unit-pair products; in particular the angle \(\gamma=\pi/2-\theta-\beta\) has its cosine and sine obtained by swapping the sine and cosine of \(\theta+\beta\). The old-gap pairs and their complements therefore stay analytic at both boundaries. In the full \(\gamma\)-chart endpoint angle test, \(D_0,K\) are represented by their analytic angle products; the possible \(L_y\) source has regular sine at the lower endpoint and is excluded by \(L_y>D_c\) throughout the upper shell. The upper endpoint comparison uses \((-1)^j\) for the first signed derivative of order \(j\) on the approach from below. Supplied square-root seeds are checked by exact squaring, and interval derivatives are outward.

Run `node verify.js | diff -u replay.txt -` with the digest-pinned arithmetic source `../d4-symmetric-short-middle/verify.js`. There are no remaining endpoint, compact, or exceptional brackets in the stated complementary case.
