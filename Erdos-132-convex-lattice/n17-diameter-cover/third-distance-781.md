# The third largest distance also constrains the long diameter staircase

In the 17-point subcubic diameter-forest residual, use the same assumptions and normalization as [batch 780](https://github.com/blakestone-x/math/blob/0d13cced70939b0e31394fec62188bc2b1c445a3/Erdos-132-convex-lattice/n17-diameter-cover/large-component-window-packing-780.md). Write \(d\) and \(e\) for the second- and third-largest distances of the configuration, with \(e=0\) if there is only one positive nonunit distance, \(s\) for the smallest distance, \(k\) for the number of nontrivial diameter components, and \(H=2\arccos d\). If a connected support has \(m\in\{9,10\}\) diameter edges, then
\[
  4\arccos((1+e)/2)+kH+(m-9)\,2\arcsin(s/2)\ \le\ \pi.
\]
In particular \(e>\sqrt2-1\). This is a simultaneous restriction on three different palette levels, not an exclusion of the \(17\)-point case.

**Colored window version.** Let
\[
C(z)=\min\{\pi/2,\ 2\arccos(z/2)\}.
\]
For the first and last four-gap windows of the selected support, assign a charge of type E, F, or G according to the following table, where swapping the two letters does not change the charge:

| Window | Type | Charge |
|---|---|---|
| LLRR | E | \(C(1+e)\) |
| LLRL, LRLL, LRLR | F | \(C(d+e)\) |
| LRRL | G | \(C(2e)\) |

Then the sum of the two window charges, \(kH\), and \((m-9)2\arcsin(s/2)\) is at most \(\pi\). In particular, if both windows have type F or G, then \(d+e>\sqrt2\), and one may replace the displayed bound's \(1+e\) by \(d+e\). If both have type G, one may replace it by \(2e\). The table is exhaustive because its five words and their swaps are exactly the ten four-gap words with no three consecutive equal roles.

## Proof

Use ordered edges \((A_i,B_i)\) and angles \(t_i\) in a fixed lifted semicircle, with \(u(t)=e^{it}\). The chosen connected support has a same-bank move at each gap and no three successive moves in one bank. Between its directed edges \(i,j\), define the crossed displacements \(x=B_j-A_i\) and \(y=B_i-A_j\). By batch 779, with both banks advanced they satisfy
\[
 |x+y|=2\cos((t_j-t_i)/2),
\]
and exactly one crossing is a unit edge if the interval has one switch, whereas neither is unit if it has at least two switches. An extra unit edge on the support's vertices would make a cycle with the chosen tree.

When the angular span \(\delta=t_j-t_i\) is less than \(\pi/2\), interpolate along the oriented steps by moving \(B(t)\) on every \(R\) gap by the differential \(i e^{it}\,dt\) and leaving it fixed on \(L\) gaps. For the initial \(A_i\), the identity
\[
  B(t)-A_i=u(t)-\int_{L\cap[t_i,t]}i e^{iv}\,dv
\]
follows by integrating all gaps and subtracting the \(L\) gaps. On an \(R\) gap,
\[
 \frac{d}{dt}|B(t)-A_i|^2=-2\int_{L\cap[t_i,t]}\cos(t-v)\,dv .
\]
This is strictly negative once any \(L\) gap precedes it, because every angular difference has absolute value less than \(\pi/2\). On \(L\) gaps the distance stays fixed. At the first two \(R\) advances after an \(L\) move, the corresponding distances from \(A_i\) are distinct and nonunit: \(A_i\) has left the staircase by then and there are no extra unit edges between the selected vertices. Thus this short window forces two positive nonunit distances and its terminal crossed distance \(|x|\) is at most \(e\). If no such second nonunit distance exists, a qualifying interval cannot be short; it must span at least \(\pi/2\), so the capped charge still holds with \(e=0\). The argument also applies to \(|x|\) when two \(L\) advances precede an \(R\): reverse the window (reflect coordinates so its directed angles increase) and make the same argument with the banks swapped, testing the distance from the original \(B_j\) to the original \(A_i\). For \(|y|\), interchange \(L\) and \(R\) in these criteria. This proves the step-type claims in the table; in particular for LRRL the two \(R\) moves have an \(L\) on both ends, so both crossings are at most \(e\).

It follows from the triangle inequality that the span of a table window is at least \(C(z)\) with the indicated value of \(z\): if \(\delta<\pi/2\) both crossed lengths sum to at most \(z\), so \(2\cos(\delta/2)\le z\); if \(\delta\ge\pi/2\) the capped claim is automatic, without assuming monotonicity for long windows. The first and last four-gap windows are disjoint, and the uncharged gap at \(m=10\) has angle at least \(2\arcsin(s/2)\). Add \(kH>0\) for the circular seam/component gaps. Both windows always charge at least \(C(1+e)\). If that charge were capped at \(\pi/2\), the two windows and \(kH\) would exceed \(\pi\). This removes the cap for the universal bound. The same argument removes it for the stronger common charge when neither is E, or when both are G.

## Finite type check

The verifier [verify-geometry781-window-types.cjs](verify-geometry781-window-types.cjs) replays all words. For \(m=9\), it gives 68 words with type counts EE 2, EF 12, EG 4, FF 26, FG 20, GG 4. For \(m=10\), it gives 110 words with counts EE 2, EF 20, EG 8, FF 42, FG 32, GG 6. No geometric realization is assumed in these counts; the analytic inequalities apply to any real support in the stated residual.
