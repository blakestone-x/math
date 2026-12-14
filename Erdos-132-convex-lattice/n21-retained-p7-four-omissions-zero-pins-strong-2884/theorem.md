# Four omitted leaves, no pin: retained P7 above the short-minimum band (2884)

Let \(S\) consist of 21 distinct planar sites. A distance is rare if it occurs on at most 21 unordered pairs. Normalize the largest two distances to \(D>1\) and one, and put \(m=\min_{X\ne Y}|XY|\), \(p=D^2-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Assume the original diameter graph apart from isolates is one tree. In its original rolling extreme-mate reduction, the retained path is \(P_0,\ldots,P_6\), and exactly four strictly intermediate original fan mates are suppressed. These four sites are true leaves and remain in all counts.

**Theorem.** Suppose no original unit pair joins diameter-isolates, and every original diameter-isolate has an original unit partner. If \(m>w/\sqrt2\), the original set has two distinct rare distances.

This is exactly the one-component retained-seven, four-omission, zero-pin strong band, not a claim for other original rosters or all of order 21.

## 1. Exact original saturation

Assume failure. The original diameter tree makes \(D\) rare; all other lengths occur at least 22 times. The original geometric ledger [2265 §§1–2][word], as used in [2793][normal], gives \(A=11\) actives and ten supported isolates. The number \(J\) of actual doubles is the number of occupied junctions, with five possible internal junctions and two ordinary ones, and \(e\le6\) counts the four actual original switches and two possible original closing unit legs. Here \(\mu(1)=e+10+J\).

By the original [2793][normal] strong-band conclusion, there are exactly ten realized lengths, and all selected seams have their actual common displacement \(q=m>1/13\), with \(m<w\). The original four-run obstruction [2835][four] permits at most four internal selections; hence \(J\le6\). The unit count now forces \(J=6\), \(e=6\), namely both ordinary junctions, exactly four of the five internal seams, and all six active marks. Since \(D^2=1+w^2+\sqrt3w\), \(w>1/13\) gives \(D>16/15\); therefore the original retained-seven mixed-minimum matching [2854][seven] applies. The two ordinary pairs of supports \((P_0,P_5)\) and \((P_1,P_6)\) share no diameter mate, because the retained path is induced and an omitted true leaf has only one mate. By [2797][supportmatch], neither ordinary double can have a mixed-minimum partner: every support of a supported mixed partner must be a diameter mate of its matched active. Thus there are at most eight mixed minima.

For completeness, the no-pin boundary bound here uses only \(D+m<\sqrt3\), not a three-minimum-distance pin comparison. The scale in [2854 §1][seven], which uses the original retained angular turn and wrap independent of the mixed-matching conditions, gives \(D<1.194\) and \(m<w<.219\). For each supported isolate \(Z\) choose an actual active support \(R_Z\) and a unit normal \(n_Z=Z-R_Z\). Then \(n_Z\cdot(Z-W)\ge|Z-W|^2/2\) for every other isolate \(W\), by expanding its unit disk inequality. In particular every supported isolate is a strict convex vertex. If a supported minimum chord \(AB\) were not a convex boundary side, there would be a supported vertex on each side of the chord. For a vertex \(C\) above the chord, \(\angle ACB\le60^\circ\) since \(AB\) is shortest, so the two base angles sum to at least \(120^\circ\). The exposure inequalities at \(A,B\) force separation of their normals through this side of the chord strictly greater than that sum. To see the directions, orient \(AB\) rightward; the left normal lies in the open left semicircle, the right normal in the open right semicircle. If the upper base angles are \(\alpha,\beta\), their lifted angles satisfy \(\arg n_A>90^\circ+\alpha\), \(\arg n_B<90^\circ-\beta\). A vertex below the chord gives the same strict lower bound on the complementary arc by reflection. But \(|n_A-n_B|\le D+m<\sqrt3\), so the minor angular separation is strictly below \(120^\circ\), a contradiction. This is the local boundary argument of [2249 §2][support], only for the ten genuinely supported original isolates. There are at most ten supported minima.

By [2787 Theorem A][siblings], active minima are true sibling pairs at most \(u=4\), since a min chord cannot skip a true leaf on the original mate arc. There is no other pair type. Thus
\[
                     22\le\mu(m)\le 8+10+4=22.
\]
All four sibling slots are attained. The omissions must be in the terminal fans at \(P_1,P_5\): at any other pivot all its true leaves are omitted, so a nonempty fan there loses at least one slot. At a terminal fan with \(v\) omissions, those \(v\) original leaves together with the one retained true leaf have all their \(v\) consecutive chords at \(m\). Each of the corresponding raw half-turns is
\[
                         g=\arcsin(m/(2D)).
\]
The one remaining original raw half-turn in that terminal group is the bordering switch angle and is not a sibling angle. This describes the split at either end without assuming both are split.

## 2. Only one true selected-turn pattern survives

Use the original increasing angular order up to reflection. In this section \(a,b,g\) and the raw variables are **half-turns**. Denote the common full-group half-turn at every selected pivot by \(a\); the strictly increasing near-displacement function of its actual span gives this common angle from the actual common \(q=m\).

All original interior switches are unit. If \(x,y\) are the bordering raw half-turns of one actual switch, the exact equality is
\[
                   8D^2\sin x\sin y\cos(x+y)=p.
\]
Its two partial derivatives are positive on \(0<x,y<\pi/6\) (the signs reduce to \(\cos(2x+y)\) and \(\cos(x+2y)\)). These bounds follow from the actual full retained spans below one. Therefore the equality exchanges angles by one decreasing complementary involution on its physical domain. Its application along consecutive singleton groups alternates the two angles. If selected singleton groups occupy both parities of such a consecutive block, both parities must equal \(a\). At a selected split next to the block, the original bordering raw angle is then also \(a\), forced by that actual switch. Its full half-turn exceeds \(a\), impossible.

If only one end is split, the four plain pivots form one consecutive block. Not all can be selected by the four-run exclusion. There must be a selected split and three selected plain pivots, occupying both parities, which is impossible as just shown. If both ends are split, the three plain pivots are 2, 3, 4. Selecting just one split requires all three plain pivots, again impossible. Selecting both splits requires precisely two plain selections, which must share parity or the same contradiction applies. Thus the actual selected word is \(\{1,2,4,5\}\). Pivots 2 and 4 have half-turn \(a\), and pivot 3 and the bordering raw angles at both splits have their common complement \(b\). If the numbers of omissions in the left and right terminal groups are \(v_L,v_R\), then
\[
                       a=b+v_Lg=b+v_Rg .
\]
Because \(g>0\) and \(v_L+v_R=4\), the true split is \(2+2\). The ordered full-group half-turns are \(a,a,b,a,a\), with \(a=b+2g\).

## 3. Both actual closing legs give two scalar equalities

Orient the original retained diameter directions \(V_k=(-1)^k(P_{k+1}-P_k)/D\) with \(V_0=1\). Write \(v=e^{2\mathrm i a}\), \(z=e^{2\mathrm i b}\) and \(T=4a+b\). The angular word gives
\[
       V_1=v,\quad V_2=v^2,\quad V_3=v^2z,\quad
       V_4=v^3z,\quad V_5=v^4z=e^{2\mathrm iT}.
\]
The actual odd closing leg \(P_1P_5\) divided by \(D\) has oriented vector
\[
 K=-V_1+V_2-V_3+V_4=v(v-1)(1+vz)
    =4\mathrm i\sin a\cos(a+b)e^{\mathrm iT}.
\]
The actual even closing leg \(P_0P_6\), divided by \(D\), is \(1+K-V_5=(c-2\sin T)\mathrm i e^{\mathrm iT}\), where \(c=4\sin a\cos(a+b)>0\). Both actual legs are unit, and \(0<T<\pi/2\) by the original forward half-period. Hence \(c=1/D\) and \(|c-2\sin T|=c\), so \(\sin T=c=1/D\). In particular
\[
  4D\sin a\cos(a+b)=1,\qquad D\sin(4a+b)=1 .
\]
Together with the interior unit switch between \(a,b\), the first equality implies \(2D\sin b=p\). The original common displacement of a selected seam gives the independent cosine relation \(2Dm\cos a=p+m^2\), by its original diameter pivot and unit contact.

## 4. Complete exact scalar enclosure

The remaining parameter box is just \(D\in[16/15,1.194]\), \(m\in[1/13,.219]\), including the outer endpoints conservatively. For each box compute
\[
          \sin b=(D^2-1)/(2D),\qquad \sin g=m/(2D),
          \qquad a=b+2g.
\]
Both \(b\) and \(g\) are in \((0,\pi/2)\), so their cosines are the positive square roots. Complex multiplication of the resulting exact pairs gives the enclosures for \(a\), \(a+b\), and \(4a+b\), without an inverse-trigonometric approximation. Retain only boxes possibly satisfying \(m\ge D-1,\ m^2+1.732m\le p\) and the near-displacement and two closing equalities above. The first two filters are safely relaxed original inequalities \(m=q>D-1\) here and \(m\le w\), with \(\sqrt3>1.732\).

The standalone integer checker uses closed outward intervals on a \(2^{-36}\) grid, exact rational corner division and integer square roots. Bisect the wider interval, retaining the common boundary in both children; any depth/width cap fails instead of excluding. The 111 visited boxes reach depth 16: 55 internal nodes and 56 excluded leaves, respectively 6, 18, 27, and 5 excluded by the range, near-displacement, odd closing and equal-leg phase tests. The ordered terminal digest is in [replay.txt](replay.txt). There are no unresolved scalar points and no abstract roster or original population decision in the checker. This contradicts the only surviving original configuration in the stated band.

    sha256sum -c 2884.sha256
    python3 -IB verify.py | diff -u replay.txt -

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[seven]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[supportmatch]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[support]: https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
