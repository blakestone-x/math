# Two exceptional regions must share interface in a minimizing rectangle

Let a free-wall rectangle have short side one. Prescribe \(r\ge2\) ordinary areas, each at least \(166\), and two exceptional areas \(2/5,2/5\). Among all labeled finite-perimeter partitions, minimize internal interface length, counted once. In every minimizer and for every generic choice of one pure transverse cut per ordinary label, the two exceptional labels share more than \(7/50\) of interface length in the dominant interior block of [3358][L]. Interface means the one-dimensional Hausdorff measure of the intersection of their reduced boundaries inside the open block.

## 1. Perimeter of a region away from both short ends

Let \(F\) have finite perimeter in \(R=(0,W)\times(0,1)\), and let it be absent almost everywhere on a positive-width collar of both \(x=0\) and \(x=W\). If its area is \(v\), then
\[
P(F;R)\ge\min\{2,\sqrt{2\pi v}\}.
\]
Indeed, if almost every horizontal slice has positive mass, there are at least two jumps on almost every such slice because of the empty ends. Integrating its directional variation proves the lower bound \(2\). Otherwise choose a trace-good zero-mass horizontal slice, with no charge from the perimeter measure, from the positive-measure family of empty slices; see the BV trace and slicing argument in [2608][BV]. Cut there. Each of the two parts is reflected across its original horizontal wall (bottom or top, respectively) and extended by the empty set beyond the remaining sides. The new seams do not add perimeter: the two traces at the reflecting wall agree, and the cuts and ends used for extension have zero trace. For part \(i\) of area \(v_i\) and original relative perimeter \(p_i\), the doubled set has area \(2v_i\) and perimeter \(2p_i\). The planar isoperimetric inequality gives \(p_i\ge\sqrt{2\pi v_i}\), also valid if \(v_i=0\). Sum, using \(p_1+p_2=P(F;R)\) and \(\sqrt{v_1}+\sqrt{v_2}\ge\sqrt v\).

## 2. Merging one exceptional region

Put \(K=\sqrt{4\pi/3-\sqrt3}\), \(c=\sqrt{\pi/2}\), and \(d=\pi/3+\sqrt3/2-1/5\). The comparison in [3358][L] has length \(r-1+d\). For a minimizer, denote by \(m,n\) the two exceptional masses in the dominant interior block, and by \(u=4/5-m-n\) their total mass elsewhere. By [3358][L], \(0\le u<26/125\), and because neither label loses more than \(u\), \(m,n>24/125\). Outside this block the [3352][C] collar bounds, with the two exceptional labels merged and \(\phi(s)=\min(1,K\sqrt s)\) subadditive, give length at least \(r-2+\phi(u)=r-2+K\sqrt u\).

In the dominant block, merge all ordinary colors other than the two trace colors into one trace color as in [3359][P], leaving the exceptional labels unchanged. Append pure collars at both short ends. This cannot increase length or change the exceptional common interface length \(t\), and each exceptional label is absent near the ends. Apply §1 to the region of mass \(n\). Since \(n\le2/5<2/\pi\), its relative perimeter is at least \(\sqrt{2\pi n}\). Its interfaces with the two ordinary labels together have length at least \(\sqrt{2\pi n}-t\); a finite-perimeter partition has exactly two traces at almost every internal boundary point. Merge the region of mass \(n\) into the ordinary label with which it shares the larger interface. Only that pair's interface disappears in this merge; its former interface with the remaining exceptional label still separates two colors. The removed length is at least \((\sqrt{2\pi n}-t)/2\).

After the merge the short-end collars still have their distinct original ordinary colors, and can be extended without length cost. The one-exception interior-block lower bound in [3352, §2][C] now gives length at least \(1+\phi(m)=1+K\sqrt m\) for the merged partition. Thus the original dominant block cost is at least \(1+K\sqrt m+c\sqrt n-t/2\).

## 3. Comparing with the trial

The derivatives of \(K\sqrt s\) and \(c\sqrt s\) are both less than two on \([24/125,2/5]\). By integration and \((2/5-m)+(2/5-n)=u\),
\[
K\sqrt m+c\sqrt n\ge (K+c)\sqrt{2/5}-2u .
\]
Also \(K\sqrt u\ge2u\), including at zero, since \(u<26/125<K^2/4\). Substituting the combined block lower bound in the trial upper bound gives
\[
t\ \ge\ 2\big[(K+c)\sqrt{2/5}-d+K\sqrt u-2u\big]
\ \ge\ 2\big[(K+c)\sqrt{2/5}-d\big]\ >\ 7/50 .
\]
For the strict numerical inequality use \(K>1.5673,\ c>1.2533,\ \sqrt{2/5}>0.6324,\ d<1.7133\), yielding a lower bound greater than \(2(2.8206\cdot0.6324-1.7133)=0.14089488\). All decimal bounds here can be checked by rational enclosures for \(\pi,\sqrt3\) and squaring; see the supplied certificate.

The positive-length shared boundary is forced even for disconnected competitors and with exceptional area outside the dominant block. The theorem does not prove that the common interface consists of one edge or give the optimal interior profile. No priority claim is made.

[L]: https://github.com/blakestone-x/math/blob/5bf8b20768d693d380175fe3c5c61537b4b65890/Square-Partitions/rectangle-two-exception-localization-3358/theorem.md
[P]: https://github.com/blakestone-x/math/blob/267cc2873fadae9c7ca17f0ab6aa72467a9057fd/Square-Partitions/rectangle-annexed-block-profiles-3359/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[BV]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/anisotropic-rectangle-bv-profile-2608/README.md
