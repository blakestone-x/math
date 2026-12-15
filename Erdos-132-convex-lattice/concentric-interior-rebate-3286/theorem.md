# A concentric-circle saving at every marked interior column

Use the notation of [3285][top]: \(D>1>d\) are the three greatest original distances, \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Consider an original weak-minimum diameter forest with \(h\ge4\) nontrivial components, exactly one bare component, no original unit pair between diameter isolates, and an original retained path of order \(R\ge8\). Here weak means \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\). Let \(e\) count original diameter isolates with exactly one actual unit partner. Write \(\Lambda=\sum_{L\ge6}(L-4)\), over the retained nontrivial component orders \(L\) of size at least six. A distance is rare if it occurs on at most \(n\) original pairs.

**Theorem.** If \(p-2\sigma^2\le\delta<p\) and \(e\le\Lambda\), there are two rare distances. In particular \(e\le R-4\) suffices, replacing \(2e\le R-4\) in the stated original no-cut top-band family of [3285][top]. At \(n=25,26\), with \(h=4\), the only profiles not excluded by this count are
\[
 (n,R,L,M,e)=(25,8,3,3,5),\quad(26,8,3,3,6),\quad(26,8,3,4,5),
\]
where the component orders are \(R,L,M,2\), with \(R\) largest and \(L\le M\). This is not a claim of realizability of any remaining profile, about configurations with actual cuts, or about full Erdős #132.

### Original equality and marked turns

Suppose failure. We are in the saturated original ledger of [3282 §1][base] and [3285][top]: unit surplus one, no actual cuts, no selected seam, no pins or hidden leaves, every switch and vacant leg marked, exactly one actual ordinary double per vacant jump. In particular the original diameter components are paths; no vertex or pair has been deleted in any count. Let \(A\) be the original active polygon, \(a=|A|\), \(F=S\setminus A,\ s=|F|\). Thus \(s=h+e\) and \(n=a+s\). The six-edge projective bound gives \(D<26/25\) as in the pinned proof.

Take a fully marked original path \(v_0,\ldots,v_{L-1}\) of order \(L\ge6\). Choose the corrected directions of successive diameter edges (negating every other step) in their actual projective order; we may reflect to make them increasing. Consecutive positive angle gaps are below \(\pi/3\) by the original same-row mate spans, as in the marked five-edge obstruction of [3285][top]. The unit condition on successive three-edge chords is
\[
 p=8D^2\sin(\alpha/2)\sin(\beta/2)\cos((\alpha+\beta)/2).
\]
It is symmetric and strictly increasing in each gap in \((0,\pi/3)\). For example differentiating \(\sin(\alpha/2)\cos((\alpha+\beta)/2)\) in \(\alpha\) gives \(\tfrac12\cos(\alpha+\beta/2)>0\). It follows from overlapping consecutive marks that the actual gaps alternate \(\alpha,\beta\). Write \(t=\alpha+\beta,\ T=t/2\). The actual original five-edge chord has squared length \(1-2p\cos t\), by the alternating unit-mark calculation in [3285][top]. Its two endpoints cannot be a diameter edge because the original diameter graph is a forest. Thus its squared length is at most one. Since \(0<t<2\pi/3\), this implies \(t\le\pi/2\), and \(\cos T\ge\sqrt2/2\).

Identify the plane with the complex numbers, translate \(v_0=0\), and rotate \(v_1=D\) real. The first two actual steps are \(D,-D\exp(i\alpha)\). The sum of the first pair is \(D(1-\exp(i\alpha))\), and each following pair is its rotation by \(t\). Put \(O=D(1-\exp(i\alpha))/(1-\exp(it))\). Summing the ordinary geometric progression gives
\[
 v_{2k}=O-O\exp(ikt),\qquad v_{2k+1}=O+(D-O)\exp(ikt)
\]
for each actual site. The two parity rows thus lie on circles with the same center \(O\), of positive radii
\[
 r=\frac{D\sin(\alpha/2)}{\sin T},\qquad
 s_1=\frac{D\sin(\beta/2)}{\sin T}.
\]
The triangle inequality gives \(r+s_1=|O|+|D-O|\ge D>1\). Substituting these radii into the marked relation yields \(p=8rs_1\sin^2 T\cos T\). Odd and even rows exchange the roles of \(r,s_1\).

### A single cannot take both real interior flanks

Let \(U=v_i\) not be on either of the two terminal diameter edges. Thus \(2\le i\le L-3\). Its two original neighbors \(P,Q\) in the actual no-cut active polygon are \(v_{i-2},v_{i+2}\): in the literal row word they are the preceding and following mates on its same row, and no other jump or cut interrupts these original internal positions. These are precisely the two true shared slots of this center in [3285][top] and the original no-hidden scan [2081 §§1–3][scan]. The neighboring vertices are separated from \(U\) along its parity circle by angles \(t\) in opposite directions. In coordinates centered at \(O\), put \(U=(r,0)\) (interchanging radii for the odd row), so \(P,Q=(r\cos t,\ \pm r\sin t)\).

If an actual original single \(X\) with unit support \(U\) ties both \(P,Q\) at \(d\), it lies on their perpendicular bisector. By the original shared-slot comparison [3285][top] / [2594 §3][slots], its unit ray is strictly inside the actual angle \(PUQ\). Since both flanks point to the half-plane \(x<r\), the only possible direction on the perpendicular bisector is toward \(O\), so \(X=(r-1,0)\), even if the unit step passes through \(O\). Direct calculation yields
\[
 \delta=1-XP^2=4r(1-r)\sin^2 T.
\]
In particular \(0<r<1\) and \(1-r<s_1\), so
\[
 \frac{\delta}{p}=\frac{1-r}{2s_1\cos T}<\frac{1}{2\cos T}\le\frac1{\sqrt2}.
\]
But \(p-2\sigma^2=((2-\sigma)/(2+\sigma))p\), and \(0<\sigma<1/25\) gives \(\delta/p\ge (2-\sigma)/(2+\sigma)>49/51>1/\sqrt2\), a contradiction.

### Column count and exact residual list

The original no-cut upper-band slot assignment and its exclusions of the extra two-slot words are precisely [3285][top]. At an interior center above, no ordinary double can use its column: each such double is at a vacant jump and its supports are true terminal sites. There is no cut exit. The one-slot active fallback belongs only to a terminal leaf, and the extra active two-slot words are excluded. Therefore no charge at this interior center survives except from its own actual singles. Each such single takes at most one of its two true flank slots by the preceding argument. The charge is thus at most \(e_U\), the number of same-support singles, instead of the coarse \(1+e_U\) from [3285][top], even when the column is nonempty. This gives \(L-4\) disjoint base savings on each component of order \(L\ge6\); no credit is asserted for \(L=5\).

Summing all original columns yields at most \(a+e-\Lambda\) pairs at \(d\) touching \(A\). Inside \(F\), \(d\) is its diameter if it occurs at all, so by the planar diameter bound \(\mu_F(d)\le s\). Therefore \(\mu(d)-n\le e-\Lambda\le0\), contradicting failure. This argument is a saving at every qualifying interior column, not an assumption that its singles or its neighboring vertices were absent.

At \(h=4\) the four original component orders are \(R,L,M,2\) with \(3\le L\le M\le R\). In the equality row, \(e=n-R-L-M-6\). At \(n\le26\), \(R\ge9\) implies \(e\le R-4\) already. At \(R=8\), failure of \(e\le4\) gives precisely the three stated lists; none has another component of order at least six. The remaining profiles need respectively one, two, and one more pair savings. This proof does not obtain those savings.

[top]: https://github.com/blakestone-x/math/blob/a892bfb0cf3c724c46ca3aa8e731637e12d7f6a3/Erdos-132-convex-lattice/one-bare-no-cut-idle-interior-3285/theorem.md
[base]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/scan.md
[slots]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
