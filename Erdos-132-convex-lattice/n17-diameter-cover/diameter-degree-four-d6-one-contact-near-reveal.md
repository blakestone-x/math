# Six-chord, one-contact crossings: sole near reveal from the noncontact endpoint

**Proposition.** In the degree-four six-chord case at seventeen points, suppose a true crossing has exactly one extreme contact. The novel label cannot be revealed only by the **noncontact** endpoint at its **near** extreme. With [the sole far reveal exclusion](diameter-degree-four-d6-one-contact-far-reveal.md), a sole reveal from a noncontact endpoint in a one-contact crossing would have to be interior. Interior reveals and other one-contact cases are not excluded here.

Let \(A_0,A_1,A_2,A_3\) be the increasing short arc of the degree-four center \(O\), with gaps \(x,y,z\), oriented \(x<z\), and span \(\delta=x+y+z<\pi/3\). Let \(P\) be the left and \(Q\) the right endpoint of a true crossing. As elsewhere, \(\ell_u=2\sin(u/2)\), \(S_u=\ell_u^2\), and \(n\) is the angleified novel length. Both interiors have old nonunit incidences from both endpoints. All the pairing conventions and the preliminary contraction profiles are as in [the shared novel-label ledger](diameter-degree-four-d6-novel-profiles.md).

## 1. Exact rotor pruning

Suppose the contact is \(Q A_0=1\), and \(P A_0=\ell_n\) is the novel near incidence. In the counterclockwise unit-circle coordinates \(O=0,\ A_0=1\), write \(q=Q\). Since \(Q P=Q A_0=1\), \(P\) is one of the two rotations of \(A_0\) by \(\pm n\) about \(Q\). The positive rotation would have imaginary part \(\operatorname{Im}q(1-\cos n)+(1-\operatorname{Re}q)\sin n>0\), whereas \(P\) lies below the first ray. Thus
\[
 P=q+e^{-in}(1-q).
\]

**Rotor/chord inequality.** If an anchor at offset \(s>0\) from \(A_0\) has \(P\)-incidence equal to the old chord \(\ell_s\), then \(n+s>\delta\). Indeed, writing \(A(s)=e^{is}\), the difference \(P-A(s)\) is \(-i\) times the sum of \(\ell_n e^{-in/2}(1-q)\) and \(\ell_s e^{is/2}\). For \(h=(n+s)/2\) and \(n+s\le\delta\), their inner product is
\[
 \ell_n\ell_s\,\operatorname{Re}(e^{-ih}(1-q))>0.
\]
The last inequality holds since \(\delta<\arg q<\pi/2\), \(|q|<1\) and \(h\le\delta/2\), so \(\operatorname{Re}(e^{-ih}q)<\cos h\). The sum of the two vectors therefore has length strictly greater than \(\ell_s\), contrary to the assumed label. The other orientation is its reflection, with offset measured back from \(A_3\).

Apply this inequality as a homogeneous strict linear condition in the contraction/Fourier–Motzkin profile projection whenever the noncontact endpoint's label at an interior anchor equals the old chord from its near extreme to that anchor. This reduces the 105 raw profiles to 62. The shared-label radius-sign branches, including any lower-dimensional equal-radius possibilities, are those in [the far-reveal proof](diameter-degree-four-d6-one-contact-far-reveal.md#1-radial-comparison-including-equal-radius-branches). Here the near label at one endpoint is novel, so we may omit any extra near-order restriction and use only the shared spans. These eliminate two further profiles:

| Chamber | Before rotor | After rotor | Shared-span/order exclusions | Exact interval rows |
|---:|---:|---:|---:|---:|
| 0 | 28 | 14 | 1 | 13 |
| 1 | 17 | 9 | 0 | 9 |
| 2 | 16 | 14 | 0 | 14 |
| 3 | 3 | 3 | 0 | 3 |
| 4 | 41 | 22 | 1 | 21 |

## 2. Directed interval checks

There is one missing incidence, at an extreme. From the three anchors whose two incidences are known, recover the circle and missing extreme exactly as in [the far-reveal support test](diameter-degree-four-d6-one-contact-far-reveal.md#2-exact-support-and-extension-checks); a redundant reconstruction starts at the two extremes with the projected interval for the novel tag. The relevant change is just that the missing incidence is now at the noncontact endpoint's **near** extreme. Use the complete eight-label palette from the missing incidence, compare the assigned old labels, test the required radial branch, and, where needed, bound possible additions by the 512 directed-interval point reconstructions. Because each interior anchor has two old nonunit incidences, \(1<2\ell_\delta<2\delta\) and the same \([1/2,22/21]\) relaxed scale range covers the supports.

A small/large palette split with only \(x,z\) small is treated by the two-distance primary clustering bound as in the far-reveal packet. One additional boundary family uses the same rotor algebra at a finer scale.

## 3. The two-scale boundary profile

The extra gate is used only for \(P=(n,z,y,x+y)\), \(Q=(1,\delta,y+z,x+y)\) in direct anchor order. It requires \(x,z\le1/1000\), \(\sin y\ge1/2\), \(r_Q\le1/2000\), and the \(y,x+y,y+z,\delta,1\) lengths all at least \(3/4\). The last \(Q\) mean slope \((z-x)/z\), with lower angle \(x+y\), is at most \(r_Q/\sin(x+y)\le1/1000\). Thus \(x/z\ge999/1000\). The radius gate may be checked directly, or deduced when \(\delta\ge1\) and \(4000(1-S_{x+y})\le1\): the same \(Q\) sector inequality as in the far-reveal proof gives \(r_Q<2(1-S_{x+y})\), from the known \(Q A_3=\ell_{x+y}\) and unit \(Q A_0\).

Write \(a=\ell_n,\ b=\ell_x,\ c=\ell_z\). Since \(P\)'s near label is smaller than its next label \(z\), all three are at most \(1/4\). Using the rotor \(P=q+e^{-in}(1-q)\) from Section 1 and \(\operatorname{Re}q=r_Q^2/2\) from the unit \(Q A_0\), expansion of the old incidence \(P A_1=\ell_z\) gives
\[
 c^2=\ell_{x+n}^2-ab\left(r_Q^2\cos((x+n)/2)
                       +\ell_{x+n}\operatorname{Im}q\right).
\]
The bracket is nonnegative and below \(r_Q^2+\ell_{x+n}r_Q\). Dividing by \(\ell_{x+n}+c\ge b\) and using \(x,n\le1/1000\) yields
\[
 0.95a<c-b<a .
\]
Indeed the chord increment \(\ell_{x+n}-\ell_x\) is at least \(n\cos((x+n)/2)\), the error is at most \(a(r_Q^2+\ell_{x+n}r_Q)\), and the upper increment is strictly less than \(a\) by the chord triangle inequality. Also \(c/b<z/x\le1000/999\), so \(a/b<1/100\). These are the exact hypotheses of the [aligned two-scale clustering lemma](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates). At most three primary clusters, each of at most four points, give at most twelve overall.

## Replay

All 105 initial angular profiles are covered: 43 rotor exclusions, two further shared-span/radius exclusions, and 60 interval-closed profiles (16,151 exact cells, maximum depth 40). No interval completion count was needed in the exact replay. A cell reaching a work or depth limit is a hard replay failure. Standard Python 3, no external packages:
`python diameter-degree-four-d6-one-contact-near-reveal.py | diff -u diameter-degree-four-d6-one-contact-near-reveal-replay.txt -`.
