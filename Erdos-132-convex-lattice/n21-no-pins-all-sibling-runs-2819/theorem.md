# All pin-free two-component diameter forests at order 21 (2819)

For twenty-one distinct planar points, call a positive distance **rare** when at most twenty-one unordered pairs realize it. Normalize the two greatest realized distances to \(D>1\) and one. A **pin** is a diameter-isolate with no unit partner anywhere in the original set.

**Theorem.** If the diameter graph has exactly two nontrivial components and there are no pins, then two distinct distances are rare. The statement allows all fan sizes, any number of real unit cuts, and either placement of a selected seam. The comparison with [2812][short] is precise: its restriction on the lengths of matched-successor gaps is removed. This does not assert the case with pins, connected cases, or unrestricted order twenty-one.

## 1. Inputs and reduction to one imaginary all-minimum chain

Assume failure. Write \(m\) for the minimum, \(\sigma=D-1\), and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). The original diameter graph is a forest and the original palette has ten actual lengths, hence at most eight strictly below one, by [2774][frontier] and [2795][seam]. By [2803][span], one has \(\sigma<m<w<\ell<1\), where \(\ell\) is the common original mate span of all selected seams, and
\[
 m=q(\ell),\qquad q(x)=\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}.
\]
Use \(D<7/6,\ m<1/5\) from [2812, §1][short], whose scale proof in itself has no short-run hypothesis. A matched leaf is an original true diameter leaf with an isolate at distance \(m\). The mixed pairs form a matching by [2797][matching] because every original isolate is supported; a matched leaf's isolate is unit to its unique diameter mate. All original active–active minimum chords are between consecutive true leaves of one mate fan by [2787][siblings] and [2797][matching].

Let
\[
 \omega=\arcsin(m/(2D)),\quad \zeta=\arcsin(m/2),\quad
 \delta=2\omega,\quad\beta=2\zeta,\qquad
 \sin\theta=\ell\sin\omega,\quad 0<\theta<\delta/2 .
\]
Here \(\delta,\beta\) are the minimum angles on the diameter and unit circles respectively, and \(\pm\theta\) is the signed angular offset of a matched leaf's supported isolate. In particular
\[
 C(x)=\sqrt{\sigma^2+4D\sin^2(x/2)}
\]
is the chord between the two radii at relative angle \(x\), with \(C(\theta)=m\) and \(C\) strictly increasing for \(0\le x\le\pi\). These formulas and \(\theta<\delta/2\) are the original [2812, §2][short] calculation. Put \(\varepsilon=\beta-\delta\). The exact relation
\[
 \sin(\varepsilon/2)
 =\sin(\zeta-\omega)
 =q(m)\sin\omega
 <\ell\sin\omega=\sin\theta
\]
uses strict monotonicity of \(q\) on \([0,1]\), \(m<\ell\) and \(q(\ell)=m\). Thus \(0<\varepsilon<2\theta\).

Consider successive matched leaves within one run of consecutive sibling minimum edges. If they are \(t\ge1\) leaf steps apart, choose angular origin at the first, so the intermediate leaf directions are \(j\delta\), \(0\le j\le t\). The directions of their two partners on the unit circle at the common pivot are \(\eta_0\) and \(t\delta+\eta_t\), where \(\eta_0,\eta_t\in\{-\theta,\theta\}\). Their order is increasing, and their interval is the short arc: \(t\delta\le\pi/3\) by the original mate fan, and its possible change is less than \(\delta<\pi/3\). The arc argument of [2812, §3][short] puts every intervening supported hull site on this unit arc in its angular order: the arc sits in the intersection of the original unit disks, and its point in each intervening normal direction is the unique maximizer over the pivot disk. If there is no missing supported side, the arc is a chain of \(p\ge1\) minimum chords with directions \(\eta_0+k\beta\), \(0\le k\le p\). In particular \(p\beta<t\delta+\delta\), and \(p\le t\).

If \(\eta_0=-\theta\), the first next isolate has offset \(-\theta+\varepsilon\in(-\theta,\theta)\) from leaf 1, contradicting the minimum. Thus \(\eta_0=\theta\). Equality of the terminal angles now gives \(p<t\) because \(p=t\) would give \(p\varepsilon=\eta_t-\theta\le0\). Put \(u_k=\theta+k\varepsilon\); then \(u_p=(t-p)\delta+\eta_t\ge\delta-\theta\). At the first \(k\ge1\) reaching \(\delta-\theta\),
\[
 \delta-\theta\le u_k<\delta-\theta+\varepsilon<\delta+\theta.
\]
Leaf \(k+1\) exists since \(k\le p<t\). A strict inequality on the left places the isolate strictly within angular offset \(\theta\) of that leaf, impossible. Hence \(u_k=\delta-\theta\); if \(k<p\) the very next isolate is strictly inside that forbidden window for leaf \(k+2\), which still exists. We deduce \(k=p\), \(t-p=1\), and \(\eta_t=-\theta\). Therefore the only remaining form of an all-minimum chain is
\[
                  p=t-1,\qquad t\delta=(t-1)\beta+2\theta,       \tag{1}
\]
with shifts \(+\theta,-\theta\). All endpoint equalities were retained. The case \(t=1\) is impossible since \(p\ge1\); \(t=2\) is impossible by \(2\delta-2\theta>\beta\) from [2812, §2][short].

## 2. At least nine subunit ranks if \(t\ge4\)

Write \(a_j=2D\sin(j\omega)\) for the chord between leaves \(j\) steps apart, and \(b_j=2\sin(j\zeta)\) for the chord between isolates \(j\) steps apart on the all-minimum unit chain. These are actual lengths for \(j\le t\) and \(j\le p\) respectively. We have \(a_1=b_1=m\). Each \(a_j<1\) by the strict exterior-diameter mate-span bound in [2803, §3][span]. For \(2\le j\le4\) when \(b_j\) is present, \(b_j<a_j\): the function \(\sin(jx)/\sin x\) strictly decreases on \(0<x<\pi/j\), since \(x\cot x\) strictly decreases there (and on all \((0,\pi)\)). For \(j\le5\) when \(b_{j+1}\) is present, \(a_j\le jm<b_{j+1}\). In fact \(\zeta<1/9\) follows from \(m<1/5\) and \(\sin(1/9)>1/10\), and the alternating sine bound gives
\[
 \frac{b_{j+1}}m
  =\frac{\sin((j+1)\zeta)}{\sin\zeta}
  \ \ge\ j+1-\frac{(j+1)^3\zeta^2}{6}>j .
\]
There is another actual length \(c_1=C(\delta-\theta)\) from the first unit-chain site to leaf 1. Since \(\delta-\theta>\theta\), it is greater than \(m\); also \(c_1^2<\sigma^2+m^2/D<2m^2<b_2^2\). Thus \(m<c_1<b_2\).

If \(t\ge5\), use \(a_1,\ldots,a_5\), \(b_2,b_3,b_4\) and \(c_1\), nine distinct subunit lengths by these comparisons. The needed unit chords exist since \(p=t-1\ge4\). If \(t=4\), the six lengths \(m,b_2,a_2,b_3,a_3,a_4\) are distinct. The interior unit site at \(2\delta-\beta/2\) (by (1)) supplies \(C(\delta-\beta/2)\) and \(C(\beta/2)\) against leaves 1 and 2. The three consecutive gaps in
\[
                   \theta<\delta-\beta/2<\beta/2<\delta-\theta
\]
all equal \(\beta-\delta\) by (1). These two lengths and \(c_1\) are strictly between \(m\) and \(b_2\), again filling nine distinct subunit ranks. Both cases contradict the original palette.

## 3. The last \(t=3\) chain

Here the middle unit site is at \(3\delta/2\) by (1), and supplies \(C(\delta/2)\) and \(C(3\delta/2)\) against actual leaves. Write \(c_j=C(j\delta-\theta)\) for \(j=1,2,3\), the actual lengths from the first unit site. Angular monotonicity gives
\[
 m<C(\delta/2)<c_1<C(3\delta/2)<c_2 .
\]
It remains to place these relative to \(b_2,a_2,c_3,a_3\). Now \(\theta=3\omega-2\zeta\), with \(0<\omega<\zeta<1/9\).

* The half-angle in \(c_2\) is \(\omega/2+\zeta<3\zeta/2\). Sine concavity yields \(\sin(3\zeta/2)\le(3/2)\sin\zeta\), so \(c_2^2/m^2<1+(7/6)(3/2)^2=29/8\). But \(b_2^2/m^2=4-m^2>99/25\), giving \(c_2<b_2\). We already know \(b_2<a_2\).
* The half-angle in \(c_3\) is \(3\omega/2+\zeta>5\omega/2\), and \(\sin(5\omega/2)>(12/5)\omega>\sqrt D\,\sin(2\omega)\) by the alternating sine bound, \(\omega<1/9\), \(D<7/6\). This gives \(a_2<c_3\).
* Conversely \(\zeta=\arcsin(D\sin\omega)\le D\omega/\sqrt{1-m^2/4}<6\omega/5\), by the integral bound on \(\arcsin\). Thus \(3\omega/2+\zeta<27\omega/10\), giving \(c_3^2/m^2<1+(27/10)^2/D<829/100\) by sine concavity. But \(a_3^2/m^2=(3-4\sin^2\omega)^2>(74/25)^2>829/100\). Therefore \(c_3<a_3\).

All nine strictly ordered lengths \(m,C(\delta/2),c_1,C(3\delta/2),c_2,b_2,a_2,c_3,a_3\) lie below one, because \(a_3<1\). This excludes the last case of (1).

## 4. Restoring the original count

Every successive matched-leaf interval in an arbitrary sibling run therefore contributes a missing supported hull side. The distinctness argument from [2812, §3][short] uses neither a bound on \(t\) nor a cut restriction: intervals in one fan have disjoint interiors, and a side cannot be charged from two different pivot circles, since two different active unit centers cannot have two common isolates (their circle intersections are farther than one under \(D<7/6\)). Within a run of \(f\) leaves with \(l>0\) matches, its \(f-1\) sibling edges and \(l\) mixed pairs lose at least \(l-1\) supported minimum sides, leaving at most \(f\); the \(l=0\) case is immediate. The true-leaf rosters are disjoint. Other actives contribute at most one mixed minimum each. All isolates are supported, and as in [2812][short] every inactive minimum chord is a supported hull side because \(D+m<\sqrt3\). Subtract the missing sides from their number. With \(a\) actives and \(I\) isolates the result is \(\mu(m)\le a+I=21\), contradiction.

## Reproduction and scope

The proof is analytic. [Controls](controls.md) give exact bracketed examples of the exceptional forms before the palette is imposed and an earlier weak-boundary warning. The examples are not proofs or premises; in particular they are not order-21 failures. Run `sha256sum -c 2819.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. No proof after 2812 or any pending chart claim is needed.

[short]: https://github.com/blakestone-x/math/blob/700db6b6f14f28a4f1b43dacb7d8b77e82ed13fc/Erdos-132-convex-lattice/n21-no-pins-short-sibling-runs-2812/theorem.md
[frontier]: https://github.com/blakestone-x/math/blob/a11b9872f61147abb3e0c94baaea0ba2adee16ab/Erdos-132-convex-lattice/n21-two-residual-branches-2774/theorem.md
[seam]: https://github.com/blakestone-x/math/blob/a3f9f7f66dd0ee1778478050e1f09e79d44301da/Erdos-132-convex-lattice/n21-minimum-selected-seams-2795/theorem.md
[span]: https://github.com/blakestone-x/math/blob/1201dabdd607625fed3483c662698a384b2a9db7/Erdos-132-convex-lattice/n21-common-seam-beyond-short-band-2803/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/7810ba93e64926682c548e518363c7e95f4073e2/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
