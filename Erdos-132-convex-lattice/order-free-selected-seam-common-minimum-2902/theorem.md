# An order-free selected-seam common-minimum criterion (2902)

Let \(S\) be \(n\) distinct planar sites with two largest realized distances \(D>1\) and one. Call a realized length rare if it occurs on at most \(n\) unordered pairs. Suppose the original diameter graph, apart from isolates, is one tree with retained extreme-mate path of \(r\ge6\) vertices. The \(u\) strictly intermediate original fan mates are true leaves and remain in all counts. Suppose no original unit pair joins two diameter-isolates. Write \(i\) for the number of original diameter-isolates without a unit partner (pins), \(m\) for the original minimum, and
\[
       \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A selected internal seam is an actual original isolate unit from both retained extreme mates of a pivot; its displacement \(q\) is its actual distance to that pivot. Each such \(q\) is strictly between \(\sigma\) and \(w\).

**Geometric criterion.** Assume fewer than two realized lengths are rare. For every selected seam whose actual displacement \(q<\sqrt2m\), one has \(q=m\) under either of these sufficient conditions:
1. \(D\ge107/100\) and \(u+i\le4+\lfloor(r-2)/2\rfloor\);
2. \(D\le107/100\) and \(u+i\le4+s\), where \(s\) counts the actual selected internal seams with displacement at least \(1/13\).

There is no bound on \(n\) or on the number of realized lengths in this conditional criterion. The low-\(D\) case uses \(s\) actual other pivots as well as the possible chosen one; it does not assume without proof that these seams are present.

**At-most-ten-length corollary.** Assume additionally \(n\ge21\), at most ten positive distances are realized, and at least one internal seam is selected. In a failure with \(m\ge w/\sqrt2\), every selected displacement equals \(m>\sigma\) if
\[
      D\le107/100\quad\text{or}\quad
      u+i\le4+\lfloor(r-2)/2\rfloor .
\]
In particular the condition on the right is automatic in a failure for every \(r\le10\). With these same premises there is no failure in the closed band \(w/\sqrt2\le m\le\sigma\). The assumption that there is an internal selection is automatic in a failure if \(u+i\ge1\).

Nothing is asserted about full order \(n\), all larger retained diameters or configurations outside these premises.

## 1. Original supports and a short-pair count

The original diameter is rare by the original tree edge count, hence every distinct nondiameter length is rich (at least \(n+1\) pairs). Use the original active-unit and supporting-disk geometry of [2265 §§1–2][word] before its separate minimum hypothesis. There are \(a=r+u\) original actives, \(I=n-a\) original isolates, \(B=I-i\) supported isolates, \(e\le r-1\) original active unit marks, and \(J\le r\) actual doubles. Each double is a unique junction in the true retained center order, internal or one of at most two ordinary gaps. Its true seam span is below one. The near intersection formula
\[
          q=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4},\qquad \ell<1 ,
\]
gives \(\sigma<q<w\) since it is strictly increasing in the positive span. The original no-cut equation is
\[
    n+1\le\mu(1)=e+B+J,\qquad
    J\ge u+i+2,\qquad u+i\le r-2 .                              \tag{1}
\]
In particular if \(u+i\ge1\), at least \(J-2\ge1\) junctions are internal. Also \(I\ge2\): if \(I=0,1\), then \(e+B+J\le(r-1)+2I\le n\).

Consider a selected \(q<\sqrt2m\). There are at most \(u\) original active–active pairs of length at most \(q\). Indeed [2787 Theorem A][siblings] makes every active pair at distance at most \(w\) two true siblings. Skipping a true leaf on their original short mate arc gives chord at least \(\sqrt3m>q\) (compare twice the minimum angular separation on the radius-\(D\) circle). The number of consecutive true leaf pairs in the original nonstar tree is at most \(u\), since at most one true retained leaf is in any given fan.

The short-pair graph on the \(I\) original isolates is straight planar. A crossing of two edges of length at most \(q\) would give a corner of their convex quadrilateral of angle at least \(90^\circ\), so one crossing diagonal has length at least \(\sqrt2m\). Collinear overlap and an intermediate site are also impossible because \(q<2m\). Each of the \(B\) supported sites is strictly exposed among isolates by its actual support disk (expand the unit-disk inequality, whose strict exposure margin is half the squared separation). A straight triangulation therefore bounds their short-pair count by \(3I-3-B=2I-3+i\) in the noncollinear case. For collinear \(I\ge2\), the count is at most \(I-1\), again no larger than this bound.

For any original active \(X\), any original diameter mate \(T\), and any short isolate neighbor \(W\), the two true distances \(XT=D,\ TW\le1\) put the ray \(XW\) within angular radius \(\rho=\arcsin(1/(2D))<\pi/6\) of \(XT\). Indeed, at \(XW=z\le w\), the cosine is at least
\[
      \frac{D^2-1+z^2}{2Dz}\ \ge\
      \frac{D^2-1+w^2}{2Dw}=\sqrt{1-\frac1{4D^2}}.
\]
Distinct rays to two short isolate neighbors have angular cosine at most \(1-m^2/(2q^2)<3/4\): their radii are in \([m,q]\), their separation is at least \(m\), and \((z^2+z'^2-m^2)/(2zz')\) is nondecreasing in both variables there because \(q^2<2m^2\). The angle is therefore greater than \(.719\). Two of these angular separations cannot fit in the single mate cone of width less than \(\pi/3\), so each active has at most two such neighbors. This is the local geometric part of [2793 §2][count], before its specialization to order 21.

There are additional true pivots which can support at most one such short mixed pair:
* **\(D\ge107/100\).** In a pair of adjacent pivots on the retained path, the actual three-edge subpath and its nondiameter end chord give, by Ptolemy, product of their mate spans at least \(D(D-1)\). A span at full pivot angle \(\theta\) is at most \(D\theta\); hence one of the two angles is at least \(\sqrt{1-1/D}\ge\sqrt{7/107}>.255\). The two mate cones each have radius less than \(.487\) since \(\sin(.487)>50/107\). They can intersect only in an arc of width less than \(.974-.255=.719\), or not at all. Use disjoint adjacent pairs in the list of \(r-2\) original retained pivots. This produces at least \(k=\lfloor(r-2)/2\rfloor\) distinct actual actives with the smaller bound, not just one choice over the entire tree.
* **\(D\le107/100\).** At any actual selected seam of displacement \(q'\ge1/13\), the true mate angle \(\theta\) satisfies
\[
 \cos(\theta/2)=\frac{D^2-1+(q')^2}{2Dq'}
 \le\frac{(107/100)^2-1+(1/13)^2}{2(107/100)(1/13)}
 <.917<\cos(.4).
\]
At fixed \(D\) this expression decreases in \(q'\) up to \(q'\le w<\sqrt{D^2-1}\); at fixed \(q'>0\) with \(q'<1\) it increases in \(D\). The displayed bound thus includes \(D=1.07\) and \(q'=1/13\). Such a pivot's two mate cones have common angular width less than \(\pi/3-.8<.719\). Each of the \(k=s\) distinct actual selected pivots with this property pays at most one short mixed pair. This cap concerns every short test radius up to the chosen \(q\), not just that pivot's own displacement \(q'\).

The trigonometric inequalities in these cases are exact rational comparisons using alternating Taylor bounds; see [verify.py](verify.py). The total actual short count is therefore at most
\[
                 u+(2I-3+i)+(2a-k)=2n-3+u+i-k .
\]
If \(u+i\le k+4\), this is at most \(2n+1\). If \(q>m\), the two actual rich labels \(m,q\) already contribute at least \(2n+2\). They are strictly below one because \(q<w\) is an actual pivot–isolate contact in this tree. This contradiction proves the geometric criterion.

## 2. The at-most-ten radial transfer

Assume the extra hypotheses of the corollary. By [2199][forest], the actual third rank \(d\) exists and satisfies \(d^2>1-(D^2-1)\). Every actual nondiameter rank is rich, so the all-order [1319][ratio] theorem bounds its successor by
\[
       \lambda_{\mathrm{next}}^2\le
       F(\lambda)=\max\{(2+\sqrt3)\lambda^2,\ 4\lambda^2-m^2\}.
\]
Thus the actual first ratio is at most \(\sqrt{2+\sqrt3}<1.932\) and all successive actual ratios are at most two, including the rise to \(D\).

If fewer than ten actual ranks occur, insert the missing positive **allowed** values strictly inside the first actual gap \((m,\lambda_{\mathrm{next}})\). This is only a comparison palette, not an assertion that any inserted rank is realized or rich. It preserves \(m\) and the two top actual values, now at positions 8 and 9 using zero-based indexing. It cannot decrease the third allowed rank below the original third actual rank \(d\), even when that allowed rank becomes virtual in a small palette. The gap upper bound \(F\) is increasing in its predecessor: every inserted value is below the original first successor, whose square is at most \(F(m)\), and the original first successor then has a predecessor at least \(m\). All other old jumps are unchanged. The first-ratio bound persists, and the whole allowed sequence satisfies the relaxed recurrence with \(3.7321>2+\sqrt3\). No inference of richness for a virtual rank is made.

Apply the radial argument of [2695 §§1–2][radial] to this allowed ten-rank list. Its original **theorem statement** is for exactly 21 and ten actual distances, so the needed transfer is of the proof stage, not a direct appeal to that statement. After the all-order gap and seam geometry premises just checked, the §2 word and envelope argument uses only the following count hypotheses:
* the actual seam displacement \(q\) is a retained allowed value (it is realized, so \(\lambda_0/q\le1\));
* the first and successive rank ratio bounds and the third **allowed** lower deficit bound;
* at least 19 distinct original sites beyond \(U,Y\), counted in their radial cells with circle-sign multiplicities, not 19 distinct rank pairs.

The allowed word \(e_j=\min\{k:\lambda_k\ge\lambda_j-q\}\), the relative upper and lower envelopes, every radial record and each of the prefix capacity bounds still enclose all actual records when some labels are unused. A candidate rank that is not realized adds possible slots but removes none. The nonzero original \(U,L,R,Y\) coordinates and their actual contacts are unchanged. The lower seed at permitted rank 7 uses only its explicit lower bound from the third deficit, and the seed for the first rank uses only \(q\ge\lambda_0\), as above. The original capacity checker excludes \(q\le1/18\) because every surviving word accommodates at most 18 records with multiplicity, not enough for the at least \(n-2\ge19\) original sites. The ratio hypotheses at this proof stage already came from the original \(n\)-point failure. In particular no point subset is asked to have rich multiplicities or to realize the full allowed palette.

The public [2715 local theorem][band] expressly accepts at least 21 sites with virtual allowed ranks and the relaxed recurrence just verified, and excludes \(1/18<q\le1/13\) at every such actual internal seam. Hence every actual seam has \(q>1/13\).

Now, if \(D\le107/100\), every actual selected internal seam qualifies for the special-pivot count \(s\). By (1), \(s\ge J-2\ge u+i\), so the geometric condition is automatic. If \(D\ge107/100\), (1) gives \(u+i\le r-2\), which is at most \(4+\lfloor(r-2)/2\rfloor\) for \(6\le r\le10\); otherwise keep the explicit condition in the corollary. In the band \(m\ge w/\sqrt2\) every selected displacement obeys \(q<w\le\sqrt2m\). The criterion forces each to equal \(m\), and any actual selected seam has \(q>\sigma\), proving the stated exclusion of the closed interval up to \(\sigma\).

The theorem is a local-count and proof-stage transfer. The arithmetic guards below have no geometric search, and the radial capacities are those of the pinned public upstream checkers, not an extrapolation of a finite case conclusion. The separate [radial-stage replay](radial-stage.replay.txt) is a fresh exact run of the pinned public 2695 checker on the same allowed-word inputs. No claim about unrestricted order or novelty is made.

    sha256sum -c 2902.sha256
    python3 -IB verify.py | diff -u replay.txt -

[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[count]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
[forest]: https://github.com/blakestone-x/math/blob/15df35347889770b84ee129b79f08935beb58a63/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[ratio]: https://github.com/blakestone-x/math/blob/e9dbab501892bbed99b693c6f9c6c8c154da6b52/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[radial]: https://github.com/blakestone-x/math/blob/1df88bc60e5b94d3b36742e90f04faf3f7e1d1c0/Erdos-132-convex-lattice/twentyone-selected-seam-radial-gap-2695/theorem.md
[band]: https://github.com/blakestone-x/math/blob/5f822ce6167d29e8d96cd1a877b37a3464a95868/Erdos-132-convex-lattice/generic-signed-radial-band-2715/theorem.md
