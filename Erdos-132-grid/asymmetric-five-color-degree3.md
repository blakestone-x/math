# Five line distances from nonsymmetric AP-three anchors: cubic parameter bound

**Theorem (computer-assisted).** If a planar set has at least 17 points, at most eight distinct distances, and four collinear anchors with exactly five distinct inter-anchor distances, then a positive ratio of consecutive gaps that parametrizes its anchor line is algebraic of degree at most three. More precisely, up to reversal and scale, the gaps are \((1,1,t)\) with \(t\ne1,2\) or \((1,t,1+t)\) with \(t\ne1\), and in either case \([\mathbf Q(t):\mathbf Q]\le3\).

This is an algebraic reduction, not a claim that any of these parameters can be realized. It does not treat the six-line-distance family.

## The two gap families and their AP

For consecutive gaps \(a,b,c\) there are six possibly different positive distances \(a,b,c,a+b,b+c,a+b+c\). The largest is unique. Excluding \(a=c\), a collision can arise only from an adjacent pair of equal gaps, or from an outer gap equal to the opposite sum. Up to reversal and scaling, these possibilities give the two displayed families. The equalities at the excluded \(t\)'s yield fewer than five line distances. Symmetric gaps \(a=c\) have at most four line distances, so are already outside this theorem.

The four anchor lines are \(0,1,2,t+2\) and \(0,1,t+1,2t+2\) respectively. The three-term AP is the initial three anchors in the first family and the first, third and last in the second. There can be no extra point on their line: by the [five-collinear result](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md), at size at least 17 every five collinear points are an AP, and a subset of four of those five has at most four inter-anchor distances. Thus there are at least 13 off-line points. Each ordered radius triple to the AP determines the horizontal coordinate and the squared height, so supports at most two off-line points. At least seven distinct ordered AP triples must occur.

## Generic radius exclusion

Pad the squared-distance palette to eight ordered distinct positive colors. Five colors are known squares of the line lengths, three are unknown. For an anchor of coordinate \(a_i\) after the first two anchors \(0,1\), its squared radius equation is
\[
 W_i=r_i+(a_i-1)r_0-a_i r_1+a_i-a_i^2=0.
\]
The formula follows from \(r_i-r_0=-2a_i x+a_i^2\). The ranking of the radii is determined by the midpoints of pairs of anchors. The only ambiguous comparison is between the two middle midpoint sums, and it is decided by the sign of \(c-a\). Thus the exact order/tuple patterns are constant on each of the three chambers \(0<t<1,\ 1<t<2,\ t>2\) of the first family, and both chambers \(0<t<1,\ t>1\) of the second. The verifier tests their representative dyadic parameters so these midpoint computations are exact.

Over \(\mathbf Q(T)\), two rows per profile determine an affine flat. Enumerate compatible intersections, discarding any palette forced to have a zero or two equal colors. Prune only when there are fewer than seven compatible profiles. Specialize at the integer \(T_0=2^{18}\) modulo the prime \(p=2^{127}-1\), with the Lucas–Lehmer check included. Every variable coefficient has polynomial degree at most one and coefficient \(\ell_1\)-norm at most 4; the augmented entry has degree at most three and norm at most 148. To see the latter, each old squared color has norm at most 16, the three slot multipliers together have norm at most 8, and the anchor correction has norm at most 20. A raw minor has degree at most six and norm at most \(24\cdot4^3\cdot148=227328 < T_0\). All nonzero raw minors stay nonzero: their leading term dominates at \(T_0\), and even the largest absolute evaluation is less than \(p\). Minors used for the palette equality/zero checks obey the same bound. This finite-field step compares symbolic rank and consistency, not real order or positivity.

Generic traversal gives no affine flat with seven simultaneously active tuples in any chamber. In order \(A_<,A_{\rm mid},A_>,B_<,B_>\), the numbers of visited states are 32370, 33359, 36779, 48166 and 44148. Since a real 13-vertex completion needs seven distinct tuples, this rejects the generically compatible branch.

## Two independent constant AP rows

For three anchors \(0,d,2d\) of the AP, the relation on their radii is
\[
 S=r_{\rm left}-2r_{\rm middle}+r_{\rm right}-2d^2=0.
\]
Call these the constant-variable rows. They are \(W_2\) in family A and \(W_3-2W_2\) in family B, so the remaining equation in each profile has variable degree at most one. In both families the old polynomial part of \(S\) has degree at most two. For a parameter of degree \(>2\), any linear dependence of the variable parts of actually realized constant rows lifts to the same dependency of their affine equations: the residual polynomial vanishes at \(t\) and has degree at most two.

The AP3 ranking patterns have four open intervals and three tied midpoints. Over each old-color interleaving, enumerate the corresponding ordered AP radius triples and group proportional affine \(S\) rows. A row with zero variable part has all three AP radii old: the coefficient pattern \(1,-2,1\) cannot cancel an unknown color unless all three radii are that color, which cannot happen at three distinct collinear anchors. Its constant polynomial can only vanish at degree \(>2\) if it is identically zero; in every such symbolic old-only case the squared height is identically zero, as directly checked. Every nonzero affine rank-one row class contains at most three distinct usable AP triples. Thus the actual constant rows have variable rank at least two.

If \(t\) were transcendental or had algebraic degree larger than four, choose a maximal independent variable-row basis beginning with two independent constant rows. All variable containment minors and augmented consistency minors have degree at most four: only the other rows can contribute a power of \(T\), and choosing the augmented entry adds at most two. These minors, vanishing at the actual parameter, must then vanish identically, and the basis denominator is nonzero there. The actual profiles would be generically compatible, contrary to the generic search. This proves degree at most four.

## Excluding the quartic case

At a quartic parameter, rank three in the constant rows yields a polynomial palette with constant denominator and numerator degree at most two. Every additional profile equation then has residual of degree at most three, hence must hold identically if it holds at the quartic parameter. The generic exclusion applies. If constant rank two is already the full variable rank, the same argument holds for the one-dimensional palette pencil by testing its direction and fixed residuals; these have degrees at most one and three respectively.

It remains to take a rank-two constant sum space and full variable rank three. The verified search enumerates all exact two-spaces by their projected normal and normalized Cramer pencil, retaining only those with at least seven distinct eligible AP triples. Every actual sum row belongs to its symbolic space because all variable dependencies lift at degree \(>2\). Write its palette as \((Y_j+V_j z)/\Delta\), with constant \(\Delta\ne0\), \(\deg Y_j\le2\), and constant \(V_j\). Each remaining profile equation is \(A_i(T)z+B_i(T)=0\), with \(\deg A_i\le1,\deg B_i\le3\). Some actual base has \(A_i(t)\ne0\) by full rank. For that base the residual of another is \(A_iB_j-A_jB_i\); this includes \(A_j\equiv0\). A nonzero realized residual must have degree four and be a multiple of the primitive quartic minimal polynomial. Count its distinct AP-triple support together with the identity residuals. No degree-four guard can support seven AP triples in any chamber.

| Chamber | Rank-two sum spaces with seven AP triples | Pencil bases | Supported quartic guards |
|---|---:|---:|---:|
| A: \(0<t<1\) | 56 | 162 | 0 |
| A: \(1<t<2\) | 72 | 293 | 0 |
| A: \(t>2\) | 40 | 185 | 0 |
| B: \(0<t<1\) | 40 | 90 | 0 |
| B: \(t>1\) | 40 | 90 | 0 |

The finite search ignores height and remaining distances at this stage, making it an overcount. Its rejection closes the quartic stratum without a geometry check.

The quartic guard arithmetic uses exact small integers. Primitive projected row entries have magnitude at most 2; their two-row normal entries are bounded by 8. The normalized scaled augmented AP polynomial has coefficient norm at most 144, so the Cramer fixed numerator has norm at most 576 and its denominator and direction entries at most 16. Using the raw coefficient norms above, each pencil residual has coefficient norm below four million. The arithmetic in these polynomial computations is therefore within the safe-integer range.

## Replay

```sh
node verify_asymmetric_five_color_generic.js
node verify_asymmetric_five_color_quartic.js
```
