# Original two-omission retained P9 cannot reach unit-ledger saturation (3020)

Let \(S\) consist of \(n\ge21\) distinct planar sites, with at most ten positive distances. A realized distance is rare if it occurs on at most \(n\) original unordered pairs. Normalize the two largest distances to \(D>1\) and one, and let \(m\) be the original minimum. Suppose there is one original nontrivial diameter tree with retained extreme-mate path \(P_0,\ldots,P_8\), and exactly two strictly intermediate original true leaf mates omitted in describing the path. A cut is an original unit pair of isolates, and a pin is an original isolate with no unit partner.

**Theorem.** If there is no cut, \(m\ge D-1\), and there are at least four original pins, then two distinct distances are rare. This is the retained-nine, two-omission saturation only. No statement about retained ten, smaller pin counts, another omission count, actual cuts, the short-minimum band or unrestricted orders is made.

## 1. Original population and exact mask

Assume failure. The original diameter tree makes \(D\) rare, so every nondiameter length has at least \(n+1\) original pairs. By actual seam presence [2689] at \(n=21\) and [2949] at \(n\ge22\), followed by the exact-ten transfer [2946], there are ten original lengths and each actual selected internal seam has displacement \(q=m>1/13\). Here \(m\ge D-1\) lies in the transfer's \(m>w/\sqrt2\) band because \(w<2(D-1)/\sqrt3\), obtained from \(w^2+\sqrt3 w=D^2-1\).

By the original no-cut census [2265 §§1–2], if \(i\) is the actual pin count, \(e\le8\) the actual active unit count and \(J\) the actual doubles, then
\[
\mu(1)=e+(n-11-i)+J .
\]
Each actual double is a selected internal seam or one of two ordinary inward junctions. [2835] forbids any four consecutive actual internal selectors; among seven pivots there are at most six, so \(J\le8\). Hence \(12+i\le e+J\le16\), which gives \(i\le4\). At \(i=4\) the actual roster has all eight active marks, both ordinary doubles, and six internal selectors, leaving the sole hole at pivot 4. Its actual switch pattern sees original raw boundary spokes, not projected marks after omission.

## 2. Signed original parity and positivity

Orient the original retained half-period as in [2265] and [2849]. Each of the seven full half-turns is the sum of its ordered positive raw half-turns; this uses the actual original one or two split fan groups. All seven sizes are positive and sum to nine. Each original marked switch connects the last raw half-turn of its first group and first raw half-turn of its second. This is the raw incidence of [2265 §§1–2] and [2874]; the original three-arm distances give the complementary equation
\[
8\sin u\sin v\cos(u+v)=1-D^{-2}.
\]
It is strictly increasing in each coordinate because the derivative's cosine is, respectively, \(\cos(2u+v)\) or \(\cos(u+2v)\), positive when both raw half-turns are strictly below \(\pi/6\) by the actual span cap. The physical complement is therefore a decreasing involution. All six selected full half-turns equal \(a>0\), since the common near displacement strictly increases with actual extreme span, hence with full half-turn.

For each original composition, form a graph on the nine raw variables and one common \(a\) node. The actual switch edges have odd parity (complement), whereas each selected singleton has an even edge to \(a\) (equality). Along paths from \(a\), even parity means the raw variable is \(a\), odd means it is the complement of \(a\); parity conflict in that component forces \(a\) to equal its complement. If any positive raw variable of a selected split equals \(a\), the positive sum cannot equal \(a\). No other conflict or unanchored component is rejected by this finite filtering.

There are exactly 28 original compositions: distribute two additions among seven labeled singleton groups with repetition. The exact integer verifier enumerates all of them without reversal quotient or numeric search. After the stated sound parity filter the two possible shapes are
\[
 (1,1,1,3,1,1,1),\qquad (1,2,1,1,1,2,1).
\]
In the first, the marked selected singleton neighbors on each side make \(a\) the involution fixed point, and both boundary raw half-turns of group 4 are \(a\). Thus the full-turn list is \(a,a,a,a+d,a,a,a\) in half-turn units, with \(d=a+b\) and the interior raw half-turn \(b>0\). In the second, selected singleton groups 1,3,5,7 equal \(a\), and each of the selected split groups 2,6 has both raw half-turns equal to the common complement, so that complement is \(a/2\). Group 4 is a singleton complemented to its marked neighbors and also equals \(a/2\). Thus the same list holds with \(d=-a/2\).

## 3. Two explicit closing lengths

For either list, use the actual positive orientation \(V_k=(-1)^k(P_{k+1}-P_k)/D\), \(V_0=1\). Set \(x=e^{2\mathrm i a},t=e^{2\mathrm i d}\); then \(V_k=x^k\) for \(k<4\), and \(V_k=t x^k\) afterwards. The original wrapping leg comparison [2849 §1] gives \(14a+2d<\pi\), because the two actual nondiameter legs debit the positive \(2\arccos(1/D)\). The two unit-closed legs are \(P_0P_8\) and \(P_1P_7\). Their normalized complex sums are
\[
 F=(1-x)(1+x^2)(1+t x^4),\qquad
 G=-x(1-x+x^2)(1-t x^3).
\]
These follow directly by summing the eight and six actual diameter increments; no inside positions are hypothesized. For our \(d\ge a\) or \(d=-a/2\), the angle bound makes all of the following factors nonnegative, with the denominators and sine positive:
\[
 |F|=8\sin a\cos(2a)\cos(4a+d),\qquad
 |G|=2(2\cos(2a)-1)\sin(3a+d).
\]

For the first shape let the comparison value be \(d=a\), so \(t=x\). The literal Laurent polynomial identity is
\[
 x^8\{F(x)F(x^{-1})-G(x)G(x^{-1})\}
 =-(x-1)^4(x+1)^2(x^2+1)^3(x^4+1).
\]
The supplied checker independently multiplies the original increment polynomials and verifies this exact factorization. On the arc \(0<a<\pi/16\), forced by actual \(7a+d<\pi/2\), the right side divided by \(x^8\) is a strictly negative real number: remove the phases from the four factors to obtain positive \((2\sin a)^4\), \((2\cos a)^2\), \((2\cos2a)^3\), and \(2\cos4a\), respectively, all with total phase \(x^8\). Thus \(|F|<|G|\) already at \(d=a\). Up to the actual value \(d>a\), \(4a+d,3a+d\) stay between zero and \(\pi/2\) by the actual wrap, so the first magnitude decreases and the second increases. They cannot be equal.

For the second shape, \(13a<\pi\) and \(d=-a/2\). The ratio satisfies
\[
 \frac{|F|}{|G|}
 = \frac{4\sin a\,\cos(2a)\cos(7a/2)}
         {(2\cos(2a)-1)\sin(5a/2)}
 \ge \frac85\frac{\cos(2a)}{2\cos(2a)-1}\cos(7a/2)>1 .
\]
Indeed \(\sin(5a/2)\le(5/2)\sin a\) by monotonicity of \(\sin u/u\) on this interval, the cosine ratio is at least one, and
\(\cos(7a/2)>1-\tfrac12(11/13)^2>5/8\), since \(7a/2<7\pi/26<11/13\). This is also incompatible with equal actual marks. Both possible original shapes are excluded.

## Scope and replay

Public [2874] supplies exact order-21 original raw incidence and signed complement machinery in different literal pin rosters. This proof does not assume its positional certificates or inherit rarity from a smaller population. The literal midpoint factorization is reconstructed in this packet's own verifier; no unpublished earlier packet is an antecedent. Run python3 -IB verify.py and compare replay.txt. The public theorem pins are in sources.tsv.

[2265]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2689]: https://github.com/blakestone-x/math/blob/9734c335a79aefbf5816e050a2e60e42f6da9ca7/Erdos-132-convex-lattice/twentyone-one-two-components-no-seam-2689/theorem.md
[2835]: https://github.com/blakestone-x/math/blob/7d9ad96abf334997b3dcfe7ca163d3053887ac63/Erdos-132-convex-lattice/four-seam-run-sharp-fourteen-synthesis-2835/theorem.md
[2849]: https://github.com/blakestone-x/math/blob/21566dda63a1ea2a9e77cf4dfeb414da819c5d4a/Erdos-132-convex-lattice/connected-long-mixed-matching-2849/theorem.md
[2874]: https://github.com/blakestone-x/math/blob/aeaced1ecfee711b3c2d0d98acbb6df1d4566733/Erdos-132-convex-lattice/n21-retained-p9-max-pin-one-two-omissions-2874/theorem.md
[2946]: https://github.com/blakestone-x/math/blob/4542eb9ce520bd9e2eaee64645f421f5c3096495/Erdos-132-convex-lattice/all-order-connected-selected-minimum-transfer-2946/theorem.md
[2949]: https://github.com/blakestone-x/math/blob/585a942ac7d5a92ca35e6b0deb41fb8307b18a1c/Erdos-132-convex-lattice/beyond-order-21-original-seam-presence-2949/theorem.md
