# Strict lower-middle closure when original switches are marked

**Theorem.** Let \(n=25\) or \(26\). Normalize the three largest original distances to \(D>1>d\), and put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Assume original minimum at least \(\sqrt{D^2-1/4}-\sqrt3/2\), original diameter forest with \(h\ge4\) nontrivial components and a retained path of order \(R\ge8\), no original hidden leaves or pins, and \(2p/3<\delta<p-2\sigma^2\). If every actual original switch is marked, then two original distances occur on at most \(n\) unordered pairs each. Actual vacant legs may be missing; actual occupied arms may also be missing in the cut cases already covered by 3293. This completes the strict lower-middle subfamily with no missing switches, not the strict lower-middle absent-switch rows or the full conjecture. In combination with 3302, when only original vacant crossed legs may be missing, the same scoped rarity holds throughout \(2p/3<\delta<p\).

## The sole original lower budget under consideration

By 3293 it remains only \(h=4,R=8,B=3,b=2,f=0\) with no actual cuts. There is one original unhidden \(P_8\), three true bare components and one actual ordinary double at each of the four vacant jumps. Every missing mark is an actual vacant crossed leg, since all actual switches are present. The active population is \(a=14\); the actual nonactive population is \(s=n-a\), and the number of genuine singles is \(e=n-18=7\) or \(8\). The local 3293 geometry still gives \(D<26/25,\ p<51/625,\ D+d>2\), the original literal two-slot classification, the separate \(b=2\) missing-pair allowance, and four full original interior rebates on the long path. We will recover the full special rebate at each bare endpoint, even when one or both of its exact original cross-leg witnesses fail. No extra rebate is used at either nonstar terminal pivot.

## Original wedge comparison at a bare endpoint

Let \(U\) be an actual bare endpoint, \(V\) its only actual diameter mate, and \(P,Q\) the actual adjacent active polygon vertices. The true rays \(UV\) and any true supported ordinary single or double ray \(UX\) lie strictly in the genuine wedge \(PUQ\), by the local visibility for the strict band in 3293 and its exact 2678 geometry. Both ordinary flank spans are positive and at most \(d\); these are genuine same-shore neighbors, not diameter edges or unit crossed legs. The two reference distances \(VP,VQ\) are the appropriate true crossed legs of the two adjacent jumps. An intact one equals \(1\), and a missing one is at most \(d\), as it is not a diameter. For any flank span \(z\), define
\[
 a(z)=(z^2+\delta)/(2z),\quad
 b_1(z)=(z^2+p)/(2Dz),\quad
 b_d(z)=(z^2+p+\delta)/(2Dz).
\]
The cosine of the angle of \(UV\) to that flank is \(b_1(z)\) if intact and at least \(b_d(z)\) if missing. The cosine of the angle of \(UX\) to a paid \(d\)-flank is \(a(z)\); to a paid unit flank it is \(z/2\). Each pair of flank angles partitions the same strict original wedge. A cosine rise corresponds to an angular loss measured by the difference of arcsines. Put \(u=p-\delta\); this band gives \(2\sigma^2<u<p/3<\sigma\).

### No damaged bare endpoint has a single paying both flanks

On a missing flank,
\[
 b_d(z)-a(z)=[p-\sigma(z^2+\delta)]/(2Dz)\ge\sigma/(2z).
\]
Thus if both are missing both mate-ray angles are strictly smaller, impossible. If exactly one is missing, its angular loss is at least \(\sigma/\sqrt{4d^2-1}>\sigma/2\), using the arcsine derivative at \(a(z)\) and that \(z\sqrt{1-a(z)^2}\) is increasing on the original range \(0<z\le d\). For the other, intact flank, a positive compensating gain can occur only for its span \(w<6p/5\). This is the convex endpoint argument of 3300: on \([6p/5,d]\), \(a(w)\le1/(2d)\), \(b_1(w)<1/(2d)\) and \(a-b_1\le\sigma b_1\), so the gain would be strictly less than the missing loss. The inequalities at \(6p/5\) use \(6p/5+5/6<1\), and those at \(d\) use \(u<\sigma\), which is valid in this strict band as well.

If this narrow flank's original vacant jump has any missing leg, the ordinary side product is at least \(D^2-d\ge p+\delta/2>4p/3\) by Ptolemy across the true diameters. This is incompatible with \(w<6p/5\) and the opposite ordinary side at most \(d<1\). Hence it is a fully marked vacant jump. Ptolemy there gives ordinary side product at least \(p\), so \(w\ge p/d>p\). Also \(w^2<(6p/5)^2<6\sigma^2\). Then
\[
 a(w)-b_1(w)=\frac{\sigma(w^2+p)-D u}{2Dw}
 <\frac{\sigma w^2-\sigma^3}{2Dw}< 3\sigma^2 .
\]
Here \(D(2\sigma^2)=\sigma p+\sigma^3\). If the rise is positive, \(a(w)<(1/10+1)/2<3/5\) since \(w<1/10\) and \(\delta/w<1\); the arcsine derivative is less than \(5/4\) between the cosines. Thus the gain is less than \((15/4)\sigma^2<\sigma/2\), again impossible. This rules out a genuine single using both old exterior slots at a damaged bare endpoint. It does not assert the absence of all its singles.

### No damaged bare endpoint pays a double source

There are no cut exits in this residual and the old \(D+d>2\) active fallback is owned by a genuine terminal leaf, not a bare endpoint. A true exterior double charge at \(U\) must be unit to \(U\) and to one actual flank (the ordinary double source side), and at \(d\) to the opposite actual flank (2678/3293). If the latter flank is missing as a mate witness, the reference angle there is strictly smaller by \(b_d-a>0\). On the unit source side the reference angle is also strictly smaller since \(b_1(z)-z/2=[p-\sigma z^2]/(2Dz)>0\), even if its mate witness is missing. This is impossible. Otherwise the source flank itself is missing (as we are considering a damaged bare endpoint) and the target flank is marked. At the source the cosine rise is
\[
 b_d(z)-z/2\ge \sigma/(2z)+\delta/(2Dz)>5\sigma/8
\]
since \(z\le1,\ \delta>2p/3\), and \(p=(D+1)\sigma\). The angle loss is at least that rise. A possible target gain, at span \(w\), has cosine rise \(a(w)-b_1(w)\le \sigma w/(2D)\), using \(D\delta-p<-\sigma^3\). If \(w\ge\sqrt\delta\), then \(a(w)\le a(d)<3/5\), so its angle gain is at most \(5\sigma w/(8D)<5\sigma/8\). If \(w<\sqrt\delta\), weak minimum supplies \(w\ge m_0=\sqrt{D^2-1/4}-\sqrt3/2\). Convexity of \((w+p/w)/2\) on \([m_0,1]\), \(m_0(m_0+\sqrt3)=p\), and \(m_0<p/\sqrt3<48/1000\) give \(a(w)<183/200\) (at \(m_0\), the comparison is \(m_0+\sqrt3/2\); at one it is \((1+p)/2\)). The gain multiplier is less than \(5/2\), and \(w<\sqrt p<2/5\) makes the angle gain less than \(\sigma/2\). Neither gain can compensate the loss at the source. This is all that is required for double exclusion.

## Original count

An intact bare endpoint already has its full special rebate under 3293. At a damaged bare endpoint, exterior contacts are charged only by actual singles, each at most once by the preceding two arguments, so its original exterior debit is at most \(e_U\) rather than \(1+e_U\). Thus all six bare endpoints yield a rebate, in addition to the four true long path interior rebates (all switches present). Keeping the coarse column charge at both long terminal pivots and paying both missing legs separately gives \(a+e-6-4+2=a+e-8\) exterior pairs. Inside original \(F\), the number of \(d\)-pairs is at most \(s\) by the same planar diameter theorem as 3293. Therefore \(\mu(d)-n\le e-8\le0\), a contradiction to failure. The original diameter is rare, giving the two claimed distances.

[Immutable proof antecedents](antecedents.tsv). The analytic proof uses no numerical search. The optional [constant and two-row check](verify.js) reproduces [replay.txt](replay.txt).
