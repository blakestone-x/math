# Six-chord, one-contact crossings: sole interior reveal from the noncontact endpoint

**Proposition.** In the degree-four six-chord residual at seventeen points, a one-contact true crossing cannot reveal the novel label only at an interior anchor from its **noncontact** endpoint. With the [sole far reveal](diameter-degree-four-d6-one-contact-far-reveal.md), [sole near reveal](diameter-degree-four-d6-one-contact-near-reveal.md), and [all-old](diameter-degree-four-d6-all-old.md) exclusions, any surviving one-contact true crossing in the six-chord regime must exhibit the novel label from its **contacting** endpoint. The contacting-only and both-revealing cases remain open.

Use the [degree-four profile setup](diameter-degree-four-d6-novel-profiles.md): positive arc gaps \(x,y,z\), oriented \(x<z\), span \(\delta=x+y+z<\pi/3\), chord length \(\ell_s=2\sin(s/2)\), squared chord \(S_s=\ell_s^2\), and angleified novel label \(n\). The endpoints \(P,Q\) are respectively left and right of the arc. In each pattern write the four incidence labels in direct anchor order, even for \(Q\), whose list decreases. The contact unit and the novel tag are each present once, and the novel tag is interior at the noncontact endpoint. Thus both near values are old and both extremes are doubly known.

## 1. Two additional angle-order arguments

Start with the earlier exact contraction/Fourier–Motzkin profile projection. At the noncontact endpoint let the near angle label be \(a\), an old label. In the orientation where \(Q A_0=1\) and \(P\) is noncontact, \(P\) is the negative \(a\)-rotation of \(A_0\) about \(Q\): in \(O\)-centered coordinates \(A_0=1\), \(P=q+e^{-ia}(1-q)\). This is the [same rotor argument as for novel near lengths](diameter-degree-four-d6-one-contact-near-reveal.md#1-exact-rotor-pruning). If an old \(P\)-incidence to offset \(s>0\) is **no greater** than the chord \(\ell_s\), then \(a+s>\delta\), since otherwise the positive inner-product argument there forces it to be strictly greater than \(\ell_s\). Use the reflected condition for noncontact \(Q\). This is a strict homogeneous linear pruning whenever the older label comparison holds in the chamber.

Next use the shared-span/radial-order branches of [the far-reveal proof](diameter-degree-four-d6-one-contact-far-reveal.md#1-radial-comparison-including-equal-radius-branches), with the following strengthening. Let \(C(s)\) and \(N(s)\) be the increasing angleified incidence functions of the contact and noncontact endpoints, parametrized by their own offset \(s\in[0,\delta]\), measured from the near extreme in each orientation. If \(r_C\le r_N\), then
\[
 C(s)>N(s)\quad\text{for every }s\in[0,\delta].
\]
Indeed if \(C(s)\le N(s)\), the inverse-derivative integral from \(C(s)\) to the contact endpoint's strictly larger final unit label exceeds the inverse-derivative integral from \(N(s)\) to the noncontact final label: integrate first over their common interval, where the smaller radius has the larger (or equal) inverse derivative, and then over the positive extra tail. This contradicts that both remaining angular spans are \(\delta-s\). Consequently whenever two known tags satisfy \(C(s_i)\le N(s_j)\), necessarily \(s_i<s_j\). Add these strict linear comparisons to the smaller-or-equal contact-radius branches. Other branches need not use them. When a strict branch is used as a closed cover of equal-radius phases, this reasoning is still valid on its equality alternative.

Here are the exact counts:

| Chamber | Raw contraction profiles | After rotor | Further order exclusions | Interval-closed |
|---:|---:|---:|---:|---:|
| 0 | 94 | 56 | 3 | 53 |
| 1 | 53 | 31 | 2 | 29 |
| 2 | 52 | 20 | 2 | 18 |
| 3 | 23 | 4 | 0 | 4 |
| 4 | 136 | 97 | 2 | 95 |
| Total | 358 | 208 | 9 | 199 |

## 2. Exact seven-point support checks

In diameter coordinates \(P=0,Q=1\), from squared incidences \(u,v\) the anchor coordinates are \(X=(1+u-v)/2,\ Y=\sqrt{u-X^2}>0\). Both extremes are thus completely known in terms of the three gap variables. The clockwise arc reconstruction from them is exactly the [far-reveal formula](diameter-degree-four-d6-one-contact-far-reveal.md#2-exact-support-and-extension-checks), with the full span \(\delta\). Test the independently recovered third doubly-known anchor, the other old prescribed incidences, the radial orders and palette, and the novel angle box. Use the same overinclusive scale \([1/2,22/21]\): at least one interior anchor has both incidences old and nonunit, so \(1<2\ell_\delta<2\delta\). Even the lower-dimensional equal-radius ratio cells are covered, as in the far-reveal proof. All operations are exact outward-rounded intervals; optionally test the 512 possible extension assignments when a narrowed box warrants it.

## 3. Boundary profiles

The following are necessary refinements tested only in cells satisfying the quoted gates.

* If the only small labels are \(x,z\) (length at most \(1/4\)) and \(y,x+y,y+z,\delta,n,1\) have length at least \(3/4\), the established [two-small-label cluster bound](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates) gives at most \(3\cdot5=15\) points.
* When \(P\)'s first two labels are \(x,y\), \(Q\)'s first three in direct order are \(1,\delta,y+z\), and \(Q\)'s near label is \(z\) or \(x+y\), the two [dominant-\(z\) gates](diameter-degree-four-d6-one-contact-far-reveal.md#dominant-z-two-direct-radiusrotation-bounds) apply without using the actual far label at \(P\). They require only its first two incidences and the unit triangle \(P,Q,A_0\), and are therefore valid here when the local inequalities \(\delta\ge1,\ x,y\le1/100\) hold. Their equivalent exact \(Q\)-radius/rotation inequalities can also be checked directly in other cells of the same label prefix. For the remaining \(x<y<z,\ z>x+y\) profile \(P=(z,n,y+z,\delta)\), \(Q=(1,\delta,y+z,x+y)\), the mean \(P\) slope from \(A_0\) to \(A_2\) is \(y/(x+y)>1/2\), giving \(r_P>\sin z/2\) by the derivative upper bound.
* For the remaining dominant-\(y\) profiles \(P=(u,n,\text{old},\text{old})\) with \(u=x\) or \(z\), and \(Q=(1,\delta,x+y,y)\) or \(Q=(1,\delta,y+z,x+y)\), use the small labels \(a=\ell_x,b=\ell_z,c=\ell_n\). The replayed local gates put them at most \(1/4\), the other labels at least \(3/4\), and \(x,z\le1/1000,\ \sin y\ge1/2,\ r_Q\le1/2000\). The last may follow directly from the radius interval, or from the near \(Q\) squared tag \(\beta=y\) or \(x+y\) using
\[
 r_Q(2\sin^2\delta-1+\cos\delta)\le1-S_\beta,
\]
as in the far-reveal estimate, when \(\delta\ge1\). The rest is precisely the [dominant-\(y\) small-gap rotor/cluster argument](diameter-degree-four-d6-one-interior-reveal.md#4-boundary-refinements-when-y-dominates). It uses only the unit triangle \(P,Q,A_0\) (not a second unit contact), the first \(P\) chord \(\ell_u\), \(P A_1=\ell_n\), and the displayed \(Q\) tags. In the \(Q\) pair \(y+z,x+y\), the last mean slope \((z-x)/z\) makes \(x\) and \(z\) close and \(\ell_n\) nearly their double; the binary determinant certificate caps a primary cluster at three. In the \(Q\) pair \(x+y,y\), the slope \(x/z\) makes \(x\) much smaller than \(z\); if \(u=x\), the two tiniest labels form the binary subclusters, and if \(u=z\), the rotor gives the aligned three-length case \(0.95a<c-b<a\). Both give at most five points in each primary cluster. In all possibilities the total is below seventeen.

## Replay

All 358 profiles are exhausted: 150 rotor exclusions, nine further order/shared-span/dominance exclusions, and 199 exact interval profiles, visiting 57,509 cells at maximum depth 40. No palette-extension count was needed in the final exclusion replay. A cell left unresolved at a depth or work limit is a hard replay failure. Standard Python 3, no external packages:
`python diameter-degree-four-d6-one-contact-interior-reveal.py | diff -u diameter-degree-four-d6-one-contact-interior-reveal-replay.txt -`.
