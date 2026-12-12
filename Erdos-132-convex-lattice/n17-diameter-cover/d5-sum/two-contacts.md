# Five-chord sum chamber: no double extreme contacts at seventeen points

**Proposition.** In the degree-four short-arc regime \(z=x+y\) with \(x\ne y\) (or the reflected regime), a seventeen-point set with at most eight distances cannot contain a true crossing with both extreme contacts. This leaves the one-contact and zero-contact sum-chamber rings, and does not decide other five-chord chambers.

Write \(s=x+y=z\), so the arc offsets are \(0,x,s,2s\) and the five old nonunit angle labels are \(x,y,s,s+y,\delta=2s\). By [the preceding sum-chamber lemma](diameter-degree-four-d5-sum-two-novel-necessary.md), both distinct novel labels \(n_1<n_2\) are revealed at the two crossing endpoints' anchor incidences. In particular, the whole eight-label palette is present on this seven-point support.

## 1. Strict projected profiles

Include both orders of \(x,y\). In the near-to-far order at each endpoint there are three assigned nonunit labels, from the old set and possibly one or both novel labels, with the unit label appended. Require both novel labels to occur across the two arrays. As in the [one-novel profile check](diameter-degree-four-d5-sum-two-novel-necessary.md#2-exactly-one-distinct-novel-label-in-the-two-lists), impose contraction in the two consecutive nonunit steps and the weaker necessary last-step inequalities, and the rotor inequalities where their old label hypotheses hold. The scale interval \([1/2,22/21]\) is safe because each endpoint has at least one old nonunit tag and the unit tag, and contraction between them implies \(\pi/3<2\delta\).

Apply rational Fourier–Motzkin elimination to the two novel variables in succession. After normalizing \(x+y+z=1\) all strict ratio inequalities lie on the single segment from \((0,1/2,1/2)\) to \((1/2,0,1/2)\). For each shared pair of labels, include the two angular-span comparison signs by radius order. Enumerate both strict signs and explicit equality-radius phases, including possible isolated ratio points. If radii are equal and either the near or the far pair is equal, both pairs must be equal: for the same radius, the matched tag fixes the same angular deviation, so the incidence curves agree after matching arc offsets. Thus a proposed equality-radius branch with only one matching pair cannot be physical. For each surviving ratio cell use the one-variable projected linear inequalities (eliminating the *other* novel angle) to enclose each of \(n_1,n_2\) in that cell, conservatively allowing all consistent phases.

## 2. Endpoint reconstruction without a fully known anchor pair

Use \(O=0,A_0=1\) in a counterclockwise unit-circle frame. For either endpoint, take any two anchors used by that endpoint at offsets \(\alpha<\beta\), with squared assigned distances \(u,v\). A unit contact and at least one old tag always give such a pair with known labels; the same formulas apply conservatively to pairs involving interval-enclosed novel labels. Rotate the frame by \(-(\alpha+\beta)/2\) and put \(h=(\beta-\alpha)/2\). The anchors are \((\cos h,-\sin h)\) and \((\cos h,\sin h)\); the endpoint coordinates are forced to be
\[
 Y=\frac{u-v}{4\sin h},\qquad
 X=\cos h-\sqrt{u-(Y+\sin h)^2}.
\]
The minus sign is necessary: the endpoint angle lies outside the entire anchor ray interval, so its angle from the chosen midpoint is at least \(h\) in absolute value; all endpoint angles from every anchor are less than \(\pi/2\) in absolute value; and its radius is \(<1\). Hence its midpoint-frame abscissa is \(<\cos h\) and positive. Use \(Y<0\) for \(P\) and \(Y>0\) for \(Q\). Tests may also intersect the two equivalent expressions for the radicand. When interval subdivision reaches a box with no positive denominator bound for a particular pair, omit that pair, not the cell.

Intersect the endpoint enclosures from several pairs, and use the enclosures to tighten both novel intervals by their actual specified incidences. Transfer the tightened shared intervals to the other endpoint, and test both radii, the other old incidences, the side sectors, the two triangle inequalities for each anchor pair, and the unit distance \(PQ=1\). Compare radial labels with the full palette. This gives an exact support test in just the two independent arc phase variables, even when no anchor has both incident labels known at the start.

When the two near tags are equal, the opposite far tags are both unit, so \(P,Q\) are mirrored across the ray \(O A_2\), which exchanges \(A_0,A_3\) in this sum chamber. Indeed, the mirrored candidate for \(Q\) gives the two same distances to the extremes and lies on the same side of their chord, by the negative-root argument. In the frame with \(A_2=1\), write \(P=(H,-1/2)\) and \(Q=(H,1/2)\) since \(|PQ|=1\). Then the unit far contact gives the additional enclosure
\[
 H=\cos s-\sqrt{1-(1/2+\sin s)^2}.
\]
Enclose both endpoints by it before doing the paired-incidence reconstruction.

## 3. Exact enlargement and boundary gates

Where needed, transform the support to diameter coordinates with the map \(T\mapsto(T-P)\overline{(Q-P)}\), which exactly sends \(P,Q\) to \(0,1\) on every physical phase since \(|Q-P|=1\). Use the [eight-label alignment test](../diameter-degree-four-d6-one-interior-reveal.md#2-rigorous-enlargement-tests-on-regular-cells): choose a third noncollinear support reference with vertical interval of determinate sign, and for each of the \(8^3\) assignments of squared distances to these references reconstruct the single possible candidate by the linear difference equations. Check all other support incidences by directed intervals. Retain overlaps; if fewer than ten assignments can yield additional points throughout a cell, seventeen points are impossible.

The sole extra palette-size gate is the established [two-band Gram certificate](../diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries). It applies when \(\ell_x\le1/4\), old \(S_y,S_s\) are in the band \(267949/10^6\pm1/200\), old \(S_{s+y},S_\delta\) lie within \(1/200\) of \(1\), and each novel squared label is in one of these two bands. For the upper band only the lower bound is needed for a novel value, since the true diameter is one. The short relation is an equivalence relation, with just one tiny length per class, so at most three points per class. At most five primary classes are possible by the exact six-point two-band Gram test. Both points-per-class and classes bounds hold for the entire interval box.

## Replay

There are 319 strict contraction profiles with both novel lengths revealed; the included rotor tests leave that count unchanged. The radius/span tests eliminate 137 profiles, and the remaining 182 close in 9,946 exact cells, at maximum depth 19. The script includes the band certificate. All expansions, square roots and trigonometric endpoints are directed rational/integer enclosures, and any unresolved limit is a hard failure. Standard Python 3, no external packages.

`python diameter-degree-four-d5-sum-two-contacts.py | diff -u diameter-degree-four-d5-sum-two-contacts-replay.txt -`
