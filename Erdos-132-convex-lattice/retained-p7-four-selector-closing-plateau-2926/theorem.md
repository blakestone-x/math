# Four equal selectors and two actual closing marks on a retained P7 (2926)

Normalize the two largest distinct distances of a finite planar set to \(D>1\) and one. Suppose its original diameter graph is one tree apart from isolates, whose extreme-mate reduction retains the seven-vertex path \(P_0,\ldots,P_6\). Only strictly intermediate true leaf mates are suppressed in this description, never deleted from a length set. A selected pivot is an actual retained internal pivot with an original diameter-isolate unit from both its actual extreme mates. Its displacement is its distance from that isolate.

**Theorem.** If four of the five internal pivots have actual selected seams of one common displacement \(q\ge1/13\), and both original same-row closing legs \(P_0P_6,P_1P_5\) are unit, then there are at least eleven distinct original distances. The theorem does not assume that \(q\) is the minimum, or restrict pins, actual cuts, omitted leaves or population.

**Corollary.** For 21 sites with the same original connected retained-seven geometry, if there is no original unit pair of diameter-isolates, exactly three omitted leaves and at least one pin, then there are two distinct distances each realized by at most 21 unordered original pairs. A pin is an original diameter-isolate with no unit partner anywhere in the set. This leaves the pin-free three-omission branch and other retained orders open.

## 1. Original angles, actual common-seam masks and diameter scale

Assume at most ten original distances. An actual four-run with common \(q\ge1/13\) is impossible here. Use the completion argument of [2835][four], not just its numerical bound of fourteen sites. [2822][shape] gives six actual outer radius-one sites \(V_2,V_5,V_1,V_4,V_0,V_3\) in the step-three heptagon order, with selected isolates at \(\lambda V_5,\lambda V_1,\lambda V_4,\lambda V_0\), \(0<\lambda<1\). The step-three outer chord is the original rescaled diameter \(D_0=2\sin(3\pi/7)>1\), and the step-three mixed chord is the original rescaled second distance because the indicated supports are actual. The displacement divided by that second length remains at least \(1/13\), so the same original sites satisfy [2827][complete]. Every original point is on its two heptagons or at the center; the seventh outer point would complete the actual diameter cycle. Only an outer point can be active: a mixed squared chord is at most \((1-\lambda)^2+\lambda D_0^2<D_0^2\), because \(1-\lambda<D_0^2\); inner chords and center chords are also strictly smaller. Hence at most six original actives, contradicting the seven retained.

Mark the four common-displacement pivots. The unmarked place cannot be first or last, and genuine path reversal interchanges places two and four. Thus the two representatives, writing actual half-turns, are \((a,a,b,a,a)\) or \((a,b,a,a,a)\). The unmarked place is only unmarked in this chosen roster; the proof does not presume the absence of another selected site there. Strict monotonicity of the near-circle displacement in the mate span makes the four marked half-turns equal.

The original geometric order and unit arc argument of [2265 §§1–2][word] apply before its separate minimum hypothesis. The even and odd retained rows are each in increasing order around the active hull; the closing legs are exactly the two displayed original pairs. The oriented directions \(E_j=(-1)^j(P_{j+1}-P_j)/D\) sweep positively with total turn below \(\pi\): a one-endpoint advance of chords between the strictly convex rows strictly turns them, and the directed chords remain on the same strict angular side of the first by the signed heights over \(P_0P_1\). The retained mate spans are strictly below one, so \(0<a,b<\pi/6\). The original adjacent Ptolemy products and wrap calculation of [2854 §1][scale] give \(\sqrt{24}\tau+2\psi\le\pi\), \(\tau=\arccos((D+1)/(2D))\), \(\psi=\arccos(1/D)\). At \(D=1.194\) the lower bounds \(\tau>.4058,\psi>.578,\sqrt{24}>4.898\) contradict \(\pi<22/7\). This scale proof is independent of the mixed-matching theorem's hypotheses. Therefore \(D<1.194\). For the actual near seam of span \(\ell<1\),
\[
 D^2=1+q^2+2q\sqrt{1-\ell^2/4}.
\]
Since \(q\ge1/13\), this implies \(D>16/15\); also \(q<w<.219\), \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The lower diameter bound did not assume that \(q\) was the minimum.

## 2. Both actual closing marks fix the missing angle and diameter

Use complex coordinates with \(P_0=0,E_0=1\). Set \(T=4a+b\in(0,\pi/2)\), \(s=\sin a,\ c=\cos a,\ x=s^2\). Put \(U=e^{-\mathrm iT}(P_5-P_1)/D\). The other actual closing leg in this normalization is \(U-2\mathrm i\sin T\), since the extra displacements are \(E_0-E_5=1-e^{2\mathrm iT}\). Thus both closing legs being unit is equivalent to \(\operatorname{Im}U=\sin T\) and \(D^{-2}=|U|^2\).

Let \(X=e^{2\mathrm i a},Z=e^{2\mathrm i b}\). In **mode 0**, the profile is \((a,a,b,a,a)\) and the six directions are \(1,X,X^2,X^2Z,X^3Z,X^4Z\). The signed sum \(-E_1+E_2-E_3+E_4\) gives \(U=4\mathrm i s\cos(a+b)\). Hence
\[
 D^{-2}=(4s\cos(a+b))^2,\qquad
 \sin(4a+b)=4s\cos(a+b).
\]
Expand the sine at \((a+b)+3a\) and use \(\sin3a=s(3-4x)\), \(\cos3a=c(1-4x)\). This gives \(\tan(a+b)=s(1+4x)/(c(1-4x))\). Consequently \((\cos b,\sin b)\) is the positive unit normalization of \((1-4x+8x^2,\,8sxc)\).

In **mode 1**, the profile is \((a,b,a,a,a)\) and the directions are \(1,X,XZ,X^2Z,X^3Z,X^4Z\). The same signed sum gives \(U=2\mathrm i(\sin(2a+b)-s\,e^{\mathrm i(b-a)})\). The imaginary equation simplifies to \(\sin(2a-b)=4x\sin(2a+b)\), and the norm equation gives
\[
                  D^{-2}=\sin^2 T+4x\sin^2(b-a).
\]
Since \(0<a,b<\pi/6\), \((\cos b,\sin b)\) is the positive unit normalization of \(((1+4x)(1-2x),\,(1-4x)\,2sc)\). Neither mode treats any switch across an omitted leaf as an original marked switch.

## 3. Directed one-scalar check of the two actual modes

The standalone checker subdivides \(s\in[0,1/2]\) with closed children. For each box it obtains \(c,\sin b,\cos b,\cos T,D\) from the explicit equations, using positive roots and the original reciprocal-diameter bounds before inversion. The angular tests use \(b<\pi/6\), \(T<\pi/2\); the physical mate span is \(2Ds<1\); the measured displacement is \(q=Dc-\sqrt{1-D^2s^2}\). It constructs the original retained positions by multiplying interval rotation vectors and adding alternating directed displacements. The actual selected site at marked \(P_j\) is
\[
          P_j+\frac{q}{2Dc}(P_{j-1}+P_{j+1}-2P_j).
\]
The four selected sites are distinct: the original positive arc comparison in [2265 §2][word] supplies at most two active supports per isolate, and these four actual extreme pairs are distinct.

Every one of the measured pairs on the seven retained sites and four selected isolates, except the six retained path edges, is an original nondiameter pair. Indeed an additional diameter among nonconsecutive retained vertices would close a tree cycle, and selected sites are original diameter-isolates. A strictly over-one lower bound on such a chord excludes a box. Otherwise the checker encloses all measured squared distances and greedily selects nonoverlapping closed brackets in increasing right-endpoint order. Eleven disjoint brackets of actual measured pair distances exclude an original at-most-ten palette. The argument neither measures an unrealized distance nor deletes an existing original point. All decisions are necessary; division, products and square roots use the directed \(2^{-23}\) grid with checked integer/BigInt arithmetic. A limit stop is unresolved, not an exclusion.

The exact author replay closes mode 0 in 209 visits and mode 1 in 273, both at depth at most eleven and with zero unresolved. The separate integer roster script checks both original reflection roles and the signed closing sums.

## 4. Consequence for the original P7 with three omitted leaves and a pin

In a 21-site failure, the original diameter tree makes \(D\) rare, so every nondiameter distance occurs on at least 22 pairs. If \(m\le w/\sqrt2\), use the original short-minimum corollary of [2882][omitted], valid with three omissions. Otherwise [2793][normal] supplies ten actual labels and \(q=m>1/13\) for all actual selected seams. In the no-cut original count [2882 §1][omitted],
\[
 \mu(1)=e+B+J,\qquad e\le6,\quad B=11-i,\quad J\le b+2
\]
for three omitted leaves, \(i\) true pins, \(b\) actual internal selections, and \(J\) actual doubles. Here \(e\) counts the four original switches and two closing legs. The four-run exclusion above did not assume closing legs, so \(b\le4\), \(J\le6\). If \(i\ge1\), richness forces exactly \(i=1,e=6,J=6,b=4\). The plateau theorem now contradicts the two true closing marks and four actual selected sites.

For the pin-free three-omission strong-band case, the same count gives \(b=3\) with both ordinary doubles and all marks, or \(b=4\) with both ordinary doubles, exactly one closing leg absent, and all four original switches present. These are only necessary cases, not an exclusion of the pin-free branch.

    sha256sum -c 2926.sha256
    python3 -IB roster.py | diff -u roster.replay.txt -
    env -u NODE_OPTIONS -u NODE_PATH node --max-old-space-size=128 verify.js | diff -u replay.txt -

[shape]: https://github.com/blakestone-x/math/blob/3491fbf8d9a6505e05ea3e4365b859d70cfd056b/Erdos-132-convex-lattice/four-equal-seam-run-heptagon-2822/theorem.md
[complete]: https://github.com/blakestone-x/math/blob/1b7d8aca03fcdeaa09ace2247d9c7459b59eecb2/Erdos-132-convex-lattice/heptagon-sharp-fourteen-completion-2827/theorem.md
[four]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[word]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[scale]: https://github.com/blakestone-x/math/blob/c72fd2815176a9f6bae9c9adba82248e8411e675/Erdos-132-convex-lattice/retained-seven-mixed-matching-2854/theorem.md
[omitted]: https://github.com/blakestone-x/math/blob/003211d45f4222878c9a92614e707e584f983dae/Erdos-132-convex-lattice/n21-retained-p7-large-omissions-no-cut-2882/theorem.md
[normal]: https://github.com/blakestone-x/math/blob/b1fb7a55243b636c58522271b1115691ac9feabb/Erdos-132-convex-lattice/connected-short-rank-band-2793/theorem.md
