# The minimum displacement of selected seams in the remaining order-21 configurations

Call a realized distance in a 21-point planar set rare if at most 21 unordered pairs realize it. Normalize the two largest distances to \(D>1\) and \(1\), and put
\[
  m=\min_{P\ne Q}|P-Q|,\quad \sigma=D-1,\quad
  w=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
A selected seam consists of a diameter-isolate \(Y\) unit from both \(L,R\), where \(L,R\) are distinct diameter mates of the same pivot \(U\). Its displacement is \(q=UY\).

**Theorem.** In any counterexample to two rare distances on 21 sites, the following hold.

1. If the diameter graph has **two** nontrivial components, then \(m>\sigma\), and the minimum \(m\) is the only distinct length at most \(w\). Every selected seam has \(q=m\).
2. If the diameter graph has **one** nontrivial component and \(m\ge w/\sqrt2\), then \(m>\sigma\) and every selected seam has \(q=m\).
3. In either of these two regimes all selected seams have the same mate span \(\ell=LR\), determined by
\[
       \ell^2=4-\left(\frac{D^2-1-m^2}{m}\right)^2 ,
\]
and any active site has at most one mixed minimum pair with a diameter-isolate.

Consequently the two-component search is entirely in the common-minimum seam regime, and the connected search is either there or below \(w/\sqrt2\). This is a restriction, not a complete order-21 proof.

## 1. Two components

The [full two-component short-minimum result][strict] and the [two-component equality result][equal] give \(m>\sigma\). By the [order-21 frontier reduction][frontier] our original sites have exactly ten actual lengths, a strict minimum \(m<w\), and at least one actual selected seam. As in [the equality proof, §1][equal], for each such seam \(0<\ell<1\) and
\[
q=\sqrt{D^2-\ell^2/4}-\sqrt{1-\ell^2/4}\in(\sigma,w).
\]
The original counts and the active-chord comparison of that proof do not need \(m=\sigma\). We detail exactly which inequalities carry over.

Use its notation \(a,I,u,i,s\): active population, isolate population, omitted fan leaves, unsupported isolates, and multiedge stars, respectively. Its actual two-component unit-word count gives \(u+i+s\le5\). The hypothesis \(m=\sigma\) is not used in deriving that count, nor in obtaining \(D>16/15\) from the selected seam bound \(q>1/13\). In the short-distance part replace the equality with
\[
                    w<2\sigma/\sqrt3<2m/\sqrt3<\sqrt2m .
\]
The first inequality follows by substituting \(2\sigma/\sqrt3\) into \(w^2+\sqrt3w=D^2-1\). The next two use \(m>\sigma\) and \(2/\sqrt3<\sqrt2\). These give all the minimum-dependent estimates in the short-pair count:

* Active pairs at distance at most \(w\) are sibling chords by the same forest comparison (also proved separately in [2787][siblings]). A chord skipping a leaf in its fan is longer than \(w\), so there are at most \(u+s\).
* Short isolate edges do not properly cross, since their length is at most \(w<\sqrt2m\); they cannot meet at nonendpoints on the same line, since \(w<2m\). The supported isolates are exposed by their unit disks. The proof's Euler count keeps the bound \(2I-3+i\).
* The directions of short isolate neighbors at an active site lie in its open cone of width less than \(\pi/3\) toward any original diameter mate. Their pairwise angular cosine is bounded above by \(1-m^2/(2w^2)<5/8\) just as before. A true three-edge diameter path in the nonstar gives a pivot angle greater than \(1/4\) using \(D>16/15\), independently of \(m\). At that pivot the cone intersection has width less than \(4/5\), saving one contact and keeping the mixed total at most \(2a-1\).

The number of all original pairs no longer than \(w\) is thus at most \(2\cdot21-4+u+i+s\le43\). Two actual labels at most \(w\) would each be nondiameter and therefore rich in the putative counterexample, giving at least 44 pairs. This proves that \(m\) is the only label in that interval. In particular every selected \(q<w\) must equal \(m\).

## 2. One component, and consequences shared by both regimes

For one component the exact [connected short-rank theorem][connected] proves that if \(m\ge w/\sqrt2\), every selected displacement equals \(m>\sigma\). We do not apply the two-component 43-pair bound to other lengths in this connected branch. This gives the claimed restriction in both cases.

Since \(q=m\) is the near-circle intersection, \(q+\sqrt{1-\ell^2/4}=\sqrt{D^2-\ell^2/4}\). Squaring gives the displayed \(\ell^2\), so the span is the same for all these original selected seams. Finally, any two distinct isolates at distance \(m\) from one active site have angular separation at least \(\pi/3\): their chord is at least the original minimum \(m\). This is impossible within that site's open cone of width less than \(\pi/3\) toward any actual diameter mate, by the short-pair geometry in the cited proofs. Thus each active site has at most one such isolate neighbor. \(\square\)

This reuses both original-set arguments with their precise geometric bounds; it does not infer any conclusion for the connected case below \(w/\sqrt2\), all values of \(n\), or either branch's remaining configurations.

[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[strict]: https://github.com/blakestone-x/math/blob/d4914dfbd782ce7a1956a72d98ab90e5cf8ee081/Erdos-132-convex-lattice/n21-two-components-short-minimum-2782/theorem.md
[equal]: https://github.com/blakestone-x/math/blob/239f3e92f8ecc31b805578251a19e1e6aa647dee/Erdos-132-convex-lattice/n21-two-components-equality-minimum-2788/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[connected]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
